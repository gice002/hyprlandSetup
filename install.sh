#!/bin/bash
echo "installing siri configs.."
sleep 2 

echo "checking packages.."

dependencies=("hyprland" "kitty" "zsh")

for pkg in "${dependencies[@]}"; do
	if command -v "$pkg" >/dev/null 2>&1; then
		echo "$pkg is already installed"
	else
		echo "installing $pkg"
		sudo pacman -S "$pkg"
	fi
done


echo "creating backup directory in home directory."
mkdir ~/.origin-dotfiles-backup 2>/dev/null
rm -rf ~/.origin-dotfiles-backup/* 2>/dev/null
sleep 1 

echo "removing existed symlinks.."
[ -L ~/.config/hypr ] && rm ~/.config/hypr && echo "removing hypr symlink"
[ -L ~/.config/kitty ] && rm ~/.config/kitty && echo "removing kitty symlink"
[ -L ~/.zshrc ] && rm ~/.zshrc && echo "removing zsh symlink"
sleep 1 

echo "creating symlinks to your configs.."
ln -sfnvb ~/.dotfiles/.config/* ~/.config/ > logs.txt
ln -sfnvb ~/.dotfiles/.config/.zshrc* ~/.zshrc >> logs.txt
sleep 1 

echo "done."
