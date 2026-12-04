# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt autocd
bindkey -v
# End of lines configured by zsh-newuser-install


# The following lines were added by compinstall
zstyle :compinstall filename '/home/notsiri/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

export PATH="$HOME/bin:$PATH"
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools
export CHROME_EXECUTABLE=/usr/bin/chromium
export PATH=$HOME/Android/Sdk/platform-tools:$PATH


# Added by Antigravity CLI installer
export PATH="/home/notsiri/.local/bin:$PATH"

# Added by flyctl installer
export FLYCTL_INSTALL="/home/notsiri/.fly"
export PATH="$FLYCTL_INSTALL/bin:$PATH"

PROMPT='%F{blue}%~%f %(?.%F{green}>%f.%F{red}:%f) '
# alias
for file in $HOME/.dotfiles/.config/alias/*.zsh(N); do
  source "$file"
done


# opencode
export PATH=/home/notsiri/.opencode/bin:$PATH

# NPM global bin (added by Qwen Code installer)
export PATH="$HOME/.npm-global/bin:$PATH"
