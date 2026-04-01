#!/bin/bash
set -euo pipefail

echo "Installing dependencies for Jira Daily Status Reporter..."

# Check for Python
if ! command -v python3 &> /dev/null; then
  echo "❌ Python 3 is required but not found. Please install Python 3.8 or later."
  exit 1
fi

# Install Python dependencies
echo "Installing Python packages..."
pip3 install -r requirements.txt

echo ""
echo "✅ Dependencies installed successfully!"
echo ""
echo "Next steps:"
echo "  1. Copy .env.example to .env and fill in your credentials"
echo "  2. Run ./check-environment.sh to verify your setup"
echo "  3. Test the workflow: ./test-workflow.sh"
