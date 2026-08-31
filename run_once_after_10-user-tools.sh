#!/bin/sh
# Per-user tooling that isn't packaged: python tools via uv, plus the font
# cache refresh for the nerd font fetched by .chezmoiexternal.toml.
set -eu

if command -v uv >/dev/null 2>&1; then
    echo "user-tools: installing python tooling via uv"
    uv tool install --quiet ruff
    uv tool install --quiet pyright
    uv tool install --quiet --with ansible ansible-core
else
    echo "user-tools: uv not found, skipping python tooling"
fi

if command -v fc-cache >/dev/null 2>&1; then
    echo "user-tools: refreshing font cache"
    fc-cache -f "$HOME/.local/share/fonts" >/dev/null
fi
