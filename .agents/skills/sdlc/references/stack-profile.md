# Stack Profile - `<PROJECT_NAME>`

> Project-specific configuration separated from core SDLC mechanics. Populated by `init-sdlc`.

## Topology & Target Repositories
- **Mode:** `<Multi-Repo Hub | Embedded>`
- **Target Code Repositories:**
  - `<repo-name>`: `<relative-path, e.g. ../backend or .>` - `<role/stack>`

## Agentic OS Paths
- **Wiki (Single Point of Truth):** `agentic-os/wiki/index.md`
- **Backlog (unnumbered queue, `0001_<slug>.md`):** `agentic-os/backlog/{now,next,later}/`
- **Task directory (`00001_<slug>/`):** `agentic-os/tasks/`
- **Task registry:** `agentic-os/tasks/00000_TASKS_INDEX.md`
- **Raw / archive:** `agentic-os/raw/`

## Architectural Non-Negotiables (Check in Every Review)
1. `<INVARIANT_1>`
2. `<INVARIANT_2>`
3. **No Secrets in Git:** `.env` stays gitignored; placeholders in `.env.example`.

## Standard Verification Commands
- **Lint:** `<e.g. uv run ruff check .>`
- **Unit tests:** `<e.g. uv run pytest tests/unit -v>`
- **Integration / E2E:** `<e.g. uv run pytest tests/integration -v>`
