#!/usr/bin/env zsh
# The root branch needs EUID 0, which cannot be faked: re-run inside a user
# namespace that maps the current user to root.
if (( EUID != 0 )); then
  if (( ! $+commands[unshare] )) || ! unshare -Ur true 2>/dev/null; then
    print -r -- "SKIP: cannot become root in a user namespace"
    exit 0
  fi
  exec unshare -Ur zsh "${(%):-%N}"
fi

source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-user

assert_eq ' #' "$(plain "$pr_user")" 'default root symbol'

PR_USER_ROOT_SYMBOL='R'
run_hooks
assert_eq ' R' "$(plain "$pr_user")" 'PR_USER_ROOT_SYMBOL set after load is used'

harness_finish
