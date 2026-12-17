#!/usr/bin/env bash
set -euo pipefail

lean --version
lean --trust=0 --error=hasSorry -DwarningAsError=true \
  -o PerimeterPoly30.olean PerimeterPolynomial30.lean \
  | tee axioms.txt
LEAN_PATH=. leanchecker PerimeterPoly30

grep -F "'PerimeterPoly30.polyExpanded_pos' depends on axioms: [propext, Quot.sound]" axioms.txt
grep -F "'PerimeterPoly30.core_factor' depends on axioms: [propext, Quot.sound]" axioms.txt
if grep -E 'sorryAx|native_decide|ofReduceBool' axioms.txt; then
  echo "Unexpected non-kernel axiom dependency" >&2
  exit 1
fi
