#!/usr/bin/env bash
# Conservative ternary rank-one replay: regenerate the missing coverage,
# then apply witness-coupled composite fibre mass. No input residual table
# is assumed complete. Usage: bash ReplayRankOne25.sh scratch lo hi.
set -euo pipefail
S=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
work=$1
lo=$2
hi=$3
[ "$lo" -ge 31 ] && [ "$hi" -le 63 ] && [ "$lo" -le "$hi" ]
printf 'f40b270e1ce4eb941b8496be1e74d9c736434290a50d2f926863b414d9bf4b1b  %s\n54db2c42c77f8bbd03ee9b01c89dc3f2d4a34562705f404b9e4a83b4c1f57c82  %s\n' "$S/PairedSpan125.tar.gz" "$S/CrossSpan125.tar.gz" | sha256sum -c -
mkdir -p "$work"; cd "$work"
tar xzf "$S/PairedSpan125.tar.gz"; tar xzf "$S/CrossSpan125.tar.gz"
flags=(-O3 -std=c++17 -Wall -Wextra -Werror)
g++ "${flags[@]}" PairedSpan125.cpp -o paired
./paired "$lo" "$hi"
cp "span-$lo-$hi.tsv" span-3-63.tsv
sed '/^int main(int argc,char\*\*argv)/,$d' PairedSpan125.cpp > PairedSpan125Core.hpp
g++ "${flags[@]}" CrossSpan125.cpp -o cross
./cross "$lo" "$hi"
cp "cross-$lo-$hi.tsv" cross-3-63.tsv
python3 enhance.py
# CRITICAL: the second-pass input no longer has the lower-bound column.
# Consume exactly the three profile columns before reading every N.
sed -e 's/PairedSpan125Core/TernarySpan125Core/' -e 's/span-3-63.tsv/cross-3-63.tsv/' -e 's/"cross-"/"ternary-"/' -e 's/int lower,n;s>>p.m>>p.M>>p.u>>lower;/int n;s>>p.m>>p.M>>p.u;/' CrossSpan125.cpp > TernaryCross125.cpp
grep -F 'int n;s>>p.m>>p.M>>p.u;' TernaryCross125.cpp >/dev/null
g++ "${flags[@]}" TernaryCross125.cpp -o ternary
./ternary "$lo" "$hi"
# Filter only by the ternary order condition; do not rely on A7's table.
awk '$2%3==0' "ternary-$lo-$hi.tsv" > coarse-ternary.tsv
# HalfBound25 applies A67's capacity/whole-envelope gate before its new
# witness-coupled mass DP; supports the whole singleton count range.
g++ "${flags[@]}" "$S/HalfBound25.cpp" -o half25
./half25 "$lo" "$hi" < coarse-ternary.tsv > after-mass.tsv 2> half25.log
cat half25.log
# Apply only the conservative A80 actual DP, without the weighted and
# balanced-split screens.  No further filter if mass already closed.
if [ -s after-mass.tsv ]; then
python3 - <<'PY'
from pathlib import Path
p=Path('TernarySpan125Core.hpp'); s=p.read_text()
a='vector<int> balls(int p,int v,int j)'; b='bool vosper=e<=J/2;'
assert a in s and b in s
p.write_text(s.replace(a,'vector<int> balls(int p,int v,int j,bool allowVosper=true)').replace(b,'bool vosper=allowVosper&&e<=J/2;'))
PY
cp "$S/ActualDP125Core80.hpp" "$S/ActualFilter80.cpp" .
g++ "${flags[@]}" ActualFilter80.cpp -o actualfilter
./actualfilter "$lo" "$hi" after-mass.tsv
cp "actual80-$lo-$hi.tsv" final.tsv
else
  : > final.tsv
fi
# Explicitly preserve every remaining N; these are not claimed excluded.
for f in coarse-ternary.tsv after-mass.tsv final.tsv; do
  awk -v file="$f" '{n+=NF-3;if($2>maxM)maxM=$2;if($3>maxU)maxU=$3}END{print file,"rows="NR,"N="n+0,"maxM="maxM+0,"maxU="maxU+0}' "$f"
done
sha256sum coarse-ternary.tsv after-mass.tsv final.tsv
if [ -s final.tsv ]; then
  echo 'FINAL_RESIDUAL_BEGIN'
  head -n 100 final.tsv
  echo 'FINAL_RESIDUAL_END'
fi
