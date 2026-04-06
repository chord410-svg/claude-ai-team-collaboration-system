#!/bin/bash
# 團隊一致性校驗工具 — QA/Evaluator 的輔助腳本
# 用法: ./validate-team.sh /path/to/team/

TEAM_DIR="$1"

if [ -z "$TEAM_DIR" ] || [ ! -d "$TEAM_DIR" ]; then
  echo "用法: ./validate-team.sh /path/to/team/"
  exit 1
fi

TEAM_NAME=$(basename "$TEAM_DIR")
ERRORS=0

echo "═══════════════════════════════"
echo "  一致性校驗: $TEAM_NAME"
echo "═══════════════════════════════"
echo ""

# 1. CLAUDE.md 存在
if [ ! -f "$TEAM_DIR/CLAUDE.md" ]; then
  echo "❌ CLAUDE.md 不存在"
  ERRORS=$((ERRORS + 1))
else
  echo "✅ CLAUDE.md 存在"
fi

# 2. roles/ 目錄
if [ ! -d "$TEAM_DIR/roles" ]; then
  echo "❌ roles/ 目錄不存在"
  ERRORS=$((ERRORS + 1))
else
  ROLE_COUNT=$(ls "$TEAM_DIR/roles/"*.md 2>/dev/null | wc -l | tr -d ' ')
  echo "✅ roles/ 有 $ROLE_COUNT 個角色定義"
fi

# 3. watcher.sh 角色列表 vs roles/ 一致性
if [ -f "$TEAM_DIR/shared/watcher.sh" ]; then
  WATCHER_ROLES=$(grep "for ROLE in" "$TEAM_DIR/shared/watcher.sh" | sed 's/.*for ROLE in //' | sed 's/;.*//' | tr ' ' '\n' | sort)

  for ROLE in $WATCHER_ROLES; do
    # 嘗試多種命名慣例
    ROLE_LOWER=$(echo "$ROLE" | tr '[:upper:]' '[:lower:]')
    ROLE_KEBAB=$(echo "$ROLE" | sed 's/\([A-Z]\)/-\1/g' | sed 's/^-//' | tr '[:upper:]' '[:lower:]')

    FOUND=false
    for PATTERN in "$ROLE" "$ROLE_LOWER" "$ROLE_KEBAB"; do
      if [ -f "$TEAM_DIR/roles/${PATTERN}.md" ]; then
        FOUND=true
        break
      fi
    done

    if $FOUND; then
      echo "✅ watcher 角色 $ROLE → 有對應 role 定義"
    else
      echo "❌ watcher 角色 $ROLE → 找不到對應 role 定義"
      ERRORS=$((ERRORS + 1))
    fi
  done
else
  echo "⚠️ shared/watcher.sh 不存在"
fi

# 4. 檢查 {{PLACEHOLDER}} 是否已替換
PLACEHOLDERS=$(grep -r '{{' "$TEAM_DIR"/*.md "$TEAM_DIR"/roles/*.md 2>/dev/null | grep -v '.bak' || true)
if [ -n "$PLACEHOLDERS" ]; then
  echo "❌ 發現未替換的 placeholder:"
  echo "$PLACEHOLDERS" | sed 's/^/   /'
  ERRORS=$((ERRORS + 1))
else
  echo "✅ 沒有未替換的 placeholder"
fi

# 5. shared/board.md 存在
if [ -f "$TEAM_DIR/shared/board.md" ]; then
  echo "✅ shared/board.md 存在"
else
  echo "❌ shared/board.md 不存在"
  ERRORS=$((ERRORS + 1))
fi

echo ""
if [ "$ERRORS" -eq 0 ]; then
  echo "🏁 校驗通過：0 個錯誤"
else
  echo "🏁 校驗完成：$ERRORS 個錯誤"
fi
exit $ERRORS
