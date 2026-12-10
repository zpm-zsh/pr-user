#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

typeset -g pr_user=" %{${c[orange]}${c[bold]}%}$%{${c[reset]}%}"

if [[ "$EUID" == 0 ]]; then
  pr_user=" %{${c[red]}${c[bold]}%}#%{${c[reset]}%}"
fi
