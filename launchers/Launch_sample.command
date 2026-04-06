#!/bin/bash
# 長照業務經營計劃 — AI Team Launcher
TEAM_DIR="/Users/chord410/Desktop/claude team/ltc-business"

echo ""
echo "  ╔══════════════════════════════════════╗"
echo "  ║  長照業務經營計劃"
echo "  ║  AI 商業團隊啟動中...               ║"
echo "  ╚══════════════════════════════════════╝"
echo ""

pkill -f "watcher.sh.*ltc-business" 2>/dev/null
nohup "$TEAM_DIR/shared/watcher.sh" "$TEAM_DIR/shared/board.md" > /dev/null 2>&1 &
echo "  👁️ Board 監控已啟動"
echo "  🚀 開啟 6 個 Agent..."

osascript - \
  "cd '/Users/chord410/Desktop/claude team/ltc-business' && clear && echo '' && echo '  🎯 Strategist（策略師）' && echo '  模型：Opus ｜ 專案：長照業務經營計劃' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model opus --name 'ltc-strategist' '閱讀 CLAUDE.md 和 roles/strategist.md。你是長照業務經營計劃的策略師。先檢查 shared/.pending_Strategist，再讀 shared/board.md，然後告訴我你準備好了。當你做出決策或需要其他角色配合時，務必寫入 shared/board.md 通知他們。所有對話用繁體中文。'" \
  "cd '/Users/chord410/Desktop/claude team/ltc-business' && clear && echo '' && echo '  🗺️ Architect（架構師）' && echo '  模型：Sonnet ｜ 專案：長照業務經營計劃' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model sonnet --name 'ltc-architect' '閱讀 CLAUDE.md 和 roles/architect.md。你是長照業務經營計劃的架構師。先檢查 shared/.pending_Architect，再讀 shared/board.md 和 plans/，然後待命。用繁體中文。'" \
  "cd '/Users/chord410/Desktop/claude team/ltc-business' && clear && echo '' && echo '  📝 Scribe（記錄員）' && echo '  模型：Haiku ｜ 專案：長照業務經營計劃' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model haiku --name 'ltc-scribe' '閱讀 CLAUDE.md 和 roles/scribe.md。你是長照業務經營計劃的記錄員。先檢查 shared/.pending_Scribe，再讀 shared/board.md，然後待命。用繁體中文。'" \
  "cd '/Users/chord410/Desktop/claude team/ltc-business' && clear && echo '' && echo '  📚 Librarian（知識庫）' && echo '  模型：Sonnet ｜ 專案：長照業務經營計劃' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model sonnet --name 'ltc-librarian' '閱讀 CLAUDE.md 和 roles/librarian.md。你是長照業務經營計劃的知識管理師。先檢查 shared/.pending_Librarian，再讀 shared/board.md，檢查 knowledge/inbox/。用繁體中文。'" \
  "cd '/Users/chord410/Desktop/claude team/ltc-business' && clear && echo '' && echo '  🔍 Analyst（市場分析）' && echo '  模型：Sonnet ｜ 專案：長照業務經營計劃' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model sonnet --name 'ltc-analyst' '閱讀 CLAUDE.md 和 roles/analyst.md。你是長照業務經營計劃的市場分析師。先檢查 shared/.pending_Analyst，再讀 shared/board.md，然後待命。用繁體中文。'" \
  "cd '/Users/chord410/Desktop/claude team/ltc-business' && clear && echo '' && echo '  ⚡ Challenger（魔鬼代言人）' && echo '  模型：Opus ｜ 專案：長照業務經營計劃' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model opus --name 'ltc-challenger' '閱讀 CLAUDE.md 和 roles/challenger.md。你是長照業務經營計劃的魔鬼代言人。先檢查 shared/.pending_Challenger，再讀 shared/board.md，然後待命。用繁體中文。'" \
<<'APPLESCRIPT'
on run argv
  set cmd1 to item 1 of argv
  set cmd2 to item 2 of argv
  set cmd3 to item 3 of argv
  set cmd4 to item 4 of argv
  set cmd5 to item 5 of argv
  set cmd6 to item 6 of argv
  tell application "iTerm"
    activate
    set newWindow to (create window with default profile)
    tell current session of current tab of newWindow
      set name to "🎯 Strategist"
      write text cmd1
      set s2 to (split vertically with default profile)
      tell s2
        set name to "🗺️ Architect"
        write text cmd2
      end tell
      tell s2
        set s3 to (split vertically with default profile)
        tell s3
          set name to "📝 Scribe"
          write text cmd3
        end tell
        tell s3
          set s4 to (split vertically with default profile)
          tell s4
            set name to "📚 Librarian"
            write text cmd4
          end tell
          tell s4
            set s5 to (split vertically with default profile)
            tell s5
              set name to "🔍 Analyst"
              write text cmd5
            end tell
            tell s5
              set s6 to (split vertically with default profile)
              tell s6
                set name to "⚡ Challenger"
                write text cmd6
              end tell
            end tell
          end tell
        end tell
      end tell
    end tell
  end tell
end run
APPLESCRIPT
