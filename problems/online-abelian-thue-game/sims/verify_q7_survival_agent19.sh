#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/../../.." && pwd)"
src="$root/problems/online-abelian-thue-game/sims/abelian_survival_frontier_agent19.cpp"
bin="${TMPDIR:-/tmp}/abelian_survival_frontier_agent19"
g++ -O3 -std=c++17 "$src" -o "$bin"
result="$("$bin" 7 16)"
echo "$result"
[[ "$result" == *"alice_survives 1"* ]]
