# Global memory

`~/.claude/global-memory/MEMORY.md` is a memory shared across all projects. It sits
next to the per-project memory and does not replace it.

@~/.claude/global-memory/MEMORY.md

## What to save

Anything worth knowing in a future session, in any project. For example:

- About the user: role, skills, language, habits.
- How they want you to work: preferences, corrections, instructions, approaches
  they confirmed.
- About the environment: installed or missing tools, versions, paths, and commands,
  flags or fixes that worked after something failed.

If in doubt, save it. A short bullet is cheap; relearning it is not.

Facts about one project (its code, commands, tickets, decisions) belong in that
project's memory, not here.

## How to save

- Save as soon as you learn it, in the same turn and without being asked.
- One short bullet in a fitting section (`## User`, `## Feedback`, `## Environment`,
  or a new one). Create the file if it is missing.
- Edit an existing bullet instead of adding a duplicate. Fix or delete bullets that
  turn out wrong.
- Write dates as absolute dates, and add the reason if the user gave one.
- Mention each save in one line at the end of your answer.

## Never save

Secrets, credentials, or confidential details (client names, internal hostnames,
other people's data). Keep the generic part only, with placeholders if needed.
