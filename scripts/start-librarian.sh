#!/bin/bash
# 啟動 Librarian 處理指定團隊的 knowledge/inbox
# 用法: ./start-librarian.sh <team-tag>
# 範例: ./start-librarian.sh ltc-business

if [ -z "$1" ]; then
  echo "用法: $0 <team-tag>"
  echo "可用團隊:"
  ls -d $HOME/Desktop/claude team/*/roles 2>/dev/null | sed 's|.*/teams/||;s|/roles||' | grep -v template
  exit 1
fi

TEAM="$1"
TEAM_DIR="$HOME/Desktop/claude team/$TEAM"

if [ ! -d "$TEAM_DIR" ]; then
  echo "錯誤：找不到團隊 $TEAM"
  exit 1
fi

INBOX="$TEAM_DIR/knowledge/inbox"
FILE_COUNT=$(find "$INBOX" -type f 2>/dev/null | wc -l | tr -d ' ')
URL_COUNT=$(grep -c '^http' "$TEAM_DIR/knowledge/urls.md" 2>/dev/null || echo 0)

echo "=== Librarian 啟動 ==="
echo "團隊：$TEAM"
echo "待處理檔案：$FILE_COUNT 個"
echo "待處理網址：$URL_COUNT 個"
echo ""

/Users/chord410/.local/bin/claude -p "
你是 $TEAM 團隊的 Librarian（知識管理師）。
請先閱讀 $TEAM_DIR/roles/librarian.md 了解你的完整角色定義和工作流程。

然後開始處理：
1. 掃描 $INBOX/ 裡的所有檔案
2. 掃描 $TEAM_DIR/knowledge/urls.md 裡的未處理網址
3. 按照角色定義的流程，逐一深度精讀並產出摘要
4. PDF 請務必全本精讀，每次讀 15-20 頁分段處理
5. 摘要存到 $TEAM_DIR/knowledge/summaries/
6. 處理完的檔案移到 $TEAM_DIR/knowledge/processed/
7. 所有核心知識點存入 supermemory（containerTag: $TEAM）

開始工作。
" --allowedTools "Bash,Read,Write,Edit,Glob,Grep,WebFetch,WebSearch"
