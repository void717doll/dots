#!/bin/zsh -f
set -e
dots=${0:A:h}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
mkdir -p .venv/bin
echo 'touch activated' > .venv/bin/activate
cat > brew <<'EOF'
#!/bin/sh
[ "$*" = "shellenv zsh" ] || exit 1
echo 'export HOMEBREW_PREFIX=/mock'
EOF
chmod +x brew
for platform in linux-gnu darwin; do
    env -i HOME="$tmp/test home" PATH="$tmp:/usr/bin:/bin" zsh -fc '
        OSTYPE=$1
        source "$2/.zshrc" || exit 1
        [[ -d ${HISTFILE:h} && ! -e activated ]] || exit 1
        if [[ $OSTYPE == darwin ]]; then
            [[ $HOMEBREW_PREFIX == /mock ]]
        else
            [[ -z $HOMEBREW_PREFIX ]]
        fi
    ' zsh "$platform" "$dots"
done
