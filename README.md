# dotfiles

My personal dotfiles repository.

![Terminal](assets/terminal.png)

## Installation

```bash
git clone "https://github.com/sk-ruban/dotfiles"
cd dotfiles
./install.sh
```

Installs Homebrew, everything in `homebrew/Brewfile`, Python via uv and Oh My Zsh, symlinks each config to where its tool expects it, then installs Claude Code, its plugins and cship. `claude/settings.json` is merged into `~/.claude/settings.json`, since that file also holds credentials; on a conflict, this repo wins. Safe to re-run — existing files are backed up to `<file>.backup` before being replaced.

## Layout

```
zsh/         zshrc
tmux/        tmux.conf          (kept for reference, not installed)
starship/    starship.toml
homebrew/    Brewfile
nvim/        init.lua, lua/plugins/*   (kept for reference, not installed)
helix/       config.toml
ghostty/     config             (kept for reference, not installed)
rex/         init.lua           (app settings: mac/rex-preferences.sh)
zed/         settings.json, themes/
wezterm/     wezterm.lua        (kept for reference, not installed)
claude/      CLAUDE.md, settings.json, commands/, rules/, cship*.toml
raycast/     scripts/           Raycast script commands
codex/       AGENTS.md          symlink to claude/CLAUDE.md
mac/         system preference scripts, run manually
```

## Manual steps

`install.sh` doesn't do these:

- **Raycast script commands** — In Raycast Settings → Extensions → Script Commands, add `~/.config/raycast/scripts` as a directory once.
- **System preferences** — the scripts in `mac/` use `defaults write` to change Dock, Finder, keyboard, Rectangle and Rex settings. Run them individually.

## Requirements

macOS.
