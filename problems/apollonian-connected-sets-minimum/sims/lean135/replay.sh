#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cat "$here"/Apollonian135-lean.part{0,1,2} | base64 -d > "$work/source.tar.xz"
echo "fe552cbdf128320ac58cebd0bac19bd4e996bc4729f0bc6523bc6d552ec1df6b  $work/source.tar.xz" | sha256sum -c -
tar -xJf "$work/source.tar.xz" -C "$work"
cd "$work"
sha256sum -c SHA256SUMS
lean --version | grep -F 'version 4.36.0-rc2'
export LEAN_PATH="$work"
compile() { lean -j1 --trust=0 -DwarningAsError=true -o "$1.olean" "$1.lean" 2>&1 | tee -a proof.log; }
for m in Base Compare Fast Structure Count ParCert Tri0; do compile "Apollonian135$m"; done
for p in {1..6}; do for q in {0..6}; do compile "Apollonian135Tri${p}_${q}"; done; done
compile Apollonian135Theorem
python3 - <<'PY'
import re
s=open('proof.log').read()
allowed={'propext','Classical.choice','Quot.sound'}
for ax in re.findall(r'depends on axioms: \[(.*?)\]',s):
    assert set(ax.split(', ')) <= allowed, ax
for name in 'allTriCheck allParCheck rooted_minimum rooted_equality strict_parallel_split strict_tetra_split insertion_trace_minimum insertion_trace_equality source_recurrence source_initial pathExpr_attains pathTrace_attains'.split():
    assert "'Apollonian135."+name+"'" in s, name
print('All 12 named theorem reports present; standard axioms only.')
PY
