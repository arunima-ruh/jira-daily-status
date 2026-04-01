---
name: jira-ticket-fetcher
version: 1.0.0
description: "Fetches assigned tickets from project ES via Jira REST API"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, curl, jq]
      env: [JIRA_URL, JIRA_EMAIL, JIRA_API_TOKEN]
---

# Jira Ticket Fetcher

Fetches all tickets from project ES that are assigned to the authenticated user.

## Input/Output Contract

- **Input**: None (reads from Jira API)
- **Output**: `/tmp/jira-tickets_${RUN_ID}.json`
- **Format**: JSON array of ticket objects

## Execution

```bash
{baseDir}/scripts/run.sh
```

## Output Schema

```json
[
  {
    "ticket_key": "ES-123",
    "summary": "Fix login bug",
    "status": "In Progress",
    "priority": "High",
    "assignee": "John Doe",
    "ticket_url": "https://jira.example.com/browse/ES-123",
    "last_updated": "2026-04-01T10:00:00Z"
  }
]
```
