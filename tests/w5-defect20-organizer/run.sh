#!/usr/bin/env bash
set -euo pipefail
# Recovered record-library and conditional arithmetic replay only.
# The profile exclusions were already replayed by Agent125; this script does not claim to verify them.
src="$(cd -- "$(dirname -- "$0")" && pwd)"
test "$(git hash-object "$src/w5_honeycomb125.cpp")" = '698755b33b57152eea4e690bda077e81fa010b1d'
test "$(git hash-object "$src/w5_rows125.cpp")" = '4da16621ddfb2c177a319c84b4b58eac4e884f8d'
test "$(git hash-object "$src/w5_rows2_125.cpp")" = 'b215bf841da813be26baee976ff54c3840072b61'
test "$(git hash-object "$src/W5Defect20ArithmeticAgent122.lean")" = '00a3c62586175d9e0ba454d864ae0dc37e04c5a4'
test "$(git hash-object "$src/verify_shapes.py")" = '4e148a3cd493d55edf9b7eeb8628f714c4155260'
work="$(mktemp -d)"
trap 'rm -rf -- "$work"' EXIT
g++ -O3 -std=c++17 "$src/w5_honeycomb125.cpp" -o "$work/honeycomb"
g++ -O3 -std=c++17 "$src/w5_rows125.cpp" -o "$work/rows1"
g++ -O3 -std=c++17 "$src/w5_rows2_125.cpp" -o "$work/rows2"
"$work/honeycomb" 12 > "$work/small.txt"
"$work/rows1" 22 > "$work/rows1.txt"
"$work/rows2" 22 17 7 > "$work/rows2.txt"
python3 "$src/verify_shapes.py" "$work/small.txt" "$work/rows1.txt" "$work/rows2.txt"
lean --trust=0 -DwarningAsError=true "$src/W5Defect20ArithmeticAgent122.lean"
cp "$src/W5Defect20ArithmeticAgent122.lean" "$work/Audit.lean"
for theorem in weighted_excess_ge_158 nonprivate_rights_ge_606 six_support_excess_ge_361; do
  printf '\n#print axioms W5Defect20ArithmeticAgent122.%s\n' "$theorem" >> "$work/Audit.lean"
done
lean --trust=0 -DwarningAsError=true "$work/Audit.lean" | tee "$work/axioms.txt"
for theorem in weighted_excess_ge_158 nonprivate_rights_ge_606 six_support_excess_ge_361; do
  grep -Fx "'W5Defect20ArithmeticAgent122.$theorem' depends on axioms: [propext, Quot.sound]" "$work/axioms.txt"
done
