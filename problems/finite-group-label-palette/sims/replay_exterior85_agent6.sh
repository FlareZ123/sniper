#!/usr/bin/env bash
set -euo pipefail

echo "Pinned source revision: 6bf1a251d814e7cdc5e5629cc77108d14d45696d"
echo "Reusable lease CI branch: ci/agent6"
root="$(git rev-parse --show-toplevel)"
src="$root/problems/finite-group-label-palette/sims"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

g++ -O3 -mavx2 -std=c++17 "$src/exterior_palette85.cpp" -o "$tmp/generator"
g++ -O3 -mavx2 -std=c++17 "$src/verify_exterior85.cpp" -o "$tmp/verifier"

for pi in 0 1; do
  (
    cd "$tmp"
    ./generator "$pi" 1
    ./verifier "$pi" "ext85-$pi.txt" 1
  )
done

cat > "$tmp/expected.sha256" <<'EOF'
57c70d12d9b44e3e348f098c1e68932390fa572e323f71d6ecf2a7a6ead789ca  ext85-0.txt
9205f29a65fe3ac15b27bde87b2b2baaf73f040ee113d55d18a52cfc20bbb595  ext85-1.txt
EOF
(
  cd "$tmp"
  sha256sum --check expected.sha256
)
