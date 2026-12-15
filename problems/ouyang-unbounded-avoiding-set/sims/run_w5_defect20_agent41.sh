#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
SIMS="$ROOT/problems/ouyang-unbounded-avoiding-set/sims"
TMP="${RUNNER_TEMP:-/tmp}/w5-defect20-agent41"
EVIDENCE="$ROOT/w5-defect20-evidence"
mkdir -p "$TMP" "$EVIDENCE"

{
  echo "workflow_commit=$(git rev-parse HEAD)"
  echo "source_revision=$(git rev-parse HEAD^2)"
  echo "started_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)"
} | tee "$EVIDENCE/manifest.txt"

verify_blob() {
  local path="$1" expected="$2" actual
  actual="$(git hash-object "$path")"
  if [[ "$actual" != "$expected" ]]; then
    echo "source blob mismatch: $path expected=$expected actual=$actual" >&2
    exit 2
  fi
}
verify_blob "$SIMS/w5_honeycomb125.cpp" "698755b33b57152eea4e690bda077e81fa010b1d"
verify_blob "$SIMS/w5_rows125.cpp" "4da16621ddfb2c177a319c84b4b58eac4e884f8d"
verify_blob "$SIMS/w5_rows2_125.cpp" "b215bf841da813be26baee976ff54c3840072b61"
verify_blob "$SIMS/w5_faces_two125.py" "23c10d1e077953328d52021ff2a43841904cbfbb"

g++ -O3 -std=c++17 "$SIMS/w5_honeycomb125.cpp" -o "$TMP/w5_honeycomb"
"$TMP/w5_honeycomb" 12 > "$TMP/small.txt"

g++ -O3 -std=c++17 "$SIMS/w5_rows125.cpp" -o "$TMP/w5_rows1"
"$TMP/w5_rows1" 22 > "$TMP/rows1.txt"

g++ -O3 -std=c++17 "$SIMS/w5_rows2_125.cpp" -o "$TMP/w5_rows2"
"$TMP/w5_rows2" 22 17 7 > "$TMP/rows2.txt"

sha256sum "$TMP/small.txt" "$TMP/rows1.txt" "$TMP/rows2.txt" | tee "$EVIDENCE/library-sha256.txt"
PYTHONHASHSEED=0 python3 "$SIMS/w5_faces_two125.py" "$TMP/small.txt" "$TMP/rows1.txt" "$TMP/rows2.txt" 22 22 17 20 20 | tee "$EVIDENCE/defect20.log"

summary="$(grep -E '^L 20 tested [0-9]+ survivors [0-9]+$' "$EVIDENCE/defect20.log" | tail -n 1 || true)"
if [[ -z "$summary" ]]; then
  echo "missing exact L=20 completion summary" >&2
  exit 3
fi
if [[ "$summary" != *"survivors 0" ]] || grep -q '^survivor ' "$EVIDENCE/defect20.log"; then
  echo "defect-20 feasible profile(s) found: $summary" >&2
  exit 4
fi
printf '%s\n' "$summary" | tee "$EVIDENCE/summary.txt"
echo "No defect-20 tetrahedral face profile survives the exact exposed-face gluing checker."
