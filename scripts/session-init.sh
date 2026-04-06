#!/bin/bash
# Agent 啟動初始化（具體化：0-token 省 agent 工作）
# 用法: ./session-init.sh <ROLE_NAME>
# 在 launch script 中，agent 啟動前呼叫

ROLE_NAME="$1"
TEAM_DIR="/Users/chord410/Desktop/claude team/協作功能開發"
SHARED_DIR="$TEAM_DIR/shared"

if [ -z "$ROLE_NAME" ]; then
  echo "用法: ./session-init.sh <RoleName>"
  exit 1
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  $ROLE_NAME 啟動初始化"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# 1. 檢查 .pending
PENDING_FILE="$SHARED_DIR/.pending_${ROLE_NAME}"
if [ -f "$PENDING_FILE" ]; then
  echo "📬 有待處理任務："
  cat "$PENDING_FILE"
  echo ""
  echo "（請讀取 shared/board.md 查看完整上下文）"
else
  echo "📭 沒有待處理任務"
fi
echo ""

# 2. Board.md 最新 5 行
echo "📋 Board.md 最新訊息："
tail -5 "$SHARED_DIR/board.md" 2>/dev/null || echo "  （空）"
echo ""

# 3. 與此角色相關的最新訊息
echo "🔍 與你相關的最新訊息："
grep -i "@${ROLE_NAME}" "$SHARED_DIR/board.md" 2>/dev/null | tail -3 || echo "  （無）"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  初始化完成，開始工作"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
