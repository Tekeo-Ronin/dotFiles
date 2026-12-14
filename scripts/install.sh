#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v stow >/dev/null 2>&1; then
    echo "GNU Stow is not installed."
    echo "Run: sudo port install stow"
    exit 1
fi

PACKAGES=(alacritty iina git zsh)

echo "Checking for conflicts..."

stow -d "$ROOT/configs" -t "$HOME" \
    --no-folding --simulate --verbose \
    "${PACKAGES[@]}"

echo "Installing configurations..."

stow -d "$ROOT/configs" -t "$HOME" \
    --no-folding --verbose \
    "${PACKAGES[@]}"

echo "Configurations installed successfully."
