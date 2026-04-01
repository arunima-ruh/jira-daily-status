#!/bin/bash
set -euo pipefail

# Environment validation
: "${RUN_ID:?ERROR: RUN_ID not set}"

# File paths
SUMMARY_FILE="/tmp/status-summary_${RUN_ID}.json"
TICKETS_FILE="/tmp/jira-tickets_${RUN_ID}.json"
OUTPUT_FILE="/tmp/slack-message_${RUN_ID}.txt"

# Input validation
if [ ! -s "${SUMMARY_FILE}" ]; then
  echo "ERROR: Summary file missing or empty: ${SUMMARY_FILE}" >&2
  exit 1
fi

if [ ! -s "${TICKETS_FILE}" ]; then
  echo "ERROR: Tickets file missing or empty: ${TICKETS_FILE}" >&2
  exit 1
fi

# Clean up old output
rm -f "${OUTPUT_FILE}"

echo "Formatting Slack message..." >&2

# Extract summary data
REPORT_DATE=$(jq -r '.report_date' "${SUMMARY_FILE}")
TODO=$(jq -r '.todo_count' "${SUMMARY_FILE}")
IN_PROGRESS=$(jq -r '.in_progress_count' "${SUMMARY_FILE}")
IN_REVIEW=$(jq -r '.in_review_count' "${SUMMARY_FILE}")
DONE=$(jq -r '.done_count' "${SUMMARY_FILE}")
TOTAL=$(jq -r '.total_count' "${SUMMARY_FILE}")

# Start building message
cat > "${OUTPUT_FILE}" << EOF
📋 *Jira Daily Status Report — ${REPORT_DATE}*

*Total Tickets:* ${TOTAL}

*By Status:*
  • To Do: ${TODO}
  • In Progress: ${IN_PROGRESS}
  • In Review: ${IN_REVIEW}
  • Done: ${DONE}

EOF

# Add active tickets (non-done tickets only)
ACTIVE_COUNT=$(jq '[.[] | select(.status | ascii_downcase | (contains("done") or contains("closed") or contains("resolved")) | not)] | length' "${TICKETS_FILE}")

if [ "${ACTIVE_COUNT}" -gt 0 ]; then
  echo "*Your Active Tickets:*" >> "${OUTPUT_FILE}"
  
  jq -r '.[] | select(.status | ascii_downcase | (contains("done") or contains("closed") or contains("resolved")) | not) | 
    "  🔵 \(.ticket_key): \(.summary) (\(.status)) — \(.priority)\n     <\(.ticket_url)|View Ticket>"' \
    "${TICKETS_FILE}" >> "${OUTPUT_FILE}"
else
  echo "*No active tickets!* 🎉" >> "${OUTPUT_FILE}"
fi

# Output validation
if [ ! -s "${OUTPUT_FILE}" ]; then
  echo "ERROR: Output file is empty" >&2
  exit 1
fi

echo "✓ Report formatted (${ACTIVE_COUNT} active tickets)" >&2
