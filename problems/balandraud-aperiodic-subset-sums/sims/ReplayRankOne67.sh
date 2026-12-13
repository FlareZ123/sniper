#!/usr/bin/env bash
# Independent conservative regeneration of the ternary rank-one frontier.
# Run from any directory. Requires g++/C++17, GNU sed, Python 3 and coreutils.
set -euo pipefail
export LC_ALL=C
src=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
cp "$src"/{PairedSpan125.tar.gz,CrossSpan125.tar.gz,ActualDP125Core80.hpp,ActualFilter80.cpp,Improve67.cpp,HalfBound67.cpp,Runs67.cpp} .
printf '%s\n' \
'f40b270e1ce4eb941b8496be1e74d9c736434290a50d2f926863b414d9bf4b1b  PairedSpan125.tar.gz' \
'54db2c42c77f8bbd03ee9b01c89dc3f2d4a34562705f404b9e4a83b4c1f57c82  CrossSpan125.tar.gz' | sha256sum -c -
tar -xzf PairedSpan125.tar.gz
tar -xzf CrossSpan125.tar.gz
build() { g++ -O3 -std=c++17 -Wall -Wextra -Werror "$1.cpp" -o "$2"; }
build PairedSpan125 paired
./paired 31 63
cp span-31-63.tsv span-3-63.tsv
sed '/^int main(int argc,char\*\*argv)/,$d' PairedSpan125.cpp > PairedSpan125Core.hpp
build CrossSpan125 cross
./cross 31 63
cp cross-31-63.tsv cross-3-63.tsv
python3 enhance.py
# The first pass has an auxiliary lower-bound column; the second does not.
# The historical archived script retained the first-pass parser. Fix precisely
# that input-format mismatch; never omit the first actual N of a row.
sed -e 's/PairedSpan125Core/TernarySpan125Core/' \
    -e 's/span-3-63.tsv/cross-3-63.tsv/' \
    -e 's/"cross-"/"ternary-"/' \
    -e 's/int lower,n;s>>p.m>>p.M>>p.u>>lower;/int n;s>>p.m>>p.M>>p.u;/' \
    CrossSpan125.cpp > TernaryCross125.cpp
grep -Fq 'int n;s>>p.m>>p.M>>p.u;while(s>>n)' TernaryCross125.cpp
build TernaryCross125 ternary
./ternary 31 63
awk '$2%3==0' ternary-31-63.tsv > ternary-only.tsv
# Reuse A80's checked actual-state recursion, allowing the full m-1 state
# domain. The partition catalogue has indices 1..34. For c>34, deliberately
# weaken to f*(c+1), the elementary aperiodic projected growth lower bound.
# No out-of-domain catalogue access or stronger untested bound.
python3 - <<'PY'
from pathlib import Path
p = Path('TernarySpan125Core.hpp')
s = p.read_text()
for a,b in [
 ('vector<int> balls(int p,int v,int j)', 'vector<int> balls(int p,int v,int j,bool allowVosper=true)'),
 ('bool vosper=e<=J/2;', 'bool vosper=allowVosper&&e<=J/2;'),
 ('if(c+1>=q)return INF;auto&d=R.D[di];', 'if(c+1>=q)return INF;if(c>34)return f*(c+1);auto&d=R.D[di];')]:
    assert s.count(a) == 1, a
    s = s.replace(a,b)
p.write_text(s)
p = Path('ActualFilter80.cpp')
s = p.read_text()
assert s.count('initparts(hi);') == 1
Path('ActualFilter67.cpp').write_text(s.replace('initparts(hi);','initparts(min(hi,34));'))
PY
build ActualFilter67 actualfilter
./actualfilter 31 63 ternary-only.tsv
# Assert the complete regenerated domain used by the terminal half bound.
# m!=u ensures both halves are proper even for extreme singleton allocations.
awk '{if($1<31||$1>63||$2>1536||$2%3||$3>9||$3==$1||NF<4)exit 1; n+=NF-3}END{if(NR!=3774||n!=14013)exit 1}' actual80-31-63.tsv
printf '%s\n' \
'ac4cd0ba9bd45d5cd7c8c156fbc1df17d0c1fcd31a3eefe2bf05106df52eb926  span-31-63.tsv' \
'afb420b463c18c305721cfd79a5ab6c86fbd6f2809652eb5292fe8a1911ea008  cross-31-63.tsv' \
'7772c7d396e533b23840f1648fbfb43965dc402d213ddb47b70a719755ed88ae  ternary-31-63.tsv' \
'c7f333026c487290a5f36d8cd5235b54e2220c096e7534711558e5670494de67  ternary-only.tsv' \
'db9f655a5d45393232899a3f2c1f0cc73e68bb8f7a6b97ce94566152660bb792  actual80-31-63.tsv' | sha256sum -c -
build Runs67 runs
./runs 1536 | tee runs.log
grep -Fxq 'shapes=43250015 double=100876 Tfiltered=96562 weak=2895 invalid=2895 hits=0' runs.log
build HalfBound67 half
./half 31 63 < actual80-31-63.tsv > remaining.tsv 2> half.log
cat half.log
test ! -s remaining.tsv
grep -Fxq 'rows=3774 N=14013 survivors=0/0 minodd=9 gate1=766 gate3=13190 gate4=57' half.log
echo 'PASS: all conservatively regenerated ternary rank-one profiles m=31..63 excluded.'
