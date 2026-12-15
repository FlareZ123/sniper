#!/usr/bin/env bash
set -euo pipefail

mode="${1:?usage: run_n20_inplace_agent68.sh lower|upper [output.log]}"
out="${2:-/dev/stdout}"
case "$mode" in
  lower)
    expected_t=10
    expected_sign=1
    expected_h=71
    args=(10 1 71)
    for _ in {1..11}; do args+=(1); done
    args+=(9)
    ;;
  upper)
    expected_t=11
    expected_sign=-1
    expected_h=67
    args=(11 -1 67)
    for _ in {1..10}; do args+=(1); done
    args+=(10)
    ;;
  *)
    echo "mode must be lower or upper" >&2
    exit 2
    ;;
esac

cd "$(dirname "$0")"
test "$(git hash-object parking_inplace68.cpp)" = c09ab8fda947e1c3350ad9bd1b1b740b37f18049
test "$(git hash-object parking_inplace68_oracle.py)" = 2085d3091232fc03dd2da9fcf17870d039864f51

n=0
for ((i=3; i<${#args[@]}; i++)); do
  n=$((n + args[i]))
done
test "$n" -eq 20
test "${args[0]}" -eq "$expected_t"
test "${args[1]}" -eq "$expected_sign"
test "${args[2]}" -eq "$expected_h"

bin="/tmp/parking_inplace68_$mode"
g++ -std=c++17 -O3 -march=native -fopenmp parking_inplace68.cpp -o "$bin"
/usr/bin/time -v "$bin" "${args[@]}" | tee "$out"

python3 - "$out" "$expected_t" "$expected_sign" "$expected_h" <<'PY'
from pathlib import Path
import sys

path, want_t, want_sign, want_h = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
lines = Path(path).read_text().splitlines()
meta = lines[0].split()
assert meta[:2] == ["META", "n"] and meta[11] == "blocks", meta
n, t, sign, cap, full = map(int, meta[2:11:2])
blocks = list(map(int, meta[12:]))
assert (n, t, sign, cap, full) == (20, want_t, want_sign, 268402688, 824073140)
assert sum(blocks) == 20
rows = [tuple(map(int, line.split()[1:])) for line in lines[1:] if line.startswith("ROW ")]
assert len(rows) == want_h
for expected_h, row in enumerate(rows, 1):
    h, divisor, vmin, vmax, empty, lo_num, lo_den, hi_num, hi_den = row
    assert h == expected_h and 1 <= divisor <= 20
    assert 0 < vmin <= vmax <= cap and 0 < empty <= cap
    if (h - 1) % t == 0:
        assert lo_num > 0 and lo_den > 0 and hi_num > 0 and hi_den > 0
        assert lo_num * hi_den <= hi_num * lo_den
        assert (lo_num if sign > 0 else hi_num) > 0
    else:
        assert (lo_num, lo_den, hi_num, hi_den) == (0, 1, 0, 1)
print(f"PASS n=20 t={t} sign={sign} blocks={blocks} rows={len(rows)} full={full}")
PY
