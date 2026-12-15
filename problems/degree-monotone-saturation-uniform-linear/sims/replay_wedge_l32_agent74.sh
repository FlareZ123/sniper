#!/usr/bin/env bash
set -euo pipefail

GROUP="${1:?matrix group 0..3 required}"
case "$GROUP" in 0|1|2|3) ;; *) echo "invalid group: $GROUP" >&2; exit 2 ;; esac
SRC='problems/degree-monotone-saturation-uniform-linear/sims/wedge_rotation74.cpp'
EXPECTED='af02bafe44fc69f1858e21ae3d480bce0bae9bf3'
ACTUAL="$(git hash-object "$SRC")"
test "$ACTUAL" = "$EXPECTED"
g++ -std=c++20 -O3 -Wall -Wextra -Werror "$SRC" -o /tmp/wedge
FIRST=$((16 * GROUP))
LAST=$((FIRST + 15))
seq "$FIRST" "$LAST" | xargs -P4 -I{} bash -c \
  '/tmp/wedge 32 32 0 1 0 1 "$1" 64 > "/tmp/wedge-32-$1.log"' _ {}
cat /tmp/wedge-32-*.log
COUNT="$(grep -h -c 'found=0.*leaves=0' /tmp/wedge-32-*.log | awk '{s += $1} END {print s+0}')"
test "$COUNT" = 16
