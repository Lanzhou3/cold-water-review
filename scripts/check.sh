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

if ! command -v ruby >/dev/null 2>&1; then
  echo "ruby is required to validate SKILL.md YAML frontmatter" >&2
  exit 1
fi

ruby -e 'require "yaml"; text = File.read("SKILL.md"); match = text.match(/\A---\n(.*?)\n---\n/m) or abort("missing YAML frontmatter"); data = YAML.safe_load(match[1], permitted_classes: [], aliases: false); abort("frontmatter missing name") unless data["name"].to_s.strip != ""; abort("frontmatter missing description") unless data["description"].to_s.strip != ""'

sh -n scripts/install.sh
sh -n scripts/check.sh

tmp_home=${TMPDIR:-/tmp}/cold-water-review-check-home.$$
cleanup() {
  rm -rf "$tmp_home"
}
trap cleanup EXIT INT TERM

CODEX_HOME="$tmp_home" ./scripts/install.sh >/dev/null

installed="$tmp_home/skills/cold-water-review"
test -f "$installed/SKILL.md"
test -f "$installed/README.md"
test -f "$installed/INSTALL.md"
test -f "$installed/LICENSE"
test -f "$installed/CONTRIBUTING.md"
test -f "$installed/examples/prompts.md"
test -f "$installed/evals/evals.json"
test -f "$installed/evals/README.md"
test -f "$installed/evals/results-template.md"

if find "$installed" \( -name .git -o -name .codex -o -name .agents -o -name '*.log' \) | grep . >/dev/null; then
  echo "Install contains ignored local state" >&2
  exit 1
fi

if find README.md INSTALL.md SKILL.md CONTRIBUTING.md evals examples scripts -type f ! -path scripts/check.sh -exec grep -n -F "$repo_dir" {} + | grep . >/dev/null; then
  echo "Found current local repository path in publishable files" >&2
  exit 1
fi

gh_placeholder="<your-github"'-user>'
todo_marker="TO""DO"
fixme_marker="FIX""ME"
marker_pattern="$gh_placeholder|$todo_marker|$fixme_marker"

if find README.md INSTALL.md SKILL.md CONTRIBUTING.md evals examples scripts -type f ! -path scripts/check.sh -exec grep -n -E "$marker_pattern" {} + | grep . >/dev/null; then
  echo "Found placeholder or unresolved work marker" >&2
  exit 1
fi

echo "Local checks passed."
