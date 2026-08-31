#!/bin/sh
# System packages. Runs BEFORE files are applied, because dot_tmux.conf.tmpl
# resolves zsh's path at apply time - zsh has to exist first.
set -eu

if ! command -v dnf >/dev/null 2>&1; then
    echo "install-packages: no dnf on this host, skipping"
    exit 0
fi

echo "install-packages: installing system packages via dnf"
sudo dnf install -y \
    zsh tmux neovim git \
    fzf fd-find ripgrep bat git-delta eza \
    xclip nodejs22 uv
