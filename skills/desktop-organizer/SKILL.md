---
name: desktop-organizer
description: Safely scan, plan, and organize a Windows Desktop or another local folder into purpose-based categories. Use when Codex needs to tidy, classify, group, or archive local files while preserving data, showing a dry-run first, skipping shortcuts, preventing overwrites, and waiting for confirmation before moving anything.
---

# Desktop Organizer

## Core contract

Organize local files conservatively and reversibly:

1. Inspect the selected folder without changing it.
2. Generate and present a dry-run move plan.
3. Wait for explicit user confirmation.
4. Run with `-Execute` only after confirmation.
5. Verify and report moved, skipped, conflicting, and failed items.

Never delete files, overwrite destinations, follow uncertain guesses, or terminate processes. Leave `.lnk`, `.url`, and `desktop.ini` untouched. Put ambiguous items in the inbox category.

## Bundled script

Run the default dry-run:

```powershell
$script = Join-Path $env:USERPROFILE '.codex\skills\desktop-organizer\scripts\desktop-organizer.ps1'
powershell -ExecutionPolicy Bypass -File $script -DesktopPath ([Environment]::GetFolderPath('Desktop'))
```

After the user approves the exact plan, execute it:

```powershell
powershell -ExecutionPolicy Bypass -File $script -DesktopPath ([Environment]::GetFolderPath('Desktop')) -Execute
```

The script defaults to these generic folders:

```text
00_Inbox_Review
01_Work_Career
02_Learning_Projects
03_Media_Assets
04_Archives_Installers
05_Code_Projects
```

Override any category name with `-InboxFolder`, `-WorkFolder`, `-LearningFolder`, `-AssetsFolder`, `-ArchiveFolder`, or `-CodeFolder`.

## Classification behavior

- Detect code projects from repository and build markers such as `.git`, `package.json`, `pyproject.toml`, `Cargo.toml`, and solution/project files.
- Use generic work, career, learning, media, archive, and code keywords.
- Classify common media, archive, installer, document, and source-code extensions.
- Send unknown and privacy-sensitive names to the inbox for manual review.

Treat the generated mapping as a proposal. Adjust categories or rules in conversation when the user gives preferences, then show the revised dry-run before execution.

## Verification

After execution, inspect the selected folder again and report:

- directories created
- items moved by category
- shortcuts and system files left untouched
- conflicts and failures
- remaining top-level items

If a move fails because an item is locked, report it and continue safely. Do not force-delete or kill the locking process without a separate explicit request.
