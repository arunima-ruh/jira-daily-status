#!/bin/bash
set -euo pipefail

# Environment validation
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PROJECT_ROOT:?ERROR: PROJECT_ROOT not set}"

# File paths
INPUT_FILE="/tmp/jira-tickets_${RUN_ID}.json"
OUTPUT_FILE="/tmp/status-summary_${RUN_ID}.json"

# Input validation
if [ ! -s "${INPUT_FILE}" ]; then
  echo "ERROR: Input file missing or empty: ${INPUT_FILE}" >&2
  exit 1
fi

# Clean up old output
rm -f "${OUTPUT_FILE}"

echo "Analyzing ticket status distribution..." >&2

# Get today's date
REPORT_DATE=$(date +%Y-%m-%d)

# Count tickets by status (case-insensitive matching)
TODO_COUNT=$(jq '[.[] | select(.status | ascii_downcase | contains("to do") or contains("todo") or contains("backlog"))] | length' "${INPUT_FILE}")
IN_PROGRESS_COUNT=$(jq '[.[] | select(.status | ascii_downcase | contains("in progress") or contains("in dev"))] | length' "${INPUT_FILE}")
IN_REVIEW_COUNT=$(jq '[.[] | select(.status | ascii_downcase | contains("review") or contains("code review"))] | length' "${INPUT_FILE}")
DONE_COUNT=$(jq '[.[] | select(.status | ascii_downcase | contains("done") or contains("closed") or contains("resolved"))] | length' "${INPUT_FILE}")
TOTAL_COUNT=$(jq 'length' "${INPUT_FILE}")

# Generate summary JSON
jq -n \
  --arg date "${REPORT_DATE}" \
  --argjson todo "${TODO_COUNT}" \
  --argjson progress "${IN_PROGRESS_COUNT}" \
  --argjson review "${IN_REVIEW_COUNT}" \
  --argjson done "${DONE_COUNT}" \
  --argjson total "${TOTAL_COUNT}" \
  '{
    report_date: $date,
    todo_count: $todo,
    in_progress_count: $progress,
    in_review_count: $review,
    done_count: $done,
    total_count: $total
  }' > "${OUTPUT_FILE}"

# Output validation
if [ ! -s "${OUTPUT_FILE}" ]; then
  echo "ERROR: Output file is empty" >&2
  exit 1
fi

echo "✓ Status analysis complete: ${TOTAL_COUNT} total tickets" >&2
echo "  - To Do: ${TODO_COUNT}" >&2
echo "  - In Progress: ${IN_PROGRESS_COUNT}" >&2
echo "  - In Review: ${IN_REVIEW_COUNT}" >&2
echo "  - Done: ${DONE_COUNT}" >&2

# Write to database
echo "Writing daily summary to database..." >&2
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_daily_summary \
  --conflict "report_date" \
  --run-id "${RUN_ID}" \
  --records "[$(cat ${OUTPUT_FILE})]"

echo "✓ Status analysis complete" >&2
