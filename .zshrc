#!/bin/zsh


export EDITOR=emacs

#zsh basic settings


HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000
bindkey -e
autoload colors
autoload -Uz compinit
compinit -u
colors
zstyle ':completion:*:sudo:*' list-colors 'di=34' 'ln=35' 'so=32' 'ex=31' 'bd=46;34' 'cd=43;34'
limit coredumpsize 102400

PROMPT="%{[34m%}%n%%%{[m%} "
RPROMPT="%{[31m%}[%/]%{[m%} "
PROMPT2="%{[32m%}%_%%%{[m%} "


alias mv="mv -i"
alias cp="cp -i"
alias vi="vim"
if (( $+commands[rlwrap] )); then
  alias ocaml="rlwrap ocaml"
  alias sftp="rlwrap sftp"
fi


# GNU ls and BSD (macOS) ls enable color with different flags.
if ls --color=auto -d . >/dev/null 2>&1; then
  alias ls="ls --color=auto"
else
  alias ls="ls -G"
fi
if (( $+commands[lv] )); then
  export PAGER="lv"
else
  export PAGER="less"
fi
