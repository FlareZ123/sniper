# Saturated H4[4] residual solver
See [proof note](../../im-results/saturated-residual-state-branch-agent4.md) and [coverage](coverage.json). Python 3, numpy, scipy for proposals; standalone checker uses only stdlib.
```sh
python prepare_roots.py
mkdir -p runs traces
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python closure_h4.py --root 335 --orientation row --seconds 300 --nodes 4000 --detail
python verify_trace.py traces/335-row.json.gz
python batch.py
```
The exact prior artifact roots_s4.json may also be used. The compact projection preserves all base IDs and budgets. Run only pending cases from the ledger. EXACT_CLOSED means all integer branch nodes closed; CHECKED means standalone trace replay. Caps and missing results remain unresolved. Prior screens and earlier certified orientations are separate inherited premises.
