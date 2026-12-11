---
name: init-sdlc
description: Interactive onboarding wizard to configure SDLC OS for a new or existing project (topology, language mode, product goal, active skills, AGENTS.local.md policy, and git hooks). Use whenever the user asks to initialize or set up SDLC OS ("initialize SDLC OS", "init sdlc", "setup SDLC").
---

# Skill `init-sdlc` - Project Onboarding Wizard

## Table of Contents
- [1. Objective](#1-objective)
- [2. Step 1 - Workspace Inspection](#2-step-1---workspace-inspection)
- [3. Step 2 - Process Onboarding Questionnaire](#3-step-2---process-onboarding-questionnaire)
- [4. Step 3 - Apply Configuration](#4-step-3---apply-configuration)

---

## 1. Objective

Configure `SDLC OS` for the current project **before** starting feature work. Focus on process, language, topology, and product context rather than guessing implementation details.

---

## 2. Step 1 - Workspace Inspection

Before asking questions, inspect the current directory and parent directory (read-only):
- Are there sibling code directories/repos next to this folder (e.g. `../backend`, `../frontend`), or is application code inside this same repo?
- Are there existing docs (`README.md`, `docs/`)?

---

## 3. Step 2 - Process Onboarding Questionnaire

Ask the user concisely (group into 1-2 short turns or `ask_question`, never overwhelm):

1. **Topology:**
   - `Multi-Repo Hub (Recommended)` - `sdlc-os` is a separate hub repo; ask for relative paths to target code repos (e.g. `../api`, `../web`).
   - `Embedded` - code and `agentic-os/` live in the same repository (`.`).
2. **Language Mode:**
   - `RU Docs + EN Code` - Russian for chat & `agentic-os/` docs; strictly English for code, schemas, commits, PRs.
   - `RU Chat + EN Project` - Russian for chat only; **all** `agentic-os/` docs (`wiki/`, `backlog/`, `tasks/`), code, comments, commits, and PRs strictly in English (no Russian text in repo files).
   - `EN Only` - strictly English everywhere (chat, docs, code, skills); Russian terms and `technical-writing` (GOST) are removed.
3. **Product Goal & Invariants:**
   - 2-3 sentences about what the project does, its target users, and 2-4 non-negotiable architectural/security rules.
4. **Active Skills & SDLC Strictness:**
   - Keep `sdlc` (`L1/L2/L3` + `Grill-Me` + `Plan Review`).
   - Toggle optional skills: `pr-review` (yes/no), `hotfix` (yes/no), `technical-writing` (GOST R 58049-2017 - only available in `RU Docs + EN Code`).
   - Verification commands (optional now or auto-detected per target repo) for `stack-profile.md`.
5. **`AGENTS.local.md` Git Policy:**
   - Personal repo (commit `AGENTS.local.md` to Git) vs Team repo (uncomment `AGENTS.local.md` in `.gitignore`).

---

## 4. Step 3 - Apply Configuration

1. Update `AGENTS.md` with project name, topology, language mode, and invariants.
2. Update `.agents/skills/sdlc/references/stack-profile.md` with target repository paths and verification commands.
3. Populate `agentic-os/wiki/index.md` with the project overview and goals, and optionally seed initial cards in `agentic-os/backlog/now/` (`0001_<slug>.md`).
4. **Language Enforcement:**
   - If `RU Chat + EN Project` or `EN Only` was chosen: keep all repository files strictly in English and **delete** `.agents/skills/technical-writing/`.
   - If `RU Docs + EN Code` was chosen: localize `agentic-os/` docs into Russian and optionally add the Russian `HARD GATE` trigger keyword alongside `execute`.
5. **Skill Pruning:** Delete any optional skill directories the user turned off (`pr-review/`, `hotfix/`, `technical-writing/`).
6. Create `AGENTS.local.md` from `AGENTS.local.md.example` (and update `.gitignore` if team repo).
7. Run `.agents/scripts/setup_hooks.sh` (if `.git/` exists) and `.agents/scripts/check_toc.sh` to verify clean setup.
8. Ask the user whether to keep or remove `.agents/skills/init-sdlc/` now that onboarding is complete.
