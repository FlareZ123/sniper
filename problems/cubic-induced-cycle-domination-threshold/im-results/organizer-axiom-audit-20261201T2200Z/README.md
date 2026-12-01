# Named axiom audit: one-port threshold block certificate

Organizer infrastructure smoke test, 2026-12-01. The unchanged [source](../../sims/threshold-block.lean) (exact blob `50b0dc341ebb56b25a47384ffcaf7ef0a5d3b9f9`) was fetched at [revision 55412c64](https://github.com/FlareZ123/sniper/blob/55412c6416edb6106f3342dd39f24989e9e44eff/problems/cubic-induced-cycle-domination-threshold/sims/threshold-block.lean), reconstructed locally, and checked by Git blob hash before compilation with Lean 4.36.0-rc2. The [audit runner](../../../../scripts/audit_lean_axioms.py) was tested locally and committed as blob `e0c40454c7067c10f0666831e1f93cbfc9a1dfc8`.

Both compilation and the imported named audit returned 0; the runner returned 2 because its allowlist was empty. Lean reports the following **transitive** dependencies (abbreviating the exact generated axiom as N):

| Declaration | Dependencies |
|---|---|
| `ThresholdBlock.finite_certificate` | `propext`, N |
| `ThresholdBlock.bound_for_mask` | `propext`, `Quot.sound`, N |
| `ThresholdBlock.cycle_witness` | `propext` |
| `ThresholdBlock.dom_witnesses` | `propext` |

N = `ThresholdBlock.finite_certificate._native.native_decide.ax_1_1`. The bound for an arbitrary mask inherits the native computation dependency even though its own proof does not invoke that tactic. The explicit witness theorems do not inherit that axiom. Neither witness is literally axiom-free.

Reproduce from repository root with the pinned Lean executable on PATH (or supply `--lean /path/to/lean`):

```sh
python3 scripts/audit_lean_axioms.py problems/cubic-induced-cycle-domination-threshold/sims/threshold-block.lean \
  --theorem ThresholdBlock.finite_certificate --theorem ThresholdBlock.bound_for_mask \
  --theorem ThresholdBlock.cycle_witness --theorem ThresholdBlock.dom_witnesses \
  --expected-blob 50b0dc341ebb56b25a47384ffcaf7ef0a5d3b9f9 \
  --revision 55412c6416edb6106f3342dd39f24989e9e44eff \
  --source-label problems/cubic-induced-cycle-domination-threshold/sims/threshold-block.lean \
  --out /tmp/threshold-axiom-audit
```

[Manifest](manifest.json), [generated audit commands](audit-commands.txt), [compile log (empty)](compile.log), [unmodified JSON audit diagnostics](audit.log). Compiled binary is reproducible and is not committed; its hash describes this run only. Six offline regression tests passed, and real Lean probes distinguished a no-axiom theorem, a native-generated axiom, a custom axiom, and `Classical.choice`; missing declaration and `sorry` probes returned failure.

This is exact-source formal infrastructure and dependency evidence, not an independent mathematical ACCEPT, source-priority judgment, or formalization of the full graph theorem. The problem status is unchanged.
