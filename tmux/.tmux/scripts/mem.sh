#!/usr/bin/env bash
# Memory used (GiB) + percentage

# Used memory in GiB and percent
read -r used total <<<"$(free -m | awk '/Mem:/ {print int($3/1024) " " int($2/1024)}')"
pct="$(free | awk '/Mem:/ {printf("%d", ($3/$2)*100)}')"

echo "🧠 ${used}Gi/${total}Gi (${pct}%)"
