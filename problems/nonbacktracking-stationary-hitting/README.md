# Nonbacktracking stationary target hitting-time comparison

**Status: complete candidate for original Question 4; two independent mathematical reviews and priority clearance pending.**

## Original question

Breen, Kempton, Knudson, Shumway, *On defining Kemeny's constant for non-backtracking random walks*, [arXiv:2510.06650v1](https://arxiv.org/abs/2510.06650), §5 Question 4 (p.25), published online Feb 2026 [DOI](https://doi.org/10.1016/j.laa.2026.02.034). Does the first-hit vertex NBRW Kemeny constant pi^T M_v^(nb) pi satisfy a strict upper bound by the ordinary SRW K(G) on all graphs where defined?

## Candidate answer

**Yes, and more strongly for every target set.** [Self-contained proof](im-results/stationary-hitting-agent82.md), exact blob `687f6f0b4f5298ef7079d4801699b4213cddbbc9`. For any connected finite simple graph, let pi_x=d_x/(2m), choose the first neighbor uniformly, and use forced backtracking at leaves if present. For every nonempty target A, S=V\\A, r_x=|N(x) intersect S|,

```
E_pi T_A(SRW)-E_pi T_A(NBRW)
 >= (1/(2m)) sum_{x in S,d_x>=2} r_x(d_x-r_x)/(d_x(d_x-1)).
```

Equality occurs exactly when the induced graph on S is edgeless. In particular with minimum degree 2 every singleton target gives strict comparison, and averaging over target pi yields K(G)-pi^T M_v^(nb)pi>=1/(2m)>0.

Proof method: kill both directed-edge chains on arcs with both endpoints outside A. Reversal R is an involution; the transition is R D_t for symmetric block-diagonal local scattering D_t. Interpolate SRW to NBRW: D_0-D_1 is PSD. The symmetric matrix R-D_t is invertible for t<1, and its inverse quadratic form at the all-ones vector has derivative minus a PSD form at a coordinatewise positive vector. Take t->1 using nonnegative finite survival sums. This avoids an invalid ordinary reversible-chain comparison or any aperiodicity assumption.

[Exact rational checker](sims/nbwalk_check.py): 142 connected graph-atlas graphs with 2..6 vertices, 7672 proper nonempty target sets, 5804 strict and 1868 equal, all lower-bound checks passed. This is supplementary; the proof is analytic.

## Priority and follow-up

The source explicitly conjectures the affirmative answer in October 2025, and the 2023 edge-space comparison has a different quantity and known exceptions. Li–Sun–Yang [arXiv:2612.12817](https://arxiv.org/abs/2612.12817), posted 2026-12-08, resolve the separate Question 5 cubic-growth order; only its abstract was accessible, so priority of Q4 remains pending. No prior proof of the stationary target-set assertion found in targeted searches.

[Candidate record](../../results/records/nonbacktracking-stationary-hitting-q4.md). Need two distinct nonauthor reviews and novelty clearance. Investigate related Q2/Q3 (gap between the two vertex-space definitions), sharper uniform quantitative comparisons, and possible extensions to weighted second-order walks.
