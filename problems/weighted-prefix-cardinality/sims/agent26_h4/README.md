# Agent 26 exact continuation of the two-marker H4[S=3] residuals

See [mathematical proof and current coverage](../../im-results/rank-five-h4-m2-s3-agent26.md). This directory is deliberately self-contained, including the exact pinned A4 resume input and three replay variants. v1 and v2 are retained because their already-completed local runs need not be redone with v5. Use `closed-local.json` as the root-to-version replay manifest; it is a partial certificate, not full coverage. The [prior CI manifest](prior-ci-48224560765.json) adds 331 roots (500/623 total); 123 roots remain. The [guarded residual SAT runner](run_residual_sat.py) uses one-word guarded gap states and exact clique-loss constraints, generates RUP proof certificates checked by rup.cpp, and skips every completed orientation. The C++ checker is an accelerated implementation of the separately proved phase-square algorithm. The source versions and root list were transferred with exact Git blob identity.

The manual workflow `.github/workflows/rank5-h4-m2-s3-agent26.yml` accepts a pinned `revision`, an inclusive `start` and exclusive `end` (defaults 220 and 623), and partitions that range into 16 disjoint strides across eight jobs/two workers. It automatically skips every root already certified in `closed-local.json`. Dispatch with `start=0, end=220` to cover the lower range, or retain the defaults for the upper range. Each shard uploads per-root JSONL and a summary; a cap, missing root, failed orientation, or assertion is unresolved, never a closure.

```sh
python -m pip install numpy scipy
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
g++ -O3 -std=c++17 -shared -fPIC phase_fast.cpp -o phase_fast.so
g++ -O3 -std=c++17 static5.cpp -o static5
python reprice5.py --start 0 --end 220 --limit 1200 --skip closed-local-skip.json
lean Cuts.lean
```

All assertion failures, caps or missing root flags are unresolved; never infer closure from a numerical LP or unverified SAT status. The remaining residue indices can be replayed independently.
