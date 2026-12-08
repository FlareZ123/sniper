#!/usr/bin/env bash
set -euo pipefail
# Run from the repository directory im-results/lean-agent108 (or any cwd).
# The exact three A9 dependencies are checked before copying. The generated
# tree hints are untrusted; only kernel checks of all 24 layers establish proof.
src=$(cd -- "$(dirname -- "$0")" && pwd)
base="$src/../lean-agent9"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
for record in \
  'GreedyCore9 c93c1783899db5ef676430e03a670cd039a4ed8d' \
  'RepSearch9 67f26571856e49290f454ea94e49a51584ea5d93' \
  'GreedyPrefix9 eecef65a93874c595f34383fb2e92ab0c3317158'; do
  read -r module sha <<< "$record"
  test "$(git hash-object "$base/$module.lean")" = "$sha"
  cp -- "$base/$module.lean" "$work/"
done
cp -- "$src"/{Monotonicity108Core.lean,FifthSmall108.lean,AffinePeriod108.lean,cover108layers.cpp,render108.py,fifth-polytope108.cpp} "$work/"
cd "$work"
export LEAN_PATH=.
lean --version
for module in GreedyCore9 RepSearch9 GreedyPrefix9 Monotonicity108Core; do
  lean -o "$module.olean" "$module.lean"
done
lean FifthSmall108.lean
lean AffinePeriod108.lean
g++ -O3 -std=c++17 -Wall -Wextra -Werror fifth-polytope108.cpp -o checkFifth
./checkFifth
g++ -O3 -std=c++17 -Wall -Wextra cover108layers.cpp -o cover108layers
./cover108layers > generated108.txt
printf '%s\n' 'e93815667aecf33b9ca69a9b77cd675ee0389a98dcad6b5a965a17f271f16b2f  generated108.txt' | sha256sum -c -
python3 render108.py generated108.txt
printf '%s\n' '7bd2b98e50e85546e99790343117b19991e46d800c66e20e2371c695171317b8  Monotonicity108Final.lean' | sha256sum -c -
test "$(sha256sum Cover108_*.lean | sha256sum | cut -d' ' -f1)" = 'ef8146382ab1fe88041a9b3742de83a3cb35fd74df5bdb0e27804794ebe70ea2'
for src in Cover108_*.lean; do
  lean -o "${src%.lean}.olean" "$src"
done
lean Monotonicity108Final.lean
