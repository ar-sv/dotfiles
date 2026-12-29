# machine specific configs
[ -f ~/.zshrc.local ] && source "${HOME}/.zshrc.local"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# evals
eval "$(mise activate zsh)"
export EDITOR="nvim"

bindkey -v

# Aliases
alias bake="bundle exec rake"
alias be="bundle exec"
alias g="git"
alias g-cleanup='git branch | grep -v "main" | xargs git branch -D'
alias grh='git reset --hard && git clean -fd'
alias vi="nvim"
alias cat="bat"
alias glow="glow -p"
alias th="trash"
alias rand="openssl rand -hex 32"

# Functions
wip() {
  if [ -z "$1" ]
  then
    g acnv "WIP" --no-verify
  else
    g asnv $1 "WIP" --no-verify
  fi
}

eval "$(starship init zsh)"

if [[ -n ${REX_BLOCK:-} && -o interactive && -r ~/.config/rex/notifications.zsh ]]; then
  source ~/.config/rex/notifications.zsh
fi

# sentry
fpath=("/Users/akshay/.local/share/zsh/site-functions" $fpath)


# Added by Antigravity CLI installer
export PATH="/Users/akshay/.local/bin:$PATH"
