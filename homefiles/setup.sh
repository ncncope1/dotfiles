#!/bin/bash

# Define variables
REPO_PATH="$HOME/dotfiles/homefiles/.bash_aliases"
TARGET_PATH="$HOME/.bash_aliases"
BASHRC="$HOME/.bashrc"

echo "Setting up your bash environment..."

# 1. Back up existing .bash_aliases if it's a real file (not a symlink)
if [ -f "$TARGET_PATH" ] && [ ! -L "$TARGET_PATH" ]; then
    echo "Backing up existing .bash_aliases to .bash_aliases.bak"
    mv "$TARGET_PATH" "$TARGET_PATH.bak"
fi

# 2. Create the symbolic link
ln -sf "$REPO_PATH" "$TARGET_PATH"
echo "Symlink created: $TARGET_PATH -> $REPO_PATH"

# 3. Ensure .bashrc sources .bash_aliases
# This checks if the sourcing block already exists to avoid duplicates
if ! grep -q "source ~/.bash_aliases" "$BASHRC"; then
    echo "Appending source command to ~/.bashrc..."
    echo -e "\n# Alias definitions\nif [ -f ~/.bash_aliases ]; then\n    . ~/.bash_aliases\nfi" >> "$BASHRC"
fi

echo "------------------------------------------------"
echo "DONE! Please reload your environment by running:"
echo "source ~/.bashrc"
echo "------------------------------------------------"
