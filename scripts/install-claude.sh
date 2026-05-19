#!/usr/bin/env sh
set -eu

script_dir=$(dirname "$0")
repo_dir=$(CDPATH= cd "$script_dir/.." && pwd)
claude_home=${CLAUDE_HOME:-"$HOME/.claude"}
dest="$claude_home/skills/cold-water-review"
tmp="${dest}.tmp.$$"

cleanup() {
  rm -rf "$tmp"
}
trap cleanup EXIT INT TERM

mkdir -p "$claude_home/skills"
rm -rf "$tmp"
mkdir -p "$tmp"

cp "$repo_dir/SKILL.md" "$tmp/"
cp "$repo_dir/README.md" "$tmp/"
cp "$repo_dir/INSTALL.md" "$tmp/"
cp "$repo_dir/LICENSE" "$tmp/"
cp "$repo_dir/CONTRIBUTING.md" "$tmp/"
cp -R "$repo_dir/examples" "$tmp/"
cp -R "$repo_dir/evals" "$tmp/"

rm -rf "$dest"
mv "$tmp" "$dest"
trap - EXIT INT TERM

printf 'Installed cold-water-review to %s\n' "$dest"
printf 'Restart Claude Code, then invoke /cold-water-review or ask for a cold-water review.\n'
