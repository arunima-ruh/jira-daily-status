---
name: status-analyzer
version: 1.0.0
description: "Groups tickets by status and computes daily counts"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, jq]
---

# Status Analyzer

Groups fetched Jira tickets by status and computes aggregated counts.

## Input/Output Contract

- **Input**: `/tmp/jira-tickets_${RUN_ID}.json`
- **Output**: `/tmp/status-summary_${RUN_ID}.json`
- **Format**: JSON object with status counts

## Execution

```bash
{baseDir}/scripts/run.sh
```

## Output Schema

```json
{
  "report_date": "2026-04-01",
  "todo_count": 5,
  "in_progress_count": 3,
  "in_review_count": 2,
  "done_count": 10,
  "total_count": 20
}
```
