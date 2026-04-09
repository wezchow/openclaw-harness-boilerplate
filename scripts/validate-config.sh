#!/usr/bin/env bash
set -e

# OpenClaw Harness Configuration Validation Script

echo "🔍 Validating OpenClaw Harness configuration..."
echo ""

ERRORS=0

# Check OpenClaw installed
if command -v openclaw &> /dev/null; then
    echo "✅ OpenClaw installed: $(openclaw --version 2>/dev/null || 'unknown')"
else
    echo "❌ OpenClaw not installed"
    ERRORS=$((ERRORS + 1))
fi

# Check Node.js version
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v | tr -d 'v')
    NODE_MAJOR=$(echo "$NODE_VERSION" | cut -d. -f1)
    if [ "$NODE_MAJOR" -ge 24 ]; then
        echo "✅ Node.js: $NODE_VERSION (≥ 24)"
    else
        echo "❌ Node.js version too old: $NODE_VERSION (need ≥ 24)"
        ERRORS=$((ERRORS + 1))
    fi
else
    echo "❌ Node.js not installed"
    ERRORS=$((ERRORS + 1))
fi

# Check Gateway status
if openclaw gateway status 2>/dev/null | grep -q "running"; then
    echo "✅ Gateway is running"
else
    echo "⚠️  Gateway is not running (run: openclaw gateway start)"
fi

# Check Trello MCP
if command -v npx &> /dev/null; then
    echo "✅ npx available (MCP Server dependency)"
else
    echo "❌ npx not installed"
    ERRORS=$((ERRORS + 1))
fi

# Check environment variables
if [ -n "$TRELLO_API_KEY" ]; then
    echo "✅ TRELLO_API_KEY is set"
else
    echo "⚠️  TRELLO_API_KEY not set (check openclaw.json)"
fi

if [ -n "$TRELLO_TOKEN" ]; then
    echo "✅ TRELLO_TOKEN is set"
else
    echo "⚠️  TRELLO_TOKEN not set (check openclaw.json)"
fi

# Check config files
OPENCLAW_CONFIG="$HOME/.openclaw-sandbox/openclaw.json"
if [ -f "$OPENCLAW_CONFIG" ]; then
    echo "✅ openclaw.json exists"
    if command -v python3 &> /dev/null; then
        if python3 -c "import json; json.load(open('$OPENCLAW_CONFIG'))" 2>/dev/null; then
            echo "✅ openclaw.json valid JSON"
        else
            echo "❌ openclaw.json has invalid JSON"
            ERRORS=$((ERRORS + 1))
        fi
    fi
else
    echo "❌ openclaw.json not found: $OPENCLAW_CONFIG"
    ERRORS=$((ERRORS + 1))
fi

# Check exec-approvals
APPROVALS_CONFIG="$HOME/.openclaw/exec-approvals.json"
if [ -f "$APPROVALS_CONFIG" ]; then
    echo "✅ exec-approvals.json exists"
else
    echo "⚠️  exec-approvals.json not found (auto-created on first exec)"
fi

echo ""
if [ $ERRORS -eq 0 ]; then
    echo "🎉 All checks passed! Ready to use Harness."
else
    echo "❌ Found $ERRORS issue(s). Please fix and retry."
fi

exit $ERRORS
