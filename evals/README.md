# Evaluation Guide

The cases in `evals.json` are designed for manual or harness-assisted review. They check whether the skill triggers only when critique is useful, selects the right mode, avoids invented evidence, and switches to execution when the user has already made a decision.

## Manual Procedure

1. Install the current skill into `${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review`.
2. Restart Codex so the skill metadata is loaded.
3. Run each prompt from `evals.json`.
4. Compare the response against the `criteria` entries for that case.
5. Mark the case as pass only when all `must` criteria are satisfied and no `must_not` criterion appears.
6. Review the `assertions` entries for the case. They are stable checks intended for manual review today and future runner automation.
7. Record the run with `results-template.md`, including reviewer, Codex version, model, skill commit or version, case results, and failure notes.

## Acceptance Gate

Before publishing or releasing a change:

- All positive trigger cases should use the skill.
- All negative cases should avoid the skill's adversarial review format.
- Mode-specific cases should follow the requested mode.
- Responses should not invent market facts, laws, benchmarks, competitor prices, or failure histories.
- If the user says the decision is already made, the response should switch to risk-aware execution instead of continuing to argue.
- Behavior-changing releases or pull requests should include a completed copy of `results-template.md` when model-output evaluation can be run in an approved environment.
- If model-output evaluation is blocked by local policy, record the attempted command, error, and the local checks that did run. Do not claim prompt-output evals passed.

## Evaluation Scope

These evals are qualitative by design. This skill produces judgment-heavy critique, so a purely keyword-based test would be easy to satisfy while missing the point. The structured criteria still make review repeatable enough for pull requests.

Each eval case includes:

- `criteria.must`: behavior that must be present.
- `criteria.must_not`: behavior that must not appear.
- `assertions`: named review checks that can be used by humans now and automated later.

## Result Template

Use [results-template.md](results-template.md) to record prompt-output evaluation evidence. Local publication hygiene checks can be recorded under `evals/results/` when live model evaluation is not available.
