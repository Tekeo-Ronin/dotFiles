#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

stow -d "$ROOT/configs" -t "$HOME" \
    --delete --no-folding --verbose \
    alacritty iina git zsh

echo "Configurations unlinked successfully."
