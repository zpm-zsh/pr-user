# Plugin for ZSH who display current user info

Plugin will create a global variable that can be displayed in prompts. 

### Example

```sh
PROMPT='$pr_user ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_USER_SYMBOL` | `$` | Symbol for a regular user |
| `PR_USER_ROOT_SYMBOL` | `#` | Symbol for root |

## Prerequisites

#### This plugin depends on [zsh-colors](https://github.com/zpm-zsh/colors).

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin. 
If you use zpm you don’t need to do anything

## Installation

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-user
```
* After that, add `pr-user` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-user` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-user` into your `.zshrc`