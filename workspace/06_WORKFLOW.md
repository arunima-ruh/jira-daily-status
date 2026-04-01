# 06 — WORKFLOW

Agent workflow diagram and execution flow.

## ASCII Workflow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                    DAILY JIRA STATUS REPORT                  │
└─────────────────────────────────────────────────────────────┘

┌──────────────────┐
│  CRON TRIGGER    │ ← Daily at 10:00 AM UTC
│  0 10 * * *      │
└────────┬─────────┘
         │
         v
┌──────────────────┐
│  Provision DB    │ ← [Auto] (first run only)
│  data-writer     │
└────────┬─────────┘
         │
         v
┌──────────────────┐
│  Fetch Tickets   │ ← [Auto]
│  jira-ticket-    │
│  fetcher         │
└────────┬─────────┘
         │
         v
┌──────────────────┐
│  Analyze Status  │ ← [Auto]
│  status-analyzer │
└────────┬─────────┘
         │
         v
┌──────────────────┐
│  Format Report   │ ← [Auto]
│  report-         │
│  formatter       │
└────────┬─────────┘
         │
         v
┌──────────────────┐
│  Send to Slack   │ ← [Auto] (native tool)
│  message()       │
└──────────────────┘
```

## Exception Handling

| Step | On Error | Action |
|------|----------|--------|
| Provision DB | Database unavailable | Continue (optional step) |
| Fetch Tickets | API error | Fail workflow, notify user |
| Analyze Status | Empty ticket list | Send "No tickets" report |
| Format Report | Invalid data | Fail workflow |
| Send to Slack | Delivery failure | Retry once, then fail |

## Execution Time

| Phase | Estimated Duration |
|-------|-------------------|
| Fetch Tickets | 2-5 seconds |
| Analyze Status | < 1 second |
| Format Report | < 1 second |
| Send to Slack | 1-2 seconds |
| **Total** | **5-10 seconds** |
