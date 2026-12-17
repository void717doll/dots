typeset -U path
if [[ $OSTYPE == darwin* ]]; then
    for brew_bin in "${commands[brew]}" /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [[ -x $brew_bin ]]; then
            eval "$("$brew_bin" shellenv zsh)"
            break
        fi
    done
    unset brew_bin
fi

if command -v ruby >/dev/null && GEM_HOME=$(ruby -rrubygems -e 'puts Gem.user_dir'); then
    export GEM_HOME
    path+=("$GEM_HOME/bin")
fi

export NVM_DIR="$HOME/.nvm"
[[ -s $NVM_DIR/nvm.sh ]] && source "$NVM_DIR/nvm.sh"
[[ -s $NVM_DIR/bash_completion ]] && source "$NVM_DIR/bash_completion"

export BUN_INSTALL="$HOME/.bun"
path=("$BUN_INSTALL/bin" $path "$HOME/.cargo/bin" "$HOME/.lmstudio/bin")
if [[ -d /opt/apache-maven-3.6.3/bin ]]; then
    M2_HOME=/opt/apache-maven-3.6.3
    path=("$M2_HOME/bin" $path)
fi
[[ -d /opt/playerglobal ]] && export PLAYERGLOBAL_HOME=/opt/playerglobal
[[ -d /opt/flex-sdk/bin ]] && path+=(/opt/flex-sdk/bin)

PROMPT='%B%F{white}%n%F{magenta}@%M %~ %f$%b '

zshpath="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
mkdir -p "$zshpath"
HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$zshpath/history"

dots_bin="${${(%):-%x}:A:h}/dots"
[[ -x $dots_bin ]] && alias dots="${(q)dots_bin}"
unset dots_bin

alias sm="sudo make install"
alias smu="sudo make uninstall"
alias cx="chmod +x"
alias ka="killall -q"
alias sdn="sudo shutdown -h now"
alias grep="grep --color=auto"
alias cp="cp -i"
alias ds="du -sh"
alias neofetch="fastfetch"
alias fch="fastfetch"

if [[ $OSTYPE == darwin* ]]; then
    alias ls="ls -Gh"
    alias jv="/usr/libexec/java_home -V"
    jv8() { /usr/libexec/java_home -F -v 1.8 --exec java "$@"; }
    jv17() { /usr/libexec/java_home -F -v 17 --exec java "$@"; }
else
    alias ls="ls -hN --color=auto --group-directories-first"
    alias xampp="sudo /opt/lampp/xampp start"
    alias jv8="/usr/lib/jvm/zulu8-ca-amd64/bin/java"
    alias jv17="/usr/lib/jvm/zulu17-ca-amd64/bin/java"
    alias jv="sudo update-alternatives --config java"
fi

autoload -U compinit
zmodload zsh/complist
compinit
_comp_options+=(globdots)

[[ -s $BUN_INSTALL/_bun ]] && source "$BUN_INSTALL/_bun"
forge_completion="$HOME/client/node_modules/tabtab/.completions/electron-forge.zsh"
[[ -f $forge_completion ]] && source "$forge_completion"
unset forge_completion

if [[ -f $HOME/.zshrc.local ]]; then
    source "$HOME/.zshrc.local"
fi
