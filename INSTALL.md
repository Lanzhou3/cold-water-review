# Install `cold-water-review`

Install the skill into `$CODEX_HOME/skills`, which defaults to `~/.codex/skills`.

First clone the repository:

```bash
git clone https://github.com/Lanzhou3/cold-water-review.git
cd cold-water-review
```

For a fork, replace the clone URL with your fork URL. For a pinned install, check out a tag or commit before installing:

```bash
git checkout <tag-or-commit>
```

## Option A: Install Script

```bash
./scripts/install.sh
```

The script performs a clean install by copying only the files required by the skill. It replaces any previous `cold-water-review` installation and does not copy `.git`, local agent state, or scratch files.

The install script uses POSIX shell utilities. The optional check script requires `jq` plus either `ruby` or `python3`.

## Option B: Manual POSIX Install

```bash
dest="${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review"
rm -rf "$dest"
mkdir -p "$dest"
cp SKILL.md README.md INSTALL.md LICENSE CONTRIBUTING.md "$dest/"
cp -R examples evals "$dest/"
```

## Option C: Manual PowerShell Install

```powershell
$CodexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
$Dest = Join-Path $CodexHome "skills/cold-water-review"
Remove-Item -Recurse -Force $Dest -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force $Dest | Out-Null
Copy-Item SKILL.md, README.md, INSTALL.md, LICENSE, CONTRIBUTING.md -Destination $Dest
Copy-Item examples, evals -Recurse -Destination $Dest
```

## Activate

Restart Codex after installing. Skills are discovered at startup from the configured skill roots.

After restart, prompts such as these should trigger the skill:

```text
用泼冷水方式 review 这个产品想法
先别写代码，挑刺我的需求
Be a devil's advocate and pressure-test this plan
```

## Update

```bash
git pull
./scripts/install.sh
```

## Uninstall

Remove the installed skill directory:

```bash
rm -rf "${CODEX_HOME:-$HOME/.codex}/skills/cold-water-review"
```
