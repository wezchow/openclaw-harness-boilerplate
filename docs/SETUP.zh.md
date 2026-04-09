# 部署指南

## 前置要求

| 组件 | 版本要求 | 说明 |
|------|---------|------|
| Node.js | ≥ 24 | OpenClaw 运行环境 |
| OpenClaw | ≥ 2026.4.5 | 核心框架 |
| Trello | - | 需要 API Key + Token |
| MCP Server | trello-mcp@latest | Trello API 封装 |

## Step 1: 安装 OpenClaw

```bash
# 使用 npm 全局安装
npm install -g openclaw

# 或使用 Homebrew (macOS)
brew install openclaw
```

## Step 2: 创建 Trello API 凭证

1. 访问 [Trello API Key 页面](https://trello.com/power-ups/admin)
2. 获取 API Key
3. 使用 API Key 生成 Token（需要授权读写权限）

## Step 3: 运行初始化脚本

```bash
cd openclaw-harness-boilerplate
./scripts/init-harness.sh
```

脚本会引导你输入：
- 项目名称
- 工作区路径
- Trello 看板 URL 或 ID
- 测试命令

## Step 4: 配置 OpenClaw

初始化脚本会自动将配置合并到 `~/.openclaw-sandbox/openclaw.json`。

如需手动配置，参考 `config/openclaw.config.json` 模板。

## Step 5: 启动 Gateway

```bash
openclaw gateway start
```

确认心跳配置：

```bash
openclaw config get agents.defaults.heartbeat
```

## Step 6: 验证

1. 在 Trello 看板创建一个测试卡片到 `Todos` 列表
2. 等待心跳触发（最多 10 分钟）
3. 或手动触发：发送消息 "执行 Harness auto-flow"
4. 检查 Agent 是否自动 spawn Generator

## 常见问题

### Q: 心跳不触发？
检查 Gateway 是否运行：`openclaw gateway status`

### Q: Agent 无法执行命令？
检查 `exec-approvals.json` 中的白名单配置

### Q: Trello 连接失败？
确认 API Key 和 Token 已正确配置在 MCP Server 环境变量中

### Q: 子 Agent spawn 失败？
检查 `maxSpawnDepth` 和 `maxChildrenPerAgent` 配置
