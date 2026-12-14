# zsh cheatsheet

Key bindings and commands set up in `.zshrc`.

## Vi mode (zsh-vi-mode)

| Key | What it does |
|---|---|
| `Esc` | Normal mode (block cursor, green prompt symbol) |
| `i` / `a` | Back to insert mode (before / after the cursor) |
| `w` `b` `e` `0` `$` | Move by word / to line start / to line end |
| `dw` `cw` `ciw` `dd` | Delete word, change word, change inner word, clear line |
| `u` / `Ctrl-R` (normal mode) | Undo / redo |
| `v` (normal mode) | Open the current line in nvim; save and quit to run it |

## History

| Key | What it does |
|---|---|
| `Up` / `Down` | Search history for commands starting with what you've typed |
| `Ctrl-R` (insert mode) | Search all history in fzf |
| ` command` (leading space) | Run without saving to history |

## fzf

| Key | What it does |
|---|---|
| `Ctrl-T` | Pick a file and insert its path (bat preview) |
| `Alt-C` | Pick a folder and cd into it (eza tree preview) |
| `Tab` | Completion menu in fzf (folder preview for `cd` and `z`) |

Inside fzf: type to filter, `Ctrl-J`/`Ctrl-K` or arrows to move, `Enter` to pick, `Esc` to cancel.

## Autosuggestions

| Key | What it does |
|---|---|
| `→` | Accept the grey suggestion |

## zoxide

| Command | What it does |
|---|---|
| `z <words>` | Jump straight to the best-ranked visited folder matching the words |
| `zi [words]` | Pick from the matching visited folders in fzf |
| `z -` | Go back to the previous folder |

Folders are remembered as you cd into them; the last word must match the end of the path.

## Own commands

| Command | What it does |
|---|---|
| `fe` | Pick a file under the current folder in fzf, open it in nvim (arguments are ignored) |
| `rgf <pattern>` | Search with ripgrep, pick a match in fzf, open nvim on that line |
| `mkcd <dir>` | Create a folder and cd into it |
| `y` | Open yazi; cd to the folder you leave it in |
| `python-dev` | `uv init` if needed, add dev tools, activate the venv |
| `activate` | Activate `.venv` |

## eza

| Command | What it does |
|---|---|
| `ls` | List with icons |
| `ll` | Long list with git status |
| `la` | Long list including hidden files |
| `lt` | Tree view (`lt -a` for hidden, `lt -L 2` to limit depth) |

## Other

| Command | What it does |
|---|---|
| `man <cmd>` | Man pages coloured by bat |
| `zup` | Update zinit and all plugins |
| `command tree` / `\ls` | Run the original command instead of the alias |
