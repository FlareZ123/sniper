#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
SIMS="$ROOT/problems/dirac-backbite-reconfiguration/sims"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

CXX="${CXX:-g++}"
CXXFLAGS="${CXXFLAGS:--O3 -std=c++17 -Wall -Wextra}"

"$CXX" $CXXFLAGS "$SIMS/lfpair37.cpp" -o "$TMP/lfpair37"
"$CXX" $CXXFLAGS "$SIMS/k13_residual_certificate_agent53.cpp" -o "$TMP/k13_residual_certificate"

set +e
"$TMP/lfpair37" 13 7 0 101 0 8191 >"$TMP/sweep.log" 2>&1
SWEEP_STATUS=$?
set -e

SHAPES="$(grep -c '^shape ' "$TMP/sweep.log" || true)"
RESIDUALS="$(grep -c 'UNRESOLVED k=13' "$TMP/sweep.log" || true)"

if [[ "$SHAPES" -ne 101 ]]; then
  echo "FAIL: expected 101 partition shapes, got $SHAPES"
  cat "$TMP/sweep.log"
  exit 10
fi

if [[ "$SWEEP_STATUS" -eq 0 && "$RESIDUALS" -eq 0 ]]; then
  echo "PASS: base k=13 sweep has no residuals"
  exit 0
fi

if [[ "$SWEEP_STATUS" -ne 2 || "$RESIDUALS" -ne 1 ]]; then
  echo "FAIL: expected exactly the single documented residual; status=$SWEEP_STATUS residuals=$RESIDUALS"
  cat "$TMP/sweep.log"
  exit 11
fi

if ! grep -Fq 'UNRESOLVED k=13 shape=76 F 0,1 2,3 3,4 4,5 5,6 6,7 7,8 8,9 9,10 10,11 11,12 12,13 13,14 C=5887 missing 9,12 10,13 extcap=6' "$TMP/sweep.log"; then
  echo "FAIL: the residual differs from the certified witness"
  cat "$TMP/sweep.log"
  exit 12
fi

"$TMP/k13_residual_certificate"
echo "PASS: all k=13 cases covered; the unique residual is excluded by the exact certificate"
