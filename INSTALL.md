# Install `cold-water-review`

Install the skill into Codex or Claude Code. Both installers perform a clean allowlist copy and avoid copying `.git`, local agent state, or scratch files.

First clone the repository:

```bash
git clone https://github.com/Lanzhou3/cold-water-review.git
cd cold-water-review
```

For a fork, replace the clone URL with your fork URL. For a pinned install, check out a tag or commit before installing:

```bash
git checkout <tag-or-commit>
```

## Codex Option A: Install Script

```bash
./scripts/install.sh
```

The Codex script installs into `${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review` and replaces any previous `cold-water-review` installation.

The install script uses POSIX shell utilities. The optional check script requires `jq` plus either `ruby` or `python3`.

## Codex Option B: Manual POSIX Install

```bash
dest="${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review"
rm -rf "$dest"
mkdir -p "$dest"
cp SKILL.md README.md INSTALL.md LICENSE CONTRIBUTING.md "$dest/"
cp -R examples evals "$dest/"
```

## Codex Option C: Manual PowerShell Install

```powershell
$CodexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
$Dest = Join-Path $CodexHome "skills/cold-water-review"
Remove-Item -Recurse -Force $Dest -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $Dest | Out-Null
Copy-Item SKILL.md, README.md, INSTALL.md, LICENSE, CONTRIBUTING.md -Destination $Dest
Copy-Item examples, evals -Recurse -Destination $Dest
```

## Claude Code Option A: Marketplace Install

Inside Claude Code:

```text
/plugin marketplace add Lanzhou3/cold-water-review
/plugin install cold-water-review@cold-water-review-marketplace
/reload-plugins
```

Then invoke the installed plugin skill with:

```text
/cold-water-review:cold-water-review 用泼冷水方式 review 这个产品想法
```

From a shell:

```bash
claude plugin marketplace add Lanzhou3/cold-water-review
claude plugin install cold-water-review@cold-water-review-marketplace
```

Claude Code plugins namespace skills by plugin name, so this marketplace install exposes `/cold-water-review:cold-water-review`.

## Claude Code Option B: User Skill Install Script

```bash
./scripts/install-claude.sh
```

The Claude Code script installs into `${CLAUDE_HOME:-$HOME/.claude}/skills/cold-water-review` and replaces any previous `cold-water-review` installation.

## Claude Code Option C: Manual POSIX User Skill Install

```bash
dest="${CLAUDE_HOME:-$HOME/.claude}/skills/cold-water-review"
rm -rf "$dest"
mkdir -p "$dest"
cp SKILL.md README.md INSTALL.md LICENSE CONTRIBUTING.md "$dest/"
cp -R examples evals "$dest/"
```

## Claude Code Option D: Manual PowerShell User Skill Install

```powershell
$ClaudeHome = if ($env:CLAUDE_HOME) { $env:CLAUDE_HOME } else { Join-Path $HOME ".claude" }
$Dest = Join-Path $ClaudeHome "skills/cold-water-review"
Remove-Item -Recurse -Force $Dest -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $Dest | Out-Null
Copy-Item SKILL.md, README.md, INSTALL.md, LICENSE, CONTRIBUTING.md -Destination $Dest
Copy-Item examples, evals -Recurse -Destination $Dest
```

## Activate In Codex

Restart Codex after installing. Skills are discovered at startup from the configured skill roots.

After restart, prompts such as these should trigger the skill:

```text
用泼冷水方式 review 这个产品想法
先别写代码，挑刺我的需求
Be a devil's advocate and pressure-test this plan
```

## Activate In Claude Code

If installed through the plugin marketplace, run `/reload-plugins`, then invoke:

```text
/cold-water-review:cold-water-review 用泼冷水方式 review 这个产品想法
```

If installed as a direct user skill under `~/.claude/skills`, restart Claude Code. Then either ask naturally for a cold-water review or invoke the skill explicitly:

```text
/cold-water-review 用泼冷水方式 review 这个产品想法
```

## Update

For Codex:

```bash
git pull
./scripts/install.sh
```

For Claude Code:

```bash
git pull
./scripts/install-claude.sh
```

## Uninstall

Remove the installed Codex skill directory:

```bash
rm -rf "${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review"
```

Remove the installed Claude Code skill directory:

```bash
rm -rf "${CLAUDE_HOME:-$HOME/.claude}/skills/cold-water-review"
```
