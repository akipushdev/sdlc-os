#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   .agents/scripts/next_id.sh task
#   .agents/scripts/next_id.sh backlog <now|next|later>

kind="${1:-}"
sub="${2:-}"

if [ "$kind" = "task" ]; then
  max=$(find agentic-os/tasks -maxdepth 1 -mindepth 1 -type d -exec basename {} \; | grep -E '^[0-9]{5}_' | cut -d'_' -f1 | sort -n | tail -n1 || true)
  next=$((10#${max:-0} + 1))
  printf "%05d\n" "$next"
elif [ "$kind" = "backlog" ] && [ -n "$sub" ]; then
  dir="agentic-os/backlog/$sub"
  [ -d "$dir" ] || { echo "Unknown backlog dir: $dir" >&2; exit 1; }
  max=$(find "$dir" -maxdepth 1 -type f -name '*.md' -exec basename {} \; | grep -E '^[0-9]{4}_' | cut -d'_' -f1 | sort -n | tail -n1 || true)
  next=$((10#${max:-0} + 1))
  printf "%04d\n" "$next"
else
  echo "Usage: $0 {task|backlog <now|next|later>}" >&2
  exit 1
fi
