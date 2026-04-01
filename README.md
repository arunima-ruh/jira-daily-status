# 📋 Jira Daily Status Reporter

## Agent Overview

| Field            | Value                          |
|------------------|--------------------------------|
| **Agent Name**   | Jira Daily Status Reporter     |
| **Agent ID**     | `jira-daily-status`            |
| **Version**      | 1.0.0                          |
| **Avatar**       | 📋                             |
| **Tone**         | Professional and concise       |
| **Scope**        | Daily Jira ticket status report for project ES, grouped by status and delivered via Slack DM at 10 AM UTC |
| **Model**        | Default                        |
| **Token Budget** | Standard                       |
| **Status**       | Active                         |
| **Created By**   | Agent Factory                  |
| **Created On**   | 2026-04-01                     |

## Greeting Message

```
Hi! I'm your Jira Daily Status Reporter. I'll fetch your assigned tickets from project ES every day at 10 AM UTC, group them by status, and send you a summary via Slack DM.
```

## Agent File Structure

```
jira-daily-status/
├── README.md                    # This file
├── openclaw.json                # Agent configuration
├── result-schema.yml            # Database schema
├── requirements.txt             # Python dependencies
├── .env.example                 # Environment variable template
├── env-manifest.yml             # Structured env manifest
├── check-environment.sh         # Environment validator
├── install-dependencies.sh      # Dependency installer
├── test-workflow.sh             # Workflow tester
├── scripts/
│   └── data_writer.py           # Database operations
├── cron/
│   └── daily-report.json        # Daily schedule
├── workspace/
│   ├── SOUL.md                  # Agent personality
│   ├── 01_IDENTITY.md           # Agent identity
│   ├── 02_RULES.md              # Rules
│   ├── 03_SKILLS.md             # Skills
│   ├── 04_TRIGGERS.md           # Triggers
│   ├── 05_ACCESS.md             # Access control
│   ├── 06_WORKFLOW.md           # Workflow diagram
│   ├── 07_REVIEW.md             # Review summary
│   └── skills/
│       ├── data-writer/         # Database writer
│       ├── result-query/        # User-invocable query skill
│       ├── jira-ticket-fetcher/ # Fetch tickets from Jira
│       ├── status-analyzer/     # Analyze ticket status
│       └── report-formatter/    # Format Slack message
├── skills/                      # Top-level skill copies
└── workflows/
    └── main.yaml                # Lobster workflow

```

## Quick Stats

| Metric              | Count            |
|----------------------|-----------------|
| Custom Rules         | 0                |
| Inherited Org Rules  | 0                |
| Total Skills         | 5                |
| Skills (HiTL)        | 0                |
| Skills (Auto)        | 5                |
| Scheduled Triggers   | 1                |
| Heartbeat Monitors   | 0                |
| Webhook Triggers     | 0                |
| Accessible Teams     | 1                |

## Setup Instructions

1. **Clone this repository**
   ```bash
   git clone <repo-url>
   cd jira-daily-status
   ```

2. **Install dependencies**
   ```bash
   ./install-dependencies.sh
   ```

3. **Configure environment**
   ```bash
   cp .env.example .env
   # Edit .env and fill in your Jira credentials
   ```

4. **Test the workflow**
   ```bash
   ./test-workflow.sh
   ```

5. **Deploy to OpenClaw**
   - Import this agent into your OpenClaw workspace
   - Configure the Slack channel integration
   - Enable the daily cron job

## Environment Variables

See `env-manifest.yml` for the full list and `.env.example` for a template.

**Required:**
- `JIRA_URL` — Your Jira instance URL
- `JIRA_EMAIL` — Your Jira account email
- `JIRA_API_TOKEN` — API token from Jira settings

**Optional (for database tracking):**
- `PG_CONNECTION_STRING` — PostgreSQL connection string
- `ORG_ID` — Organisation ID
- `AGENT_ID` — Agent ID

## Documentation

- **[01_IDENTITY.md](workspace/01_IDENTITY.md)** — Agent identity and persona
- **[02_RULES.md](workspace/02_RULES.md)** — Custom and inherited rules
- **[03_SKILLS.md](workspace/03_SKILLS.md)** — Skills and execution modes
- **[04_TRIGGERS.md](workspace/04_TRIGGERS.md)** — Conversational, scheduled, and webhook triggers
- **[05_ACCESS.md](workspace/05_ACCESS.md)** — Teams and permissions
- **[06_WORKFLOW.md](workspace/06_WORKFLOW.md)** — ASCII workflow diagram
- **[07_REVIEW.md](workspace/07_REVIEW.md)** — Final review and deployment checklist
