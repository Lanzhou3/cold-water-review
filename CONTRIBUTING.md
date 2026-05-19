# Contributing

Thanks for improving `cold-water-review`.

## Review Principles

Changes should preserve these properties:

- The skill should be skeptical, not abusive.
- It should separate unsupported claims from false claims.
- It should ask only blocking questions and convert lesser unknowns into stated assumptions.
- It should prefer the smallest useful de-risking test over exhaustive pessimism.
- It should stop arguing once the user has chosen a direction and switch to risk-aware execution.

## Change Checklist

Before opening a pull request:

1. Update `SKILL.md` only when the behavior or trigger boundary changes.
2. Add or update examples in `examples/prompts.md` when a new mode or edge case is introduced.
3. Add or update cases in `evals/evals.json` for trigger changes, non-trigger cases, or mode-selection changes.
4. Run the manual evaluation process in `evals/README.md`.
5. Attach a completed copy of `evals/results-template.md` to the pull request or summarize the same fields in the PR body when the change affects trigger behavior, output format, or review modes.
6. Confirm `INSTALL.md` still works without machine-specific paths and that both Codex and Claude Code installers avoid copying `.git`, `.codex`, `.agents`, or scratch files into the installed skill.
7. If model-output evaluation cannot be run because of local policy, state that explicitly and include the local checks that were run instead.
8. Keep the root `SKILL.md` and `plugins/cold-water-review/skills/cold-water-review/SKILL.md` in sync; `./scripts/check.sh` enforces this for Claude Code marketplace distribution.

At minimum, run:

```bash
./scripts/check.sh
```

The same check runs in GitHub Actions on pull requests and pushes to `main`.

## Pull Request Expectations

Each pull request should include:

- A short description of the behavioral change.
- The affected trigger or mode, if any.
- Evaluation evidence for the changed behavior.
- Any documentation updates needed for installation, examples, or contribution flow.

Issues and pull requests should be judged against the skill's purpose, not personal taste about tone. A sharper sentence is acceptable when it improves judgment; an insulting sentence is not.

## Style

Use direct language, but do not add insults, theatrics, or fake certainty. If a critique depends on current market, legal, pricing, competitor, or model-behavior facts, the skill should instruct the assistant to verify or label the point as unverified.
