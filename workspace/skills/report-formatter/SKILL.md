---
name: report-formatter
version: 1.0.0
description: "Formats ticket summary into readable Slack message with links"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, jq]
---

# Report Formatter

Formats the status summary and ticket list into a readable Slack message.

## Input/Output Contract

- **Input**: `/tmp/status-summary_${RUN_ID}.json` and `/tmp/jira-tickets_${RUN_ID}.json`
- **Output**: `/tmp/slack-message_${RUN_ID}.txt`
- **Format**: Plain text formatted for Slack

## Execution

```bash
{baseDir}/scripts/run.sh
```

## Output Example

```
📋 Jira Daily Status Report — 2026-04-01

Total Tickets: 20

By Status:
  • To Do: 5
  • In Progress: 3
  • In Review: 2
  • Done: 10

Your Active Tickets:
  🔵 ES-123: Fix login bug (In Progress) — High
  🔵 ES-124: Update documentation (In Review) — Medium
```
