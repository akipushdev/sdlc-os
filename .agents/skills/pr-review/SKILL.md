---
name: pr-review
description: Parallel independent review of the current git diff across target repositories (code quality + security/RBAC + AC/test coverage). Use when the user asks for a PR review, diff audit, or pre-commit check.
---

# Skill `pr-review` - Parallel Diff Audit

Launch up to 3 read-only subagents in parallel against the `git diff` of the active repository (or all target repositories listed in `.agents/skills/sdlc/references/stack-profile.md` when in `Multi-Repo Hub` mode):
1. **Code Reviewer** (`.agents/skills/sdlc/references/roles/code_reviewer.md`)
2. **Security Reviewer** (`.agents/skills/sdlc/references/roles/security_reviewer.md`)
3. **Tester / AC Verifier** (`.agents/skills/sdlc/references/roles/tester.md`)

Aggregate findings by severity (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`) with `file:line` references.
