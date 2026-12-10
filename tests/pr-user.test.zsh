#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-user

assert_eq ' $' "$(plain "$pr_user")" 'default user symbol'

PR_USER_SYMBOL='❯'
run_hooks
assert_eq ' ❯' "$(plain "$pr_user")" 'PR_USER_SYMBOL set after load is used'

harness_finish
