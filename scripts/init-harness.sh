#!/usr/bin/env bash
set -e

# OpenClaw Harness Initialization Script
# Interactive configuration for a new project

echo "=========================================="
echo "  🤖 OpenClaw Harness Initialization"
echo "=========================================="
echo ""

# Color definitions
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Read input
read -p "$(echo -e ${YELLOW}Project name: ${NC})" PROJECT_NAME
read -p "$(echo -e ${YELLOW}Workspace path (absolute): ${NC})" WORKSPACE
read -p "$(echo -e ${YELLOW}Trello board URL: ${NC})" TRELLO_URL
read -p "$(echo -e ${YELLOW}Test command (e.g. npm test): ${NC})" TEST_CMD

# Extract Board ID from URL
BOARD_ID=$(echo "$TRELLO_URL" | grep -oP '(?<=b/)[a-zA-Z0-9]+')

# Generate Agent IDs
MAIN_AGENT="${PROJECT_NAME// /-}-dispatcher"
GENERATOR_AGENT="${PROJECT_NAME// /-}-generator"
EVALUATOR_AGENT="${PROJECT_NAME// /-}-evaluator"

echo ""
echo "$(echo -e ${GREEN}✓ Configuration generated${NC})"
echo ""
echo "=========================================="
echo "  Configuration Summary"
echo "=========================================="
echo "  Project:      $PROJECT_NAME"
echo "  Workspace:    $WORKSPACE"
echo "  Trello:       $TRELLO_URL"
echo "  Board ID:     $BOARD_ID"
echo "  Test Command: $TEST_CMD"
echo "  Main Agent:   $MAIN_AGENT"
echo "  Generator:    $GENERATOR_AGENT"
echo "  Evaluator:    $EVALUATOR_AGENT"
echo "=========================================="
echo ""

# Create HEARTBEAT.md
cat > "${WORKSPACE}HEARTBEAT.md" << EOF
# HEARTBEAT.md

## Harness Auto-Flow
- Project: $PROJECT_NAME
- Workspace: $WORKSPACE
- Trello Board: $TRELLO_URL
- Test Command: $TEST_CMD

## Decision Logic
if (inProgress === 0 && todos > 0) → spawn Generator
if (toTest > 0) → spawn Evaluator
EOF

echo "✅ Created: ${WORKSPACE}HEARTBEAT.md"
echo ""

# Print next steps
echo "=========================================="
echo "  Next Steps"
echo "=========================================="
echo ""
echo "1. Add the following config to openclaw.json agents.list:"
echo ""
cat << 'AGENT_CONFIG'
{
  "id": "{{MAIN_AGENT}}",
  "workspace": "{{WORKSPACE}}",
  "subagents": { "allowAgents": ["{{GENERATOR}}", "{{EVALUATOR}}"] }
},
{
  "id": "{{GENERATOR}}",
  "workspace": "{{WORKSPACE}}",
  "subagents": { "allowAgents": ["{{EVALUATOR}}"] }
},
{
  "id": "{{EVALUATOR}}",
  "workspace": "{{WORKSPACE}}"
}
AGENT_CONFIG
echo ""
echo "   (Replace {{MAIN_AGENT}}, {{WORKSPACE}}, {{GENERATOR}}, {{EVALUATOR}})"
echo ""
echo "2. Configure exec-approvals.json to authorize commands"
echo "3. Start Gateway: openclaw gateway start"
echo "4. Create your first task card in Trello Todos"
echo "5. Wait for heartbeat trigger (up to 10 minutes)"
echo ""
echo "=========================================="
echo "  🚀 Start your automated dev journey!"
echo "=========================================="
