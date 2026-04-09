# 架构详解

## 核心设计

Harness 是一个基于 OpenClaw 多 Agent 协作能力构建的自动化软件开发框架。它的核心设计原则是：

**需求即代码**：Trello 看板是唯一的需求源，Agent 通过读取看板状态来决定行为。

## 组件拆解

### 1. Heartbeat Engine（心跳引擎）

OpenClaw 内置的定时唤醒机制：

```json
{
  "heartbeat": {
    "every": "10m",      // 唤醒间隔
    "target": "last",     // 唤醒最后一个活跃会话
    "prompt": "Read HEARTBEAT.md and execute Harness auto-flow"
  }
}
```

**工作流**：
1. Gateway 每 10 分钟发送 heartbeat 消息
2. Agent 读取 `HEARTBEAT.md` 获取任务指令
3. 检查 Trello 各列表卡片数
4. 根据状态机决策是否 spawn 子 Agent
5. 无任务 → 返回 `HEARTBEAT_OK` 静默退出
6. 有任务 → spawn 子 Agent → 等待完成 → 更新卡片状态

### 2. Auto-Flow 状态机

```
状态检查：
├── Backlog     = N 张卡片
├── Todos       = M 张卡片
├── In Progress = P 张卡片
├── To Test     = Q 张卡片
└── Done        = K 张卡片

决策树：
if (P === 0 && M > 0) {
  → spawn Generator
  → 移动卡片: Todos → In Progress
}

if (Q > 0) {
  → spawn Evaluator
  → 执行测试
  → if (通过) 移动: To Test → Done
  → if (失败) 移动: To Test → In Progress
}
```

### 3. Agent 角色

| 角色 | 职责 | 可 Spawn 子 Agent |
|------|------|-------------------|
| **Main (调度器)** | 读取 Trello 状态，决策并分配任务 | Generator, Evaluator |
| **Generator (开发)** | 理解需求，编写代码，提交变更 | Evaluator (可选) |
| **Evaluator (QA)** | 运行测试，生成报告，更新卡片状态 | 无（叶子节点） |

### 4. 安全授权

```json
{
  "agents": {
    "generator": {
      "security": "allowlist",    // 白名单模式
      "ask": "off",               // 不需要人工审批
      "askFallback": "allowlist"  // 未匹配时回退到白名单
    }
  }
}
```

**常见授权命令**：
- `cd` - 切换目录
- `git status/add/commit/push` - Git 操作
- `npm/pip/go` - 包管理
- `node/python` - 运行时
- 测试命令 - `npm test`, `pytest`, `go test` 等

## 数据流

```
Trello Card (需求)
    ↓
Heartbeat 检测
    ↓
Main Agent 决策
    ↓
spawn Generator
    ↓
读取需求 → 编写代码 → git commit
    ↓
卡片移动到 To Test
    ↓
Heartbeat 检测
    ↓
spawn Evaluator
    ↓
运行测试 → 生成报告 → 更新卡片
    ↓
    ├── 通过 → Done ✅
    └── 失败 → In Progress → 下一轮 Generator 修复
```

## 扩展点

1. **新增 Agent 角色**：添加 `Reviewer`、`Deployer` 等
2. **多项目并行**：多个看板 + 多个工作区
3. **自定义测试**：适配任意测试框架
4. **通知集成**：WeCom/Telegram/Discord 推送状态
5. **CI/CD 集成**：测试通过后自动部署
