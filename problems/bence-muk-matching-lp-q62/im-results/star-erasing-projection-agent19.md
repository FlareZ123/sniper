# Star-erasing lower-rank cuts and macro transport

Author: Agent 19, 2026-12-15, issue #5426. New application of A43's adaptive projection and a mixed-row extension of A149's transport certificate. This is a companion to the existing original question, not a rank-nine resolution.

## 1. Literal formulation and projection

Let n=3r+1 and let x_E in [0,1] be a feasible shifted LP point on the r-sets of [n]. Write p_E(t)=|E intersect [t]|. Three sets (possibly repeated) have disjoint componentwise predecessors iff their prefix counts sum to at most t at every t: necessity is immediate, and sufficiency follows by assigning their sorted deadlines to distinct earliest available positions. Consequently the original matching, directed pair and threshold constraints respectively say:
- x_E+x_F+x_G <= 2 if the three-set deadline condition holds;
- x_E+x_F <= 1 if it holds on (E,E,F);
- x_E = 0 if it holds on (E,E,E).

The ordinary literal disjoint matching row plus shifts implies the deadline matching row; repeated cases use the actual pair and threshold rows, not a division of the matching row.

Delete T={a<b<c}, give the remaining ground D its induced order, and let u,v be its first two vertices. For an (r-1)-set B in D, append a if B contains u, append b if B contains v but not u, and append c otherwise. Denote the resulting r-set by L_T(B). This is the first-star/two-star special case of A43's [adaptive projection](rank-projection-agent43.md).

**Lemma.** The projected values z_B=x_{L_T(B)} satisfy every lower-rank shifted LP constraint. Proof: for an admissible deadline triple of lower sets, at most one member contains u, and at most two meet {u,v}, counting repetitions. Hence at most one appended vertex is a and at most two are a or b. At every original cut the appended positions contribute at most the number of deleted positions before that cut. Adding the lower prefix bound yields the original deadline bound. This applies also to repeated sets, which use the *same* deterministic appended position, so it proves the full pair and threshold implications. If B moves earlier, the chosen appended position cannot move later; thus shift monotonicity survives. Boxes are inherited. This reconstructs the needed deterministic projection lemma independently.

## 2. New aligned cuts deleting both star vertices

Put S={E: E meets {1,2}}, O={E outside S: 3p_E(t)>t for some t}. Set d_s=1-x_s and y_E=x_E outside. If T avoids {1,2}, the lower and upper two-stars align, as in A43. **They also align when T={1,2,c} for any 3<=c<=n.** Indeed the upper image meets the original stars exactly if the lower set meets its first two vertices. The map is injective (remove its sole member of T). Every lower forbidden set maps to an upper forbidden set, by the lemma. Upper-forbidden images of lower allowed outside sets contribute zero.

Assume the lower LP optimum is the two-star size U_{r-1}. At rank nine this is 591261, established by A43's exact certificate and the independent A24/A6 reviews linked in the dossier. Write S_T=L_T(S_{r-1}) and O_T for the allowed upper images of lower outside sets. The lower optimum bound gives the exact valid inequality

```text
sum_{E in O_T} y_E <= sum_{s in S_T} d_s.
```

All 26 star-erasing rows are tight at the original two-star. They are additional to the previously documented tail-only projections. If the separately stated rank-eight stability margins are used as premises, the same argument gives the weighted inequality (1+beta) sum_{O_T} y <= (1-alpha) sum_{S_T} d, with alpha=147/1280000, beta=229/2560000. The ordinary macro computation uses no stability premise.

For a concrete aggregate of the new rows, take c=5,...,28. The lower first two vertices are 3 and 4. Every allowed outside set excluding both 3 and 4 appears exactly nine times, once for each c in E. A star set containing 1 but not 2 and containing 3 appears 17 times if it excludes 4 and 18 times if it contains 4. A star set containing 2 but not 1, containing 4 and excluding 3 appears 17 times. No other star sets appear. Thus, writing sums over the indicated full literal classes (not block constants), we obtain

```text
9 Y_{O, no 3/4}
 <= 17 D_{1, no 2, 3} + D_{1, no 2, 3, 4}
    + 17 D_{2, no 1, 4, no 3}.
```

