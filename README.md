# dotfiles

Managed with [chezmoi](https://chezmoi.io).

## New Windows PC (once, before any WSL host)

In Bitwarden desktop, turn on the SSH agent in settings. The Windows service
"OpenSSH Authentication Agent" must be disabled. Then, in PowerShell:

    wsl --update    # 3.0.1 or later, older versions can break SSH
    winget install albertony.npiperelay

Use the Windows Terminal app, not the old PowerShell window: the prompt breaks there.

The Windows user name is hard-coded in `bitwarden-ssh-relay`.

## New host

**1. Install packages first.** This has to happen before step 2: the tmux
config resolves zsh's path when it is applied, so zsh must already exist.

    sudo dnf install -y \
        zsh tmux neovim git gcc \
        fzf fd-find ripgrep bat git-delta eza \
        xclip nodejs uv chezmoi oh-my-posh socat

**2. Apply the dotfiles.**

    chezmoi init --apply https://github.com/LyDD42/dotfiles.git

That clones this repo to `~/.local/share/chezmoi`, writes the config files,
downloads the Hack Nerd Font and the three zsh plugins, and installs `ruff`,
`pyright` and `ansible` via `uv`.

**3. Three things chezmoi can't do for you.**

    sudo usermod -s "$(command -v zsh)" "$USER"

On WSL, turn on the Bitwarden SSH bridge:

    systemctl --user enable --now bitwarden-ssh-agent.service

Then restart WSL from PowerShell, or Windows programs may not run and SSH fails:

    wsl --shutdown

Back in WSL, `ssh-add -l` should list the Bitwarden keys.

On a Linux desktop, set the terminal font to **Hack Nerd Font Mono** - without it the prompt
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

## chezmoi's own config

`~/.config/chezmoi/chezmoi.toml` is per-machine and deliberately not in this
repo. A new host does not need `sourceDir` - `chezmoi init` clones to its own
default location. The useful part to carry over is the merge editor:

    [merge]
        command = "nvim"
        args = ["-d", "{{ .Destination }}", "{{ .Source }}", "{{ .Target }}"]

On this machine the file also sets `sourceDir`, because the repo already
lives at `~/D/Code/dotfiles` rather than chezmoi's default.
