#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 || ! "$1" =~ ^(21|22|23|24|25|26)$ ]]; then
  echo "usage: verify_k5_five_round_lower_agent19.sh N (21..26)" >&2
  exit 2
fi
root="$(cd "$(dirname "$0")/../../.." && pwd)"
src="$root/problems/liminal-path-bounds/sims/k5_horizon_agent19.cpp"
bin="${TMPDIR:-/tmp}/k5_horizon_agent19"
g++ -O3 -std=c++17 -Wall -Wextra -Werror "$src" -o "$bin"
"$bin" "$1" 5 5 0
