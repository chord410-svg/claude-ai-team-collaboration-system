#!/bin/bash
# Claude Code 本機健康檢查 — 每天早上 9 點跑
# 檢查所有商業案專案的 lint/build 狀態

CLAUDE="/Users/chord410/.local/bin/claude"
LOG_DIR="$HOME/tools/claude-cron/logs"
DATE=$(date +%Y-%m-%d_%H%M)

# 要檢查的專案目錄（之後新增案子時加在這裡）
PROJECTS=(
  "$HOME/Desktop/oc design-claude"
)

for PROJECT in "${PROJECTS[@]}"; do
  NAME=$(basename "$PROJECT")
  LOG="$LOG_DIR/${NAME}_${DATE}.log"

  echo "=== Health Check: $NAME @ $(date) ===" > "$LOG"

  if [ -d "$PROJECT" ]; then
    cd "$PROJECT"
    $CLAUDE -p "Run a health check on this project:
1. Run 'pnpm lint' and report any errors
2. Run 'pnpm build' and report any errors
3. Check git status for uncommitted changes
4. Summarize: what's healthy, what needs attention

Be concise. Output a structured report." \
      --allowedTools "Bash,Read,Glob,Grep" \
      >> "$LOG" 2>&1
  else
    echo "ERROR: Project directory not found: $PROJECT" >> "$LOG"
  fi
done

# 清理 30 天以上的 log
find "$LOG_DIR" -name "*.log" -mtime +30 -delete 2>/dev/null
