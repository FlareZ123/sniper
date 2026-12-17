#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/../../.." && pwd)"
src="$root/problems/online-abelian-thue-game/sims/abelian_insertion_minimax_agent19.cpp"
bin="${TMPDIR:-/tmp}/abelian_insertion_minimax_agent19"
g++ -O3 -std=c++17 -Wall -Wextra -Werror "$src" -o "$bin"
expected=(0 2 3 5 7 11 15)
for q in 1 2 3 4 5 6; do
  h="${expected[$q]}"
  lower="$("$bin" "$q" "$((h - 1))")"
  upper="$("$bin" "$q" "$h")"
  echo "$lower"
  echo "$upper"
  [[ "$lower" == *"win=0"* ]]
  [[ "$upper" == *"win=1"* ]]
done
q7="$("$bin" 7 15)"
echo "$q7"
[[ "$q7" == *"win=0"* ]]
