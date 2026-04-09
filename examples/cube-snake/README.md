# Cube Snake - Harness Config Example

> Configuration example extracted from a live-running Cube Snake project

## Project Info

- **Project**: Cube Snake (Web Snake Game)
- **Workspace**: `/Users/wesley/.openclaw-sandbox/workspace-cube-snake/`
- **Tech Stack**: Three.js + WebGL + Playwright
- **Test Framework**: Playwright (functional tests + visual regression)

## HEARTBEAT.md Configuration

```markdown
## Harness Auto-Flow
- Project: Cube Snake
- Workspace: /Users/wesley/.openclaw-sandbox/workspace-cube-snake/
- Trello Board: https://trello.com/b/0u4pmEtX
- List IDs:
  - Backlog: 69cc9d7d1ad4593668942e03
  - Todos: 69cc9d7e203278fc36697fd6
  - In Progress: 69cc9d81be9f9bd9b80905b9
  - To Test: 69cc9d82598cd83e947e93f4
  - Done: 69cc9d830127f9bf024bc4f6
- Test Command: npx playwright test
```

## Live Run Data

| Metric | Value |
|--------|-------|
| Runtime | 2026-04-08 08:36 ~ ongoing |
| Heartbeat checks | 120+ |
| Sprints completed | 5 |
| Best test pass rate | 100% (14/14) |

## Sample Evaluator Test Report

```
Playwright Test Results (14/14 passed):

basic.test.js:
  ✅ Page load test
  ✅ Game init test
  ✅ UI elements render test
  ✅ Three.js load test
  ✅ Game start test

game.spec.js:
  ✅ Snake movement test
  ✅ Eat food test
  ✅ Game Over test
  ✅ Portal teleport test
  ✅ Score increment test

camera-follow.spec.js:
  ✅ Camera position update
  ✅ gridToWorld conversion
  ✅ Follow mode test
  ✅ Distance calculation test
```
