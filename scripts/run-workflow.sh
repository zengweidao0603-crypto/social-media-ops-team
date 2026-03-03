#!/bin/bash
# 启动完整运营团队工作流
# 用法: ./run-workflow.sh <platform> [topic]
# 平台: wechat, xiaohongshu, shipinhao

PLATFORM=$1
TOPIC=$2

echo "🚀 启动 $PLATFORM 运营团队工作流"
echo "================================"
echo ""

# 检查参数
if [ -z "$PLATFORM" ]; then
    echo "❌ 请指定平台: wechat | xiaohongshu | shipinhao"
    exit 1
fi

echo "📋 执行计划:"
echo "  1. 🔍 情报部 - 收集今日热点情报"
echo "  2. 🗣️ 策略部 - 决策今日选题"
echo "  3. ✍️ 创作部 - 产出内容方案"
echo "  4. 📤 发布部 - 制定执行清单"
echo ""
echo "⏳ 请等待各部门依次输出..."
echo ""

# 实际执行由主 agent 调用各子 agent 完成
# 此脚本仅作为 workflow 触发器