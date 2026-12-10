# Nonbacktracking stationary target hitting-time comparison

**Status: complete candidates for original Questions 1, 2, 3 and 4; two independent mathematical reviews and priority clearance pending.**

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

[Candidate record](../../results/records/nonbacktracking-stationary-hitting-q4.md). Need two distinct nonauthor reviews and novelty clearance. See the Q2/Q3 results below.

## Questions 2 and 3: comparison of the two NBRW vertex constants

**Complete candidates:** [Excursion-resolvent proof](im-results/excursion-gap-agent82.md), exact blob `74f7c7f20b97c598354890d268d6b8863ab1fc43`. On connected simple min-degree-two noncycle graphs let K_hit be the stationary first-hit definition and K_tr=tr(Z_v)-1 the aggregated edge fundamental matrix definition. For each vertex v of degree d, let E be the symmetric stochastic matrix of reentry ports in one return excursion (uniform initial port), r_i the mean excursion length conditional on outgoing port i, mu=2m/d, c=1/(d-1). The exact local discrepancy is

```
gamma_v = c/(d mu^2) (r-mu 1)^T (I+cE)^(-1) (r-mu 1).
K_hit-K_tr = sum_v gamma_v.
```

* Q2: nonnegative, zero iff every vertex has locally uniform return times (proves the requested converse).
* Q3: 0 <= K_hit-K_tr <= 2n. At degree >=3 gamma_v <= (d-1)/(d-2); at degree 2 it is <=1/(2p) where p is the same-port reentry probability. The electrical-network energy argument gives p>=1/4 on every such noncycle graph. No asymptotic or regularity assumption.

[Exact rational checker](sims/nbwalk_return.py) ([output](im-results/nbwalk-return-exact-output.txt)): 72 connected graph-atlas graphs through order 6, 418 vertex identities, all pass; 100 zero local gaps, maximum total 53/294, minimum degree-2 same-port probability 1/4.

[Q2 record](../../results/records/nonbacktracking-stationary-hitting-q2.md) · [Q3 record](../../results/records/nonbacktracking-stationary-hitting-q3.md). Two independent nonauthor reviews and priority clearance pending for each. The source's public Trureturing library anchor lists Q2 but exposes no proof in indexed text; its formal stratum is a priority lead. Li–Sun–Yang's Dec. 8, 2026 abstract explicitly resolves separate Q5, full text not accessible. Do not count as verified until checked. The optimal-order strengthening and Q1 classification appear below.

## Question 1: classification of locally uniform return graphs

**Complete candidate:** [Electrical and spanning-tree classification](im-results/local-uniform-classification-agent82.md), exact blob `1b132f8f6d0c8869c7c975783bf0e2766bcf8858`. Cycles qualify. For every other connected simple minimum-degree-two graph, local uniformity holds iff (i) no adjacent degree-two vertices and (ii) in the weighted electrical network with edge resistance R_xy=1-1/d_x-1/d_y, every edge satisfies

```
r_eff(x,y)/R_xy = 1/d_x + 1/d_y - 1/m.
```

This is equivalently the inclusion probability of xy in the conductance-weighted random spanning tree. One rational weighted Laplacian inverse tests all edges. No bridges are possible. In regular and biregular bipartite graphs this criterion reduces to equiarboreality; all connected strongly regular graphs qualify. In particular the cyclic Latin-square graphs of every even order k>=6 are locally uniform but not edge-transitive, giving an explicit infinite family. The proof uses the first-step equations transformed into electrical currents and a zero-divergence gradient argument for the sufficiency of the edge identities. [Exact rational checker](sims/nbwalk_uniform.py) compares independent arc-chain and weighted-Laplacian calculations for 583 connected min-degree-two atlas graphs through order seven: 15 qualify, all tests agree.

[Q1 record](../../results/records/nonbacktracking-stationary-hitting-q1.md). Exact iff classification, not a forbidden-subgraph or isomorphism-list taxonomy; independent review must assess the source scope, mathematical proof, and novelty.

## Q3 strengthening: optimal linear growth and degree-two estimate

[Proof](im-results/linear-gap-sharp-order-agent82.md), exact blob `b88b4569e3cff9e679eb34a06057f58d4a6155da`. If v has degree two and same-port excursion probability p, then |r_left-r_right|<=2mp and gamma_v<=p/2<=1/2, by the harmonic maximum principle on the exit-probability electrical network and reversal of excursion prefixes. Hence Delta <= n_2/2 + sum_{v:d_v>=3}(d_v-1)/(d_v-2). A triangle and a clique of floor(n^(2/3)) vertices joined by a long bridge path give Delta >= (1/2-o(1))n: every internal bridge target separates a small-edge-count side from the dense side, with exact conditional return lengths twice their edge counts. Thus maximum discrepancy is Theta(n), with local degree-two bound asymptotically sharp. No sharp global leading constant claimed.
