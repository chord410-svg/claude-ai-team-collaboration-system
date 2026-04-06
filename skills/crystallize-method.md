<!-- trigger: 當 InfraBuilder 需要把重複 LLM 工作轉成腳本時載入 -->
# 具體化操作手冊

## 觸發條件
- 觀察到每個 agent 都在做同樣的事（消耗 token）
- 觀察到固定模式反覆出現
- 需要把 L5 驗證規則變成確定性約束

## 操作步驟

### 1. 識別可具體化的模式
- 啟動初始化：讀 CLAUDE.md → 讀 role → 檢查 .pending → 讀 board.md
- 一致性校驗：roles/ vs watcher.sh vs CLAUDE.md
- 偏移偵測：template vs 活躍團隊
- 品質掃描：行數、格式、斷鏈

### 2. 寫成腳本
- 把固定步驟轉成 bash script
- 輸出格式標準化（方便 agent 讀取）
- 加入 --dry-run 模式（安全預覽）

### 3. 整合為 hooks（如適用）
hooks 適合的場景：
- 每次編輯前的安全檢查 → PreToolUse hook
- 每次 commit 後的 lint → PostToolUse hook
- 每次啟動的初始化 → SessionStart hook

### 4. 測試
- `bash -n script.sh` 語法檢查
- 乾跑模式驗證輸出
- 請 @Evaluator 驗收

## 具體化的終極目標
把 token 花在 agent 真正需要判斷的地方，不要花在固定流程上。
