# codex-goal-refiner test notes

This skill is verified with static structure checks plus prompt-level eval cases in `evals/evals.json`.

Manual review criteria:

- The skill triggers for rough `/goal` refinement requests.
- The skill does not tell Codex to implement the refined goal by default.
- Outputs include objective, context, deliverables, requirements, verification, and stop conditions.
- Outputs preserve the user's language and mark assumptions instead of inventing facts.

