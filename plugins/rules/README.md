# rules

Markdown rules in `rules/` that a SessionStart hook copies into `~/.claude/rules/`, so they
apply in every project on every machine where the plugin is installed.

A rule is a Markdown file with optional YAML frontmatter `paths` (a list of globs, e.g.
`paths: ["**/*.py"]`). With `paths` it only applies when Claude works on matching files;
without it, it applies in every session.

- Files with the same name in `~/.claude/rules/` are **overwritten**. Other files there are
  left alone, so a rule removed from the plugin stays until you delete it by hand.
- Edit rules here in the plugin, not in `~/.claude/rules/`: edits there are lost at the next
  session start.
- The copy runs at session start, so a new or changed rule takes effect from the next session.
- Works on macOS, Linux and Windows. On Windows the hook needs `bash` from Git for Windows (Git Bash).
