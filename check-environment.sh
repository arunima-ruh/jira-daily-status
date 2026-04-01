#!/bin/bash
set -euo pipefail

echo "Checking environment for Jira Daily Status Reporter..."

# Required binaries
REQUIRED_BINS=("bash" "curl" "jq" "python3")
for bin in "${REQUIRED_BINS[@]}"; do
  if ! command -v "${bin}" &> /dev/null; then
    echo "❌ Missing required binary: ${bin}"
    exit 1
  fi
  echo "✓ ${bin} found"
done

# Required environment variables
REQUIRED_VARS=("JIRA_URL" "JIRA_EMAIL" "JIRA_API_TOKEN")
for var in "${REQUIRED_VARS[@]}"; do
  if [ -z "${!var:-}" ]; then
    echo "❌ Missing required environment variable: ${var}"
    exit 1
  fi
  echo "✓ ${var} is set"
done

# Optional database variables
OPTIONAL_VARS=("PG_CONNECTION_STRING" "ORG_ID" "AGENT_ID")
for var in "${OPTIONAL_VARS[@]}"; do
  if [ -z "${!var:-}" ]; then
    echo "⚠️  Optional variable not set: ${var} (database tracking disabled)"
  else
    echo "✓ ${var} is set"
  fi
done

# Python dependencies
if ! python3 -c "import psycopg2" 2>/dev/null; then
  echo "⚠️  psycopg2-binary not installed (database tracking disabled)"
else
  echo "✓ psycopg2-binary installed"
fi

if ! python3 -c "import yaml" 2>/dev/null; then
  echo "⚠️  pyyaml not installed (database tracking disabled)"
else
  echo "✓ pyyaml installed"
fi

echo ""
echo "✅ Environment check complete!"
