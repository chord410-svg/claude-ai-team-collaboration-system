#!/bin/bash
# 自動偏移偵測 + 清理報告（垃圾回收 agent）
# 用法: ./garbage-collect.sh
# 建議排程：每天 09:00 cron 執行

TEAM_BASE="/Users/chord410/Desktop/claude team"
DEV_DIR="$TEAM_BASE/協作功能開發"
TEAMS=("ltc-business" "discord-bot" "oc-design" "origin-coop")
DATE=$(date '+%Y-%m-%d')
REPORT="$DEV_DIR/plans/audits/auto-gc-$DATE.md"

echo "# 自動垃圾回收報告 — $DATE" > "$REPORT"
echo "" >> "$REPORT"
WARNINGS=0

for TEAM in "${TEAMS[@]}"; do
  TEAM_DIR="$TEAM_BASE/$TEAM"
  [ -d "$TEAM_DIR" ] || continue

  echo "## $TEAM" >> "$REPORT"
  echo "" >> "$REPORT"

  # CLAUDE.md 行數
  if [ -f "$TEAM_DIR/CLAUDE.md" ]; then
    LINES=$(wc -l < "$TEAM_DIR/CLAUDE.md" | tr -d ' ')
    if [ "$LINES" -gt 100 ]; then
      echo "- ⚠️ CLAUDE.md: $LINES 行（超過 100 行閾值）" >> "$REPORT"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi

  # Role 定義行數
  for ROLE_FILE in "$TEAM_DIR"/roles/*.md; do
    [ -f "$ROLE_FILE" ] || continue
    LINES=$(wc -l < "$ROLE_FILE" | tr -d ' ')
    if [ "$LINES" -gt 80 ]; then
      FNAME=$(basename "$ROLE_FILE")
      echo "- ⚠️ roles/$FNAME: $LINES 行（超過 80 行閾值）" >> "$REPORT"
      WARNINGS=$((WARNINGS + 1))
    fi
  done

  # 未處理 .pending
  PENDING=$(find "$TEAM_DIR/shared" -name ".pending_*" -mmin +1440 2>/dev/null)
  if [ -n "$PENDING" ]; then
    echo "- ⚠️ 超過 24 小時未處理的 .pending 檔:" >> "$REPORT"
    echo "$PENDING" | while read f; do echo "  - $(basename "$f")" >> "$REPORT"; done
    WARNINGS=$((WARNINGS + 1))
  fi

  echo "" >> "$REPORT"
done

echo "---" >> "$REPORT"
echo "**總警告數: $WARNINGS**" >> "$REPORT"

echo "🗑️ 垃圾回收完成：$WARNINGS 個警告"
echo "   報告：$REPORT"
