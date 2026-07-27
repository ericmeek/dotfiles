#!/usr/bin/env bash
set -e

cp -a .bashrc ~/
cp -a .bash_profile ~/
cp -a .gitconfig ~/
cp -a .xinitrc ~/
cp -a .Xresources ~/

mkdir -p ~/.config
cp -a .config/* ~/.config/

mkdir -p ~/.emacs.d/lisp
cp -a .emacs.d/early-init.el ~/.emacs.d/
cp -a .emacs.d/init.el ~/.emacs.d/
cp -a .emacs.d/lisp/*.el ~/.emacs.d/lisp/
