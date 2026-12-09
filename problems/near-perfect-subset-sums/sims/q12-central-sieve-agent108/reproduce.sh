#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
LEAN="${LEAN:-lean}"
export LEAN_PATH=".:${LEAN_PATH:-}"
"$LEAN" -o Q12CentralSieve108.olean Q12CentralSieve108.lean
for g in 0 1 2 3 4 5 6; do
  f="Q12CentralSieveBlock${g}108"
  "$LEAN" -o "$f.olean" "$f.lean"
done
"$LEAN" -o Q12CentralSieveCert108.olean Q12CentralSieveCert108.lean
