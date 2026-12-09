#!/bin/sh
set -eu

LEAN_BIN="${LEAN_BIN:-lean}"
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
SIMS_DIR="$REPO_ROOT/problems/bounded-nilpotent-products/sims"
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT HUP INT TERM

"$LEAN_BIN" --version
"$LEAN_BIN" -o "$TMP_DIR/CubicUniversal21.olean" "$SIMS_DIR/CubicUniversal21.lean"
LEAN_PATH="$TMP_DIR${LEAN_PATH:+:$LEAN_PATH}" "$LEAN_BIN" "$SIMS_DIR/CubicUniversalComplete.lean"
