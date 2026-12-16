#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "usage: $0 DEGREE MIN_ACTIVE_VARIABLES MAX_ACTIVE_VARIABLES" >&2
  exit 2
fi

degree=$1
min_n=$2
max_n=$3
for value in "$degree" "$min_n" "$max_n"; do
  if [[ ! "$value" =~ ^[0-9]+$ ]]; then
    echo "all arguments must be nonnegative integers" >&2
    exit 2
  fi
done
if (( degree < 2 || degree > 16 || min_n < 2 || max_n > 16 || min_n > max_n )); then
  echo "supported range: 2 <= DEGREE <= 16 and 2 <= MIN <= MAX <= 16" >&2
  exit 2
fi

script_dir=$(cd "$(dirname "$0")" && pwd)
build_dir=$(mktemp -d "${TMPDIR:-/tmp}/sniper-vstab-D16.XXXXXX")
trap 'rm -rf "$build_dir"' EXIT

# D=16,N=32 are capacity bounds only. The algorithm is unchanged.
# Keep assertions enabled: in particular, the packed-lane check off<64
# must remain active for every requested support-size batch.
sed 's/const int D=8, N=2\*D/const int D=16, N=2*D/' \
  "$script_dir/AllProfilesFast104.cpp" > "$build_dir/AllProfilesFast104-D16.cpp"

g++ -O3 -std=c++17 "$build_dir/AllProfilesFast104-D16.cpp" -o "$build_dir/allprofiles"
"$build_dir/allprofiles" "$degree" "$degree" "$min_n" "$max_n"
