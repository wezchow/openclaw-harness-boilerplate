#!/usr/bin/env bash
set -e

# OpenClaw Harness 配置验证脚本

echo "🔍 验证 OpenClaw Harness 配置..."
echo ""

ERRORS=0

# 检查 OpenClaw 是否安装
if command -v openclaw &> /dev/null; then
    echo "✅ OpenClaw 已安装: $(openclaw --version 2>/dev/null || 'unknown')"
else
    echo "❌ OpenClaw 未安装"
    ERRORS=$((ERRORS + 1))
fi

# 检查 Node.js 版本
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v | tr -d 'v')
    NODE_MAJOR=$(echo "$NODE_VERSION" | cut -d. -f1)
    if [ "$NODE_MAJOR" -ge 24 ]; then
        echo "✅ Node.js: $NODE_VERSION (≥ 24)"
    else
        echo "❌ Node.js 版本过低: $NODE_VERSION (需要 ≥ 24)"
        ERRORS=$((ERRORS + 1))
    fi
else
    echo "❌ Node.js 未安装"
    ERRORS=$((ERRORS + 1))
fi

# 检查 Gateway 状态
if openclaw gateway status 2>/dev/null | grep -q "running"; then
    echo "✅ Gateway 运行中"
else
    echo "⚠️  Gateway 未运行 (执行: openclaw gateway start)"
fi

# 检查 Trello MCP
if command -v npx &> /dev/null; then
    echo "✅ npx 可用 (MCP Server 依赖)"
else
    echo "❌ npx 未安装"
    ERRORS=$((ERRORS + 1))
fi

# 检查环境变量
if [ -n "$TRELLO_API_KEY" ]; then
    echo "✅ TRELLO_API_KEY 已设置"
else
    echo "⚠️  TRELLO_API_KEY 未设置 (检查 openclaw.json)"
fi

if [ -n "$TRELLO_TOKEN" ]; then
    echo "✅ TRELLO_TOKEN 已设置"
else
    echo "⚠️  TRELLO_TOKEN 未设置 (检查 openclaw.json)"
fi

# 检查配置文件
OPENCLAW_CONFIG="$HOME/.openclaw-sandbox/openclaw.json"
if [ -f "$OPENCLAW_CONFIG" ]; then
    echo "✅ openclaw.json 存在"
    if command -v python3 &> /dev/null; then
        if python3 -c "import json; json.load(open('$OPENCLAW_CONFIG'))" 2>/dev/null; then
            echo "✅ openclaw.json JSON 格式正确"
        else
            echo "❌ openclaw.json JSON 格式错误"
            ERRORS=$((ERRORS + 1))
        fi
    fi
else
    echo "❌ openclaw.json 不存在: $OPENCLAW_CONFIG"
    ERRORS=$((ERRORS + 1))
fi

# 检查 exec-approvals
APPROVALS_CONFIG="$HOME/.openclaw/exec-approvals.json"
if [ -f "$APPROVALS_CONFIG" ]; then
    echo "✅ exec-approvals.json 存在"
else
    echo "⚠️  exec-approvals.json 不存在 (首次 exec 时会自动创建)"
fi

echo ""
if [ $ERRORS -eq 0 ]; then
    echo "🎉 所有检查通过！可以开始使用 Harness。"
else
    echo "❌ 发现 $ERRORS 个问题，请修复后重试。"
fi

exit $ERRORS
