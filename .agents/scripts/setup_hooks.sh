#!/usr/bin/env bash
set -euo pipefail

if [ ! -d ".git/hooks" ]; then
  echo "Not a git repository (run 'git init' first)." >&2
  exit 1
fi

cp .agents/hooks/pre-commit .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit .agents/scripts/*.sh
echo "Installed pre-commit hook and executable permissions on .agents/scripts/*.sh"
