# Human Approval Gates

AI proposes, human approves. Gates stop the pipeline only where mistakes are expensive to reverse or touch security, auth, data models, or product scope.

## Gate Levels

| Level | Symbol | Behavior |
|---|---|---|
| **HARD** | 🔴 | Pipeline stops. Cannot proceed without the explicit trigger keyword `выполняй` (or `execute` / `OVERRIDE: [reason]`). |
| **SOFT** | 🟡 | AI presents recommendation and defaults; human can redirect or confirm quickly. |
| **INFO** | 🟢 | AI executes autonomously and logs a short summary. |

## Strict Trigger Rule for 🔴 HARD GATE (No Implicit Approval)
- **NEVER infer approval** from discussion, follow-up questions, praise, or requests to update docs/plans (e.g. "а да, ещё сделай md-файл", "good idea", "let's also add X").
- On every `🔴 HARD GATE` (especially before **Phase 4: Implementation**), the agent MUST remain stopped until the user explicitly writes the trigger keyword matching the conversation language: **`выполняй`** (Russian) or **`execute`** (English), or `OVERRIDE: <reason>`.
- If the user replies with questions, comments, or plan edits without that keyword: answer/update docs only, do NOT start coding or the next phase, and explicitly re-prompt in the active language:
  - Russian: *"Жду команду `выполняй`, чтобы перейти к <следующей фазе>."*
  - English: *"Waiting for the keyword `execute` to proceed to <next phase>."*

## Standard Gate Format

```text
---
🔴 HUMAN GATE: <Gate Name>

Decision needed: <one sentence>
AI recommendation: <option> because <reason>

Options:
A) <Option A> - <tradeoff>
B) <Option B> - <tradeoff>
C) Custom input

Blocked until resolved: <next phase>
---
```

## Emergency Override
The user can override any gate by replying `OVERRIDE: <reason>`.
The orchestrator MUST append an entry (date, task ID, gate name, reason) to `agentic-os/wiki/decisions.md` before proceeding.
