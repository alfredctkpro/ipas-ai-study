# iPAS AI應用規劃師初級 衝刺專案

> Claude Code 每次 session 自動讀入。方法論沿用 `~/cyber-security-study`（資安初級，已考）。

## 背景

- **使用者**：Alfred（`alfred@ctkpro.com`）
- **考試**：iPAS AI應用規劃師初級，**2026-08-15（六）**（115 年第三梯次，已報名）
- **考科**：L11 人工智慧基礎概論（13:30–14:45）+ L12 生成式AI應用與規劃（15:15–16:30）
- **題型**：每科 50 題四選一單選、75 分鐘、電腦化測驗
- **通過門檻**：兩科平均 70 且單科 ≥ 60（同時報考）；**目標平均 75**
- **時間**：每天 1.5–2 hr、週末 3 hr

## 開啟新 session（或剛 git pull）必做

1. **第一個讀** [`study/progress.md`](study/progress.md) — 跨機器 single source of truth，**衝突時以它為準，不可憑 session 記憶推斷進度**
2. 對照今日日期 + [`study/plan.md`](study/plan.md) 找當週任務
3. 視需要看 [`study/error-log.md`](study/error-log.md)（錯題）/ [`study/review-s1.md`](study/review-s1.md)（科一概念）/ [`study/review-s2.md`](study/review-s2.md)（科二概念）
4. 完成節點 / 收工前更新 `progress.md`（hook 自動 commit、**不 push**）

## 專案規矩

- 一律繁體中文（zh-TW）
- 學習指引只在「該週排程章節」與「錯題對應章節」精讀，其餘時間全用在「輸出」（解題、糾錯、整理概念）
- 三層結構：[error-log.md](study/error-log.md)（單題）→ [review-s1.md](study/review-s1.md) / [review-s2.md](study/review-s2.md)（概念整理）→ [cram-sheet.md](study/cram-sheet.md)（考前 ≤ 2 頁速覽）
- 時效性查 Perplexity（AI 法規、工具版本、最新名詞）

## 做題互動模式（預設）

**一題一題深度問答**，動態調速：

1. Claude 用 `pdftotext -layout` 從題庫 PDF 提題（**答案字母在左欄**，例：左欄 `A` + `1. 題目...`；**顯示前必須剝除左欄答案**）
2. 使用者表態選哪個（即使不確定也先押）
3. Claude 依信心回應：
   - **對 + 高信心** → 30 秒（正解 + 一句陷阱關鍵字）
   - **對 + 低信心 / 有不熟選項** → 2–3 分鐘簡解釋 + error-log 記低信心
   - **錯 / 不懂** → 8–10 分鐘深解釋（每選項對錯 + 考綱代碼 + 出題型）+ error-log + 視可重用性寫 review-s1.md / review-s2.md
4. 使用者追問到徹底理解為止

**整卷限時模式**（摸底考、全真模擬用）：使用者自行計時作答、回報答案序列 → Claude 批改、統計、逐錯題檢討。

題庫位置：[`questions/`](questions/)（命名 s1-q-N / s2-q-N，見 [questions/README.md](questions/README.md)）。
**最新真題 s1-q-3 / s2-q-3（115-2）保留到考前全真模擬，前期不要動。**

## 工具

### PDF 處理（poppler / pdftotext，必裝）
- `brew install poppler`（已裝）
- `pdftotext -layout file.pdf -` 提題；答案在左欄獨立一格，顯示前剝除

### Perplexity API（時效性查核）
- 本機已有環境變數 `PERPLEXITY_API_KEY`；換機器時改放專案根 `.env`（不進 git）
- 模型預設 `sonar-pro`
- **絕不** echo / cat / grep 讓 key 出現在 stdout

### 阿摩線上測驗（補充彈藥）
- 「iPAS◆AI應用規劃師◆初級」專區 32 份試卷（含官方樣題 114/09 各科 35 題）
- 官方 370 題做完才用；流程：使用者手動操作 → 匯出錯題 → Claude 分析

### Things 3（讀書計畫的執行端）
- MCP `things`（`uvx things-mcp`）定義於 `.mcp.json`；**project-scoped，須在本專案目錄開 session 才載入**（沿用 `~/thinkr` 同一套）
- 前置：Things → Settings → General → 勾選「Enable Things URLs」（寫入必需）
- Things 專案：` iPAS AI 應用規劃師`（**開頭有一個空白字元**），UUID `MbSyZ4u7Ak4RkhjYujLaNe`
- 結構：Heading = W0 / W1 / W2 / W3 / 考前衝刺週；To-Do 對應 `study/plan.md` 各週任務
- 寫入用 `mcp__things__add_todo`（帶 `list_id`＝專案 UUID、`heading`＝週次）；更新用 `mcp__things__update_todo`
- **plan.md 是計畫真實來源**；Things 是執行清單。改計畫先改 plan.md，再同步到 Things

## 檔案結構

```
ipas-ai-study/
├── CLAUDE.md / README.md / .gitignore
├── study/
│   ├── progress.md      # 跨機器 single source of truth（含每日紀錄）
│   ├── plan.md          # 8/15 衝刺計畫（W0–W3 + 考前週）
│   ├── error-log.md     # 錯題本（E001 起）
│   ├── review-s1.md     # 科一概念複習（中間層）
│   ├── review-s2.md     # 科二概念複習（中間層）
│   └── cram-sheet.md    # 考前濃縮（8/14 定稿）
├── questions/           # 題庫 PDF（見 questions/README.md）
└── report/              # 2026-07-14 深度研究成果（考試制度、資源清單）
```

## 跨電腦

1. `git clone` 後 `brew install poppler`
2. Perplexity key：主電腦環境變數已有；新機放 `.env`（不透過 git）

**進度同步**：`.claude/settings.json` 的 hook 在 study/ 內任何 Edit/Write 後自動 git commit（**不 push**）。換機器前手動 `git push`、新機 `git pull`。

## 對話風格

- 簡潔直接，避免冗長 summary
- 重要決策 / 風險動作先問再做
- 遇到可能過時的資訊主動提議 Perplexity 查核

## 關鍵連結

- GitHub：<https://github.com/alfredctkpro/ipas-ai-study>（public — 個人筆記若涉隱私考慮改 private）
- 官方學習資源（8/15 場次試題約 9 月初公告於此）：<https://ipd.nat.gov.tw/ipas/certification/AIAP/learning-resources>
- 使用者 memory：`~/.claude/projects/-Users-alfred-ipas-ai-study/memory/`
