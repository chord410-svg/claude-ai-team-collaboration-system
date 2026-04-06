# 跨團隊存取規則

## 讀取權限（所有角色）

所有 meta-team 角色可以讀取以下目錄：

| 路徑 | 內容 |
|------|------|
| `~/Desktop/claude team/ltc-business/` | 長照業務團隊 |
| `~/Desktop/claude team/discord-bot/` | Discord Bot 團隊 |
| `~/Desktop/claude team/oc-design/` | OC Design 團隊 |
| `~/Desktop/claude team/origin-coop/` | 原點合作團隊 |
| `~/Desktop/claude team/template-business/` | 純商業模板 |
| `~/Desktop/claude team/template-hybrid/` | 混合模板 |

## 寫入權限（嚴格限制）

| 目標 | 誰能寫 | 機制 |
|------|--------|------|
| `協作功能開發/templates/` | PromptEngineer | 直接寫入模板源碼 |
| `協作功能開發/templates/skills/` | PromptEngineer | 設計給其他團隊的 skills |
| `協作功能開發/scripts/` | InfraBuilder | 開發腳本 |
| `協作功能開發/launchers/` | InfraBuilder | 啟動器 |
| `協作功能開發/configs/` | InfraBuilder | 配置模板 |
| 活躍團隊目錄 | **僅 InfraBuilder**，且需 TeamLead 核准 | 透過 `propagate.sh` |
| `template-business/` | InfraBuilder（propagate 衍生） | 從 templates/ 推送 |
| `template-hybrid/` | InfraBuilder（propagate 衍生） | 從 templates/ 推送 |

## 紅線
- **永遠不要**直接修改活躍團隊的檔案
- 所有改動先寫到 `templates/` 或 `scripts/` → 測試 → 核准 → propagate
- Evaluator 和 Auditor 對其他團隊只讀不寫
