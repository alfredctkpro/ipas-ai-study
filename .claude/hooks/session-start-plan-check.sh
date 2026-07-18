#!/bin/bash
# SessionStart hook：每次開 session 檢查日期，提醒計畫檢討時機。
# 規則：
#   - 週末（六/日）→ 提醒 Alfred 依本週做題數據檢討並調整下週 plan.md
#   - 週一且 plan.md 已 >= 3 個日曆天沒更新（＝上週末漏改計畫）→ 提醒補做
# 輸出：JSON，透過 additionalContext 注入模型 context（模型再據以提醒使用者）。

REPO="/Users/alfred/ipas-ai-study"
cd "$REPO" 2>/dev/null || exit 0

DOW=$(date +%u)            # 1=一 ... 6=六, 7=日
DOW_NAME=$(date +%A)
TODAY=$(date +%Y-%m-%d)

MSG="📅 今天 ${TODAY}（${DOW_NAME}）。"

PLAN_EPOCH=$(git log -1 --format=%ct -- study/plan.md 2>/dev/null)
DAYS_AGO=""
if [ -n "$PLAN_EPOCH" ]; then
  PLAN_DATE=$(date -r "$PLAN_EPOCH" +%Y-%m-%d 2>/dev/null)
  PLAN_DAY=$(date -j -f "%Y-%m-%d" "$PLAN_DATE" +%s 2>/dev/null)
  TODAY_DAY=$(date -j -f "%Y-%m-%d" "$TODAY" +%s 2>/dev/null)
  if [ -n "$PLAN_DAY" ] && [ -n "$TODAY_DAY" ]; then
    DAYS_AGO=$(( (TODAY_DAY - PLAN_DAY) / 86400 ))
  fi
  MSG="${MSG} plan.md 上次更新 ${PLAN_DATE}（${DAYS_AGO} 天前）。"
fi

if [ "$DOW" -ge 6 ]; then
  MSG="${MSG} ⚠️ 今天是週末 → 請提醒 Alfred：回顧本週做題數據（各卷正確率、錯題章節比重），依此檢討並調整下週的 plan.md。"
elif [ "$DOW" -eq 1 ] && [ -n "$DAYS_AGO" ] && [ "$DAYS_AGO" -ge 3 ]; then
  MSG="${MSG} 🔴 今天週一，但 plan.md 已 ${DAYS_AGO} 天未更新（上週末漏改計畫）→ 請提醒 Alfred 先補做本週計畫調整，再開始任務。"
fi

printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":%s}}\n' "$(printf '%s' "$MSG" | jq -Rs .)"
