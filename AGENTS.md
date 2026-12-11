# AGENTS.md - Project & Agentic OS Rules

> **Project:** `<PROJECT_NAME>` - `<SHORT_PROJECT_DESCRIPTION>`
> **Topology:** `<Multi-Repo Hub | Embedded>` (see `.agents/skills/sdlc/references/stack-profile.md` for target code repositories).
> For user-specific preferences and harness model mappings, see `AGENTS.local.md`.

## Table of Contents
- [0. Session Start Context](#0-session-start-context)
- [1. Communication & Writing Style](#1-communication--writing-style)
- [2. Agentic OS & SDLC Workflow (`agentic-os/`)](#2-agentic-os--sdlc-workflow-agentic-os)
- [3. Architectural Invariants (Non-Negotiable)](#3-architectural-invariants-non-negotiable)

---

## 0. Session Start Context

Read only what is needed for the active task:
1. This file (`AGENTS.md`) and `AGENTS.local.md` (if present).
2. `agentic-os/wiki/index.md` - Knowledge map, product strategy, and Intake/Routing rules.
3. `agentic-os/backlog/now/` and `agentic-os/tasks/00000_TASKS_INDEX.md` - Current focus and task registry.
4. `.agents/skills/sdlc/references/stack-profile.md` - Target code paths, stack, and verification commands.

---

## 1. Communication & Writing Style

- **Language Mode:** `<RU Docs + EN Code | RU Chat + EN Project | EN Only>` *(configured by `init-sdlc`)*.
- **Anti-AI Slop:** Never use em-dashes; use ` - ` instead. Keep answers concise and fact-based.
- **One Question at a Time:** During `Discovery (Grill-Me)`, `Requirements`, or architectural discussion, ask at most one focused question per turn.
- **Table of Contents (ToC):** Every file in `agentic-os/wiki/` and any doc/skill file >80 lines MUST start with a `Table of Contents`.
- **Doc Sync:** Architectural, schema, or product decisions MUST be reflected in `agentic-os/wiki/` (`decisions.md` + affected docs) at task closeout.

---

## 2. Agentic OS & SDLC Workflow (`agentic-os/`)

All project knowledge and delivery state live under `agentic-os/`:
- `agentic-os/wiki/` - Single Point of Truth (current architecture, domain, glossary, decisions, runbooks).
- `agentic-os/backlog/` - Unnumbered queue (`now/`, `next/`, `later/`) with 4-digit creation prefixes (`0001_<slug>.md`).
- `agentic-os/tasks/` - Active and completed tickets (`00001_<slug>/` .. `000XX_<slug>/`, 5-digit ticket IDs).
- `agentic-os/raw/` - Unparsed inputs, references, research notes.

**SDLC Tracks (`.agents/skills/sdlc/SKILL.md`):**
- **`L1 - Fast`:** 1-3 files / small fix -> 1-paragraph mini-plan (`SOFT GATE`) -> implement -> targeted checks.
- **`L2 - Standard`:** feature / wave -> `01_requirements.md` -> `02_spec_and_plan.md` -> independent `Plan Review` (`HARD GATE`) -> implement -> `Final Review` -> `Wiki Sync & Retro`.
- **`L3 - Deep`:** new subsystem / major architecture / raw idea -> optional `Grill-Me` (`00_product_brief.md`) -> `Tech Design + Review` -> `Plan + Review` -> implement -> `3 Parallel Critics` -> `Wiki Sync & Retro`.
- **Strict `HARD GATE` Rule:** Never start Phase 4 (Implementation) without the explicit trigger keyword **`выполняй`** (RU) or **`execute`** (EN), or `OVERRIDE: <reason>` logged in `agentic-os/wiki/decisions.md`.

---

## 3. Architectural Invariants (Non-Negotiable)

1. `<INVARIANT_1>`
2. `<INVARIANT_2>`
3. **No Secrets in Git:** Never commit `.env`, API keys, or credentials.
