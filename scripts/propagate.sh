#!/bin/bash
# 模板 → 活躍團隊部署工具
# 用法: ./propagate.sh --template templates/strategist.md --type business [--dry-run]

set -e

TEAM_BASE="/Users/chord410/Desktop/claude team"
DEV_DIR="$TEAM_BASE/協作功能開發"
LOG_FILE="$DEV_DIR/plans/deployment-log.md"

# 團隊 registry
declare -A TEAMS_BUSINESS=(
  ["ltc-business"]="$TEAM_BASE/ltc-business"
  ["origin-coop"]="$TEAM_BASE/origin-coop"
)
declare -A TEAMS_HYBRID=(
  ["discord-bot"]="$TEAM_BASE/discord-bot"
)
declare -A TEAMS_ENGINEERING=(
  ["oc-design"]="$TEAM_BASE/oc-design"
)

# 解析參數
TEMPLATE=""
TYPE=""
DRY_RUN=false

while [[ $# -gt 0 ]]; do
  case $1 in
    --template) TEMPLATE="$2"; shift 2;;
    --type) TYPE="$2"; shift 2;;
    --dry-run) DRY_RUN=true; shift;;
    *) echo "未知參數: $1"; exit 1;;
  esac
done

if [ -z "$TEMPLATE" ] || [ -z "$TYPE" ]; then
  echo "用法: ./propagate.sh --template <file> --type <business|hybrid|engineering|all> [--dry-run]"
  exit 1
fi

if [ ! -f "$DEV_DIR/$TEMPLATE" ]; then
  echo "❌ 模板不存在: $DEV_DIR/$TEMPLATE"
  exit 1
fi

# 取得檔名（不含路徑前綴）
FILENAME=$(basename "$TEMPLATE")
# 判斷目標子目錄
if [[ "$TEMPLATE" == templates/skills/* ]]; then
  TARGET_SUBDIR="skills"
elif [[ "$TEMPLATE" == templates/* ]]; then
  # roles 檔案放 roles/，CLAUDE.md 放根目錄
  if [ "$FILENAME" = "CLAUDE.md" ]; then
    TARGET_SUBDIR=""
  else
    TARGET_SUBDIR="roles"
  fi
else
  TARGET_SUBDIR=""
fi

# 選擇目標團隊
declare -A TARGET_TEAMS
case $TYPE in
  business)
    for k in "${!TEAMS_BUSINESS[@]}"; do TARGET_TEAMS[$k]="${TEAMS_BUSINESS[$k]}"; done
    ;;
  hybrid)
    for k in "${!TEAMS_HYBRID[@]}"; do TARGET_TEAMS[$k]="${TEAMS_HYBRID[$k]}"; done
    ;;
  engineering)
    for k in "${!TEAMS_ENGINEERING[@]}"; do TARGET_TEAMS[$k]="${TEAMS_ENGINEERING[$k]}"; done
    ;;
  all)
    for k in "${!TEAMS_BUSINESS[@]}"; do TARGET_TEAMS[$k]="${TEAMS_BUSINESS[$k]}"; done
    for k in "${!TEAMS_HYBRID[@]}"; do TARGET_TEAMS[$k]="${TEAMS_HYBRID[$k]}"; done
    for k in "${!TEAMS_ENGINEERING[@]}"; do TARGET_TEAMS[$k]="${TEAMS_ENGINEERING[$k]}"; done
    ;;
  *)
    echo "❌ 未知類型: $TYPE（可用: business, hybrid, engineering, all）"
    exit 1
    ;;
esac

echo "📦 Propagate: $TEMPLATE → $TYPE 團隊"
echo "   來源: $DEV_DIR/$TEMPLATE"
echo ""

DEPLOY_COUNT=0
for TEAM_NAME in "${!TARGET_TEAMS[@]}"; do
  TEAM_DIR="${TARGET_TEAMS[$TEAM_NAME]}"
  if [ -n "$TARGET_SUBDIR" ]; then
    TARGET_FILE="$TEAM_DIR/$TARGET_SUBDIR/$FILENAME"
  else
    TARGET_FILE="$TEAM_DIR/$FILENAME"
  fi

  echo "── $TEAM_NAME ──"

  if [ -f "$TARGET_FILE" ]; then
    echo "   📄 現有檔案: $TARGET_FILE"
    if $DRY_RUN; then
      echo "   🔍 差異預覽:"
      diff "$TARGET_FILE" "$DEV_DIR/$TEMPLATE" || true
    else
      cp "$TARGET_FILE" "${TARGET_FILE}.bak"
      echo "   💾 備份: ${TARGET_FILE}.bak"
      cp "$DEV_DIR/$TEMPLATE" "$TARGET_FILE"
      echo "   ✅ 已更新"
      DEPLOY_COUNT=$((DEPLOY_COUNT + 1))
    fi
  else
    echo "   📄 新檔案: $TARGET_FILE"
    if $DRY_RUN; then
      echo "   🔍 將建立新檔案"
    else
      mkdir -p "$(dirname "$TARGET_FILE")"
      cp "$DEV_DIR/$TEMPLATE" "$TARGET_FILE"
      echo "   ✅ 已建立"
      DEPLOY_COUNT=$((DEPLOY_COUNT + 1))
    fi
  fi
  echo ""
done

if $DRY_RUN; then
  echo "🏁 乾跑完成（未實際修改任何檔案）"
else
  # 記錄部署
  DATE=$(date '+%Y-%m-%d %H:%M')
  echo "| $DATE | $TEMPLATE | $TYPE | $DEPLOY_COUNT 個團隊 |" >> "$LOG_FILE"
  echo "🏁 部署完成：$DEPLOY_COUNT 個團隊已更新"
fi
