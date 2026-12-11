# SDLC OS (`sdlc-os`)

**Portable AI-SDLC & Agentic OS Template** for software projects (`Multi-Repo Hub` by default, or `Embedded` single-repo).

## Table of Contents
- [1. Topologies](#1-topologies)
- [2. Structure](#2-structure)
- [3. Quick Start (`init-sdlc`)](#3-quick-start-init-sdlc)

---

## 1. Topologies

- **`Multi-Repo Hub` (Recommended Standard):** `sdlc-os/` lives in its own repository alongside one or more clean code repositories (`../backend`, `../frontend`, `../infra`). Code repos stay 100% free of SDLC/wiki clutter; open the parent directory in your IDE/workspace and run the agent from `sdlc-os/`.
- **`Embedded`:** `agentic-os/` + `.agents/` + `AGENTS.md` live inside the same repository as the application code.

---

## 2. Structure

```text
sdlc-os/
├── AGENTS.md                  # Portable project rules & invariants (template)
├── AGENTS.local.md.example    # Personal & harness overlay template
├── .agents/
│   ├── skills/                # init-sdlc, sdlc, hotfix, pr-review, technical-writing
│   ├── rules/                 # Modular rules (writing-and-toc, security-no-secrets)
│   ├── hooks/                 # Git hook templates (pre-commit)
│   └── scripts/               # Deterministic helpers (check_toc.sh, next_id.sh, setup_hooks.sh)
└── agentic-os/                # Knowledge & Delivery OS
    ├── README.md
    ├── wiki/                  # Single Point of Truth (index, decisions, glossary)
    ├── backlog/               # Unnumbered queue with 0001_ prefixes (now/, next/, later/, refs/)
    ├── tasks/                 # Ticket history (00000_TASKS_INDEX.md + 00001_<slug>/)
    └── raw/                   # Unprocessed inputs, transcripts, references
```

---

## 3. Quick Start (`init-sdlc`)

1. Clone or copy this template into your project workspace (alongside your service repos for `Multi-Repo Hub`, or into the repo root for `Embedded`).
2. Open the workspace in your AI coding agent and say:
   > **"Initialize SDLC OS"** *(or «Инициализируй SDLC OS»)*
3. The `init-sdlc` skill will configure topology, language mode (`RU Docs + EN Code` / `RU Chat + EN Project` / `EN Only`), active skills, `AGENTS.md`, `stack-profile.md`, and starter `agentic-os/wiki/index.md`.
