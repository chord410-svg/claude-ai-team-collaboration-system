#!/bin/bash
# 跨團隊機械式審計工具 — Auditor 的輔助腳本
# 用法: ./audit-teams.sh [團隊名]（不指定則審計全部）

TEAM_BASE="/Users/chord410/Desktop/claude team"
TEAMS=("ltc-business" "discord-bot" "oc-design" "origin-coop")

# 如果指定了特定團隊
if [ -n "$1" ]; then
  TEAMS=("$1")
fi

echo "═══════════════════════════════"
echo "  跨團隊審計報告"
echo "  $(date '+%Y-%m-%d %H:%M')"
echo "═══════════════════════════════"
echo ""

for TEAM in "${TEAMS[@]}"; do
  TEAM_DIR="$TEAM_BASE/$TEAM"

  if [ ! -d "$TEAM_DIR" ]; then
    echo "⚠️ $TEAM: 目錄不存在"
    continue
  fi

  echo "── $TEAM ──"

  # CLAUDE.md 行數
  if [ -f "$TEAM_DIR/CLAUDE.md" ]; then
    LINES=$(wc -l < "$TEAM_DIR/CLAUDE.md" | tr -d ' ')
    STATUS="✅"
    [ "$LINES" -gt 100 ] && STATUS="⚠️ 超過 100 行"
    echo "  CLAUDE.md: $LINES 行 $STATUS"
  else
    echo "  CLAUDE.md: ❌ 不存在"
  fi

  # Role 定義行數
  if [ -d "$TEAM_DIR/roles" ]; then
    for ROLE_FILE in "$TEAM_DIR"/roles/*.md; do
      [ -f "$ROLE_FILE" ] || continue
      ROLE_NAME=$(basename "$ROLE_FILE" .md)
      LINES=$(wc -l < "$ROLE_FILE" | tr -d ' ')
      STATUS="✅"
      [ "$LINES" -gt 80 ] && STATUS="⚠️ 超過 80 行"
      echo "  roles/$ROLE_NAME.md: $LINES 行 $STATUS"
    done
  fi

  # .pending 檔案
  PENDING_COUNT=$(find "$TEAM_DIR/shared" -name ".pending_*" 2>/dev/null | wc -l | tr -d ' ')
  if [ "$PENDING_COUNT" -gt 0 ]; then
    echo "  .pending 未處理: ⚠️ $PENDING_COUNT 個"
    find "$TEAM_DIR/shared" -name ".pending_*" -exec basename {} \; 2>/dev/null | sed 's/^/    /'
  else
    echo "  .pending 未處理: ✅ 0 個"
  fi

  # watcher 狀態
  WATCHER_PID=$(pgrep -f "watcher.sh.*$TEAM" 2>/dev/null || true)
  if [ -n "$WATCHER_PID" ]; then
    echo "  watcher: ✅ 執行中 (PID: $WATCHER_PID)"
  else
    echo "  watcher: ⚠️ 未執行"
  fi

  # board.md 行數
  if [ -f "$TEAM_DIR/shared/board.md" ]; then
    BOARD_LINES=$(wc -l < "$TEAM_DIR/shared/board.md" | tr -d ' ')
    echo "  board.md: $BOARD_LINES 行訊息"
  fi

  # watcher 角色列表一致性
  if [ -f "$TEAM_DIR/shared/watcher.sh" ]; then
    WATCHER_ROLES=$(grep "for ROLE in" "$TEAM_DIR/shared/watcher.sh" | sed 's/.*for ROLE in //' | sed 's/;.*//')
    ROLE_FILES=$(ls "$TEAM_DIR/roles/"*.md 2>/dev/null | xargs -I{} basename {} .md | tr '\n' ' ')
    echo "  watcher 角色: $WATCHER_ROLES"
    echo "  roles/ 角色: $ROLE_FILES"
  fi

  echo ""
done
