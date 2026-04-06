#!/bin/bash
# Graceful Shutdown — 通知所有 agent 保存狀態後關閉
# 用法: ./shutdown.sh

SHARED_DIR=$(dirname "$0")
TEAM_DIR=$(dirname "$SHARED_DIR")
TEAM_NAME=$(basename "$TEAM_DIR")

echo "🛑 正在關閉 $TEAM_NAME 團隊..."

# 通知每個 agent 保存狀態
for ROLE in Strategist Architect Scribe Librarian Analyst Challenger; do
  echo "  📤 通知 $ROLE 保存狀態..."

  osascript - "$ROLE" <<'EOF' 2>/dev/null
on run argv
  set targetRole to item 1 of argv
  tell application "iTerm"
    repeat with aWindow in windows
      repeat with aTab in tabs of aWindow
        repeat with aSession in sessions of aTab
          try
            if name of aSession contains targetRole then
              tell aSession
                write text "團隊即將關閉。請立即：1) 把目前進度和重要資訊寫入 shared/board.md 2) 然後輸入 /exit 結束 session"
              end tell
              return
            end if
          end try
        end repeat
      end repeat
    end repeat
  end tell
end run
EOF
done

echo ""
echo "⏳ 等待 30 秒讓 agent 保存狀態..."
sleep 30

# 殺掉 watcher
pkill -f "watcher.sh.*$TEAM_NAME" 2>/dev/null
echo "  ✅ Watcher 已關閉"

# 清理 .pending 檔
rm -f "$SHARED_DIR"/.pending_* 2>/dev/null
echo "  ✅ .pending 檔已清理"

echo ""
echo "✅ $TEAM_NAME 團隊已安全關閉"
echo "   下次雙擊 .command 可繼續工作"
