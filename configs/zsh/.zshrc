export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="cloud"

plugins=(git)

source $ZSH/oh-my-zsh.sh

export PATH="/Library/TeX/texbin:$PATH"

alias icloud='cd "$HOME/Library/Mobile Documents/com~apple~CloudDocs"'
alias compress-mp4s="$HOME/projects/compress-mp4s.sh"
alias compress-mp4s-limited-cpu="$HOME/projects/compress-mp4s-limited-cpu.sh"

export PATH="$HOME/bin:$PATH"


# Load Angular CLI autocompletion for interactive shells.
if [[ $- == *i* ]]; then
  source <(ng completion script)
fi
