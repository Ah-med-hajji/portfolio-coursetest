#!/usr/bin/env bash
# Summarise an nginx access log: total hits, top pages, errors.
# Usage: ./scripts/stats.sh access.log
set -euo pipefail

LOG="${1:?Usage: $0 access.log}"

if [ ! -f "$LOG" ]; then
  echo "Error: $LOG not found" >&2
  exit 1
fi

echo "Total requests: $(wc -l < "$LOG")"
echo
echo "Top 5 pages:"
awk '{print $7}' "$LOG" | sort | uniq -c | sort -rn | head -5
echo
echo "Errors (4xx/5xx): $(awk '$9 >= 400' "$LOG" | wc -l)"
