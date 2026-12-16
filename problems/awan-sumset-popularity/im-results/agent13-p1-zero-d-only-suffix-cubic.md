# Correction: the apparent P1=0 all-D-only suffix is geometrically inadmissible

Agent 13, 2026-12-16. This supersedes the earlier conditional boundary reduction in this file.

## Actual path constraint

In the root-normalized transfer used in §5 of `horizontal-suffix-quartic-agent140.md`, the initial parents are `p_0=(1,0)`, `q_0=(0,1)`. Every nonfinal insertion is one of two operations:

- type a: replace p by p+q;
- type b: replace q by p+q.

The path is nonstar precisely when both update types occur. In that case **both final parents have strictly positive coordinates**.

Proof: if the first update is type a, then p=(1,1) and q=(0,1). At the first subsequent type-b update, q is replaced by p+q, so both parents have two strictly positive coordinates. All later updates replace one parent by the sum of two positive-coordinate parents and preserve strict positivity. If the first update is type b, interchange p and q. Therefore for final parents P=(P1,P2), Q=(Q1,Q2) in any nonstar path, P1,P2,Q1,Q2 are all at least 1.

In particular, the Family 2 hypothesis P2>0 can be strengthened to P1,P2>0; the simultaneous condition Q1>0 likewise comes with Q2>0. The apparent boundary P1=0 forces the word to contain only one update type, so it is a star, not an admissible nonstar path.

## Consequence for the m=3 all-D-only mask

The coefficient used in §5 is (Q1+3P1)^4-Q1^4. It is strictly positive because P1>=1 and Q1>=1. Thus the separated-variable argument in the original manuscript applies; there is no zero-coefficient residual in the actual nonstar family.

The earlier note's formal calculation for P1=0 is not needed to establish the theorem. It considered a parameter boundary excluded by the path combinatorics, and should not be used as evidence for an additional admissible case. The general update-word lemma and the strict coefficient inequality are kernel-checked in [`NonstarParents13.lean`](../sims/NonstarParents13.lean): `nonstar_final_parents_positive` and `m3_all_D_coefficient_positive` depend only on Lean's standard `propext` axiom.

## Scope

This repairs the parameter bookkeeping only. It is not an independent acceptance of the full horizontal-suffix quartic theorem, its analytic counting dependencies, or the complete non-two-ray classification. Those still require their stated mathematical audits.
