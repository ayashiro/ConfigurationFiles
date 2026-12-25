# ConfigurationFiles

Personal configuration files (dotfiles) and global instruction files for AI coding agents.

## Files

| File | Description |
| --- | --- |
| `.zshrc` | Zsh configuration with Emacs keybindings, 10,000-line history, completion, colored prompts, common aliases, and environment variables (`EDITOR`, `PATH`, `PAGER`). |
| `.tmux.conf` | tmux configuration using `C-t` as the prefix, Emacs copy-mode keys, 10,000-line scrollback history, `\|` / `-` pane splits, pane navigation/resizing, and `synchronize-panes` toggle (`Q`). |
| `GEMINI.md` | Single source of truth for global AI coding agent instructions (language rules, autonomous execution, Git/PR workflow, testing & 100% coverage, verification, TypeScript/Go quality rules, minimal change scope, and safety/security). |
| `CLAUDE.md` | Symbolic link pointing to `GEMINI.md` (`CLAUDE.md -> GEMINI.md`) so Claude Code uses the exact same instructions without duplicating content. |
| `CODING_STANDARDS.md` | Coding conventions for Go, TypeScript, JavaScript, Python, and Java. |
| `README.md` | This documentation file. |

## Setup (Creating Symlinks)

### 1. Clone the repository

```bash
git clone https://github.com/ayashiro/ConfigurationFiles.git ~/ConfigurationFiles
```

> **Note:** Using `ln -sf` overwrites an existing file or symlink at the target path. Back up any existing dotfiles before running it.

### 2. Link shell and tmux configs

```bash
ln -sf ~/ConfigurationFiles/.zshrc ~/.zshrc
ln -sf ~/ConfigurationFiles/.tmux.conf ~/.tmux.conf
```

Reload the configurations if needed:

```bash
source ~/.zshrc
tmux source-file ~/.tmux.conf
```

### 3. Link AI agent instruction files

For global use with Gemini CLI / Antigravity and Claude Code:

```bash
mkdir -p ~/.gemini ~/.claude
ln -sf ~/ConfigurationFiles/GEMINI.md ~/.gemini/GEMINI.md
ln -sf ~/ConfigurationFiles/CLAUDE.md ~/.claude/CLAUDE.md
```

> **Note:** Since `CLAUDE.md` in this repository is already a symlink to `GEMINI.md`, linking `~/.claude/CLAUDE.md` to either `~/ConfigurationFiles/CLAUDE.md` or `~/ConfigurationFiles/GEMINI.md` resolves to the same file.

### 4. Recreate the internal `CLAUDE.md -> GEMINI.md` symlink (reference)

If you ever need to recreate the symlink inside the repository:

```bash
cd ~/ConfigurationFiles
ln -sf GEMINI.md CLAUDE.md
```

## Managing Symlinks

Check existing symlinks:

```bash
ls -la ~/.zshrc ~/.tmux.conf ~/.gemini/GEMINI.md ~/.claude/CLAUDE.md
```

Remove a symlink (without deleting the original file):

```bash
unlink ~/.zshrc
```