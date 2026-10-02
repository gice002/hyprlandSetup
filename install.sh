#!/bin/bash
echo "installing siri configs.."
sleep 2 

# backing up files
echo "creating backup directory in home directory."
mkdir ~/backup
sleep 1 

echo "backing up files.."
mv ~/.config/hypr ~/.config/kitty ~/.zshrc ~/backup 2>/dev/null
sleep 1 

echo "creating symlinks to your configs"
ln -sfv ~/dotfiles/.config/* ~/.config > logs.txt
sleep 1 

echo "done."
