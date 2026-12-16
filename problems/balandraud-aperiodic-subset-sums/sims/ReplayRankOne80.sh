#!/bin/sh
# Usage: sh ReplayRankOne80.sh scratch-directory [lo=24] [hi=30] [node-limit=0]
set -eu
S=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
work=$1
lo=24; hi=30; lim=0
if [ "$#" -ge 2 ]; then lo=$2; fi
if [ "$#" -ge 3 ]; then hi=$3; fi
if [ "$#" -ge 4 ]; then lim=$4; fi
[ "$lo" -ge 24 ] && [ "$hi" -le 34 ] && [ "$lo" -le "$hi" ]
printf 'f40b270e1ce4eb941b8496be1e74d9c736434290a50d2f926863b414d9bf4b1b  %s\n54db2c42c77f8bbd03ee9b01c89dc3f2d4a34562705f404b9e4a83b4c1f57c82  %s\n' "$S/PairedSpan125.tar.gz" "$S/CrossSpan125.tar.gz" | sha256sum -c -
mkdir -p "$work"; cd "$work"
tar xzf "$S/PairedSpan125.tar.gz"; tar xzf "$S/CrossSpan125.tar.gz"
CXX=g++; flags='-O3 -std=c++17 -Wall -Wextra -Werror'
$CXX $flags PairedSpan125.cpp -o paired
./paired "$lo" "$hi"
cp "span-$lo-$hi.tsv" span-3-63.tsv
sed '/^int main(int argc,char\*\*argv)/,$d' PairedSpan125.cpp > PairedSpan125Core.hpp
$CXX $flags CrossSpan125.cpp -o cross
./cross "$lo" "$hi"
cp "cross-$lo-$hi.tsv" cross-3-63.tsv
python3 enhance.py
sed -e 's/PairedSpan125Core/TernarySpan125Core/' -e 's/span-3-63.tsv/cross-3-63.tsv/' -e 's/"cross-"/"ternary-"/' -e 's/int lower,n;s>>p.m>>p.M>>p.u>>lower;/int n;s>>p.m>>p.M>>p.u;/' CrossSpan125.cpp > TernaryCross125.cpp
$CXX $flags TernaryCross125.cpp -o ternary
./ternary "$lo" "$hi"
cp "ternary-$lo-$hi.tsv" "residual-$lo-$hi.tsv"
python3 - <<'PY'
from pathlib import Path
p=Path('TernarySpan125Core.hpp'); s=p.read_text()
a='vector<int> balls(int p,int v,int j)'; b='bool vosper=e<=J/2;'
assert a in s and b in s
p.write_text(s.replace(a,'vector<int> balls(int p,int v,int j,bool allowVosper=true)').replace(b,'bool vosper=allowVosper&&e<=J/2;'))
PY
cp "$S/ActualDP125Core80.hpp" "$S/ActualFilter80.cpp" "$S/ExactEnhanced80.cpp" .
$CXX $flags ActualFilter80.cpp -o actualfilter
./actualfilter "$lo" "$hi" "residual-$lo-$hi.tsv"
$CXX $flags ExactEnhanced80.cpp -o enhanced
./enhanced "$lo" "$hi" "$lim" "actual80-$lo-$hi.tsv" > search.out 2> search.log
cat search.out
python3 "$S/CheckRankOne80.py" "actual80-$lo-$hi.tsv" search.log > RankOneExact80.actual
if [ "$lo" = 24 ] && [ "$hi" = 30 ]; then
    printf '%s\n' 'f0ae112daa640d86cb5687329a9c532d3deba208a00111861abf78073510e6b6  actual80-24-30.tsv' 'a305000eadbcaf322341b3e7de6653312c4b512be556e69f630c2c47c20234bd  RankOneExact80.actual' | sha256sum -c -
fi
