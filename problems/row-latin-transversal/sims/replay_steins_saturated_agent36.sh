#!/usr/bin/env bash
# Reproduce the eight saturated six-exception cases at n=12.
# Usage: bash replay_steins_saturated_agent36.sh /path/to/lean-4.36.0-rc2-linux [output-directory]
set -euo pipefail
lean_root="$(realpath "$1")"
src="$(cd "$(dirname "$0")" && pwd)"
out="$(realpath -m "${2:-steins-saturated-replay}")"
mkdir -p "$out"
export LD_LIBRARY_PATH="$lean_root/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
CXX="${CXX:-g++}"
"$CXX" -std=c++20 -O3 -Wall -Wextra "$src/steins_blocked_cegar_agent36.cpp" \
  "$lean_root/lib/lean/libcadical.a" -L"$lean_root/lib" -Wl,-rpath,"$lean_root/lib" \
  -l:libc++.so.1 -l:libc++abi.so.1 -l:libunwind.so.1 -pthread -ldl -o "$out/search"
"$CXX" -std=c++20 -O3 -DREPLAY_ONLY "$src/steins_blocked_cegar_agent36.cpp" -o "$out/replay"
"$CXX" -std=c++20 -O3 "$src/check_rup_lrat_agent36.cpp" -o "$out/check"
cd "$out"
"$lean_root/bin/cadical" --version
for f in 3 4; do
  if [[ "$f" == 3 ]]; then types=(111 21 3); else types=(1111 211 22 31 4); fi
  for g in "${types[@]}"; do
    s="n12f${f}g${g}"
    ./search 12 6 "$f" "$g" 1 4 20000 "$s-cegar.cnf" >"$s-cegar.log" 2>&1
    grep '^UNSAT after ' "$s-cegar.log"
    ./replay replay 12 6 "$f" "$g" 1 "$s-cegar.cnf.patterns" "$s-replay.cnf"
    cmp "$s-cegar.cnf" "$s-replay.cnf"
    rm "$s-replay.cnf" "$s-replay.cnf.patterns"
    set +e
    "$lean_root/bin/cadical" --no-binary --lrat "$s-cegar.cnf" "$s-proof.lrat" >"$s-proof.log" 2>&1
    result=$?
    set -e
    [[ "$result" == 20 ]]
    ./check "$s-cegar.cnf" "$s-proof.lrat" | tee "$s-check.log"
    sha256sum "$s-cegar.cnf" "$s-cegar.cnf.patterns" "$s-proof.lrat"
  done
done
