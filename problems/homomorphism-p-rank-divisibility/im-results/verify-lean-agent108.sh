#!/usr/bin/env sh
set -eu

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
LEAN_BIN=${LEAN_BIN:-lean}

"$LEAN_BIN" "$HERE/chebotarev-cycle-all-k-arithmetic-agent108.lean"
"$LEAN_BIN" "$HERE/tree-weight-gcd-agent108.lean"
"$LEAN_BIN" "$HERE/log-coefficient-3-prime-agent108.lean"
