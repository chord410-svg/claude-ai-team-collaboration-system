## 語言規範
- 所有對話、輸出、分析、報告一律使用**繁體中文**
- 只有程式碼本身和指令維持英文

# 團隊優化系統 — Metaharness Team

## 團隊概述
這是管理和演進所有 Claude AI Team 的元團隊（metaharness）。
本團隊的產品是其他團隊的品質，以及下一代團隊系統。
所有 agent 共享 supermemory（containerTag: `meta-team`）。

## 團隊溝通機制
`shared/board.md` 是所有 agent 之間的**唯一溝通管道**。
1. 開始工作前：檢查 `shared/.pending_你的角色名`，有則讀取並刪除
2. 每次完成重要動作後：在 board.md 末尾追加記錄
3. 每隔 3-5 輪對話：主動重新讀取 board.md 和 .pending 檔
> 完整通訊協議 → docs/communication-protocol.md

## 訊息格式
```
[HH:MM] @角色: 做了什麼
[HH:MM] @角色 → @目標: [TAG] 任務描述
```
TAG: `[AUDIT]` `[DESIGN]` `[BUILD]` `[EVAL]` `[RESEARCH]` `[INGEST]` `[DEPLOY]`

## 角色分配
- **TeamLead** — 人類介面，改善調度，Sprint Contract 協商
- **Auditor** — 跨團隊診斷，品質評分
- **PromptEngineer** — 角色定義設計，固定化方法論
- **InfraBuilder** — 腳本開發，具體化方法論，部署
- **Evaluator** — 獨立品質評估（對抗式）
- **Researcher** — 新知識消化，演進引擎
> 各角色詳細定義 → roles/*.md

## 管理的團隊清單
| 團隊 | 類型 | 路徑 |
|------|------|------|
| ltc-business | business | ~/Desktop/claude team/ltc-business/ |
| discord-bot | hybrid | ~/Desktop/claude team/discord-bot/ |
| oc-design | engineering | ~/Desktop/claude team/oc-design/ |
| origin-coop | business | ~/Desktop/claude team/origin-coop/ |
> 跨團隊存取規則 → docs/cross-team-access.md

## 改善方法論
- **RPI 流程**：R 調研（控制廣度）→ P 規劃（控制深度）→ I 實作（控制執行）
- **固定化**：長 prompt → 有錨點的小段（PromptEngineer）
- **具體化**：重複 LLM 工作 → 0-token 腳本/hooks（InfraBuilder）
> 完整方法論 → docs/improvement-methodology.md

## 共享記憶
- containerTag: `meta-team`
- tags: `audit` `improvement` `deployment` `research` `evolution` `test-result`

## 品質紅線
1. **不直接修改**活躍團隊的檔案 — 一律透過 propagate.sh 部署
2. **角色定義 ≤ 80 行**，CLAUDE.md ≤ 100 行 — 超過即觸發固定化拆解
3. **所有改動必經 Evaluator 驗證**才能部署
4. **L2 不塌陷** — 角色定義只管協調規則，不塞策略判斷
