# Migration Guide

> Migrate an existing project to the Harness framework in 3 steps

## Quick Migration (Recommended)

### Step 1: Prepare the Trello Board

Create 5 lists (order matters):

```
Backlog → Todos → In Progress → To Test → Done
```

Record each list's ID (from URL or API).

### Step 2: Run the Init Script

```bash
./scripts/init-harness.sh
```

The script will prompt for:

```
Project name: my-api
Workspace path: /Users/name/projects/my-api/
Trello board URL: https://trello.com/b/xxxxx
Test command: npm test
```

### Step 3: Create Your First Task

Create a test card in the Trello `Todos` list and wait for the heartbeat to auto-trigger.

## Manual Migration

### 1. Modify HEARTBEAT.md

```markdown
# HEARTBEAT.md

## Harness Auto-Flow
- Project: my-api
- Workspace: /Users/name/projects/my-api/
- Trello Board: https://trello.com/b/xxxxx
- List IDs:
  - Backlog: xxx
  - Todos: xxx
  - In Progress: xxx
  - To Test: xxx
  - Done: xxx
- Test Command: npm test
```

### 2. Update openclaw.json

Add to `agents.list`:

```json
{
  "id": "my-api-dispatcher",
  "workspace": "/Users/name/projects/my-api/",
  "subagents": {
    "allowAgents": ["my-api-generator", "my-api-evaluator"]
  }
}
```

### 3. Configure exec-approvals.json

```json
{
  "agents": {
    "my-api-generator": {
      "security": "allowlist",
      "ask": "off",
      "askFallback": "allowlist"
    },
    "my-api-evaluator": {
      "security": "allowlist",
      "ask": "off",
      "askFallback": "allowlist"
    }
  }
}
```

## Migration Example: From Cube Snake

```diff
- PROJECT: Cube Snake (Web Snake Game)
- WORKSPACE: /Users/wesley/.openclaw-sandbox/workspace-cube-snake/
- TRELLO: https://trello.com/b/0u4pmEtX
- TEST: npx playwright test

+ PROJECT: My API
+ WORKSPACE: /Users/wesley/projects/my-api/
+ TRELLO: https://trello.com/b/NEW_BOARD_ID
+ TEST: npm test
```

That's it — change 4 values and you're done.

## Verify Migration

```bash
# 1. Check Gateway status
openclaw gateway status

# 2. Check heartbeat config
openclaw config get agents.defaults.heartbeat

# 3. Create a test task
# Create a card "Hello World" in Trello Todos

# 4. Wait for heartbeat or trigger manually
# Send: "Execute Harness auto-flow"

# 5. Check if Agent started
openclaw sessions list
```

## Rollback

If something goes wrong after migration, restore the config:

```bash
# Restore from backup
cp ~/.openclaw-sandbox/openclaw.json.bak ~/.openclaw-sandbox/openclaw.json
openclaw gateway restart
```
