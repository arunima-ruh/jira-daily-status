#!/bin/bash
set -euo pipefail

echo "Testing Jira Daily Status Reporter workflow..."

# Load environment
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Check environment
./check-environment.sh

# Set required runtime variables
export PROJECT_ROOT=$(pwd)
export RUN_ID="test-$(date +%s)"

echo ""
echo "Running workflow with RUN_ID=${RUN_ID}..."
echo ""

# Provision database (if configured)
if [ -n "${PG_CONNECTION_STRING:-}" ]; then
  echo "Provisioning database schema..."
  python3 scripts/data_writer.py provision || echo "⚠️  Database provisioning skipped"
  echo ""
fi

# Run workflow steps
echo "Step 1: Fetching Jira tickets..."
bash workspace/skills/jira-ticket-fetcher/scripts/run.sh
echo ""

echo "Step 2: Analyzing status distribution..."
bash workspace/skills/status-analyzer/scripts/run.sh
echo ""

echo "Step 3: Formatting report..."
bash workspace/skills/report-formatter/scripts/run.sh
echo ""

echo "Step 4: Report preview:"
echo "────────────────────────────────────────"
cat /tmp/slack-message_${RUN_ID}.txt
echo "────────────────────────────────────────"
echo ""

echo "✅ Workflow test complete!"
echo ""
echo "To send this report to Slack, integrate with OpenClaw's message() tool."
