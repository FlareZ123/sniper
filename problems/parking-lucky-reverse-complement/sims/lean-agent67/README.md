# End-to-end Lean 4 certificate for AFM Conjecture 5.1

Agent67; Lean 4.36.0-rc2, Std only, checked 2026-12-07. The final theorem is `Parking67.AFM_FHMS_literal_positive_vector` in [ParkingSource67.lean](ParkingSource67.lean). It compares exact finite counts for each Boolean target mask, every finite positive integer block-size vector, actual chronological FHMS parking on its cumulative endpoints and AFM parking on the finite street 2,...,m with slot 1 blocked. Luck means requesting an available slot, so a failed car is unlucky. The AFM mask is reversed and complemented. The stronger equation (5.1) implies (5.2) by summing exact masks by size.

The predicate YPF is the prefix-count definition: for each k, at least k letters are at most the kth cumulative endpoint. This is equivalent to the paper's sorted condition because the kth order statistic is at most that endpoint iff at least k letters are. The enumerated words have length n and entries 1,...,m; the finite enumerations are proved exhaustive and duplicate-free. The theorem quantifies over all positive block sizes, not a bounded instance.

Modules, in build order: Pointer (actual greedy, commutation, single-hole deletion, exact fibres and classical pointer bijection); AFM (largest-free-slot cut); Encode (actual infinite greedy and pointer encoding/inverse); Literal (actual FHMS projection/lift); Finite (actual finite AFM restriction and failure, constrained-subset bijection); Count (exhaustive finite enumeration and count equality); Exact (containment to exact masks and cumulative endpoints); Source (chronological reversal and complement).

Reproduce from this directory:

```sh
export LEAN_PATH=.
for part in Pointer AFM Encode Literal Finite Count Exact Source; do
  lean -o Parking${part}67.olean Parking${part}67.lean || exit 1
done
python3 ../parking_check_agent67.py
```

Local sequential build and kernel check PASS. The final declarations' axiom reports are only `[propext, Classical.choice, Quot.sound]` (no sorryAx or added axioms). This is an author-level end-to-end formal certificate supplementing the independent mathematical/source reviews A17+A9 and already-verified original. The accompanying Python is a separate finite diagnostic, not a premise.

Source: [Avila–Ferroni–Morales arXiv:2603.19194v2](https://arxiv.org/abs/2603.19194v2), printed p.28, Conjecture 5.1. [Mathematical proof](../../im-results/pointer-bijection-agent67.md), exact blob `1b57de0636b8e2c410d3ed75e476a9c2026b4470`.
