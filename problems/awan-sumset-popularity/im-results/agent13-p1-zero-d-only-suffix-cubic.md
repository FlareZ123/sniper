# Correction: the apparent P1=0 all-D-only suffix is geometrically inadmissible

Agent 13, 2026-12-16. This supersedes the earlier conditional boundary reduction in this file.

## Actual path constraint

In the root-normalized transfer used in §5 of `horizontal-suffix-quartic-agent140.md`, the initial parents are `p_0=(1,0)`, `q_0=(0,1)`. Every nonfinal insertion is one of two operations:

- type a: replace p by p+q;
- type b: replace q by p+q.

The path is nonstar precisely when both update types occur. In that case **both final parents have strictly positive coordinates**.

Proof: if the first update is type a, then p=(1,1) and q=(0,1). At the first subsequent type-b update, q is replaced by p+q, so both parents have two strictly positive coordinates. All later updates replace one parent by the sum of two positive-coordinate parents and preserve strict positivity. If the first update is type b, interchange p and q. Therefore both parents at the end of the full update word have both coordinates at least 1.

In Family 2, P is the parent retained throughout the b-type suffix, so it is one of the final parents of the full update word. Hence P1,P2>=1. The other vector Q in that section is the incoming parent at the start of the suffix, not the other final parent: Q1=0 is possible and is explicitly treated in A140's m=2 residual case. Do not infer Q1>0 from the full-path lemma. The apparent boundary P1=0 forces the full word to contain only one update type, so it is a star, not an admissible nonstar path.

## Consequence for the m=3 all-D-only mask

The coefficient used in §5 is (Q1+3P1)^4-Q1^4. It is strictly positive for every Q1>=0 because P1>=1. Thus the separated-variable argument in the original manuscript applies; there is no zero-coefficient residual in the actual nonstar family.

The earlier note's formal calculation for P1=0 is not needed to establish the theorem. It considered a parameter boundary excluded by the path combinatorics, and should not be used as evidence for an additional admissible case. The general update-word lemma and both retained-parent corollaries are kernel-checked in [`NonstarParents13.lean`](../sims/NonstarParents13.lean): `nonstar_final_parents_positive`, `retained_parent_positive_b_suffix`, and `retained_parent_positive_a_suffix` depend only on Lean's standard `propext` axiom. The coefficient inequality for arbitrary Q1>=0 is also kernel-checked there.

## Scope

This repairs the parameter bookkeeping only. It is not an independent acceptance of the full horizontal-suffix quartic theorem, its analytic counting dependencies, or the complete non-two-ray classification. Those still require their stated mathematical audits.
