#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_USER_SYMBOL:='$'}
: ${PR_USER_ROOT_SYMBOL:='#'}

typeset -g pr_user

_pr_user() {
  if [[ "$EUID" == 0 ]]; then
    pr_user=" %{${c[red]}${c[bold]}%}${PR_USER_ROOT_SYMBOL//\%/%%}%{${c[reset]}%}"
  else
    pr_user=" %{${c[orange]}${c[bold]}%}${PR_USER_SYMBOL//\%/%%}%{${c[reset]}%}"
  fi
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_user
_pr_user
