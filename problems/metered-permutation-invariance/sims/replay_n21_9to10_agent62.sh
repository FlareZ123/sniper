#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROBLEM_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
BIN="${TMPDIR:-/tmp}/grouped101-n21-agent62"
OUT="$(mktemp -d "${TMPDIR:-/tmp}/n21-9to10-agent62.XXXXXX")"
trap 'rm -rf "$OUT"; rm -f "$BIN"' EXIT
THREADS="${OMP_NUM_THREADS:-5}"
g++ -O3 -march=native -fopenmp -std=c++17 "$PROBLEM_DIR/sims/grouped_transfer101.cpp" -o "$BIN"
OMP_NUM_THREADS="$THREADS" "$BIN" 9 40 1 8 10 1 1 1 1 1 1 1 1 1 1 2 9 > "$OUT/t9.log" 2>&1
OMP_NUM_THREADS="$THREADS" "$BIN" 10 50 -1 8 10 1 1 1 1 1 1 1 1 1 2 10 > "$OUT/t10.log" 2>&1
python3 - "$OUT/t9.log" "$OUT/t10.log" <<'PY'
import re, sys

def check(path, meter, first_h, expected_h, expected_min, expected_prefix_min, expected_states):
    text = open(path, encoding="utf-8").read()
    m = re.search(rf"n=21 t={meter} groups=[0-9]+ state=([0-9]+)", text)
    assert m and int(m.group(1)) == expected_states, (meter, m.group(1) if m else None)
    rows = []
    for line in text.splitlines():
        p = line.split()
        if len(p) == 5 and all(x.lstrip("-").isdigit() for x in p):
            rows.append(tuple(map(int, p)))
    assert rows and rows[-1][0] == expected_h, (meter, rows[-1] if rows else None)
    assert rows[-1][1] == expected_min and rows[-1][1] > 0, (meter, rows[-1])
    required = [r for r in rows if r[0] >= first_h]
    assert required and all(r[2] > 0 for r in required), (meter, required)
    assert min(r[2] for r in required) == expected_prefix_min, (meter, min(r[2] for r in required))
    print(f"meter={meter}: states={expected_states}, H={expected_h}, terminal_min={expected_min}, required_empty_min={expected_prefix_min}, required_h={first_h}..{expected_h}: PASS")

check(sys.argv[1], 9, 12, 35, 135, 7147, 265785976)
check(sys.argv[2], 10, 11, 43, 1101, 716, 441507116)
PY
