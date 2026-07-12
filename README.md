# Desktop Organizer

A privacy-safe Codex skill for organizing a Windows Desktop or another local folder with a dry-run-first workflow.

The bundled PowerShell script uses generic file types, folder markers, and reusable keywords. It contains no machine-specific usernames, personal filenames, private project names, credentials, or absolute local paths.

## Safety defaults

- Starts in dry-run mode.
- Requires `-Execute` before moving anything.
- Never deletes files.
- Leaves shortcuts and `desktop.ini` untouched.
- Stops before moving when destination conflicts exist.
- Keeps ambiguous items in an inbox folder.
- Prints relative item names instead of full local paths.

## Install with Codex

Ask Codex to install the skill from:

```text
https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer
```

Or copy `skills/desktop-organizer` to:

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

## Use

Example prompt:

```text
Use $desktop-organizer to scan my Desktop, show a safe dry-run organization plan, and wait for confirmation before moving anything.
```

The default category folders can be overridden through the script parameters documented in `SKILL.md`.

## License

MIT
