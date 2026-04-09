# HEARTBEAT.md

> Heartbeat task configuration — read and executed on every heartbeat wake-up

## Harness Auto-Flow Configuration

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

## Decision Logic

```
if (inProgress === 0 && todos > 0) → spawn Generator
  - Take the first card from Todos
  - Move to In Progress
  - Generate code implementation

if (toTest > 0) → spawn Evaluator
  - Run test command: {{TEST_COMMAND}}
  - Tests pass → To Test → Done
  - Tests fail → To Test → In Progress (with test report)
```

## Custom Tasks (Optional)

Add tasks below to execute on every heartbeat:

```markdown
### Custom Checks
- [ ] Check CI/CD status
- [ ] Check code review requests
- [ ] Check dependency updates
```

> Keep this file empty or with only comments to skip heartbeat API calls beyond Harness auto-flow.
