<!-- trigger: 當 Auditor 開始審計某個團隊時載入 -->
# 審計檢查清單

## 機械式檢查（用 audit-teams.sh）
- [ ] board.md 總行數
- [ ] 未處理 .pending 檔數量
- [ ] watcher.sh 是否在執行
- [ ] CLAUDE.md 行數（閾值：100）
- [ ] 各 role 定義行數（閾值：80）
- [ ] watcher.sh 角色列表 vs roles/ 目錄一致性
- [ ] CLAUDE.md 角色清單 vs roles/ 一致性
- [ ] {{PLACEHOLDER}} 是否已全部替換

## 推理式檢查（由 Auditor 執行）
- [ ] 斷鏈分析：board.md 中有 `→ @Role` 但該 Role 從未回應
- [ ] 分派完整性：每個角色的分派規則是否涵蓋所有下游角色
- [ ] 訊息格式遵循：是否符合 `[HH:MM] @Role` 格式
- [ ] 角色活躍度：哪些角色從未在 board.md 出現
- [ ] 模板偏移分析：活躍團隊 vs template 的關鍵 diff

## 品質評分
審計結束後填寫 plans/quality-scores.json：
- communication_integrity（0-10）
- role_activation_rate（0-10）
- template_drift（0-10）
- dispatch_completeness（0-10）
- context_efficiency（0-10）
