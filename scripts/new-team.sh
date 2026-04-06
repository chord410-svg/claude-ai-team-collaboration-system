#!/bin/bash
# 一鍵建立新商業案 AI 團隊
# 用法: ./new-team.sh "專案名稱" "project-tag"
# 範例: ./new-team.sh "OpenClaw SaaS" "openclaw-saas"

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "用法: $0 \"專案名稱\" \"project-tag\""
  echo "範例: $0 \"OpenClaw SaaS\" \"openclaw-saas\""
  exit 1
fi

PROJECT_NAME="$1"
PROJECT_TAG="$2"
BASE_DIR="$HOME/Desktop/claude team"
TEAM_DIR="$BASE_DIR/$PROJECT_TAG"
TEMPLATE_DIR="$BASE_DIR/template-business"

if [ -d "$TEAM_DIR" ]; then
  echo "錯誤：$TEAM_DIR 已存在"
  exit 1
fi

# 複製模板
cp -r "$TEMPLATE_DIR" "$TEAM_DIR"

# 替換佔位符
find "$TEAM_DIR" -name "*.md" -exec sed -i '' \
  -e "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
  -e "s/{{PROJECT_TAG}}/$PROJECT_TAG/g" {} \;

# 建立初始計畫文件
cat > "$TEAM_DIR/plans/business-plan.md" << EOF
# $PROJECT_NAME — 商業計畫

> 建立日期：$(date +%Y-%m-%d)

## 願景


## 目標客群


## 價值主張


## 商業模式


## 里程碑
| 狀態 | 里程碑 | 目標日期 | 備註 |
|------|--------|---------|------|
| 🔴 | | | |
EOF

cat > "$TEAM_DIR/plans/roadmap.md" << EOF
# $PROJECT_NAME — Roadmap

> 最後更新：$(date +%Y-%m-%d)

## Q$(( ($(date +%-m) - 1) / 3 + 1 )) $(date +%Y)

### 本季目標
-

### 進行中
-

### 已完成
-
EOF

cat > "$TEAM_DIR/plans/decisions-log.md" << EOF
# $PROJECT_NAME — 決策日誌

| 日期 | 決策 | 原因 | 影響 | 狀態 |
|------|------|------|------|------|
EOF

echo ""
echo "✅ 團隊建立完成：$TEAM_DIR"
echo ""
echo "結構："
find "$TEAM_DIR" -type f | sed "s|$TEAM_DIR/||" | sort | sed 's/^/  /'
echo ""
echo "使用方式："
echo "  1. cd $TEAM_DIR"
echo "  2. 開 claude-squad: ~/bin/cs"
echo "  3. 新建 session 時用各角色的 prompt"
echo "  4. 或在 Claude Code 裡用 /swarm 啟動團隊協作"
echo ""
echo "各角色快速啟動："
echo "  Strategist: claude -p \"你的角色定義在 roles/strategist.md，請閱讀後開始工作\" --allowedTools Bash,Read,Write,Edit,Glob,Grep,WebSearch,WebFetch"
echo "  Librarian:  claude -p \"你的角色定義在 roles/librarian.md，請閱讀 knowledge/ 資料夾的素材並整理\" --allowedTools Bash,Read,Write,Glob,Grep"
