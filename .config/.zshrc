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
source $HOME/bin/zshScripts/*

export PROMPT='%d
⏺ '
RPROMPT='%F{8}⏱ %*%f ≽^•⩊•^≼'
