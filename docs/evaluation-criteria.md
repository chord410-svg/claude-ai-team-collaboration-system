# 評估標準

## Evaluator 的四維度評估

| 維度 | 問題 | 權重 | 分數 |
|------|------|------|------|
| 分派品質 | 改後的分派規則是否涵蓋真實場景？ | 高 | 0-10 |
| 溝通完整性 | 改後的通訊協議是否有斷鏈風險？ | 高 | 0-10 |
| 簡潔性 | 改後的 CLAUDE.md/role 是否保持精簡？ | 中 | 0-10 |
| 可維護性 | 改動是否容易 propagate 到所有團隊？ | 中 | 0-10 |

## 評估方法

### 1. 歷史模擬法
- 拿目標團隊的真實 board.md 歷史
- 用新版角色定義「重演」分派
- 逐筆比對：新版 vs 實際發生的分派
- 衡量：正確率、遺漏率

### 2. 邊界測試法
- 構造歧義情境（「這算商業決策還是技術決策？」）
- 測試角色定義能否正確處理 edge case
- 衡量：是否有合理的降級行為

### 3. 一致性測試法
- 改了 strategist.md → architect.md 的接收規則還對嗎？
- watcher.sh 角色列表和新角色名一致嗎？
- CLAUDE.md 的角色清單更新了嗎？
- 衡量：跨檔案一致性

## 團隊品質評分（Auditor 用）

```json
{
  "team": "團隊名",
  "date": "YYYY-MM-DD",
  "scores": {
    "communication_integrity": 0,
    "role_activation_rate": 0,
    "template_drift": 0,
    "dispatch_completeness": 0,
    "context_efficiency": 0
  },
  "total": 0,
  "max": 50,
  "trend": "↑/↓/→"
}
```

## Sprint Contract 驗收
- Evaluator 是最終裁判
- 逐條對照 Sprint Contract 的 ✅ 條件
- 全部通過 → `[PASS]` + 評分
- 任一不通過 → `[FAIL]` + 具體問題 + 修正建議
