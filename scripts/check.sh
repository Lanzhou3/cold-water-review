#!/usr/bin/env sh
set -eu

script_dir=$(dirname "$0")
repo_dir=$(CDPATH= cd "$script_dir/.." && pwd -P)
cd "$repo_dir"

if ! command -v jq >/dev/null 2>&1; then
  echo "jq is required to validate evals/evals.json" >&2
  exit 1
fi

jq empty evals/evals.json
jq empty .claude-plugin/marketplace.json
jq empty plugins/cold-water-review/.claude-plugin/plugin.json
jq -e '
  .skill_name == "cold-water-review"
  and (.evals | type == "array" and length > 0)
  and all(.evals[]; (.criteria.must | type == "array" and length > 0)
    and (.criteria.must_not | type == "array")
    and (.assertions | type == "array" and length > 0)
    and all(.assertions[]; (.name | type == "string" and length > 0)
      and (.type | type == "string" and length > 0)
      and (.description | type == "string" and length > 0)))
' evals/evals.json >/dev/null
jq -e '
  .name == "cold-water-review-marketplace"
  and (.plugins | type == "array" and length == 1)
  and .plugins[0].name == "cold-water-review"
  and .plugins[0].source == "./plugins/cold-water-review"
' .claude-plugin/marketplace.json >/dev/null
jq -e '
  .name == "cold-water-review"
  and .license == "MIT"
' plugins/cold-water-review/.claude-plugin/plugin.json >/dev/null

if command -v ruby >/dev/null 2>&1; then
  ruby -e 'require "yaml"; text = File.read("SKILL.md"); match = text.match(/\A---\n(.*?)\n---\n/m) or abort("missing YAML frontmatter"); data = YAML.safe_load(match[1], permitted_classes: [], aliases: false); abort("frontmatter missing name") unless data["name"].to_s.strip != ""; abort("frontmatter missing description") unless data["description"].to_s.strip != ""'
elif command -v python3 >/dev/null 2>&1; then
  python3 -c 'import re, sys; text=open("SKILL.md", encoding="utf-8").read(); m=re.match(r"---\n(.*?)\n---\n", text, re.S); assert m, "missing YAML frontmatter"; lines=m.group(1).splitlines(); keys={}; current=None
for line in lines:
    if not line.strip() or line.startswith(" "):
        continue
    if ":" in line:
        key, value = line.split(":", 1)
        keys[key.strip()] = value.strip()
assert keys.get("name"), "frontmatter missing name"
assert "description" in keys, "frontmatter missing description"'
else
  echo "ruby or python3 is required to validate SKILL.md frontmatter" >&2
  exit 1
fi

sh -n scripts/install.sh
sh -n scripts/install-claude.sh
sh -n scripts/check.sh

cmp -s SKILL.md plugins/cold-water-review/skills/cold-water-review/SKILL.md

if command -v claude >/dev/null 2>&1; then
  claude plugin validate . >/dev/null
  claude plugin validate plugins/cold-water-review >/dev/null
fi

tmp_home=${TMPDIR:-/tmp}/cold-water-review-check-home.$$
tmp_claude_home=${TMPDIR:-/tmp}/cold-water-review-check-claude-home.$$
cleanup() {
  rm -rf "$tmp_home"
  rm -rf "$tmp_claude_home"
}
trap cleanup EXIT INT TERM

CODEX_HOME="$tmp_home" ./scripts/install.sh >/dev/null
CLAUDE_HOME="$tmp_claude_home" ./scripts/install-claude.sh >/dev/null

installed="$tmp_home/skills/cold-water-review"
claude_installed="$tmp_claude_home/skills/cold-water-review"
test -f "$installed/SKILL.md"
test -f "$installed/README.md"
test -f "$installed/INSTALL.md"
test -f "$installed/LICENSE"
test -f "$installed/CONTRIBUTING.md"
test -f "$installed/examples/prompts.md"
test -f "$installed/evals/evals.json"
test -f "$installed/evals/README.md"
test -f "$installed/evals/results-template.md"
test -f "$claude_installed/SKILL.md"
test -f "$claude_installed/README.md"
test -f "$claude_installed/INSTALL.md"
test -f "$claude_installed/LICENSE"
test -f "$claude_installed/CONTRIBUTING.md"
test -f "$claude_installed/examples/prompts.md"
test -f "$claude_installed/evals/evals.json"
test -f "$claude_installed/evals/README.md"
test -f "$claude_installed/evals/results-template.md"

if find "$installed" \( -name .git -o -name .codex -o -name .agents -o -name '*.log' \) | grep . >/dev/null; then
  echo "Install contains ignored local state" >&2
  exit 1
fi

if find "$claude_installed" \( -name .git -o -name .codex -o -name .agents -o -name '*.log' \) | grep . >/dev/null; then
  echo "Claude Code install contains ignored local state" >&2
  exit 1
fi

if find README.md INSTALL.md SKILL.md CONTRIBUTING.md evals examples scripts .claude-plugin plugins .github -type f ! -path scripts/check.sh -exec grep -n -F "$repo_dir" {} + | grep . >/dev/null; then
  echo "Found current local repository path in publishable files" >&2
  exit 1
fi

gh_placeholder="<your-github"'-user>'
todo_marker="TO""DO"
fixme_marker="FIX""ME"
marker_pattern="$gh_placeholder|$todo_marker|$fixme_marker"

if find README.md INSTALL.md SKILL.md CONTRIBUTING.md evals examples scripts .claude-plugin plugins .github -type f ! -path scripts/check.sh -exec grep -n -E "$marker_pattern" {} + | grep . >/dev/null; then
  echo "Found placeholder or unresolved work marker" >&2
  exit 1
fi

echo "Local checks passed."
