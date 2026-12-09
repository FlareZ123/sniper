# Agent 26 exact continuation of the two-marker H4[S=3] residuals

See [mathematical proof and current coverage](../../im-results/rank-five-h4-m2-s3-agent26.md). This directory is deliberately self-contained, including the exact pinned A4 resume input and three replay variants. v1 and v2 are retained because their already-completed local runs need not be redone with v5. Use `closed-local.json` as the root-to-version replay manifest; it is a partial certificate, not full coverage. The C++ checker is an accelerated implementation of the separately proved phase-square algorithm. The source versions and root list were transferred with exact Git blob identity.

```sh
python -m pip install numpy scipy
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
g++ -O3 -std=c++17 -shared -fPIC phase_fast.cpp -o phase_fast.so
g++ -O3 -std=c++17 static5.cpp -o static5
python reprice5.py --start 220 --end 623 --stride 16 --limit 1200
lean Cuts.lean
```

All assertion failures, caps or missing root flags are unresolved; never infer closure from a numerical LP status. The remaining residue indices can be replayed independently.
