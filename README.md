# OpenClaw Harness Boilerplate

> 🤖 A fully autonomous AI-driven software development framework built on OpenClaw

Complete closed-loop from requirements to code to testing — an unattended Sprint iteration pipeline.

## ✨ Features

- 📋 **Requirement-Driven**: Trello board as the single source of truth for tasks
- 🔄 **Auto-Orchestration**: Heartbeat polling + state machine, auto-triggers development/testing
- 👁️ **Unattended**: Runs 24/7, no human intervention needed
- 🧩 **Fully Generic**: Adapts to any software project, migrate in 3 steps
- 🔒 **Safe & Controllable**: Granular command authorization, human override available

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────┐
│            OpenClaw Gateway                  │
│                                              │
│  ┌────────────────────────────────────────┐  │
│  │      Heartbeat Engine (every 10 min)    │  │
│  └────────────────┬───────────────────────┘  │
│                   │                          │
│          ┌────────▼────────┐                 │
│          │  Main Agent      │                 │
│          │  (Dispatcher)    │                 │
│          └────┬───────┬────┘                 │
│               │       │                      │
│      ┌────────▼┐    ┌▼────────┐              │
│      │Generator│    │Evaluator│              │
│      │(Code)   │    │(Test)   │              │
│      └────────┘    └─────────┘              │
└─────────────────────────────────────────────┘
                   │
         ┌─────────▼──────────┐
         │   Trello Board      │
         │   Backlog → Done    │
         └─────────────────────┘
```

## 🚀 Quick Start

### Prerequisites

- Node.js ≥ 24
- OpenClaw ≥ 2026.4.5
- Trello API Key + Token
- MCP Server (trello-mcp)

### 5-Minute Setup

```bash
# 1. Initialize Harness
./scripts/init-harness.sh

# 2. Create task cards in the Trello "Todos" list

# 3. Start OpenClaw Gateway
openclaw gateway start

# 4. Wait for heartbeat trigger (up to 10 min), or trigger manually
```

## 📁 Project Structure

```
├── config/
│   ├── openclaw.config.json      # OpenClaw Agent config
│   ├── exec-approvals.json       # Command authorization config
│   └── heartbeat-template.md     # Heartbeat task template
├── docs/
│   ├── ARCHITECTURE.md           # Architecture details
│   ├── SETUP.md                  # Setup guide
│   ├── CUSTOMIZATION.md          # Customization guide
│   └── MIGRATION.md              # Migration guide
├── scripts/
│   ├── init-harness.sh           # Initialization script
│   └── validate-config.sh        # Config validation
├── trello/
│   └── board-template.json       # Trello board template
├── examples/
│   └── cube-snake/               # Cube Snake project example
├── README.md
└── LICENSE
```

## 🔄 Auto-Flow State Machine

```
if (inProgress === 0 && todos > 0) → spawn Generator
if (toTest > 0)                   → spawn Evaluator
```

Card flow: `Backlog → Todos → In Progress → To Test → Done`
- ✅ Tests pass → Done
- ❌ Tests fail → In Progress (auto-fix)

## 📚 Documentation

- [Architecture Details](docs/ARCHITECTURE.md)
- [Setup Guide](docs/SETUP.md)
- [Customization Guide](docs/CUSTOMIZATION.md)
- [Migration Guide](docs/MIGRATION.md)

## 🌐 Languages

- 🇬🇧 English (default)
- 🇨🇳 [中文文档](README.zh.md)

## 📝 License

MIT
