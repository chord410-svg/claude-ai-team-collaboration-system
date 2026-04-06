#!/bin/bash
# 團隊優化系統 — 優雅關閉
TEAM_DIR="/Users/chord410/Desktop/claude team/協作功能開發"
SHARED_DIR="$TEAM_DIR/shared"

echo "🛑 團隊優化系統關閉中..."

# 通知所有 agent 儲存狀態
for ROLE in TeamLead Auditor PromptEngineer InfraBuilder Evaluator Researcher; do
  echo "  📤 通知 $ROLE 儲存狀態..."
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
                write text "團隊即將關閉。請立即：1) 把目前進度寫入 shared/board.md 2) 然後輸入 /exit 結束 session"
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

echo "  ⏳ 等待 30 秒讓 agent 儲存狀態..."
sleep 30

# 關閉 watcher
echo "  🔄 關閉 watcher..."
pkill -f "watcher.sh.*協作功能開發" 2>/dev/null

# 清理 .pending 檔案
echo "  🧹 清理 .pending 檔案..."
rm -f "$SHARED_DIR"/.pending_*

echo "✅ 團隊優化系統已關閉"
echo "   下次啟動：雙擊 Launch_協作功能開發.command"
