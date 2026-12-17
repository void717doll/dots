#!/bin/zsh -f
set -e
dots=${0:A:h}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
mkdir -p .venv/bin
echo 'touch activated' > .venv/bin/activate
for platform in linux-gnu darwin; do
    env -i HOME="$tmp/test home" PATH=/usr/bin:/bin zsh -fc '
        OSTYPE=$1
        source "$2/.zshrc" || exit 1
        [[ -d ${HISTFILE:h} && ! -e activated ]] || exit 1
        (( ${path[(Ie)$HOME/.cargo/bin]} )) || exit 1
        if [[ $OSTYPE == darwin ]]; then
            [[ $aliases[ls] == "ls -Gh" && -z $aliases[xampp] ]] && (( $+functions[jv17] ))
        else
            [[ $aliases[ls] == *--group-directories-first* && -n $aliases[xampp] ]]
        fi
    ' zsh "$platform" "$dots"
done
