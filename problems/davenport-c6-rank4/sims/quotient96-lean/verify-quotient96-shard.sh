#!/usr/bin/env bash
set -euo pipefail
SHARD="${1:?pass matrix shard 0..15}"
ROOT="$(cd "$(dirname "$0")" && pwd)"
PROBLEM="$(cd "$ROOT/../.." && pwd)"
ONE="$PROBLEM/sims/one-double79"
DATA="${RUNNER_TEMP:-/tmp}/davenport-quotient96/data"
export LEAN_PATH="$ROOT:$ONE${LEAN_PATH:+:$LEAN_PATH}"
PER_SHARD=61
START=$((SHARD * PER_SHARD))
END=$((START + PER_SHARD))
if [ "$END" -gt 966 ]; then END=966; fi
TMP="${RUNNER_TEMP:-/tmp}/davenport-quotient96/shard-$SHARD"
mkdir -p "$TMP"
for ((index=START; index<END; index++)); do
  if [ "$index" -lt 256 ]; then
    mode=one
    row=$index
  else
    mode=zero
    row=$((index - 256))
  fi
  echo "==> kernel-check frozen $mode row $row (global $index)"
  python3 "$ROOT/gensplit.py" "$DATA/$mode.txt" "$DATA/$mode.cert" "$row" > "$TMP/Case.lean"
  lean --trust=0 -DwarningAsError=true -o "$TMP/Case.olean" "$TMP/Case.lean"
done
echo "PASS shard $SHARD: rows $START..$((END-1))"
