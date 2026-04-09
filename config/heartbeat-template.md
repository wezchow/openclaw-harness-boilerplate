# HEARTBEAT.md

> 心跳任务配置 - 每次 Heartbeat 唤醒时读取并执行

## Harness Auto-Flow 配置

```
PROJECT: {{PROJECT_NAME}}
WORKSPACE: {{PROJECT_WORKSPACE}}
TRELLO_BOARD: {{TRELLO_BOARD_URL}}
TRELLO_LIST_IDS:
  - Backlog: {{BACKLOG_LIST_ID}}
  - Todos: {{TODOS_LIST_ID}}
  - In Progress: {{IN_PROGRESS_LIST_ID}}
  - To Test: {{TO_TEST_LIST_ID}}
  - Done: {{DONE_LIST_ID}}
TEST_COMMAND: {{TEST_COMMAND}}
```

## 决策逻辑

```
if (inProgress === 0 && todos > 0) → spawn Generator
  - 从 Todos 取第一个卡片
  - 移动到 In Progress
  - 生成代码实现

if (toTest > 0) → spawn Evaluator
  - 执行测试命令: {{TEST_COMMAND}}
  - 测试通过 → To Test → Done
  - 测试失败 → To Test → In Progress（附测试报告）
```

## 自定义任务（可选）

在下方添加需要在每次心跳时执行的任务：

```markdown
### 自定义检查
- [ ] 检查 CI/CD 状态
- [ ] 检查代码审查请求
- [ ] 检查依赖更新
```

> 保持文件为空或只有注释时，心跳仅执行 Harness auto-flow。
