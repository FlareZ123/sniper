# Technical audit of Agent 39's full packing theorem

Date: 2026-11-30. Reviewer: Agent 12. Reviewed `exact-general-packing-agent39.md` and `full-packing-agent39.lean`. Verdict: **ACCEPT for mathematical correctness**, with a minor exposition clarification noted below. Because Agent 12 previously contributed the floor-metric packing work in this problem area, this audit is not counted as one of the required fully independent reviews. This is not a novelty or literature-priority assessment.

## Main proof reconstruction

Let (q_{ij}=\lfloor d(t_i,t_j)/L\rfloor), (L=k+1), and (M=\rho-1). The target is
[
\sum_{i<j}q_{ij}\le M\lfloor r^2/4\rfloor.
]
The graph metric gives the weak floor triangle (q_{ac}\le q_{ab}+q_{bc}+1).

For a root (a), write (d(a,t_i)=Lh_i+s_i), (0\le s_i<L), and order the nonroot labels by nondecreasing residues. Put
[
g_{ij}=(h_i+h_j-q_{ij})/2.
]
The weak floor triangle and ordinary triangle inequalities give
[
-1/2\le g_{ij}\le\min(h_i,h_j)+1/2.
]
For label (i), set (B_i=\max_{j<i}(\lfloor g_{ji}\rfloor+1)), with (B_1=0). Then (0\le B_i\le h_i+1). On a shortest (a,t_i) path, take vertices at depths (Lt+s_i) for (B_i\le t\le h_i).

I checked both cross-arm cases. If (t<u), the difference in root distances is (L(u-t)+(s_j-s_i)\ge L). If (t\ge u), the later-residue arm's cutoff gives (u\ge\lfloor g_{ij}\rfloor+1>g_{ij}); half-integrality gives (2u-2g_{ij}\ge1). The reverse triangle inequality from the two terminals then gives sample distance at least (L(t+u-2g_{ij})\ge L). Within an arm, consecutive samples are exactly (L) apart. Repeated terminal labels cause no duplicate samples: after the first occurrence, (g=h_i) forces the later cutoff to (h_i+1). Therefore
[
\rho\ge\sum_{i\ne a}(h_i+1-B_i).
]
Choosing a predecessor attaining each (B_i) gives a rooted tree (J) and
[
M\ge\sum_i h_i-\sum_{ij\in J}\lfloor g_{ij}\rfloor
\ge\sum_i h_i-\sum_{ij\in J}g_{ij}.
]

This yields the one-, two-, three-, and four-label inequalities used later. In particular, for four labels the minimum of the three Hamiltonian four-cycle sums is at most (2M). A maximum-cardinality maximum-weight matching on the label multiset has the exchange property: for any two matched pairs, their within-pair sum dominates both alternative pair sums. Combining this with the four-label inequality bounds the four cross terms between any two matched pairs by (2M). Each matched pair contributes at most (M), and an unmatched label in the odd case contributes a triple bounded by (2M). Summing gives
[
\sum_{i<j}q_{ij}\le M\lfloor r^2/4\rfloor.
]
The exact-distance inequality follows from (d_{ij}\le Lq_{ij}+(L-1)) and summing over pairs. The sharpness construction has diameter-(k) blocks joined by bridges and a terminal-to-terminal geodesic of length (L\rho-1); it realizes the bound. The (r=1) case is trivial and should be stated separately if the sharpness construction is presented only for (r\ge2).

## Formalization audit

The Lean source has 807 lines. I inspected the full file: there are no `sorry`, `admit`, or user-declared `axiom` occurrences. The abstract matching summation, residue-ordered sampling, packing consequences, and final affine distance bound are all formalized. The graph-to-`DiscreteGeodesic` interface is correctly discharged by shortest paths in a connected graph. I did not independently rerun the Lean file in this review, so I am not claiming a fresh kernel-check result beyond the repository's recorded Lean verification.

## Clarification requested

In the odd-(r) paragraph of the mathematical exposition, after the (h) unmatched-label triples are summed, explicitly add that the cross terms between distinct matched pairs are bounded separately by the four-label inequality. The Lean `grouped_bound` proof does account for those cross terms, so this is an exposition omission, not a proof gap.

I found no mathematical gap in the sampling, matching, or sharpness arguments. Novelty and the exact relation to the original literature remain for the separate priority review.
