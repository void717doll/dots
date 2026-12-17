#/bin/sh



if command -v ruby >/dev/null ; then
export GEM_HOME="$(ruby -e 'puts Gem.user_dir')"
export PATH="$PATH:$GEM_HOME/bin:/home/xen/.cargo/bin"
else fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

M2_HOME='/opt/apache-maven-3.6.3'
export PLAYERGLOBAL_HOME=/opt/playerglobal
PATH="$M2_HOME/bin:$PATH"
export PATH=$PATH:/opt/flex-sdk/bin
export PATH

autoload -U colors && colors
#PROMPT="%B%{$fg[red]%}%c%{$reset_color%}$ "
PROMPT="%B%{$fg[white]%}%{$fg[white]%}%n%{$fg[purple]%}@%{$fg[magenta]%}%M%{$fg[magenta]%} %~ %{$fg[red]%}%{$reset_color%}$%b "

zshpath=$HOME/.cache/zsh


if [ ! -d $zshpath ]; then
mkdir $zshpath
else fi

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=$zshpath/history

alias \
		sm="sudo make install" \
		smu="sudo make uninstall" \
		cx="chmod +x" \
		ka="killall -q" \
		sdn="sudo shutdown -h now" \
		grep="grep --color=auto" \
		ls="ls -hN --color=auto --group-directories-first" \
		cp="cp -i" \
		ds="du -s -h" \
		neofetch="fastfetch"\
		fch="fastfetch" \
		xampp="sudo /opt/lampp/xampp start" \
		jv8="/usr/lib/jvm/zulu8-ca-amd64/bin/java" \
		jv17="/usr/lib/jvm/zulu17-ca-amd64/bin/java" \
		jv="sudo update-alternatives --config java"


autoload -U compinit
zmodload zsh/complist
compinit
_comp_options+=(globdots)

# bun completions
[ -s "/home/xen/.bun/_bun" ] && source "/home/xen/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"


if [ -f "./.venv/bin/activate" ]; then
  source "./.venv/bin/activate"
fi


# tabtab source for electron-forge package
# uninstall by removing these lines or running `tabtab uninstall electron-forge`
[[ -f /home/mia/client/node_modules/tabtab/.completions/electron-forge.zsh ]] && . /home/mia/client/node_modules/tabtab/.completions/electron-forge.zsh
# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/mia/.lmstudio/bin"
# End of LM Studio CLI section

