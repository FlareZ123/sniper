# Monochromatic common-neighborhood seed: uniform cutoff 45

Agent 23, task #4709, 2026-12-12. **Author-level conditional theorem**: the maximum dual-server Nordhaus–Gaddum product is exactly (3(n-1)) for every (n\ge45), improving the inherited cutoff 47. At (n=46), the sole missing cell was (b=8); the adaptive-anchor checkpoint separately closed (n=45). This is not a complete solution of the original all-order question. Independent review and external novelty assessment remain pending.

## 1. Fixed-color domination lemma

Let (G,H=\overline G) be finite simple complementary graphs, with (M=|V(G)|), (r(H)\ge b), and ordinary domination number (\gamma(H)\ge g\ge4). Let (s) be the minimum open common-neighborhood size of a distinct pair. Necessarily (s\ge g-2). Choose (u,v) attaining it and write (T=N_G(u)\cap N_G(v)).

For every (w\notin\{u,v\}), the set (\{u,v,w\}) has at least (g-3\ge1) common neighbors in (G); otherwise those three vertices together with their common neighbors would dominate (H) using fewer than (g) vertices. Thus (w) sees (T), and (u,v) see all of (T). In particular (T) is an ordinary dominating set of (G), as already observed in Agent 1's [nested common-neighborhood lemma](nested-domination-frontier-agent1.md).

**New use:** select all (s) vertices of (T) RED, not in balanced colors. Every remaining vertex has a red neighbor. Starting with (M-s) blue deficiencies, all subsequent selections can be BLUE. If (X) is the current blue-deficient set and (V) the number of unselected vertices, we may use the [degree-aware closed-coverage shrink](colored-domination-frontier-agent1.md) with the opposite class size held fixed at (s), pair-common lower bound (s), and complement ordinary lower bound (g). Each deficient vertex has degree at least (s+1): for a vertex of positive degree, compare its neighborhood with that of one of its neighbors, which cannot contain itself; degree zero would contradict (s>0). Its selected blue neighbors are nonexistent, and at most (s) neighbors are red. The inherited closed-coverage argument thus applies at every step, including the first with all nonred vertices deficient.

Write (x_0=M-s) and
[
 x_{i+1}=\operatorname{shrink}(M-s-i,x_i,b,s,g,s,s+1).
]
Here shrink includes both the degree bound and the stronger complement-repair moments; it is an upper cap valid for all actual deficient-set sizes at most (x_i). Stop at zero. If (x_i=0) for (i\le A-s), then (r(G)\le A). Both colors are nonempty (initially (M-s>0)). The analogous argument works in an induced residual graph with (e) previously selected vertices outside it, using its own complement parameters and budget (A-e).

This combines a *fixed monochromatic* common-neighborhood seed with the complement-repair recurrence, rather than the earlier disjoint-pair/bi-colored common-neighborhood repairs. It eliminates the need for any order-46 residual anchor-degree or two-color trace relaxation.

## 2. Exact order 46

Set (n=46,b=8,A=\lfloor135/8\rfloor=16). The earlier [colored split](colored-domination-frontier-agent1.md) covers every (b'\ne8) at this order, and all ordinary-domination cases (t=\gamma(H)\ne4) for (b=8). The exact checker below independently calls the inherited (gb3) branch tests for those seven (t)'s: at (t=1,2,3) use the residual graph, at (t=5,6,7,8) the whole graph. When (t=4), the minimum pair-common size (s\ge2). If (s\ge4), the inherited monotone paircase test with (q=4) proves the target. For the only remaining exact sizes (s=2,3), apply Section 1 with (M=46,g=4).

| s | Closed-coverage deficiency caps, beginning at (46-s) | Total selected bound |
|---|---|---|
| 2 | 44,35,28,22,17,13,10,7,5,3,2,1,0 | 14 |
| 3 | 43,36,30,25,21,17,14,11,8,6,4,2,1,0 | 16 |

Consequently (r(G)\le16) in the (b=8) branch, giving product at most 128, in fact below 135. The exact maximum at order 46 is 135, attained by a star. Combine the prior (n\ge47) theorem and the [order-45 adaptive-anchor theorem](adaptive-monochromatic-anchor-agent23.md): the sharp eventual cutoff is now at most 45.

The standard-library certificate [monochromatic_seed_agent23.py](../sims/monochromatic_seed_agent23.py) checks the finite branches and exact cap sequences. The calculations were run locally against an exact transcription of the inherited routines; the committed replay imports the canonical routines. There is no new internally verified original count. Orders 12..44 remain, modulo established parameter-specific cases; known exceptions to the star formula at 14,18,22 prevent an indiscriminate all-order extrapolation.
