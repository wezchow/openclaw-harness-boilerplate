# 迁移指南

> 从现有项目迁移到 Harness 框架，3 步完成

## 快速迁移（推荐）

### Step 1: 准备 Trello 看板

创建 5 个列表（顺序不可变）：

```
Backlog → Todos → In Progress → To Test → Done
```

记录每个列表的 ID（从 URL 或 API 获取）。

### Step 2: 运行初始化脚本

```bash
./scripts/init-harness.sh
```

脚本会引导输入：

```
项目名称: my-api
工作区路径: /Users/name/projects/my-api/
Trello 看板 URL: https://trello.com/b/xxxxx
测试命令: npm test
```

### Step 3: 创建第一个任务

在 Trello `Todos` 列表创建一个测试卡片，等待心跳自动触发。

## 手动迁移

### 1. 修改 HEARTBEAT.md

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

### 2. 更新 openclaw.json

在 `agents.list` 中添加：

```json
{
  "id": "my-api-dispatcher",
  "workspace": "/Users/name/projects/my-api/",
  "subagents": {
    "allowAgents": ["my-api-generator", "my-api-evaluator"]
  }
}
```

### 3. 配置 exec-approvals.json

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

## 从贪吃蛇项目迁移示例

```diff
- PROJECT: Cube Snake (Web 贪吃蛇)
- WORKSPACE: /Users/wesley/.openclaw-sandbox/workspace-cube-snake/
- TRELLO: https://trello.com/b/0u4pmEtX
- TEST: npx playwright test

+ PROJECT: My API
+ WORKSPACE: /Users/wesley/projects/my-api/
+ TRELLO: https://trello.com/b/NEW_BOARD_ID
+ TEST: npm test
```

就这样，改 4 个值就完成了。

## 验证迁移

```bash
# 1. 检查 Gateway 状态
openclaw gateway status

# 2. 检查心跳配置
openclaw config get agents.defaults.heartbeat

# 3. 创建测试任务
# 在 Trello Todos 创建卡片 "Hello World"

# 4. 等待心跳或手动触发
# 发送: "执行 Harness auto-flow"

# 5. 检查 Agent 是否启动
openclaw sessions list
```

## 回滚

如果迁移后有问题，恢复配置：

```bash
# 从备份恢复
cp ~/.openclaw-sandbox/openclaw.json.bak ~/.openclaw-sandbox/openclaw.json
openclaw gateway restart
```
