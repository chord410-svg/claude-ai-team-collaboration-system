#!/bin/bash
# 團隊優化系統 — AI MetaTeam Launcher
TEAM_DIR="/Users/chord410/Desktop/claude team/協作功能開發"

echo ""
echo "  ╔══════════════════════════════════════╗"
echo "  ║  團隊優化系統 (Metaharness)          ║"
echo "  ║  AI Meta Team 啟動中...              ║"
echo "  ╚══════════════════════════════════════╝"
echo ""

pkill -f "watcher.sh.*協作功能開發" 2>/dev/null
nohup "$TEAM_DIR/shared/watcher.sh" "$TEAM_DIR/shared/board.md" > /dev/null 2>&1 &
echo "  👁️ Board 監控已啟動"
echo "  🚀 開啟 6 個 Agent..."

osascript - \
  "cd '$TEAM_DIR' && clear && echo '' && echo '  🎯 TeamLead（團隊總監）' && echo '  模型：Opus ｜ 團隊優化系統' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model opus --name 'meta-teamlead' '閱讀 CLAUDE.md 和 roles/teamlead.md。你是團隊優化系統的總監。先檢查 shared/.pending_TeamLead，再讀 shared/board.md，然後告訴我你準備好了。所有對話用繁體中文。'" \
  "cd '$TEAM_DIR' && clear && echo '' && echo '  🔍 Auditor（審計員）' && echo '  模型：Opus ｜ 團隊優化系統' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model opus --name 'meta-auditor' '閱讀 CLAUDE.md 和 roles/auditor.md。你是團隊優化系統的審計員。先檢查 shared/.pending_Auditor，再讀 shared/board.md，然後待命。用繁體中文。'" \
  "cd '$TEAM_DIR' && clear && echo '' && echo '  ✏️ PromptEngineer（提示工程師）' && echo '  模型：Opus ｜ 團隊優化系統' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model opus --name 'meta-prompteng' '閱讀 CLAUDE.md 和 roles/prompt-engineer.md。你是團隊優化系統的提示工程師。先檢查 shared/.pending_PromptEngineer，再讀 shared/board.md，然後待命。用繁體中文。'" \
  "cd '$TEAM_DIR' && clear && echo '' && echo '  🔧 InfraBuilder（基礎建設員）' && echo '  模型：Sonnet ｜ 團隊優化系統' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model sonnet --name 'meta-infrabuilder' '閱讀 CLAUDE.md 和 roles/infra-builder.md。你是團隊優化系統的基礎建設員。先檢查 shared/.pending_InfraBuilder，再讀 shared/board.md，然後待命。用繁體中文。'" \
  "cd '$TEAM_DIR' && clear && echo '' && echo '  ⚖️ Evaluator（評估員）' && echo '  模型：Opus ｜ 團隊優化系統' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model opus --name 'meta-evaluator' '閱讀 CLAUDE.md 和 roles/evaluator.md。你是團隊優化系統的評估員。先檢查 shared/.pending_Evaluator，再讀 shared/board.md，然後待命。用繁體中文。'" \
  "cd '$TEAM_DIR' && clear && echo '' && echo '  🔬 Researcher（研究員）' && echo '  模型：Sonnet ｜ 團隊優化系統' && echo '  ─────────────────────────' && echo '' && /Users/chord410/.local/bin/claude --model sonnet --name 'meta-researcher' '閱讀 CLAUDE.md 和 roles/researcher.md。你是團隊優化系統的研究員。先檢查 shared/.pending_Researcher，再讀 shared/board.md，檢查 knowledge/inbox/。用繁體中文。'" \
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
      set name to "🎯 TeamLead"
      write text cmd1
      set s2 to (split vertically with default profile)
      tell s2
        set name to "🔍 Auditor"
        write text cmd2
      end tell
      tell s2
        set s3 to (split vertically with default profile)
        tell s3
          set name to "✏️ PromptEngineer"
          write text cmd3
        end tell
        tell s3
          set s4 to (split vertically with default profile)
          tell s4
            set name to "🔧 InfraBuilder"
            write text cmd4
          end tell
          tell s4
            set s5 to (split vertically with default profile)
            tell s5
              set name to "⚖️ Evaluator"
              write text cmd5
            end tell
            tell s5
              set s6 to (split vertically with default profile)
              tell s6
                set name to "🔬 Researcher"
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
