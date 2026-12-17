#!/bin/zsh -f
set -eu
dots=${0:A:h}/dots
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME=$tmp XDG_CONFIG_HOME=$tmp/config XDG_STATE_HOME=$tmp/state
export XDG_DATA_HOME=$tmp/data XDG_DATA_DIRS=$tmp/data
mkdir -p "$tmp/bin" "$XDG_CONFIG_HOME" "$tmp/data"/{applications,mime}
path=("$tmp/bin" /usr/bin /bin)

if [[ $OSTYPE == linux* ]]; then
    touch "$tmp/data/applications/mpv.desktop" "$tmp/bin/mpv"
    chmod +x "$tmp/bin/mpv"
    printf '%s\n' image/png audio/mpeg video/mp4 text/plain > "$tmp/data/mime/types"
    file=$XDG_CONFIG_HOME/mimeapps.list
    printf '%s\n' '[Default Applications]' 'image/png=old.desktop;other.desktop;' > "$file"
    "$dots" apply
    for mime in image/png audio/mpeg video/mp4; do
        grep -q "^$mime=mpv.desktop" "$file"
    done
    if "$dots" apply; then exit 1; fi
    echo 'text/plain=editor.desktop' >> "$file"
    "$dots" restore
    grep -qx 'image/png=old.desktop;other.desktop;' "$file"
    grep -qx 'text/plain=editor.desktop' "$file"
    if grep -q mpv.desktop "$file"; then exit 1; fi
fi

cd "$tmp/bin"
echo '#!/bin/sh
echo Darwin' > uname
echo '#!/bin/sh
echo io.mpv' > osascript
echo '#!/bin/sh
test "$*" = "install duti" || exit 1
cp mock-duti duti' > brew
cat > mock-duti <<'MOCK'
#!/bin/sh
if [ "$1" = -x ]; then
    printf 'old.app\n/Applications/old.app\norg.old\n'
else
    echo "$*" >> calls
    if [ "$3" = .aiff ] && [ -f interrupt ]; then exit 1; fi
fi
MOCK
chmod +x uname osascript brew mock-duti
if "$dots" check; then exit 1; fi
[[ ! -e duti ]]
touch interrupt
if "$dots" apply; then exit 1; fi
rm interrupt
"$dots" restore
grep -qx -- '-s org.old .aac viewer' calls
"$dots" apply
for ext in mp3 png mp4; do
    grep -qx -- "-s io.mpv .$ext viewer" calls
done
"$dots" restore
