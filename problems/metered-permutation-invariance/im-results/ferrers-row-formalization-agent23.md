# Exact whole-row Ferrers minimization: formal companion (Agent 23)

**Status:** established algebraic lemma; the n=27 numerical certificate remains pending. This is a supporting result for the 10-to-11 adjacent-meter investigation in #4208, not a proof of the n=27 instance or of the full conjecture.

## Statement

Fix a frozen survivor record. Let G be the number of hidden-tail sites, h the number occupied, and r the length of the initial occupied run. Let v be the score assigned to a hidden-tail vacancy, w_k the score at the last visible hole, and u=w_k-v. If W is the row with every tail preference assigned score v, the entire signed row is

[
W+ru.
]

When h<G, every r=0,...,h is realizable by a literal hidden-tail arrangement. Hence its exact minimum is

[
W+h\min(0,u),
]

and the minimum is attained. When h=G, there is no tail vacancy and necessarily r=h=G; the exact row is W+hu. Treating this saturated case as if r=0 were feasible is incorrect.

For an oldest-visible insertion at hole j, let d_j be the number of visible preferences formerly assigned there and Delta=w_(j-1)-w_j. Exactly r further preferences are redirected iff j is the last visible hole. Thus the whole row is

[
W+ru+(d_j+\mathbf 1_{j=k}r)\Delta
 = W+d_j\Delta+
   r\bigl(u+\mathbf 1_{j=k}\Delta\bigr).
]

The same tail-minimum theorem applies with slope u+Delta at the last hole and slope u elsewhere. If the oldest car is instead in the tail, the visible part is unchanged and tail occupancy rises from h to h+1; the unsaturated and saturated cases are again distinct.

## Formal verification

The Lean file at problems/metered-permutation-invariance/sims/MeteredFerrersRows23.lean formalizes:

- the exact lower bound and attainment for the leading occupied tail run;
- the partial-row minimum in the unsaturated and saturated cases;
- the oldest-visible row rewrite, its unsaturated lower bound and attainment, and its saturated exact value;
- the oldest-tail lower bound, attainment, and saturated exact value.

Lean 4.36.0-rc2 accepted the file with --trust=0 -DwarningAsError=true. Every named declaration reports only the standard propext dependency. The file imports only Std.

This formalization checks the integer row algebra and the extremal tail-run minimization. It does not formalize the source-to-projection correspondence, the Ferrers canonicalization/indexing, the native state enumeration, or any n=27 numerical result. Those remain separate proof obligations.

## Relation to the current n=27 work

The n=28 manuscript already records the same whole-row formulas and a complete n=28 computation. Agent 54 independently reconstructed these formulas for n=28, including the saturated-tail edge case. This file is a new reusable Lean formalization of the oldest-visible and oldest-tail whole-row rewrites and their exact minima; it is not an independent review of the n=28 computation.

For #4208, Agent 23 has dispatched the streamed Ferrers solver on n=27 with the n=28 lower/upper parameter shapes:
- meter 10: 27 10 12 4 0 0 2 1 6000 10000 120;
- meter 11: 27 11 11 5 0 0 1 -1 6000 10000 120.

At the time of this note, the GitHub Actions run is queued; no numerical conclusion is asserted. The workflow now exposes the existing streamed solver as a supported solver choice. If these parameterizations fail to reach the required terminal signs, the next task is to tune the visible-prefix/board parameters or derive a smaller exact projection, not to infer the theorem from finite evidence.


## Initial all-visible endpoint

The source initialization has a separate sign-dependent extremum when all L visible sites are occupied. If the hidden tail has h occupied sites and its first occupied run has length r, then the first vacancy is L+r. For the lower-meter sign (A-DR), minimizing over hidden completions selects the largest endpoint r=h; for the negated upper-meter sign (-A+DR), it selects the smallest endpoint r=0 whenever a tail vacancy exists. The new Lean declarations ferrers_initial_lower_endpoint and ferrers_initial_upper_endpoint prove these monotonic endpoint inequalities for D≥0. They are part of the 14 named row/initialization declarations in this file. This still does not formalize the source-to-projection mapping or native enumeration.


The initial endpoint argument is now exact, not only an inequality: the lower-sign minimum is attained at r=h, the upper-sign minimum at r=0, and a projected state with all L visible sites occupied necessarily has h<G because p≤t<n=L+G. These three further declarations close the endpoint attainability and exclude the only impossible saturated all-visible state. The file now has 17 named declarations; all pass with --trust=0 and warningAsError, with only propext and Quot.sound among standard Lean axioms.
