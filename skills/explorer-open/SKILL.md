---
name: explorer-open
description: Open Windows Explorer from WSL. Folders are opened, files are revealed (selected) in their parent folder, ready for drag and drop. Without arguments, reveals the file created last. Use when the user asks to open or reveal a file or folder in Explorer (「エクスプローラーで開いて」「フォルダを開いて」).
argument-hint: "[file | folder]"
allowed-tools: Bash(explorer-open *)
---

# Open in Windows Explorer

Arguments: `$ARGUMENTS`

Pick the target in this order, then run `explorer-open "<path>"` once.

1. If the argument is a path, open it. If it is a description such as "that report", find the matching file in this conversation.
2. Without an argument, use the last file created or updated in this conversation that is meant to be viewed (HTML, PDF, image, CSV and so on).
3. If there is none, open the current directory (`.`).

- Do not search the disk for candidates. If more than one file fits, list them and ask.
- For several files, pass them all: `explorer-open a.html b.pdf`. Each one opens its own window.
- Then report the opened path in one line. You cannot see whether the window appeared, so do not claim that it did.
- This command only works inside WSL. If it fails, show the error and stop.
