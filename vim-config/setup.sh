#!/bin/bash


set -e #save so it doesnt break itself

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" #creates the directory

echo "putting it in home directory"
cp "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc" #copies given the path"

if [ ! -d "$HOME/.vim/bundle/Vundle.vim" ]; then
    echo "Vundle is being installed"
    git clone https://github.com/VundleVim/Vundle.vim.git "$HOME/.vim/bundle/Vundle.vim" #this was looked up how to do, then i did it (i forgot) #what this does is clones the github thing just like you do manually for the assignemtn
else
    echo "Vundle already is installed within your system"
fi
echo "installing present plugins for vim"
vim +PluginInstall +qall #this installs the plugins, qall means quit all


echo "the setup was succesful"
