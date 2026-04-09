# Setup Guide

## Prerequisites

| Component | Version | Notes |
|-----------|---------|-------|
| Node.js | ≥ 24 | OpenClaw runtime |
| OpenClaw | ≥ 2026.4.5 | Core framework |
| Trello | — | Requires API Key + Token |
| MCP Server | trello-mcp@latest | Trello API wrapper |

## Step 1: Install OpenClaw

```bash
# Install globally via npm
npm install -g openclaw

# Or via Homebrew (macOS)
brew install openclaw
```

## Step 2: Create Trello API Credentials

1. Visit the [Trello API Key page](https://trello.com/power-ups/admin)
2. Get your API Key
3. Generate a Token using your API Key (requires read/write permissions)

## Step 3: Run the Initialization Script

```bash
cd openclaw-harness-boilerplate
./scripts/init-harness.sh
```

The script will guide you through:
- Project name
- Workspace path
- Trello board URL or ID
- Test command

## Step 4: Configure OpenClaw

The init script automatically merges the config into `~/.openclaw-sandbox/openclaw.json`.

For manual configuration, see the `config/openclaw.config.json` template.

## Step 5: Start the Gateway

```bash
openclaw gateway start
```

Verify heartbeat config:

```bash
openclaw config get agents.defaults.heartbeat
```

## Step 6: Verify

1. Create a test card in the Trello `Todos` list
2. Wait for the heartbeat trigger (up to 10 minutes)
3. Or manually trigger: send message "Execute Harness auto-flow"
4. Check if the Agent auto-spawns a Generator

## FAQ

### Q: Heartbeat not triggering?
Check if Gateway is running: `openclaw gateway status`

### Q: Agent can't execute commands?
Check the whitelist config in `exec-approvals.json`

### Q: Trello connection failed?
Verify API Key and Token are correctly set in MCP Server environment variables

### Q: Child Agent spawn failed?
Check `maxSpawnDepth` and `maxChildrenPerAgent` config
