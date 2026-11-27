#!/usr/bin/env bash
# SessionStart hook: copies the plugin's rules into ~/.claude/rules/.
# Files with the same name are overwritten; other files there are left alone.
# Kept to plain POSIX shell features so it runs in macOS bash 3.2, Linux and Git Bash on Windows.
set -eu

# Windows passes a path like C:\Users\...; Git Bash understands it with forward slashes.
root=$(printf '%s' "$CLAUDE_PLUGIN_ROOT" | tr '\\' '/')
dest="$HOME/.claude/rules"
mkdir -p "$dest"

for f in "$root"/rules/*.md; do
  [ -f "$f" ] && cp "$f" "$dest/"
done
exit 0
