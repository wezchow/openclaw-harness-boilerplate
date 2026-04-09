# Architecture

## Core Design

Harness is an automated software development framework built on OpenClaw's multi-Agent orchestration capabilities. Its core design principle is:

**Requirements as Code**: The Trello board is the single source of truth for requirements. Agents decide their behavior by reading the board state.

## Component Breakdown

### 1. Heartbeat Engine

OpenClaw's built-in periodic wake-up mechanism:

```json
{
  "heartbeat": {
    "every": "10m",      // Wake-up interval
    "target": "last",    // Wake the last active session
    "prompt": "Read HEARTBEAT.md and execute Harness auto-flow"
  }
}
```

**Workflow**:
1. Gateway sends a heartbeat message every 10 minutes
2. Agent reads `HEARTBEAT.md` for task instructions
3. Checks Trello list card counts
4. Decides whether to spawn a child Agent based on the state machine
5. No tasks → returns `HEARTBEAT_OK` and exits silently
6. Has tasks → spawns child Agent → waits for completion → updates card status

### 2. Auto-Flow State Machine

```
State Check:
├── Backlog     = N cards
├── Todos       = M cards
├── In Progress = P cards
├── To Test     = Q cards
└── Done        = K cards

Decision Tree:
if (P === 0 && M > 0) {
  → spawn Generator
  → Move card: Todos → In Progress
}

if (Q > 0) {
  → spawn Evaluator
  → Run tests
  → if (pass) Move: To Test → Done
  → if (fail) Move: To Test → In Progress (with test report)
}
```

### 3. Agent Roles

| Role | Responsibility | Can Spawn |
|------|---------------|-----------|
| **Main (Dispatcher)** | Reads Trello state, decides and assigns tasks | Generator, Evaluator |
| **Generator (Dev)** | Understands requirements, writes code, commits changes | Evaluator (optional) |
| **Evaluator (QA)** | Runs tests, generates reports, updates card status | None (leaf node) |

### 4. Security & Authorization

```json
{
  "agents": {
    "generator": {
      "security": "allowlist",    // Whitelist mode
      "ask": "off",               // No manual approval needed
      "askFallback": "allowlist"  // Falls back to whitelist if no match
    }
  }
}
```

**Common authorized commands**:
- `cd` - Change directory
- `git status/add/commit/push` - Git operations
- `npm/pip/go` - Package management
- `node/python` - Runtimes
- Test commands - `npm test`, `pytest`, `go test`, etc.

## Data Flow

```
Trello Card (Requirement)
    ↓
Heartbeat Detection
    ↓
Main Agent Decision
    ↓
spawn Generator
    ↓
Read Requirements → Write Code → git commit
    ↓
Card moved to To Test
    ↓
Heartbeat Detection
    ↓
spawn Evaluator
    ↓
Run Tests → Generate Report → Update Card
    ↓
    ├── Pass → Done ✅
    └── Fail → In Progress → Next Generator fixes
```

## Extension Points

1. **New Agent Roles**: Add `Reviewer`, `Deployer`, etc.
2. **Multi-Project Parallel**: Multiple boards + multiple workspaces
3. **Custom Tests**: Adapt to any test framework
4. **Notification Integration**: WeCom/Telegram/Discord status push
5. **CI/CD Integration**: Auto-deploy after tests pass
