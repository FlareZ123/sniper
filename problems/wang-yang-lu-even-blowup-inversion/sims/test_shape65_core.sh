#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p core-output
test "$(git rev-parse HEAD:problems/wang-yang-lu-even-blowup-inversion/sims/sharp_core_shapes58.cpp)" = 06c17a1a321868beb6d0910f1ea0948f3f2f069e
test "$(git rev-parse HEAD:problems/wang-yang-lu-even-blowup-inversion/sims/sharp_core_deletion142.cpp)" = 65680de80f6d4e45f6b7608cbfd55a8e4439d08c
test "$(git rev-parse HEAD:problems/wang-yang-lu-even-blowup-inversion/sims/build_projected_cover17.py)" = 4c3bbdc7d2c33ec86111caf13edf4f1d79c6b86b
test "$(git rev-parse HEAD:problems/wang-yang-lu-even-blowup-inversion/sims/general_core_agent131.cpp)" = 52afceec91cfdffe95e4fdd9625b34a12ff3b975
test "$(git rev-parse HEAD:problems/wang-yang-lu-even-blowup-inversion/sims/verify_general_core_agent131.py)" = 70fa8e8c4f0d0cc361bc56d3796e181214a1e772
g++ -O3 -std=c++20 sharp_core_shapes58.cpp -o shapes
./shapes 16 > shapes16.txt
echo '961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf  shapes16.txt' | sha256sum -c
python3 verify_general_core_agent131.py shapes16.txt | tee core-output/descriptors.txt
grep -F 'shape ids 65,66,67,68,69,73' core-output/descriptors.txt
SHAPE="$(awk '$1 == 65 { print $4 }' shapes16.txt)"
test -n "$SHAPE"
printf 'shape65=%s\n' "$SHAPE" | tee core-output/shape65.txt
python3 build_projected_cover17.py sharp_core_deletion142.cpp corebuild
g++ -O3 -std=c++20 general_core_agent131.cpp -lcadical -lpthread -o core
A131_SHAPE="$SHAPE" A131_COMPARE=1 ./core 0 10 1 1000000 2>&1 | tee core-output/shape65-first10.log
grep -F 'TOTAL cores=10 ' core-output/shape65-first10.log
if grep -Eq 'batch comparison mismatches=[1-9]' core-output/shape65-first10.log; then
  echo 'Batched extension and literal replay disagree.' >&2
  exit 1
fi
