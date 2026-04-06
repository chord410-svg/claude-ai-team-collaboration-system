# 改善方法論

## 核心公式
- **State → Files**：短暫狀態沉澱成持久文件（board.md、plans、summaries）
- **Action → Constraints**：行為期望變成確定性約束（hooks、linters、scripts）

## RPI 三階段流程

每個改善任務遵循 RPI，三種 Context 控制方式不可替代：

### R — 調研（控制廣度）
- 目的：了解問題全貌，收集多個改善方向
- 角色：Auditor（診斷現狀）+ Researcher（收集最佳實踐）
- 產出：審計報告 + 研究提案
- 人類介入：選擇一個方向（縮減廣度）

### P — 規劃（控制深度）
- 目的：決定做幾個步驟，做到什麼程度
- 角色：TeamLead 協商 Sprint Contract
- 產出：改善計畫 + 明確驗收標準
- 人類介入：確認深度（「先做到 A2 就好」）

### I — 實作（控制執行）
- 目的：實際改動
- 角色：PromptEngineer（固定化）+ InfraBuilder（具體化）
- 產出：新模板 + 新腳本
- 人類介入：核准部署

**每個階段之間清理 context，只帶文件進入下一階段。**

## 固定化方法論（PromptEngineer）

把長 prompt 拆成有錨點的小段：

```
原始：200 行 role 定義（全部塞在一起）
  ↓ 固定化
roles/strategist.md       ← 核心身份 + 分派表（~50行）
skills/dispatch-detail.md ← 詳細情境庫（按需載入）
skills/intake-flow.md     ← 接收回報流程（按需載入）
```

每個段有：
- 進入條件（什麼時候需要）
- 退出條件（完成後回到哪裡）
- 錨點（board.md 通知格式）

## 具體化方法論（InfraBuilder）

把重複的 LLM 工作轉成 0-token 腳本：

```
觀察：每次啟動都靠 prompt 叫 agent 讀 CLAUDE.md
  ↓ 具體化
改為：session-init.sh 自動讀取，agent 直接開始工作
```

適合具體化的場景：
- 每次啟動的初始化流程
- 角色一致性校驗
- 模板偏移偵測
- 定期品質掃描

## L1-L5 分層原則

| 放在哪 | 管什麼 | 範例 |
|--------|--------|------|
| CLAUDE.md | L5 品質紅線 | 「角色定義 ≤ 80 行」 |
| docs/ | L4 決策框架 | 本文件、評估標準 |
| roles/ | L2 協調規則 | 分派表、回報規則 |
| skills/ | L1→L3 容器 | 按需載入的操作手冊 |
| hooks/scripts | L5 具體化 | 確定性約束 |

**不要把 L4/L5 塞進 roles/（L2 塌陷反模式）。**

## 每次失敗 → 永久規則

```
任何團隊出問題
  ↓ 分析根因
L5 問題 → InfraBuilder 寫 hooks
L4 問題 → PromptEngineer 寫 docs/
L2 問題 → PromptEngineer 更新 roles/
L3 問題 → InfraBuilder 修 scripts/
  ↓ Evaluator 驗證
  ↓ propagate 到所有同類團隊
```
