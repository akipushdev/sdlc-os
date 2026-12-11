#!/usr/bin/env bash
set -euo pipefail

errors=0

for f in agentic-os/wiki/*.md; do
  [ -f "$f" ] || continue
  if ! grep -q "Table of Contents" "$f"; then
    echo "MISSING ToC in wiki file: $f"
    errors=1
  fi
done

while IFS= read -r f; do
  lines=$(wc -l < "$f")
  if [ "$lines" -gt 80 ]; then
    if ! grep -q "Table of Contents" "$f"; then
      echo "MISSING ToC (>80 lines): $f ($lines lines)"
      errors=1
    fi
  fi
done < <(find .agents -name "*.md" -type f)

exit $errors
