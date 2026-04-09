# OpenClaw Harness 样板

> 🤖 基于 OpenClaw 的全自动 AI 软件开发框架

从需求到代码到测试的完整闭环 —— 无人值守的 Sprint 迭代流水线。

## ✨ 特性

- 📋 **需求驱动**：Trello 看板作为唯一任务源
- 🔄 **自动编排**：心跳轮询 + 状态机，自动触发开发/测试
- 👁️ **无人值守**：7×24 小时运行，无需人工介入
- 🧩 **完全泛化**：适配任意软件项目，3 步迁移
- 🔒 **安全可控**：细粒度命令授权，人工可干预

## 🏗️ 架构概览

```
┌─────────────────────────────────────────────┐
│            OpenClaw Gateway                  │
│                                              │
│  ┌────────────────────────────────────────┐  │
│  │      Heartbeat Engine (每 10 分钟)      │  │
│  └────────────────┬───────────────────────┘  │
│                   │                          │
│          ┌────────▼────────┐                 │
│          │  Main Agent      │                 │
│          │  (调度器)        │                 │
│          └────┬───────┬────┘                 │
│               │       │                      │
│      ┌────────▼┐    ┌▼────────┐              │
│      │Generator│    │Evaluator│              │
│      │(开发)   │    │(测试)   │              │
│      └────────┘    └─────────┘              │
└─────────────────────────────────────────────┘
                   │
         ┌─────────▼──────────┐
         │   Trello Board      │
         │   Backlog → Done    │
         └─────────────────────┘
```

## 🚀 快速开始

### 前置要求

- Node.js ≥ 24
- OpenClaw ≥ 2026.4.5
- Trello API Key + Token
- MCP Server (trello-mcp)

### 5 分钟启动

```bash
# 1. 初始化 Harness
./scripts/init-harness.sh

# 2. 在 Trello 创建任务卡片到 Todos 列表

# 3. 启动 OpenClaw Gateway
openclaw gateway start

# 4. 等待心跳触发（最多 10 分钟），或手动触发
```

## 📁 项目结构

```
├── config/
│   ├── openclaw.config.json      # OpenClaw Agent 配置
│   ├── exec-approvals.json       # 命令授权配置
│   └── heartbeat-template.md     # 心跳任务模板
├── docs/
│   ├── ARCHITECTURE.md           # 架构详解
│   ├── SETUP.md                  # 部署指南
│   ├── CUSTOMIZATION.md          # 自定义指南
│   └── MIGRATION.md              # 迁移指南
├── scripts/
│   ├── init-harness.sh           # 初始化脚本
│   └── validate-config.sh        # 配置验证
├── trello/
│   └── board-template.json       # Trello 看板模板
├── examples/
│   └── cube-snake/               # 贪吃蛇项目示例
├── README.md
└── LICENSE
```

## 🔄 Auto-Flow 状态机

```
if (inProgress === 0 && todos > 0) → spawn Generator
if (toTest > 0)                   → spawn Evaluator
```

卡片流转：`Backlog → Todos → In Progress → To Test → Done`
- ✅ 测试通过 → Done
- ❌ 测试失败 → In Progress（自动修复）

## 📚 文档

- [架构详解](docs/ARCHITECTURE.zh.md)
- [部署指南](docs/SETUP.zh.md)
- [自定义指南](docs/CUSTOMIZATION.zh.md)
- [迁移指南](docs/MIGRATION.zh.md)

## 🌐 语言

- 🇬🇧 [English](README.md) (default)
- 🇨🇳 中文

## 📝 许可证

MIT
