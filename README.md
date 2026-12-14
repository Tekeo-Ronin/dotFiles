# dotFiles

Personal macOS configuration files.

## Configurations

- Alacritty
- IINA / mpv
- Git
- Zsh

## Installation

Install GNU Stow using MacPorts:

    sudo port install stow

Apply configurations:

    stow -d configs -t "$HOME" --no-folding alacritty iina git zsh

Back up existing configuration files before applying.
