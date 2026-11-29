#!/bin/sh
#
# install.sh
#   Puts the pink toolbelt on your computer: the tools in ~/.local/bin,
#   the manuals in ~/.local/share/man/man1. A tool you already have with the
#   same name is kept as <name>.before-toolbelt, never thrown away.
#
# Usage
#   sh install.sh            install
#   sh install.sh --dry-run  only say what would happen
#
# By embedded-by-n, 29 November 2026.

PINK='\033[38;5;213m'
WHITE='\033[97m'
END='\033[0m'

HERE=$(cd "$(dirname "$0")" && pwd)
BIN="$HOME/.local/bin"
MAN="$HOME/.local/share/man/man1"
DRY=0
[ "$1" = "--dry-run" ] && DRY=1


# ── Make the folders ─────────────────────────────────────────────────────────

[ $DRY = 0 ] && mkdir -p "$BIN" "$MAN"


# ── Copy each tool, keeping anything already there ───────────────────────────

for tool in "$HERE"/bin/*; do
  name=$(basename "$tool")
  if [ -e "$BIN/$name" ] && [ $DRY = 0 ]; then
    cp "$BIN/$name" "$BIN/$name.before-toolbelt"
  fi
  if [ $DRY = 1 ]; then
    printf "${WHITE}  would install %s${END}\n" "$name"
  else
    cp "$tool" "$BIN/$name"
    chmod +x "$BIN/$name"
  fi
done


# ── Copy the manuals ─────────────────────────────────────────────────────────

if [ $DRY = 0 ]; then
  cp "$HERE"/man/man1/*.1 "$MAN/"
  mandb -q "$HOME/.local/share/man" 2>/dev/null
fi


# ── Say what to do next ──────────────────────────────────────────────────────

printf "${PINK}The pink toolbelt ♥${END}\n"
printf "${WHITE}  Installed. Make sure ~/.local/bin is on your PATH, then type: toolbelt${END}\n"
printf "${WHITE}  Paths in the tools point at the author's folders: change them to yours.${END}\n"
