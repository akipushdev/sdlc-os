# Orchestrator + Workers Pattern (Provider-Agnostic)

## Roles
- **Orchestrator (active chat session):** decomposes tasks, runs kickoff, dispatches workers, aggregates outputs, enforces Human Gates, resolves conflicts.
- **Workers (subagents):** execute strictly scoped subtasks and return structured reports.

## Provider-Agnostic Model Tier Defaults
- **Orchestrator:** always runs on the model selected by the user in the chat UI.
- **Default Workers & `L1/L2` Subagents (`light` tier):** use the cost-efficient / fast tier by default to save tokens.
- **`L3 - Deep` Critics (`inherit` tier):** automatically inherit the active chat model chosen by the user for high-stakes architecture/security/code review (or when explicitly requested by the user).
- Check `AGENTS.local.md` for harness-specific tier names (e.g. `light -> flash`).

## Workspace & `git worktree` Policy
- Default to shared working tree (`inherit`) to avoid merge overhead on small/medium tasks.
- Parallel read-only critics ALWAYS use shared working tree (`inherit`).
- Parallel write workers touching disjoint directories (e.g. `ingestor/` vs `etl/`) can run in shared working tree.
- If parallel write workers must touch overlapping files, **ask the user** before using isolated worktree mode (`share`).

## Worker Brief Template
Every subagent prompt must include:
```markdown
## Worker Brief
- **Role:** <role name>
- **Task:** <single clear objective>
- **Files to read:** <exact paths>
- **Constraints:** <relevant AGENTS.md / stack-profile.md rules>
- **Output format:** <exact expected structure>
- **Do NOT:** <explicit scope boundaries>
```

## Worker Self-Reflection (Required Before Returning)
Every worker must verify before replying:
1. Does my output directly answer the assigned task?
2. Did I stay strictly within scope (no unrequested refactors or files)?
3. Are there assumptions or risks the orchestrator should surface to the user?
4. Did I verify my claims against actual files/commands rather than guessing?

## Conflict Resolution
If two critics disagree, the orchestrator proposes a combined resolution. If a tradeoff remains, surface a **🔴 HARD GATE**.
