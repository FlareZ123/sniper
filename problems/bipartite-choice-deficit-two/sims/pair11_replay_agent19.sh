#!/usr/bin/env bash
# Discovery is numerical; the final verifier is exact and fails if target is not attained.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
work=${1:-/tmp/pair11-agent19}
mkdir -p "$work"
cd "$work"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
g++ -O3 -std=c++17 -fopenmp "$src/pair_moments11_agent19.cpp" -o pairmom
./pairmom 11 m11.bin
g++ -O3 -std=c++17 "$src/pair_hom_lower_agent19.cpp" -o homlower
python "$src/pair_cert11_agent19.py" m11.bin raw.npz --seconds "${PAIR11_SECONDS:-900}" --target=-10 ${PAIR11_NORMALIZE:+--normalize}
python "$src/pair_hom_cert_agent19.py" m11.bin raw.npz m11.bin.children ./homlower 101/1000 --allow-below-target --dump raw.hom
python "$src/pair_polish11_agent19.py" m11.bin raw.npz m11.bin.children raw.hom polished.npz .103
python "$src/pair_hom_cert_agent19.py" m11.bin polished.npz m11.bin.children ./homlower 101/1000
sha256sum m11.bin m11.bin.children polished.npz
