#!/usr/bin/env bash
# Minimal status line: model name + context usage bar.
input=$(cat)
model=$(echo "$input" | jq -r '.model.display_name // "?"')
pct=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | awk '{printf "%d", $1 + 0.5}')
[ "$pct" -gt 100 ] && pct=100

filled=$((pct / 5))
if [ "$pct" -ge 80 ]; then col=$'\033[31m'
elif [ "$pct" -ge 50 ]; then col=$'\033[33m'
else col=$'\033[32m'; fi
dim=$'\033[90m'; rst=$'\033[0m'

bar=""
for ((i=0; i<20; i++)); do
  if [ $i -lt $filled ]; then bar+="${col}█"; else bar+="${dim}░"; fi
done
bar+="$rst"

echo "${model}  ${bar} ${pct}%"
