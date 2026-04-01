#!/bin/bash
set -euo pipefail

# Environment validation
: "${JIRA_URL:?ERROR: JIRA_URL not set}"
: "${JIRA_EMAIL:?ERROR: JIRA_EMAIL not set}"
: "${JIRA_API_TOKEN:?ERROR: JIRA_API_TOKEN not set}"
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PROJECT_ROOT:?ERROR: PROJECT_ROOT not set}"

# File paths
OUTPUT_FILE="/tmp/jira-tickets_${RUN_ID}.json"
TEMP_FILE="/tmp/jira-raw_${RUN_ID}.json"

# Clean up old files
rm -f "${OUTPUT_FILE}" "${TEMP_FILE}"

# Fetch tickets from Jira (assigned to me, project ES)
echo "Fetching Jira tickets from project ES..." >&2

JQL="project=ES AND assignee=currentUser() ORDER BY updated DESC"

curl -s -X GET \
  -u "${JIRA_EMAIL}:${JIRA_API_TOKEN}" \
  -H "Accept: application/json" \
  "${JIRA_URL}/rest/api/3/search?jql=$(printf '%s' "${JQL}" | jq -sRr @uri)&maxResults=100" \
  > "${TEMP_FILE}"

# Validate response
if [ ! -s "${TEMP_FILE}" ]; then
  echo "ERROR: Jira API returned empty response" >&2
  exit 1
fi

# Check for API errors
if jq -e '.errorMessages' "${TEMP_FILE}" > /dev/null 2>&1; then
  echo "ERROR: Jira API error:" >&2
  jq -r '.errorMessages[]' "${TEMP_FILE}" >&2
  exit 1
fi

# Transform to our schema and write to DB
jq -r '.issues[] | {
  ticket_key: .key,
  summary: .fields.summary,
  status: .fields.status.name,
  priority: (.fields.priority.name // "None"),
  assignee: (.fields.assignee.displayName // "Unassigned"),
  ticket_url: (env.JIRA_URL + "/browse/" + .key),
  last_updated: .fields.updated
}' "${TEMP_FILE}" | jq -s '.' > "${OUTPUT_FILE}"

# Output validation
if [ ! -s "${OUTPUT_FILE}" ]; then
  echo "ERROR: Output file is empty" >&2
  exit 1
fi

TICKET_COUNT=$(jq 'length' "${OUTPUT_FILE}")
echo "✓ Fetched ${TICKET_COUNT} tickets from project ES" >&2

# Write to database
echo "Writing ticket details to database..." >&2
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_ticket_details \
  --conflict "ticket_key" \
  --run-id "${RUN_ID}" \
  --records "$(cat ${OUTPUT_FILE})"

echo "✓ Jira ticket fetch complete" >&2

# Clean up temp file
rm -f "${TEMP_FILE}"
