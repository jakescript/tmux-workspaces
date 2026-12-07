_ws() {
  local cur=${COMP_WORDS[COMP_CWORD]} workspaces
  workspaces=$(ws ls 2>/dev/null)
  case $COMP_CWORD in
    1) COMPREPLY=($(compgen -W "new ls kill restart edit check help version $workspaces" -- "$cur")) ;;
    2)
      case ${COMP_WORDS[1]} in
        kill | restart) COMPREPLY=($(compgen -W "$workspaces" -- "$cur")) ;;
        new | ls | edit | check | help | version) COMPREPLY=() ;;
        *) COMPREPLY=($(compgen -W "--detach" -- "$cur")) ;;
      esac
      ;;
    *) COMPREPLY=() ;;
  esac
}

complete -F _ws ws
