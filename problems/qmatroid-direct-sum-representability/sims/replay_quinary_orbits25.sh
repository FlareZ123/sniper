#!/usr/bin/env bash
# Exact replay: run from sims, choose a fresh writable output directory.
set -euo pipefail
out=$(realpath -m "${1:-/tmp/a25-quinary-replay}")
mkdir -p "$out"
src=$(pwd)
flags=(-O3 -march=native -std=c++17 -DPRIME=5)
g++ "${flags[@]}" general_orbits25.cpp -o "$out/orbits"
g++ "${flags[@]}" rational_general25.cpp -o "$out/rational"
g++ "${flags[@]}" -fopenmp even_pencils_agent25.cpp -o "$out/even"
for ty in s n; do
 if [[ "$ty" == s ]]; then bl=1; bh=25; else bl=5; bh=27; fi
 g++ "${flags[@]}" -DQUAD_LOW=$bl -DQUAD_HIGH=$bh -fopenmp fast_image_agent25.cpp -o "$out/image_$ty"
 g++ "${flags[@]}" -DQUAD_LOW=$bl -DQUAD_HIGH=$bh verify_general25.cpp -o "$out/verify_$ty"
 "$out/orbits" "$bl" "$bh" >"$out/orbits_$ty.txt"
done
awk 'NR>1 && $1=="s"{print $2,$3,$4}' orbit5_representatives25.txt | diff -u "$out/orbits_s.txt" -
awk 'NR>1 && $1=="n"{print $2,$3,$4}' orbit5_representatives25.txt | diff -u "$out/orbits_n.txt" -
tail -n +2 orbit5_representatives25.txt | while read -r ty p r n g clusters holes winners wp wr wf; do
 if [[ "$ty" == s ]]; then bl=1; bh=25; else bl=5; bh=27; fi
 d="$out/${ty}_${p}_${r}"; mkdir -p "$d"
 "$out/rational" "$p" "$r" "$bl" "$bh" >"$d/good.txt" 2>"$d/rf.err"
 test "$(wc -l < "$d/good.txt")" -eq "$g"
 "$out/even" "$d/good.txt" >"$d/ev.out" 2>"$d/ev.err"
 grep -q "clusters=$clusters cluster_irr=0" "$d/ev.err"
 grep -q 'subfield_irr=0' "$d/ev.err"
 rm -f "$d/tab.bin"
 "$out/image_$ty" "$p" "$r" "$d/good.txt" 0 "$d/tab.bin" >"$d/ti.out" 2>"$d/ti.err"
 rm "$d/tab.bin"
 grep -q "DONE groups=$((g*625))/$((g*625)) holes=$holes winners=$winners " "$d/ti.err"
 awk '/irreducible=1$/{split($3,a,"=");split($4,b,"=");split($7,c,"=");print a[2],b[2],c[2]}' "$d/ti.out" | sort -n >"$d/positives.txt"
 test "$(wc -l < "$d/positives.txt")" -eq "$winners"
 grep -Fxq "$wp $wr $wf" "$d/positives.txt"
 "$out/verify_$ty" "$p" "$r" "$d/positives.txt" >"$d/ver.out" 2>"$d/ver.err"
 grep -q "PASS all $winners positive certificates" "$d/ver.err"
 printf '%s %s %s: PASS %s certificates\n' "$ty" "$p" "$r" "$winners"
done
echo 'PASS all 50 orbits and 1040 positive certificates'
