autoload -Uz compinit
compinit

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

setopt AUTO_CD
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt INTERACTIVE_COMMENTS

bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

alias ls='eza --icons'
alias ll='eza -lah --icons'
alias la='eza -a --icons'
alias lt='eza --tree --level=2 --icons'
alias cat='bat --paging=never'
alias c='clear'
alias cls='clear'
alias update='sudo pacman -Syu'

export EDITOR=nano
export PATH="$HOME/.local/bin:$PATH"



PATH="$PATH:$HOME/bin"
