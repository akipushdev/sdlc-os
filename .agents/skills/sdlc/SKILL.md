---
name: sdlc
description: AI-orchestrated SDLC pipeline (L1 Fast / L2 Standard / L3 Deep) with optional Grill-Me discovery, independent Plan Review critic, Human Gates, and Wiki Sync + Retro closeout. Use whenever the user asks (in English or Russian, including voice dictation variants like "new task", "run SDLC", "work by SDLC", "новая задача", "работаем по SDLC", "силдси") to start a structured feature/task in this repository.
---

# Skill `sdlc` - AI-Orchestrated SDLC Pipeline

## Table of Contents
- [0. Setup & Language Policy](#0-setup--language-policy)
- [1. Step 0: Streamlined 3-Question Kickoff](#1-step-0-streamlined-3-question-kickoff)
- [2. Optional Discovery (`Grill-Me` / Phase 0)](#2-optional-discovery-grill-me--phase-0)
- [3. Track `L1 - Fast` (Small Fixes, 1-3 Files)](#3-track-l1---fast-small-fixes-1-3-files)
- [4. Track `L2 - Standard` (Default Feature / Wave)](#4-track-l2---standard-default-feature--wave)
- [5. Track `L3 - Deep` (New Subsystem / Major Architecture)](#5-track-l3---deep-new-subsystem--major-architecture)
- [6. Closeout: `Wiki Sync + 30s Retro`](#6-closeout-wiki-sync--30s-retro)

---

## 0. Setup & Language Policy

You act as the **Orchestrator**. Hold end-to-end context, coordinate scoped workers, enforce Human Gates, and keep durable state in files (never only in chat history).

Before starting any phase, read:
- `AGENTS.md` and `AGENTS.local.md` (if present)
- `references/stack-profile.md` (project stack, paths, verification commands)
- `references/human-gates.md` (gate rules & `OVERRIDE` audit trail)
- `references/orchestrator.md` (Worker Brief, reflection, worktree & tier defaults)
- `references/writing.md` (documentation style, ToC rule, `agentic-os` routing)

**Language Policy:** Communicate with the user in their active conversation language; keep code, DB schemas, API contracts, Mermaid diagrams, commits, and skill templates in English.

---

## 1. Step 0: Streamlined 3-Question Kickoff

For obvious **`L1 - Fast`** tasks (1-3 files, typo, minor bugfix, doc tweak), skip the questionnaire and start directly with a 1-paragraph `SOFT GATE` mini-plan.

For all other tasks, call `ask_question` with these **3 focused questions** (put your recommendation first with `(Recommended)`):

1. **SDLC Track:**
   - `L2 - Standard` - Requirements -> Spec & Plan -> **Independent Plan Review (`HARD GATE`)** -> Implementation -> Final Review (`code+security` + `tests/AC`) -> Wiki Sync & Retro. Best default for features and pipeline waves.
   - `L1 - Fast` - 1-paragraph mini-plan (`SOFT GATE`) -> Implementation -> Targeted Verify.
   - `L3 - Deep` - Separate Tech Design + Design Review -> Spec & Plan + Plan Review -> Implementation -> 3 Parallel Critics -> Wiki Sync & Retro. Best for new subsystems or major architecture shifts.
2. **Discovery (`Grill-Me` / Phase 0):**
   - `Skip Discovery` - business/product goal is already clear; go straight to `Requirements`.
   - `Enable Grill-Me (Phase 0)` - idea is raw/exploratory; run iterative `Grill-Me` questioning (`references/roles/product_manager.md`) to crystallize `00_product_brief.md` (`HARD GATE`) first.
3. **Verification Scope:**
   - `Targeted tests + lint` - run `ruff`/lint and tests covering touched modules only (fast iteration).
   - `Full suite (unit + integration)` - run full unit + Docker integration/E2E suite.

*Subagent model tiers are NOT asked at kickoff; they follow `references/orchestrator.md` (`light` by default on `L1/L2`, `inherit` for `L3` critics).*

---

## 2. Optional Discovery (`Grill-Me` / Phase 0)
Run ONLY if enabled in Step 0:
- Act as a sharp interviewer (`references/roles/product_manager.md`): ask **one focused question at a time** to uncover value, data sources, edge cases, and MoSCoW scope (`Must / Should / Won't Have Now`).
- Write `00_product_brief.md` in the task folder (or add a structured card in `agentic-os/backlog/`).
- **🔴 HARD GATE:** Present brief summary and wait for explicit approval before Phase 1 (`Requirements`).

---

## 3. Track `L1 - Fast` (Small Fixes, 1-3 Files)
1. **Mini-Plan (`🟡 SOFT GATE`):** State goal, files to touch (1-3 files), and verification command in 1 short paragraph.
2. **Implementation:** Execute directly or via 1 scoped worker.
3. **Verify & Done:** Run chosen verification checks and summarize diff.

---

## 4. Track `L2 - Standard` (Default Feature / Wave)

All task artifacts live in the task folder defined in `references/stack-profile.md` (`agentic-os/tasks/000XX_<slug>/`).

1. **Phase 1 - Requirements (`references/roles/analyst.md`):**
   - Write `01_requirements.md` (Goal, Scope IN/OUT, testable Acceptance Criteria `MUST`/`SHOULD`, DoD).
   - **🔴 HARD GATE:** Present concise summary and wait for explicit approval before Phase 2.
2. **Phase 2 - Spec & Plan (`references/roles/architect_planner.md`):**
   - Write `02_spec_and_plan.md` (architecture diagram EN, exact file list, contracts, ordered batches, verification plan).
   - **🟡 SOFT GATE:** Surface 2-3 key technical tradeoffs with your recommendation.
3. **Phase 3 - Independent Plan Review (`references/roles/plan_reviewer.md`):**
   - Launch a **fresh read-only subagent** (`research`) with `references/roles/plan_reviewer.md`, `01_requirements.md`, `02_spec_and_plan.md`, `AGENTS.md`, `stack-profile.md`.
   - Output: `03_plan_review.md` (`APPROVED | NEEDS_REVISION`, `BLOCKER / MAJOR / MINOR`). Fix `BLOCKER/MAJOR` before proceeding.
   - **🔴 HARD GATE:** Present verdict and key findings. **STRICT RULE:** Do NOT start Phase 4 until the user explicitly writes **`выполняй`** (RU) or **`execute`** (EN) (or `OVERRIDE: <reason>` logged to `agentic-os/wiki/decisions.md`).
4. **Phase 4 - Implementation (`references/roles/implementer.md`):**
   - Execute batches (parallel only on disjoint directories; ask user before `Workspace: "share"` if overlapping files).
   - Run chosen verification commands from `references/stack-profile.md`.
5. **Phase 5 - Final Review (`04_final_review.md`):**
   - Launch **2 parallel read-only subagents** against `git diff` + `01_requirements.md`: (a) combined `code_reviewer` + `security_reviewer`, (b) `tester` (`MUST` AC traceability).
   - **🔴 HARD GATE** if any `CRITICAL/HIGH` finding or `MISSING` `MUST` AC.

---

## 5. Track `L3 - Deep` (New Subsystem / Major Architecture)
Same as `L2 - Standard`, except:
- Phase 2 is split into **Tech Design** (`02_tech_design.md`, `🟡 SOFT GATE`) + **Independent Design Review** (`03_design_review.md`, `READY | BLOCKED`, `🔴 HARD GATE` if `BLOCKED`), followed by **Implementation Plan** (`04_implementation_plan.md`) + **Plan Review** (`05_plan_review.md`, `🔴 HARD GATE` for **`выполняй`** / **`execute`**).
- **Phase 5 - Parallel Final Review:** Launch **3 separate read-only critics in parallel** (`code_reviewer`, `security_reviewer`, `tester`) using the `inherit` tier.

---

## 6. Closeout: `Wiki Sync + 30s Retro`
Before marking an `L2` or `L3` task `DONE`:
1. **Wiki & Registry Sync:** Update `agentic-os/tasks/00000_TASKS_INDEX.md` (`DONE`), `agentic-os/wiki/decisions.md` (if architectural decisions changed), `agentic-os/wiki/runbook_scheme1.md` (if CLI/services changed), and `agentic-os/backlog/` (remove/update promoted card).
2. **30-Second Retro:** Briefly check if any rule in `AGENTS.md`, `stack-profile.md`, or a skill caused friction or drifted from reality; propose a 1-line fix if needed.
