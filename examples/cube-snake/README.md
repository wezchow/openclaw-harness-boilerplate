# Cube Snake (贪吃蛇) - Harness 配置示例

> 这是从实际运行的贪吃蛇项目提取的配置示例

## 项目信息

- **项目名称**: Cube Snake (Web 贪吃蛇)
- **工作区**: `/Users/wesley/.openclaw-sandbox/workspace-cube-snake/`
- **技术栈**: Three.js + WebGL + Playwright
- **测试框架**: Playwright (功能测试 + 视觉回归)

## HEARTBEAT.md 配置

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

## 实际运行数据

| 指标 | 数值 |
|------|------|
| 运行时长 | 2026-04-08 08:36 ~ 持续 |
| Heartbeat 检查 | 120+ 次 |
| 完成 Sprint | 5 个 |
| 最佳测试通过率 | 100% (14/14) |

## Evaluator 测试报告示例

```
Playwright 测试结果 (14/14 通过):

basic.test.js:
  ✅ 页面加载测试
  ✅ 游戏初始化测试
  ✅ UI 元素渲染测试
  ✅ Three.js 加载测试
  ✅ 游戏启动测试

game.spec.js:
  ✅ 蛇移动测试
  ✅ 吃食物测试
  ✅ Game Over 测试
  ✅ 传送门传送测试
  ✅ 分数增长测试

camera-follow.spec.js:
  ✅ 相机位置更新
  ✅ gridToWorld 转换
  ✅ 跟随模式测试
  ✅ 距离计算测试
```
