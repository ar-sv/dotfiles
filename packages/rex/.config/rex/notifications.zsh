# Report long commands to Rex without including their arguments. Only clear
# our own status, leaving any reports from programs in this pane intact.
autoload -Uz add-zsh-hook
zmodload zsh/datetime

_rex_command_start() {
  if [[ -n ${_rex_command_reported:-} ]]; then
    printf '\e]7501;id=zsh-command:state=clear\a'
    unset _rex_command_reported
  fi
  typeset -g _rex_command_started=$EPOCHREALTIME
}

_rex_command_finish() {
  if [[ -n ${_rex_command_started:-} ]] && (( EPOCHREALTIME - _rex_command_started >= 10 )); then
    printf '\e]7501;id=zsh-command:app=zsh:state=done\a'
    typeset -g _rex_command_reported=1
  fi
  unset _rex_command_started
}

add-zsh-hook preexec _rex_command_start
add-zsh-hook precmd _rex_command_finish
