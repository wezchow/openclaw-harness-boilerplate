# 自定义指南

## 适配新项目

Harness 框架的核心是通用的，适配新项目只需修改以下几项：

### 必改项

| 配置 | 说明 | 示例 |
|------|------|------|
| `{{PROJECT_NAME}}` | 项目名称 | `my-api` |
| `{{PROJECT_WORKSPACE}}` | 项目工作区路径 | `/path/to/project/` |
| `{{TRELLO_BOARD_URL}}` | Trello 看板 URL | `https://trello.com/b/xxx` |
| `{{TEST_COMMAND}}` | 测试执行命令 | `npm test` |

### 测试框架适配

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

### Agent 角色定制

#### 添加代码审查环节

```json
{
  "id": "{{REVIEWER_AGENT_ID}}",
  "name": "Harness 代码审查",
  "subagents": { "allowAgents": ["{{EVALUATOR_AGENT_ID}}"] }
}
```

流转变为：`In Progress → To Review → To Test → Done`

#### 添加部署环节

```json
{
  "id": "{{DEPLOYER_AGENT_ID}}",
  "name": "Harness 部署",
  "subagents": { "allowAgents": [] }
}
```

流转变为：`Done → Deployed`

### 心跳频率调整

```json
{
  "heartbeat": {
    "every": "5m",    // 更频繁：5 分钟
    "every": "15m",   // 更低频：15 分钟
    "every": "30m"    // 低频：30 分钟
  }
}
```

### 超时调整

```json
{
  "agents": {
    "defaults": {
      "timeoutSeconds": 3600,        // 主 Agent 超时：1 小时
      "subagents": {
        "runTimeoutSeconds": 14400   // 子 Agent 超时：4 小时
      }
    }
  }
}
```

## 高级配置

### 多模型策略

```json
{
  "models": {
    "primary": "bailian/qwen3.6-plus",    // 主 Agent 使用
    "fallback": "bailian/qwen3.5-plus"    // 子 Agent 使用
  }
}
```

### 多项目并行

为每个项目创建独立的 Agent：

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
