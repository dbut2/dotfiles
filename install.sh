#!/bin/zsh
set -e

root=${0:A:h}

install() {
  local src=$root/$1 dest=${2:-$HOME/$1}
  mkdir -p ${dest:h}
  if [[ -e $dest || -L $dest ]] && [[ ! $dest -ef $src ]]; then
    mv $dest $dest.$(date +%Y%m%d%H%M%S).bak
  fi
  ln -sfn $src $dest
}

install .gitconfig
install .gitignore
install .theme.zsh
install .zshrc
install ghostty $HOME/.config/ghostty/config
