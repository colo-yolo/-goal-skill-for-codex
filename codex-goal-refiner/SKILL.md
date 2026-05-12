---
name: codex-goal-refiner
description: Use when a user wants to turn a rough idea, task request, feature wish, bug report, research need, document job, or Chinese/English free-form instruction into a stronger Codex /goal objective or goal-ready prompt.
---

# Codex Goal Refiner

## Purpose

Convert a user's rough request into a precise objective for Codex `/goal`: clear deliverables, boundaries, acceptance checks, verification evidence, and stopping conditions.

Use this skill to refine the instruction itself. Do not start implementing the refined goal unless the user explicitly asks you to proceed.

## Core Principle

A good `/goal` objective tells Codex what outcome to achieve and how to know it is genuinely done. It should preserve the user's intent, remove ambiguity, and make verification concrete.

## Inputs To Extract

Scan the user's request for:

| Input | What To Capture |
|---|---|
| Outcome | The real-world result the user wants, not just the first action mentioned |
| Artifact | Files, code, docs, reports, commands, tests, screenshots, or summaries to produce |
| Scope | In-scope and out-of-scope work, including directories or systems to avoid |
| Constraints | Language, framework, style, date, budget, safety, privacy, non-destructive rules |
| Quality bar | Accuracy, completeness, formatting, UX, performance, compatibility, citations |
| Verification | Commands, checks, audits, review steps, or manual evidence that prove completion |
| Interaction | Whether to ask clarifying questions first or proceed with stated assumptions |

## Refinement Workflow

1. Restate the user's intent in one sentence.
2. Identify missing critical information. Ask at most three short questions only if the ambiguity would change the work or risk wasting time.
3. If questions are optional, proceed with explicit assumptions instead of blocking.
4. Produce a goal-ready objective using the template below.
5. Add a short "Why this is better for `/goal`" note when useful, focusing on verification and boundaries.

## Goal-Ready Template

Use this structure by default:

```markdown
/goal
Objective: [Concrete outcome in one sentence.]

Context:
- [Relevant background, current state, source material, audience, or environment.]

Deliverables:
- [Specific artifact 1.]
- [Specific artifact 2.]

Requirements:
- [Functional/content requirement.]
- [Quality or style requirement.]
- [Constraint or boundary.]

Verification:
- [Command, inspection step, or evidence required.]
- [Completion audit requirement: map every explicit requirement to evidence.]

Stop Conditions:
- Stop when all deliverables are produced, verification passes, and unresolved assumptions or risks are reported.
```

If the user is not literally invoking `/goal`, omit the `/goal` line and label it `Goal-ready prompt:`.

## Quality Checklist

Before returning the refined prompt, check:

- The objective is outcome-based, not a vague action like "help me" or "optimize this".
- Deliverables are concrete enough that Codex can inspect the workspace and know what changed.
- Requirements preserve the user's wording where it matters, especially domain terms, names, languages, and dates.
- Verification is not only "looks good"; it names commands, evidence, review steps, or an audit.
- The prompt includes boundaries for risky actions such as deletion, installation, network calls, commits, purchases, or external publishing.
- The stop condition defines when Codex should mark the goal complete.

## Clarifying Questions

Ask only when the answer changes the actual objective. Prefer multiple choice questions.

Good questions:
- "Should the skill be installed into `~/.codex/skills` now, or should I leave it as a workspace artifact for review first?"
- "Is the output for a human reader, an automated pipeline, or both?"
- "Should verification require running tests, manual inspection, or both?"

Avoid questions that merely delay useful refinement. If reasonable defaults exist, state them as assumptions.

## Handling Vague Requests

When the user gives a very short request, produce a usable first draft plus assumptions:

```markdown
Assumptions:
- [Assumption 1.]
- [Assumption 2.]

Refined goal:
...

Open questions:
- [Only questions that would materially change the goal.]
```

## Common Patterns

| Rough Request | Better `/goal` Focus |
|---|---|
| "帮我做个网页" | Define audience, first screen, core workflow, assets, responsive checks, dev server URL |
| "修复这个 bug" | Reproduce symptom, add regression test, implement fix, run targeted and relevant full tests |
| "总结这篇论文" | Identify source, audience, required sections, citation style, factual verification |
| "优化代码" | Define measurable target: readability, performance, security, architecture, test coverage |
| "把我的话细化成 goal" | Preserve intent, add deliverables, requirements, verification, stop conditions |

## Output Style

Respond in the user's language unless they request otherwise. Keep the refined prompt directly reusable: avoid long meta-explanations before the prompt. If the input is Chinese, produce fluent Chinese with exact technical tokens preserved.

Do not invent facts, files, commands, or external requirements. When uncertain, mark assumptions clearly.

