# dots

use the same zsh, vim and mpv settings on linux and macos.
run these commands from the checkout for the configs you want.
the links leave existing files in place. back those up before replacing them.

```sh
ln -s "$PWD/.zshrc" "$HOME/.zshrc"
ln -s "$PWD/.vimrc" "$HOME/.vimrc"
mkdir -p "$HOME/.config/mpv/scripts"
ln -s "$PWD/mpv/mpv.conf" "$HOME/.config/mpv/mpv.conf"
ln -s "$PWD/mpv/input.conf" "$HOME/.config/mpv/input.conf"
ln -s "$PWD/mpv/scripts/autoload.lua" "$HOME/.config/mpv/scripts/autoload.lua"
```

open a new zsh session. put machine-specific settings in `~/.zshrc.local`.
activate trusted python environments with `source .venv/bin/activate`.

on macos, zsh looks for homebrew in `/opt/homebrew` and `/usr/local`.
`jv` lists installed jdks. `jv8` and `jv17` run java with the matching jdk.
on linux, `jv` opens update-alternatives and the java shortcuts use zulu.

`.Xresources` is for x11. review the identity and git lfs settings in
`.gitconfig` before using it.

run `zsh -f test.zsh` to check both shell configurations in a temporary home.
