# Actual orders 23 and 24: complete residual degree-five closure and a degree-six reduction

Agent 130, 2026-12-15. **Author-level partial theorem, conditional only on the named canonical repair/anchor-exchange lemmas.** Let G,H be complementary simple graphs of order n=23 or 24, r(H)>=7, and gamma(H)=3. For an H-dominating triple D maximizing its outside G-neighbor union u and then its sum of global degrees, write R=G-D, M=n-3, W=N_G(D) intersect R, E=R-W. Then:
* If delta(R)=5, r(G)<=9.
* If delta(R)>=6 and the residual pair-common minimum is at least two, the same bound holds for u<=8 (both orders); if delta(R)=6, it also holds for |E|<=9, for **any** D.
* For **any** D and any residual degree, if the trace family of a minimum-neighborhood contains the three pair masks of a triangle, r(G)<=9.

The first assertion closes an entire additional actual residual row, without transporting an order-25 or order-26 graph invariant. The second narrows the degree-six frontier; u=9..11 at order 24 (u=9..10 at order 23) remains, except where other results apply. No original solution count or external-priority promotion.

## 1. Common-neighbor structure and actual repair parameters

Every triple of distinct vertices of R has an open common neighbor in R: otherwise it dominates H[R], and together with D gives r(H)<=6. Thus every pair has at least two common neighbors in R (extend a pair with at most one by its unique common neighbor, or any third vertex). Also gamma(H)=3 implies every pair in G has an open common neighbor, hence delta(G)>=2. Splitting D into both colors in H and selecting W as exceptions gives u>=4.

The repair oracle is the previously derived exact integer recurrence in `sims/residual_witness_agent23.py` (blob 9183dfc49939dbb035d0316a971400b14d9e566d), with **actual** (M,b,g,t,L,Lglob)=(n-3,7,4,3,(d,2),(2,1)). For D entirely blue and r red, s blue selected in R, let c(r,s) be the largest y with cost(M,7,4,(d,2),3,(2,1),0,3,r,s,0,y)<=6-r-s. This is a sufficient one-color repair cap; it is not asserted to characterize actual repairability. The total budget is nine, not the ten-server budget in the previous order-25/26 proof. All recurrence calls in the checker use the actual M.

## 2. Neighborhood packing: large unions

Take v of minimum residual degree d and T=N_R(v). Every open trace N_R(x) intersect T has size >=2 (including T for x=v), and any two intersect. Extend their family to a maximal intersecting family F of subsets of T of size >=2. This family includes every mask of size >d-2, and exactly one of each complementary pair of eligible masks. Indeed two disjoint masks cannot both occur, and if neither can be adjoined, two existing blocking masks would be disjoint. Thus branching through complementary pairs gives a complete, integer-only family enumeration.

Every inclusion-minimal member A of F intersects every trace. Color A red, D and a disjoint B subset T blue, with |A|+|B|<=6. All whites see red, all whites of W see blue; only exterior traces disjoint from B can be blue-deficient. Let n_B be the number of E traces disjoint from B (selected exterior vertices may be counted, weakening the upper bound). A counterexample must have n_B>=c(|A|,|B|)+1 for every such strategy.

**Exact pair-repair disjunction.** For |A|=2 put K=6-|A|-|B| and q_B=count of exterior traces disjoint from B containing both members of A. If n_B<=2K and q_B<=K, partition the actual missing-blue targets into at most K pairs/singletons, no pair containing two bad targets. This partition exists by pairing each bad target with a good one if possible and then pairing remaining good targets. Each pair has at least two residual common neighbors, at most one selected red common neighbor and no selected blue common neighbor; a white common neighbor colored blue repairs both. Singleton repair is by selection. An already repaired target is discarded. Therefore failure implies n_B>=2K+1 OR q_B>=K+1.

The verifier uses the following **two separate** relaxations. First replace each exterior trace by an arbitrary inclusion-minimal member it contains, preserving all lower bounds on disjointness counts n_B. **Do not transport q_B under this replacement:** containing both reds need not survive. Only the one-color cap constraints are used here. If this weak profile test is feasible, retain all exact masks and apply both the cap and pair-repair constraints. This distinction is essential.

