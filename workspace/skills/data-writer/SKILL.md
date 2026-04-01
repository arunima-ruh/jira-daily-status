---
name: data-writer
version: 1.0.0
description: "Writes and queries agent results via scripts/data_writer.py."
user-invocable: false
metadata:
  openclaw:
    always: true
    requires:
      bins: [python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Data Writer

## Provision (first run only)
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py provision
```

## Write to result_daily_summary
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py write \
  --table result_daily_summary \
  --conflict "report_date" \
  --run-id "${RUN_ID}" \
  --records '[{"report_date": "2026-04-01", "todo_count": 5, "in_progress_count": 3, "in_review_count": 2, "done_count": 10, "total_count": 20}]'
```

## Query result_daily_summary
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table result_daily_summary \
  --limit 10 \
  --order-by "computed_at DESC"
```

## Write to result_ticket_details
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py write \
  --table result_ticket_details \
  --conflict "ticket_key" \
  --run-id "${RUN_ID}" \
  --records '[{"ticket_key": "ES-123", "summary": "Fix bug", "status": "In Progress", "priority": "High", "assignee": "John Doe", "ticket_url": "https://jira.example.com/browse/ES-123", "last_updated": "2026-04-01T10:00:00Z"}]'
```

## Query result_ticket_details
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table result_ticket_details \
  --limit 10 \
  --order-by "computed_at DESC"
```
