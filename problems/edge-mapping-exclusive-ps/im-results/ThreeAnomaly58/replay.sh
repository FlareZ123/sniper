#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
# Lean 4.36.0-rc2 ships with CaDiCaL 2.1.2. Put its bin directory on PATH.
lean --version
cadical --version
out=${1:-certs}
mkdir -p "$out"
lean --error=hasSorry ThreePattern58.lean
lean --error=hasSorry -o "$out/CheckThree58.olean" -c "$out/CheckThree58.c" CheckThree58.lean
leanc -O2 -o "$out/checkthree58" "$out/CheckThree58.c"
for m in 1 3 5 6 7 10 11 15 21 23 25 27 30 31 63; do
  args=()
  if [[ $m == 3 || $m == 25 ]]; then args=(--paired); fi
  p="$out/p$m"
  python3 three58_cnf.py "$m" "$p.cnf" "${args[@]}"
  set +e
  cadical -q --lrat --no-binary "$p.cnf" "$p.lrat"
  code=$?
  set -e
  [[ $code == 20 ]]
  "$out/checkthree58" "$p.cnf" "$p.lrat"
  sha256sum "$p.cnf" "$p.lrat"
done
