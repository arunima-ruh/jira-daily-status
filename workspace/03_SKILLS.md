# 03 — SKILLS

Agent skills and execution modes.

## Skills Table

| Skill ID | Skill Name | Mode | Risk | Dependencies |
|----------|------------|------|------|--------------|
| data-writer | Data Writer | Auto | Low | None |
| result-query | Result Query | Auto | Low | data-writer |
| jira-ticket-fetcher | Jira Ticket Fetcher | Auto | Low | data-writer |
| status-analyzer | Status Analyzer | Auto | Low | jira-ticket-fetcher |
| report-formatter | Report Formatter | Auto | Low | status-analyzer |

## Execution Modes

| Mode | Count | Description |
|------|-------|-------------|
| Auto | 5 | Fully automated, no human approval |
| HiTL | 0 | Requires human approval before execution |

## Skill Dependencies

```
data-writer (always included)
  └─ jira-ticket-fetcher
       └─ status-analyzer
            └─ report-formatter
                 └─ slack-delivery (native tool)
```

## User-Invocable Skills

| Skill ID | Description |
|----------|-------------|
| result-query | Query stored results via chat |
