<!-- trigger: 當 TeamLead 需要與執行角色協商驗收標準時載入 -->
# Sprint Contract 操作手冊

## 何時使用
- 每個改善任務開始前，TeamLead 與執行角色（PromptEngineer/InfraBuilder）協商

## 格式
```
[HH:MM] @TeamLead → @角色: [TAG] 任務描述
Sprint Contract:
✅ 驗收條件 1（具體、可測量）
✅ 驗收條件 2
✅ 驗收條件 3
驗收：@Evaluator 用 [方法] 驗證
```

## 原則
- 驗收條件必須具體到可測量（不是「改善品質」，而是「涵蓋 8 種分派情境」）
- Sprint Contract 只定 L5（驗收紅線），不規定 L2/L3 的每個步驟
- 給執行角色足夠的自主空間

## 範例
```
Sprint Contract:
✅ 分派表涵蓋至少 8 種情境（現只有 5 種）
✅ 每個分派規則有具體 board.md 訊息範例
✅ 維持 templates/strategist.md 在 60 行以內
✅ 拆出至少 1 個 skill（漸進揭露）
驗收：@Evaluator 用 ltc-business 真實 board.md 歷史模擬，正確率 > 90%
```
