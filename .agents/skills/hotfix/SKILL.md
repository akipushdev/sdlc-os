---
name: hotfix
description: Fast-path P1 bugfix workflow with minimal blast radius, root-cause verification, and regression test. Use when the user asks for an urgent hotfix or P1 bug fix.
---

# Skill `hotfix` - Fast-Path P1 Fix

1. **Reproduce & Root Cause:** Locate the exact failing path and state root cause in 3 lines.
2. **Minimal Fix Plan (`🟡 SOFT GATE`):** List exact files to touch (minimal blast radius) and the regression test to add.
3. **Execute & Verify:** Apply fix, add regression test, run `ruff` and targeted `pytest` / frontend checks.
4. **Log:** Record a 1-line summary in `agentic-os/wiki/decisions.md` if any workaround/override was needed.
