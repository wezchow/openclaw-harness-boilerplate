#!/usr/bin/env bash
set -e

# OpenClaw Harness 初始化脚本
# 交互式配置新项目

echo "=========================================="
echo "  🤖 OpenClaw Harness 初始化"
echo "=========================================="
echo ""

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 读取输入
read -p "$(echo -e ${YELLOW}项目名称: ${NC})" PROJECT_NAME
read -p "$(echo -e ${YELLOW}工作区路径 (绝对路径): ${NC})" WORKSPACE
read -p "$(echo -e ${YELLOW}Trello 看板 URL: ${NC})" TRELLO_URL
read -p "$(echo -e ${YELLOW}测试命令 (如 npm test): ${NC})" TEST_CMD

# 从 URL 提取 Board ID
BOARD_ID=$(echo "$TRELLO_URL" | grep -oP '(?<=b/)[a-zA-Z0-9]+')

# 生成 Agent IDs
MAIN_AGENT="${PROJECT_NAME// /-}-dispatcher"
GENERATOR_AGENT="${PROJECT_NAME// /-}-generator"
EVALUATOR_AGENT="${PROJECT_NAME// /-}-evaluator"

echo ""
echo "$(echo -e ${GREEN}✓ 配置生成完成${NC})"
echo ""
echo "=========================================="
echo "  配置摘要"
echo "=========================================="
echo "  项目:       $PROJECT_NAME"
echo "  工作区:     $WORKSPACE"
echo "  Trello:     $TRELLO_URL"
echo "  Board ID:   $BOARD_ID"
echo "  测试命令:   $TEST_CMD"
echo "  主 Agent:   $MAIN_AGENT"
echo "  开发 Agent: $GENERATOR_AGENT"
echo "  测试 Agent: $EVALUATOR_AGENT"
echo "=========================================="
echo ""

# 创建 HEARTBEAT.md
cat > "${WORKSPACE}HEARTBEAT.md" << EOF
# HEARTBEAT.md

## Harness Auto-Flow
- Project: $PROJECT_NAME
- Workspace: $WORKSPACE
- Trello Board: $TRELLO_URL
- Test Command: $TEST_CMD

## 决策逻辑
if (inProgress === 0 && todos > 0) → spawn Generator
if (toTest > 0) → spawn Evaluator
EOF

echo "✅ 已创建: ${WORKSPACE}HEARTBEAT.md"
echo ""

# 打印后续步骤
echo "=========================================="
echo "  后续步骤"
echo "=========================================="
echo ""
echo "1. 将以下配置添加到 openclaw.json 的 agents.list:"
echo ""
cat << 'AGENT_CONFIG'
{
  "id": "{{MAIN_AGENT}}",
  "workspace": "{{WORKSPACE}}",
  "subagents": { "allowAgents": ["{{GENERATOR}}", "{{EVALUATOR}}"] }
},
{
  "id": "{{GENERATOR}}",
  "workspace": "{{WORKSPACE}}",
  "subagents": { "allowAgents": ["{{EVALUATOR}}"] }
},
{
  "id": "{{EVALUATOR}}",
  "workspace": "{{WORKSPACE}}"
}
AGENT_CONFIG
echo ""
echo "   (替换 {{MAIN_AGENT}}, {{WORKSPACE}}, {{GENERATOR}}, {{EVALUATOR}})"
echo ""
echo "2. 配置 exec-approvals.json 授权命令"
echo "3. 启动 Gateway: openclaw gateway start"
echo "4. 在 Trello Todos 创建第一个任务卡片"
echo "5. 等待心跳触发（最多 10 分钟）"
echo ""
echo "=========================================="
echo "  🚀 开始自动化开发之旅！"
echo "=========================================="
