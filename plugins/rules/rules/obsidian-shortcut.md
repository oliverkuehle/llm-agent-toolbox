# `ob:` shortcut

The prefix `ob:` (or `obsidian:`) tells you to search an Obsidian vault for notes. Two forms are supported:

| Form | Vault searched |
| --- | --- |
| `ob:<terms>` | The default vault |
| `ob:<vault>:<terms>` | The vault named `<vault>` |

## Rules

- Always start by running `obsidian vaults` to get the names and paths of the available vaults, even if no vault is specified.
- If a vault is named, verify it against that list, then target it with `vault=<vault>` or by its path.
- If no vault is named, or the vault segment is empty (`ob::<terms>`), use the default vault.
- If the named vault does not exist, stop and report it. Do not fall back to the default vault.
- For each term, look for a note with that filename (`omakase` → `Omakase.md`).
