# llm-agent-toolbox

My instructions, skills and hooks. For sharing and versioning purposes.

Currently this repo is setup as a [Claude Code plugin marketplace](https://code.claude.com/docs/en/plugin-marketplaces).

## Plugins

| Plugin               | For                                                                            |
| -------------------- | -------------------------------------------------------------------------------|
| `obsidian-personal`  | Conventions, parent suggestions and publishing for my personal Obsidian vault  |
| `obsidian-work`      | Conventions and parent suggestions for my work Obsidian vault                  |
| `zotero`             | Search, read and organise a Zotero library with `zotero-cli`                   |
| `rules`              | Copies agent instructions into `~/.claude/rules/`                              |
| `mattpocock-curated` | Subset of [Matt Pocock's skills](https://github.com/mattpocock/skills)         |

## Install

```
/plugin marketplace add https://github.com/oliverkuehle/llm-agent-toolbox.git
/plugin install <plugin>@llm-agent-toolbox
```

## Update

Installed plugins are copied into a cache. To make edits take effect immediately:

```
/plugin marketplace update llm-agent-toolbox
```

Bump `version` in the plugin's `.claude-plugin/plugin.json` when changing a plugin.

## Layout

```
.claude-plugin/marketplace.json     lists the plugins
plugins/<plugin>/
├── .claude-plugin/plugin.json      plugin manifest
├── hooks/hooks.json                hooks (e.g. SessionStart), optional
├── scripts/                        scripts the hooks run
└── skills/<skill>/
```

## Contributing

`obsidian-parents` and its `topic_index.js` are identical in both Obsidian plugins. Change them in both. The script runs via `obsidian eval`, so Obsidian must be running.

## License

[MIT](LICENSE). Third-party skills keep their own license and credits, see each plugin's `CREDITS.md`.