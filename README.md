# Cold Water Review

`cold-water-review` is a Codex and Claude Code skill for adversarial review before meaningful commitments. It helps the assistant stop polite agreement, pressure-test weak assumptions, and recommend the smallest useful de-risking step before the user spends serious time, money, reputation, or engineering effort.

## When To Use

Use this skill when the user asks for critique such as:

- "泼冷水", "挑刺", "反驳我", "哪里会崩"
- "devil's advocate", "pressure test", "roast this plan"
- "validate this idea", "should I do this", or "what am I missing" when they want skepticism or the decision has meaningful cost
- "before writing code" when they are asking whether a requirement or design is ready to build

Do not use it for ordinary translation, neutral explanation, routine implementation, or encouragement-only requests.

## Install For Codex

Clone this repository and run the Codex install script:

```bash
git clone https://github.com/Lanzhou3/cold-water-review.git
cd cold-water-review
./scripts/install.sh
```

For forks, replace the URL with your fork. For reproducible installs, check out a tag or commit before running the install script:

```bash
git checkout <tag-or-commit>
./scripts/install.sh
```

The script performs a clean install by copying only the skill files and bundled resources into `${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review`. It does not copy `.git` or local agent state.

Manual POSIX install:

```bash
dest="${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review"
rm -rf "$dest"
mkdir -p "$dest"
cp SKILL.md README.md INSTALL.md LICENSE CONTRIBUTING.md "$dest/"
cp -R examples evals "$dest/"
```

Manual PowerShell install:

```powershell
$CodexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
$Dest = Join-Path $CodexHome "skills/cold-water-review"
Remove-Item -Recurse -Force $Dest -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $Dest | Out-Null
Copy-Item SKILL.md, README.md, INSTALL.md, LICENSE, CONTRIBUTING.md -Destination $Dest
Copy-Item examples, evals -Recurse -Destination $Dest
```

Restart Codex after installation so it can discover the skill. To verify discovery, start a new Codex session and ask:

```text
用泼冷水方式 review 这个产品想法
```

To update, pull the latest repository changes and run `./scripts/install.sh` again. To uninstall, remove `${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review`.

## Install For Claude Code

Preferred marketplace install:

```text
/plugin marketplace add Lanzhou3/cold-water-review
/plugin install cold-water-review@cold-water-review-marketplace
/reload-plugins
```

After installation, invoke the skill explicitly with:

```text
/cold-water-review:cold-water-review 用泼冷水方式 review 这个产品想法
```

Claude Code plugins namespace skills by plugin name, so the installed plugin skill is exposed as `/cold-water-review:cold-water-review`.

You can also use the plugin CLI outside the interactive slash-command UI:

```bash
claude plugin marketplace add Lanzhou3/cold-water-review
claude plugin install cold-water-review@cold-water-review-marketplace
```

Claude Code user skills live under `${CLAUDE_HOME:-$HOME/.claude}/skills`. Install this skill with:

```bash
git clone https://github.com/Lanzhou3/cold-water-review.git
cd cold-water-review
./scripts/install-claude.sh
```

For forks or pinned versions, replace the clone URL and optionally check out a tag or commit before installing:

```bash
git checkout <tag-or-commit>
./scripts/install-claude.sh
```

The Claude Code install script performs the same clean allowlist copy as the Codex script, but targets `${CLAUDE_HOME:-$HOME/.claude}/skills/cold-water-review`.

Restart Claude Code after installation. You can let Claude Code select the skill from the prompt, or explicitly invoke it with:

```text
/cold-water-review 用泼冷水方式 review 这个产品想法
```

To update, pull the latest repository changes and run `./scripts/install-claude.sh` again. To uninstall, remove `${CLAUDE_HOME:-$HOME/.claude}/skills/cold-water-review`.

## Example Prompts

```text
用泼冷水方式 review 这个产品想法
先别写代码，挑刺我的需求
Be a devil's advocate and pressure-test this migration plan
我已经决定做了，不要继续反驳，帮我列风险可控的执行清单
```

More examples are in [examples/prompts.md](examples/prompts.md).

## What It Produces

The skill chooses the smallest useful intensity:

- Light review for quick sanity checks.
- Standard review for normal product, technical, requirement, or decision critique.
- Deep review for high-stakes, launch/readiness, or meaningful blast-radius decisions.

It also includes specialized modes for requirement clarification, technical design criticism, product/business skepticism, market graveyard analysis, and future-regret letters.

## Evaluation

Evaluation cases live in [evals/evals.json](evals/evals.json). They cover positive triggers, non-trigger cases, mode selection, and the transition from critique to risk-aware execution after the user has already chosen a direction.

Run local publication checks with:

```bash
./scripts/check.sh
```

The check script requires `jq` plus either `ruby` or `python3`. It validates the eval JSON, `SKILL.md` frontmatter, shell syntax, clean Codex and Claude Code installation, and obvious local-state leakage.

See [evals/README.md](evals/README.md) for the manual review procedure, acceptance criteria, and result-recording template.

## Contributing

Contributions should preserve the skill's core boundary: direct skepticism without abuse, and evidence-seeking critique without invented facts. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT. See [LICENSE](LICENSE).
