# Local Publication Check

## Run Metadata

- Date: 2026-05-18
- Reviewer: Codex
- Codex version: v0.130.0 observed from `codex exec`
- Model: not used for prompt-output scoring
- Skill commit or version: pre-publication working tree
- Installation method: temporary `CODEX_HOME` with `./scripts/install.sh`

## Summary

- Total local checks: 13
- Passed: 13
- Failed: 0
- Blocked: 1

## Local Checks

| Check | Result | Evidence |
| --- | --- | --- |
| `evals/evals.json` parses as JSON | Pass | `jq empty evals/evals.json` exited 0 |
| Claude Code marketplace manifest parses as JSON | Pass | `jq empty .claude-plugin/marketplace.json` exited 0 |
| Claude Code plugin manifest parses as JSON | Pass | `jq empty plugins/cold-water-review/.claude-plugin/plugin.json` exited 0 |
| Claude Code marketplace validates | Pass | `claude plugin validate .` exited 0 |
| Claude Code plugin validates | Pass | `claude plugin validate plugins/cold-water-review` exited 0 |
| `SKILL.md` frontmatter parses as YAML | Pass | Ruby YAML parser loaded the frontmatter successfully |
| Install script parses as shell | Pass | `sh -n scripts/install.sh` exited 0 |
| Check script parses as shell | Pass | `sh -n scripts/check.sh` exited 0 |
| Clean install succeeds | Pass | `CODEX_HOME=<temporary-check-home> ./scripts/install.sh` exited 0 |
| Claude Code clean install succeeds | Pass | `CLAUDE_HOME=<temporary-check-home> ./scripts/install-claude.sh` exited 0 |
| Install output contains required skill files | Pass | Installed tree contained `SKILL.md`, docs, examples, and eval resources |
| Claude Code install output contains required skill files | Pass | Installed tree contained `SKILL.md`, docs, examples, and eval resources |
| Install output excludes local state | Pass | No `.git`, `.codex`, `.agents`, or `*.log` files were present in installed tree |
| Staged publication files pass Git whitespace check | Pass | `git diff --cached --check` equivalent against the staging index exited 0 |

## Prompt-Output Evaluation Status

Live prompt-output scoring was attempted with:

```bash
CODEX_HOME=<temporary-eval-home> codex exec --cd <temporary-eval-home> --skip-git-repo-check --ephemeral --sandbox read-only --output-last-message <temporary-eval-home>/eval6.txt '把这段话翻译成英文：我们将在明天发布新版本，感谢大家的支持。'
```

The first run exposed an invalid YAML frontmatter issue in `SKILL.md`; that issue was fixed by converting `description` to a folded YAML scalar. A second run loaded the skill without the YAML error, then failed because sandboxed network access to the OpenAI API was blocked. Escalated network execution was rejected by policy because it would send local project content to an external API.

No prompt-output pass claim is made in this record.

## Release Decision

- Verdict: pass for local publication hygiene; prompt-output eval blocked by environment policy
- Reviewer notes: This record is sufficient for repository hygiene and install packaging. Behavior-changing pull requests should include prompt-output evaluation evidence when the reviewer can run model calls under an approved environment.
