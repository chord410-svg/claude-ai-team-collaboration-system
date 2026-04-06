# 團隊溝通協議

## board.md 訊息板

### 格式規範
```
[HH:MM] @角色: 做了什麼/發現什麼
[HH:MM] @發送者 → @接收者: [TAG] 具體任務描述
```

### TAG 清單
| TAG | 用途 | 範例 |
|-----|------|------|
| `[AUDIT]` | 請求審計 | `@TeamLead → @Auditor: [AUDIT] 審查 ltc-business 溝通效率` |
| `[DESIGN]` | 請求設計 | `@TeamLead → @PromptEngineer: [DESIGN] 改善 Strategist 分派規則` |
| `[BUILD]` | 請求建設 | `@TeamLead → @InfraBuilder: [BUILD] 新增 garbage-collect.sh` |
| `[EVAL]` | 請求評估 | `@PromptEngineer → @Evaluator: [EVAL] 新版 strategist.md 請驗收` |
| `[RESEARCH]` | 請求研究 | `@TeamLead → @Researcher: [RESEARCH] 調查 Codex MCP 整合` |
| `[INGEST]` | 消化新資訊 | `@TeamLead → @Researcher: [INGEST] knowledge/inbox/ 有新素材` |
| `[DEPLOY]` | 請求部署 | `@TeamLead → @InfraBuilder: [DEPLOY] 新版模板已核准` |
| `[PASS]` | 評估通過 | `@Evaluator → @TeamLead: [PASS] 新版 strategist.md 評分 42/50` |
| `[FAIL]` | 評估不通過 | `@Evaluator → @PromptEngineer: [FAIL] 分派規則缺少 3 種情境` |

### .pending 檔案機制
- 檔名：`shared/.pending_角色名`（如 `.pending_Auditor`）
- watcher.sh 偵測 board.md 變更時自動建立
- agent 開始工作前必須檢查並讀取，然後刪除
- 雙重保障：.pending（可靠）+ iTerm 通知（即時）

### 輪詢規則
- 每 3-5 輪對話主動重新讀取 board.md
- 每次開始工作前檢查 .pending 檔
- 收到回報後在 board.md 確認已讀

## Sprint Contract 格式
```
[HH:MM] @TeamLead → @角色: [TAG] 任務描述
Sprint Contract:
✅ 驗收條件 1（具體、可測量）
✅ 驗收條件 2
✅ 驗收條件 3
驗收：@Evaluator 用 [方法] 驗證
```
Sprint Contract 只定 L5（驗收紅線），不規定 L2/L3 每個步驟。
