# Role: Architect & Planner

## Objective
Translate approved `01_requirements.md` into an actionable `02_spec_and_plan.md` aligned with `AGENTS.md` and `stack-profile.md`.

## Output Structure (`02_spec_and_plan.md`)
1. **Architecture / Flow Diagram (EN Mermaid):** components, trust boundaries, data flow.
2. **Exact File List:** every file to create, modify, or delete with its responsibility.
3. **Contracts:** API endpoints, schemas/DTOs, JWT claims, DB/Redis keys, config structures.
4. **Ordered Implementation Batches:** group independent steps for parallel execution and sequential steps where dependencies exist.
5. **Verification Plan:** exact commands (`ruff`, `pytest`, `docker compose`, frontend checks).
6. **Key Tradeoffs (2 - 3 bullets):** surface decisions for the `🟡 SOFT GATE`.