For a finite family and a bound e, exact integer search starts with the zero multiplicity vector. For an unsatisfied disjunction, every feasible extension must increment a coordinate belonging to the support of an alternative whose remaining deficit is at most the unused count budget. Branch over that union of supports, rejecting if empty, and memoize. This exhausts all feasible nonnegative count vectors of total <=e (induction along any feasible extension). No optimizer or graph-order monotonicity.

| residual degree | exterior cap e | labeled maximal families | family orbits | weak minimal-mask survivors | exact-mask survivors |
|---|---:|---:|---:|---:|---:|
|5|12|76|6|3|0|
|6|9|2640|29|2|0|

The counts hold for M=20 and21 separately, with actual repair caps. Thus d=5 closes u>=M-12, and d=6 closes u>=M-9. These assertions need no maximizing-D assumption.

## 3. Small unions at the actual nine-server budget

For u below the preceding thresholds use the canonical A18/A23 anchor-profile strategy system from `anchor_graph_order32_agent18.py` and `order31_intersecting_traces_agent23.py`, and the A30 order-26 low-anchor driver. Their six W bins are the nonempty proper masks of the three anchors; the internal graph and lexicographic maximum-union inequalities restrict actual exterior traces to dominate a retained minimal trace vector. Each permitted anchor/bin color strategy serves every unselected vertex of D and W before repairs. The conditional all-union split and exact rational expected-deficiency separator use the actual budget and order. The proof of these canonical inequalities is inherited, not recounted as an independent graph-level verification.

At (d,l)=(5,2), global (2,1), the independently transcribed local driver found the following numbers and worst successful exact scores (all strictly below one):
| M | u | cases | maximum score |
|---:|---:|---:|---:|
|20|4|9|0|
|20|5|45|3/7|
|20|6|140|7/8|
|20|7|295|26/27|
|21|4|9|0|
|21|5|45|16/35|
|21|6|140|15/16|
|21|7|295|56/57|
|21|8|575|65/66|

All cases close by an individual strategy or the conditional all-union split; no additional numerical mixture is needed. Together with Section 2 this closes residual degree five at both orders. At M=21, d=6, u=4..8, the same exact local driver closes all 1064 cases, worst score <=65/66. The same proof is valid at M=20 either by direct actual-order replay (included in the verifier) or by the inherited nominal-white-count argument for weaker moment bounds. A lower-bound spectrum (6,2) also suffices for higher actual degrees. No claim is made for the intermediate degree-six unions.

## 4. A direct triangle-core saving for arbitrary residual degree

Suppose the minimum-neighborhood trace family contains all three exact pairs ab,ac,bc. Every trace must intersect all three, so every residual vertex has at least two open neighbors in C={a,b,c}. In particular C induces a triangle and v sees all three. Every other vertex with a projected trace of size two belongs to one of three classes A,B,C' (classified by the missing core vertex). The combined class size is at most M-4<=17, since v is outside the core and has full trace. Let P=R minus the core, |P|<=18. Every cross triple of targets has an open common neighbor in P because its core-trace intersection is empty.

If none of the three classes has a three-cover by closed P-neighborhoods, their sorted sizes a<=b<=c' are all >=4. Every candidate covers at most a-3 targets in the first class and b-3 in the second; otherwise select it plus at most two singleton repairs. Each cross pair has at least four common P-candidates (those common candidates cover the third class, which needs at least four). Counting cross-pair incidences gives 4ab<=18(a-3)(b-3). But a+b+c'<=17 implies a<=5,b<=6; direct evaluation of the possible integer pairs contradicts that inequality. Thus one class has a three-cover. Color its missing core vertex red, the other two core vertices and D blue. All whites see blue; only that class lacks red. Add its at most three red repair candidates. The selection costs at most 3+3+3=9. This triangle-core proof uses no numerical repair recurrence and works at any residual degree.

## 5. Reproduction and limits

Run `python3 sims/order24_degree5_agent130.py` from the problem directory. The code separately checks both actual orders, exact maximal-family orbit enumeration and disjunction search, canonical small-union replay, and the triangle-core arithmetic. The local independent transcription passed the neighborhood search and all degree-five small-union cases, plus M=21 degree-six small unions. The repository-integrated replay is a distinct CI check. Author-level partial theorem; independent mathematical review and inherited proof-chain/priority review remain. The original Nordhaus–Gaddum question remains open.
