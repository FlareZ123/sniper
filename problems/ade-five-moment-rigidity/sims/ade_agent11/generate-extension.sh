#!/usr/bin/env bash
# Run in a clean scratch directory copied from sims/ade_agent11.
set -euo pipefail
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 ADE_POOL=6000
export PYTHONHASHSEED=0
python - <<'PY'
import base64,lzma,pickle
from pathlib import Path
from ade_exact import cols
Path('fixed-small.json').write_bytes(lzma.decompress(base64.b64decode(Path('fixed-small.json.xz.b64').read_bytes())))
with open('cols.pkl','wb') as f: pickle.dump(cols,f)
PY
g++ -O3 -shared -fPIC projdist.cpp -o libprojdist.so
python -u projdist.py 0 1 2 3 4 5 6 7 8 9
for lo in 190 180 170 160 150 140 130; do
  hi=$((lo+9))
  if (( hi > 196 )); then hi=196; fi
  python -u fastrec_proj.py "$lo" "$hi" 12 | tee "generate-$lo.log"
done
python collect.py 130 196
python -u replay_ext.py fixed-130-196.json.xz | tee replay-130-196.log
