#!/usr/bin/env bash
set -euo pipefail

LEAN="${LEAN:-lean}"
CXX="${CXX:-g++}"
ROOT="problems/online-abelian-thue-game/sims"

test "$(git hash-object "$ROOT/abelian_minimax_critic.cpp")" = c3688ee8f05c4fa60d5ff5244c922cfa4547d713
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true "$ROOT/AbelianBlocked8.lean"
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true "$ROOT/Pack64.lean"
"$LEAN" --trust=0 --error=hasSorry -DwarningAsError=true "$ROOT/AbelianBlockedExhaustive.lean"
"$CXX" -O3 -std=c++17 -Wall -Wextra -Werror "$ROOT/abelian_minimax_critic.cpp" -o /tmp/abelian-critic-agent8

/tmp/abelian-critic-agent8 test | tee /tmp/abelian-blocked-test
grep -Fq 'blocked-mask exhaustive safe words: 6221 PASS' /tmp/abelian-blocked-test

"$CXX" -O3 -std=c++17 -Wall -Wextra -Werror "$ROOT/verify_blocked_seven_colors_agent8.cpp" -o /tmp/verify-blocked7-agent8
/tmp/verify-blocked7-agent8 | tee /tmp/abelian-seven-color-blocked-test
grep -Fq 'seven-color blocked-mask exhaustive safe words: ' /tmp/abelian-seven-color-blocked-test
grep -Fq ' PASS' /tmp/abelian-seven-color-blocked-test

for pair in '1 2' '2 3' '3 5' '4 7' '5 11' '6 15'; do
  read -r q h <<< "$pair"
  /tmp/abelian-critic-agent8 "$q" "$h" "$((h-1))" | tee /tmp/abelian-boundary
  grep -Fq "$q $((h-1)) survive=1 " /tmp/abelian-boundary
  grep -Fq "$q $h survive=0 " /tmp/abelian-boundary
done

/tmp/abelian-critic-agent8 6 15 14 no-sep | tee /tmp/abelian-no-separator
grep -Fq '6 14 survive=1 ' /tmp/abelian-no-separator
grep -Fq '6 15 survive=0 ' /tmp/abelian-no-separator

echo 'Lean blocked-mask equations and exact minimax regression: PASS'