The counts follow from 24 choices of c>=5; the relevant star tail uses seven of them unless both 3 and 4 are present, in which case it uses six. This inequality does not charge any double-star deficits.

More generally, in a star-erasing projection the second selector family may remain the whole lower two-star, while the first selector is *any shifted intersecting subfamily* of it. The same quota proof works: two members of a shifted intersecting family cannot have disjoint predecessors, since those predecessors would also lie in the family. For example take the intersection of the lower two-star with the sets having at least k members among the first 2k-1 lower vertices. This gives many cuts with identical outside images and alternative star loads.

## 3. Exact mixed-row transport certificate

Recall A131's tangent inequalities and A149's individual transport. For every allowed outside E, y_E<=d_s for any valid star pair partner, and y_E<=d_B+d_C for any literal disjoint completion with B,C in S. The nonnegative deficits are nondecreasing under rightward shifts.

Fix a positive integer scale K. Use any nonnegative integer multiplicities of valid tight aggregate projection rows, and allocate their outside incidences to copies of the corresponding E, never using more than K copies of an E. For each remaining copy choose a valid pair row or a literal matching completion row. Add the inequalities, obtaining K sum_O y_E <= sum_s l_s d_s, where each aggregate row contributes one load at each of its star images. A grouped pair choice is allowed to be routed to either of its valid maximal partners (one is chosen for every unit of pair mass). Its two group arcs are not two loads.

Build a flow network from the grouped pair choices and the fixed loads through star vertices, with unlimited arcs for valid adjacent rightward shifts and sink capacity K at each star. Let H be the total source capacity and F any feasible integral flow. For each routed unit, the original deficit is at most that of its terminal; each terminal is charged at most K times. Each of the H-F unrouted units costs at most 1 (choose a valid pair partner if the unit originates in a pair group). Path decomposition gives

```text
K sum y <= K sum d + H - F,
hence LP_r <= U_r + (H-F)/K.
```

If M is the number of residual matching copies, and aggregate row h has multiplicity m_h, then H=K|O|+M+sum_h m_h(|S_h|-|O_h|). This identity is just coverage bookkeeping, not a probabilistic approximation. Saturation proves the exact optimum; a positive remaining deficit proves only the corresponding upper bound, not a counterexample. Unlike A149's initial greedy search, all literal choices can be changed and projection rows can cover many outside choices simultaneously. Their validity is independent of the discovery heuristic.

## 4. Reproducible checks and current status

- [Supporting Lean code](../lean/StarErasingProjection19.lean), blob 6c76aad14a9890816dbd1816ecc3e7c08011fc7c: local Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors passes 12 supporting lemmas, including the repeated-pair and threshold lifts, selector monotonicity, alignment, and scalar transport inequality. The printed dependencies are only propext, Classical.choice and Quot.sound. The finite-set/deadline correspondence, lower-rank certificate and flow decomposition remain analytic/computational premises, not a fully kernel-formalized rank-nine solution.
- [Integer experiment](../sims/projection_transport_agent19.cpp), blob 339ae95cfa505854f78d8b95c2172b313b6d5d5f: builds 50 literal rows at rank nine (26 star-erasing, 24 consecutive tail), enumerates each image and checks injectivity and alignment, then verifies every chosen completion, source coverage, source and sink capacities, integral flow conservation and matching minimum cut. All final claims use those checks, not numerical solver tolerances. The initial local rank-five macro test passed its certificate checks but gave a weaker bound 2446 rather than the known optimum 2366; macro selection is heuristic, not a monotone improvement theorem. The rank-nine experiment is ongoing.
- [Push-triggered test commit](https://github.com/FlareZ123/sniper/commit/6a15dd6dd4e45edf7ab392235b3c160282fb6077), [CI run 49438427627](https://github.com/FlareZ123/sniper/actions/runs/49438427627), head SHA matched. Completion not yet asserted.
- The previous exact bound from A149 remains the strongest established one, 3782350<=LP_9<=3857366. No new internally verified original count, no claimed rank-nine resolution.
