#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-user

assert_eq ' $' "$(plain "$pr_user")" 'default user symbol'

PR_USER_SYMBOL='❯'
run_hooks
assert_eq ' ❯' "$(plain "$pr_user")" 'PR_USER_SYMBOL set after load is used'

PR_USER_SYMBOL='%'
run_hooks
assert_match '%' "$(plain "$pr_user")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_user" | grep -c '%{')" 'a literal % does not open a prompt escape'

harness_finish
