# Customization Guide

## Adapting to a New Project

The Harness framework is generic. Adapting to a new project only requires changing these values:

### Required Changes

| Config | Description | Example |
|--------|-------------|---------|
| `{{PROJECT_NAME}}` | Project name | `my-api` |
| `{{PROJECT_WORKSPACE}}` | Project workspace path | `/path/to/project/` |
| `{{TRELLO_BOARD_URL}}` | Trello board URL | `https://trello.com/b/xxx` |
| `{{TEST_COMMAND}}` | Test execution command | `npm test` |

### Test Framework Adaptation

#### Node.js / JavaScript

```bash
# Playwright
TEST_COMMAND="npx playwright test"

# Jest
TEST_COMMAND="npm test"

# Vitest
TEST_COMMAND="npx vitest run"

# Cypress
TEST_COMMAND="npx cypress run"
```

#### Python

```bash
# pytest
TEST_COMMAND="pytest tests/ -v"

# unittest
TEST_COMMAND="python -m unittest discover"
```

#### Go

```bash
TEST_COMMAND="go test ./... -v"
```

#### Java

```bash
# Maven
TEST_COMMAND="mvn test"

# Gradle
TEST_COMMAND="./gradlew test"
```

### Agent Role Customization

#### Add a Code Review Step

```json
{
  "id": "{{REVIEWER_AGENT_ID}}",
  "name": "Harness Code Review",
  "subagents": { "allowAgents": ["{{EVALUATOR_AGENT_ID}}"] }
}
```

Flow becomes: `In Progress → To Review → To Test → Done`

#### Add a Deployment Step

```json
{
  "id": "{{DEPLOYER_AGENT_ID}}",
  "name": "Harness Deploy",
  "subagents": { "allowAgents": [] }
}
```

Flow becomes: `Done → Deployed`

### Heartbeat Frequency

```json
{
  "heartbeat": {
    "every": "5m",   // More frequent: every 5 minutes
    "every": "15m",  // Less frequent: every 15 minutes
    "every": "30m"   // Low frequency: every 30 minutes
  }
}
```

### Timeout Adjustments

```json
{
  "agents": {
    "defaults": {
      "timeoutSeconds": 3600,        // Main Agent timeout: 1 hour
      "subagents": {
        "runTimeoutSeconds": 14400   // Child Agent timeout: 4 hours
      }
    }
  }
}
```

## Advanced Configuration

### Multi-Model Strategy

```json
{
  "models": {
    "primary": "bailian/qwen3.6-plus",   // Main Agent
    "fallback": "bailian/qwen3.5-plus"   // Child Agents
  }
}
```

### Multi-Project Parallel

Create independent Agents for each project:

```json
{
  "agents": {
    "list": [
      {
        "id": "project-a-dispatcher",
        "workspace": "/workspace-a/",
        "subagents": { "allowAgents": ["project-a-generator"] }
      },
      {
        "id": "project-b-dispatcher",
        "workspace": "/workspace-b/",
        "subagents": { "allowAgents": ["project-b-generator"] }
      }
    ]
  }
}
```
