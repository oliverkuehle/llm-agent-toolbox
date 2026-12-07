# Publishing to oliverkuehle.de

The website is built from the vault. A builder container watches the vault and rebuilds the site a few seconds after any change. **Only notes with `public: true` leave the vault.** Every other note, and every attachment used only by those notes, stays private. Each public note becomes one page and one entry in the list on the homepage. **Never publish notes without explicit permission and confirmation**.

## Properties

| Property    | Type     | Effect                                                                                                                            |
| ----------- | -------- | --------------------------------------------------------------------------------------------------------------------------------- |
| `published` | date     | Sort order (newest first) and the date shown. Always set it. A date alone publishes nothing                                       |
| `ongoing`   | checkbox | Shows "Ongoing" instead of the date and sorts the note to the top of the list                                                     |
| `public`    | checkbox | Must be exactly `true`                                                                                                            |
| `slugs`     | list     | URL. Always a list. The first entry is the page (`about` → `/about`), further entries redirect to it. Default: the `title`       |
| `title`     | text     | **Required**, or the note isn't published. Page title (heading, browser tab, homepage list), and the URL if `slugs` is not set    |

No other property reaches the site: `groups`, `parents`, `aliases`, `dates`, `created` etc. are ignored, and so is the file name.

**Key order:** the vault's usual keys (see SKILL.md).

```yaml
---
groups:
  - "[[writing]]"
dates: []
created: 2026-06-16
modified: 2026-06-16
published: 2026-06-16
public: true
slugs:
  - about
  - ueber-mich
title: About me
---
```

## URLs and titles

- **The file name never reaches the site.** Renaming a note or restructuring the vault doesn't change its page or URL.
- **The URL is the first `slugs` entry, or else the `title`** (`Über X: Y` → `/ueber-x-y`). Once `slugs` is set, the title no longer affects the URL.
- **Without `slugs`, changing `title` changes the URL**, and old links then return 404. Before changing the title of a public note without `slugs`, add its current URL as `slugs`.
- Slugs are lowercased and cleaned automatically: umlauts become `ae`/`oe`/`ue`/`ss`, every run of other characters becomes `-`.
- `slugs: [about]` and `slugs: [now]` are linked from the homepage and aren't repeated in its list. `index` is reserved.

## Body

- Callouts, `[[links]]` and images work. `[[links]]` to public notes become links. For other notes, only the visible text stays.
- `![[image.png]]` and `![alt](Attachments/image.png "Caption")` copy the image to the site. The second form shows the caption.
- `%%comments%%` and `<!-- comments -->` are removed.
- The site also supports `:::columns` / `:::wide` image blocks.

## Build errors

If a note's frontmatter is broken, it has no `title`, or `slugs` isn't a list, that note is skipped. An invalid `published` date makes the whole build fail, and the site stays on the previous version.
