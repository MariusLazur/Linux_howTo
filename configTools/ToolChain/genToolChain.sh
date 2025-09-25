#!/bin/bash

echo "my first script"

#https://explainshell.com good
read -p "Ai deja CrpssTool-ng clonat [y/n] " answer

# shellcheck disable=SC1035
if [ "$answer" = "y" ]; then
  git clone https://github.com/crosstool-ng/crosstool-ng
  cd crosstool-ng/
  git checkout 25f6dae8
  ./bootstrap
  ./configure --enable-local
  make
else
  read -p "doresti sa reconfigurezi menuconfig [y/n] " answer_menuconfig

  if [ $answer_menuconfig = "y" ]; then
    make menuconfig
  else
    echo "nu facem reconfigurare cu menuconfig"
  fi
fi