#!/bin/bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Copying .vimrc to home directory..."
cp "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"

if [ ! -d "$HOME/.vim/bundle/Vundle.vim" ]; then
    echo "Installing Vundle..."
    git clone https://github.com/VundleVim/Vundle.vim.git "$HOME/.vim/bundle/Vundle.vim"
else
    echo "Vundle already installed."
fi
echo "Installing Vim plugins..."
vim +PluginInstall +qall

echo "Setup complete!"
