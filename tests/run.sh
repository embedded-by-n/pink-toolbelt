#!/bin/sh
#
# tests/run.sh
#   Checks every tool without letting it change anything:
#   1. the code is valid (syntax check)
#   2. --help works and exits cleanly
#   3. the help page fits an 80 column screen
#   4. no personal names are in the repository
#
# Usage
#   sh tests/run.sh
#
# By embedded-by-n, 29 November 2026.

PINK='\033[38;5;213m'
WHITE='\033[97m'
RED='\033[38;5;203m'
END='\033[0m'

HERE=$(cd "$(dirname "$0")/.." && pwd)
PASS=0
FAIL=0

ok()   { PASS=$((PASS + 1)); }
bad()  { FAIL=$((FAIL + 1)); printf "${RED}  ✗ %s${END}\n" "$1"; }


# ── 1 and 2 and 3: every tool ────────────────────────────────────────────────

for tool in "$HERE"/bin/*; do
  name=$(basename "$tool")
  case "$name" in *.qml) continue ;; esac

  # 1. Syntax: Python files with ast, shell files with sh -n or bash -n.
  if head -1 "$tool" | grep -q python; then
    python3 -c "import ast,sys; ast.parse(open(sys.argv[1]).read())" "$tool" \
      && ok || bad "$name: Python syntax"
  elif head -1 "$tool" | grep -q bash; then
    bash -n "$tool" && ok || bad "$name: bash syntax"
  else
    sh -n "$tool" && ok || bad "$name: sh syntax"
  fi

  # 2. --help runs, exits 0, and says something.
  out=$(COLUMNS=80 timeout 10 "$tool" --help 2>&1 < /dev/null)
  [ $? -eq 0 ] && [ -n "$out" ] && ok || bad "$name: --help did not work"

  # 3. Every help line fits in 80 columns (colour codes removed first).
  wide=$(printf '%s\n' "$out" | sed 's/\x1b\[[0-9;]*m//g' | awk 'length > 80' | wc -l)
  [ "$wide" -eq 0 ] && ok || bad "$name: $wide help line(s) wider than 80"
done


# ── 4: no personal names anywhere ────────────────────────────────────────────

if grep -rIl -i -E "\bn[i]na\b|n[i]cola" "$HERE" --exclude-dir=.git --exclude-dir=tests > /dev/null; then
  bad "a personal name was found"
else
  ok
fi


# ── Result ───────────────────────────────────────────────────────────────────

printf "${PINK}tests ♥${END} ${WHITE}%s passed, %s failed${END}\n" "$PASS" "$FAIL"
[ $FAIL -eq 0 ]
