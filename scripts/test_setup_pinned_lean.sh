#!/usr/bin/env bash
# Run only after installing the exact official pinned toolchain.
set -euo pipefail
: "${RUNNER_TEMP:=/tmp}"
bindir="$(dirname "$(command -v lean)")"
[[ "$(lean --version)" == *"version 4.36.0-rc2,"* ]]
test -x "$bindir/leanchecker"
test -x "$bindir/cadical"
test "$(command -v leanchecker)" = "$bindir/leanchecker"
test "$(command -v cadical)" = "$bindir/cadical"
cadical --version
work="$(mktemp -d "$RUNNER_TEMP/lean-setup-smoke.XXXXXXXX")"
trap 'rm -rf -- "$work"' EXIT
cd "$work"
cat > SetupSmoke.lean <<'LEAN'
import Std
theorem setupSmoke (a b : Nat) (h : a < b) : a + 1 <= b := by omega
#print axioms setupSmoke
LEAN
lean -o SetupSmoke.olean SetupSmoke.lean
LEAN_PATH="$work" leanchecker --verbose SetupSmoke
