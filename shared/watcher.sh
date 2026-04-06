#!/bin/bash
# board.md 即時監控 — 自動通知被點名的 agent
# 用 fswatch 即時偵測 board.md 變更
# 雙重通知：1) 寫 .pending 檔（可靠） 2) iTerm write text（即時）

BOARD="$1"
SHARED_DIR=$(dirname "$BOARD")

if [ -z "$BOARD" ]; then
  echo "用法: ./watcher.sh /path/to/shared/board.md"
  exit 1
fi

echo "👁️ Board 監控啟動 — 監控 $BOARD"

LAST_LINE_COUNT=$(wc -l < "$BOARD" 2>/dev/null | tr -d ' ')
[ -z "$LAST_LINE_COUNT" ] && LAST_LINE_COUNT=0

send_to_agent() {
  local ROLE="$1"
  local MSG="$2"

  osascript - "$ROLE" "$MSG" <<'EOF' 2>/dev/null
on run argv
  set targetRole to item 1 of argv
  set taskMsg to item 2 of argv

  tell application "iTerm"
    repeat with aWindow in windows
      repeat with aTab in tabs of aWindow
        repeat with aSession in sessions of aTab
          try
            if name of aSession contains targetRole then
              tell aSession
                write text taskMsg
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
}

process_new_lines() {
  local CURRENT_COUNT
  CURRENT_COUNT=$(wc -l < "$BOARD" | tr -d ' ')

  if [ "$CURRENT_COUNT" -gt "$LAST_LINE_COUNT" ]; then
    local NEW_LINES
    NEW_LINES=$(tail -n $((CURRENT_COUNT - LAST_LINE_COUNT)) "$BOARD")
    LAST_LINE_COUNT=$CURRENT_COUNT

    for ROLE in TeamLead Auditor PromptEngineer InfraBuilder Evaluator Researcher; do
      local MATCHED
      MATCHED=$(echo "$NEW_LINES" | grep -i "@${ROLE}" || true)

      if [ -n "$MATCHED" ]; then
        local TASK_CONTENT
        TASK_CONTENT=$(echo "$MATCHED" | sed 's/^\[.*\] @[A-Za-z]* → @[A-Za-z]*: //' | sed 's/^\[.*\] @[A-Za-z]*: //')

        echo "📨 → $ROLE: $TASK_CONTENT"

        # 1) 寫 .pending 檔（可靠，不怕 agent 在忙）
        echo "$TASK_CONTENT" >> "$SHARED_DIR/.pending_${ROLE}"

        # 2) 直接送到 iTerm pane（即時，但 agent 忙時可能被吞）
        send_to_agent "$ROLE" "shared/board.md 有新任務給你：「${TASK_CONTENT}」。請讀取 shared/board.md 查看完整內容並執行。"

        sleep 1
      fi
    done
  fi
}

fswatch -0 "$BOARD" | while read -d "" event; do
  process_new_lines
done
