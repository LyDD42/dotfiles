# dotfiles

Managed with [chezmoi](https://chezmoi.io).

## New host

**1. Install packages first.** This has to happen before step 2: the tmux
config resolves zsh's path when it is applied, so zsh must already exist.

    sudo dnf install -y \
        zsh tmux neovim git \
        fzf fd-find ripgrep bat git-delta eza \
        xclip nodejs uv chezmoi oh-my-posh

**2. Apply the dotfiles.**

    chezmoi init --apply https://github.com/LyDD42/dotfiles.git

That clones this repo to `~/.local/share/chezmoi`, writes the config files,
downloads the Hack Nerd Font and the three zsh plugins, and installs `ruff`,
`pyright` and `ansible` via `uv`.

**3. Two things chezmoi can't do for you.**

    chsh -s "$(command -v zsh)"

Then set the terminal font to **Hack Nerd Font Mono** - without it the prompt
renders as boxes.

## What's managed

| file | |
|---|---|
| `.zshrc` `.zprofile` `.profile` `.alias` | shell; zsh is the daily driver |
| `.bashrc` `.bash_profile` | fallback only, deliberately minimal |
| `.tmux.conf` | prefix is `C-space` |
| `.config/nvim/` | lazy.nvim; plugins are not version-pinned by design |
| `.config/ohmyposh.json` | prompt |
| `.gitconfig` `.npmrc` `.ideavimrc` `.config/opencode/` | |

Not managed, on purpose: anything with a key or token in it.

## Editing

Files in `~` are copies, not symlinks. To change one:

    chezmoi edit ~/.zshrc     # edit the source, then
    chezmoi apply             # write it out

If you edited `~/.zshrc` directly instead, pull the change back in with
`chezmoi re-add ~/.zshrc`. `chezmoi diff` shows what apply would change.

## This host

The source lives at `~/D/Code/dotfiles` rather than chezmoi's default,
set via `sourceDir` in `~/.config/chezmoi/chezmoi.toml`. That file is
per-machine and is not in this repo.
