#!/bin/sh
set -eu
src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if [ "$#" -gt 0 ]; then
  mkdir -p "$1"
  out=$(CDPATH= cd -- "$1" && pwd)
else
  out=$(mktemp -d)
fi
mkdir -p "$out/patterns"
CXX=${CXX:-g++}
for spec in "covers4 singular_cover4_agent29.cpp" "canon4 singular_cover4_canon_agent29.cpp" "stable4 singular_cover4_stability_agent29.cpp" "lift5 singular_translate_n5_agent29.cpp"; do
  set -- $spec
  "$CXX" -O3 -march=native -std=c++17 -Wall -Wextra "$src/$2" -o "$out/$1"
done
"$out/covers4" > "$out/covers.txt" 2> "$out/covers.log"
awk '/^tasks=/{split($1,a,"="); tasks=a[2]} /^DONE /{if(seen[$2]++)exit 1; count++} END{if(tasks!=count || tasks==0)exit 1;for(i=0;i<tasks;i++)if(!seen[i])exit 1}' "$out/covers.log"
"$out/canon4" "$out/covers.txt" > "$out/canonical.txt" 2> "$out/canon.log"
"$out/stable4" "$out/canonical.txt" "$out/patterns/p" > "$out/stable.txt" 2> "$out/stable.log"
"$out/lift5" "$out/canonical.txt" "$out/patterns/p" > "$out/lift.txt" 2> "$out/lift.log"
n=$(wc -l < "$out/canonical.txt")
test "$n" -gt 0
test "$(wc -l < "$out/stable.txt")" -eq "$n"
test "$(wc -l < "$out/lift.txt")" -eq "$n"
awk 'NR==FNR{if($1!=NR-1 || $2==0 || $3==0)exit 1; n[$1]=$2*$3; total+=n[$1]; next} {if($1!=FNR-1 || $4!=n[$1] || $4!=$2*$3)exit 1; count+=$4} END{if(total==0 || count!=total)exit 1; print "Total exact lift witnesses:",count}' "$out/stable.txt" "$out/lift.txt"
grep '^PASS ' "$out/lift.log"
cat "$out/canon.log" "$out/stable.log"
printf 'Full replay output: %s\n' "$out"
