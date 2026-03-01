---
name: clip
description: Copy a command string from the current conversation into the system clipboard, focused on the latest sudo command. Use when the user asks to copy a sudo command without manual text selection, asks for a /clip-like workflow, or asks to send a command to another terminal window.
---

# Clip

## Overview

Find the most recent `sudo` command mentioned in the conversation and copy it to the clipboard.
Use shell commands for copying so the user can paste immediately in another terminal.
Assume invocation with just `$clip` and no extra instruction text.

## Workflow

1. Identify the latest command that starts with `sudo` in the active conversation context.
2. If found, copy exactly that string to the clipboard:

```bash
printf '%s' '<sudo command>' | xclip -selection clipboard
```

3. Report back with the copied command in monospace so the user can verify it.

## Fallbacks

- If no `sudo` command exists in context, say that none was found and ask for the exact command text.
- If `xclip` is unavailable, print the command and tell the user automatic clipboard copy was unavailable.
- Preserve the command string exactly; do not add or remove quoting, pipes, redirects, or flags.
