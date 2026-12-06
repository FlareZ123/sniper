#!/usr/bin/env bash
# Lean 4.36.0-rc2, Python 3 + SymPy 1.14.0. No Mathlib, no network in the proof.
set -euo pipefail
src=$(cd -- "$(dirname -- "$0")" && pwd)
work=${1:-$(mktemp -d)}
mkdir -p "$work"
work=$(cd "$work" && pwd)
mkdir -p "$work/lib" "$work/chunks"
cp "$src"/*.lean "$work/"
export LEAN_PATH="$work/lib${LEAN_PATH:+:$LEAN_PATH}"
lean=${LEAN:-lean}
python "$src/../gen_twofat91.py" "$work/certificate.json"
python "$src/../verify_twofat91.py" "$work/certificate.json"
nodes=$(python -c 'import json,sys; print(len(json.load(open(sys.argv[1]))["nodes"]))' "$work/certificate.json")
python "$src/gen_cert_lean91.py" "$work/certificate.json" "$nodes" 200 "$work/TwoFatSplit91.lean"
python "$src/chunk_cert91.py" "$work/TwoFatSplit91.lean" "$work/chunks"
python "$src/gen_scalar91.py" "$work"
cd "$work"
compile() {
  name=$(basename "$1" .lean)
  "$lean" -j 1 -o "$work/lib/$name.olean" "$1"
}
for name in TwoFatReflect91 TwoFatCore91 SymDet91 ZeroLead91 ScalarNonzero91 ScalarZero91 TwoFatBranches91; do
  compile "$name.lean"
done
last=''
for part in $(find chunks -name 'Cert91Part*.lean' | sort -V); do
  compile "$part"
  last=$(basename "$part" .lean)
done
# Deterministic checked replay had 22 parts. Permit other certificate sizes.
sed -i "1s/Cert91Part21/$last/" TwoFatFinal91.lean
compile TwoFatFinal91.lean
printf 'PASS: sources and olean files in %s\n' "$work"
