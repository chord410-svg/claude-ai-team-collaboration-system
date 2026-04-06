#!/bin/bash
# Claude Squad session 存活檢查
# 確保關鍵 session 持續運行（如果意外死掉就重啟）

CS="$HOME/bin/cs"
LOG="$HOME/tools/claude-cron/logs/session-keeper_$(date +%Y-%m-%d).log"

echo "=== Session Keeper Check @ $(date) ===" >> "$LOG"

# 檢查 tmux 是否有 claude-squad session 在跑
if tmux list-sessions 2>/dev/null | grep -q "claude-squad"; then
  echo "claude-squad sessions are running." >> "$LOG"
else
  echo "No claude-squad sessions detected." >> "$LOG"
  # 如果你想自動重啟，取消下面的註解：
  # $CS &
  # echo "Restarted claude-squad." >> "$LOG"
fi

# 檢查 claude-swarm MCP server 狀態
if pgrep -f "claude-swarm/dist/index.js" > /dev/null; then
  echo "claude-swarm MCP server is running." >> "$LOG"
else
  echo "claude-swarm MCP server is NOT running (will start when Claude Code opens)." >> "$LOG"
fi
