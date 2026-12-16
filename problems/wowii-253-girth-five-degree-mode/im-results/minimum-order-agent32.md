# Sharp minimum order 20 and minimum total domination 5 for WOWII 253

Agent 32, 4 December 2026. **Complete mathematical/computational companion to the original disproof, A/B pending.** The original statement is gamma_t >= 1+mode_min for connected graphs of girth at least five; see [initial disproof](counterexample-agent32.md). Here the minimum counterexample order is proved to be exactly 20, and the least total domination number permitting failure is 5.

## 1. Smaller witness

Take vertices 0 through 19 with open neighborhoods:

| v | N(v) |
|---|---|
| 0 | 1, 4, 6, 7, 8 |
| 1 | 0, 2, 9, 10, 11 |
| 2 | 1, 3, 12, 13, 14 |
| 3 | 2, 5, 6, 15, 16 |
| 4 | 0, 5, 17, 18, 19 |
| 5 | 3, 4 |
| 6 | 0, 3 |
| 7 | 0, 13, 15 |
| 8 | 0, 16 |
| 9 | 1, 16, 19 |
| 10 | 1, 15, 17 |
| 11 | 1 |
| 12 | 2, 19 |
| 13 | 2, 7, 17 |
| 14 | 2 |
| 15 | 3, 7, 10, 19 |
| 16 | 3, 8, 9, 17 |
| 17 | 4, 10, 13, 16 |
| 18 | 4 |
| 19 | 4, 9, 12, 15 |

This is a simple graph with 32 edges, and degree frequencies 1:3, 2:4, 3:4, 4:4, 5:5, so the unique mode is 5. All 190 distinct pairs have at most one common neighbor, and adjacent pairs have none, proving no C3 or C4. The cycle 0-1-2-3-6-0 has length five. For connectivity, vertices 0,...,4 form a connected path 4-0-1-2-3, and each other vertex has a neighbor among them. This five-set totally dominates every vertex. Conversely leaves 11,14,18 force 1,2,4, and N(7)={0,13,15} and N(15)={3,7,10,19} are disjoint and avoid those three forced vertices. Any total dominating set must include at least two more vertices. Thus gamma_t=5, and the conjecture requires 5>=6. [Lean finite certificate](wowii253-minimum-agent32.lean) (Lean 4.36.0-rc2, only propext, by decide) verifies the witness's finite data; the combinatorial inference is in this paragraph.

## 2. All-order high-degree incidence bound

Let G be a counterexample, S a minimum total dominating set of cardinality k, d the least modal degree (d>=k), h its frequency. Write H={v:deg(v)>=k}, t=|H|. Since G has girth >=5, H subset S. Indeed, for x outside S, A=N(x) intersect S is independent, A and N_S(A) are disjoint, and the latter is nonempty because S totally dominates itself. Each outside neighbor y of x has a nonempty hub-neighbor set N(y) intersect S disjoint from A and N_S(A) by the absence of triangles and four-cycles. These sets are pairwise disjoint for different y. Consequently deg(x)<=k-|N_S(A)|<=k-1. Thus h<=t<=k.

Every degree below k occurs at most h-1 times (strictly less than the frequency of the least mode), and every vertex has positive degree. Hence

    n <= t+(k-1)(h-1).                                      (1)

Let r(v)=|N(v) intersect H|. Each distinct pair in H has at most one common neighbor, and if adjacent it has none. Let E_H=|E(G[H])|. The number of outside-S common-neighbor pairs counted with multiplicity is therefore at most binom(t,2)-E_H-sum_{v in S} binom(r(v),2). Summing outside-H-incidences and subtracting these pair intersections gives

    n-k >= sum_{u in H} deg(u) - sum_{v in S} r(v)
            - binom(t,2)+E_H+sum_{v in S} binom(r(v),2).

This uses r-1<=binom(r,2) for every positive integer r; a vertex with r=0 does not harm the lower bound. Equivalently

    n >= sum_{u in H} deg(u)-binom(t,2)
             + E_H + sum_{v in S}(1-r(v)+binom(r(v),2)).

Every summand in the last sum is nonnegative, and an isolated vertex of G[H] contributes 1. Since 2E_H covers at most 2E_H nonisolated vertices, E_H+iso(G[H])>=ceil(t/2). Thus

    n >= sum_{u in H} deg(u)-binom(t,2)+ceil(t/2)
      >= kt-binom(t,2)+ceil(t/2).                            (2)

In particular even the weaker bound without ceil(t/2), combined with (1), implies binom(t,2)>=(k-1)(t-h+1)>=k-1.

## 3. Complete small-order reduction

For k>=6 we have t>=4, and the RHS of (2) is increasing in t for 1<=t<=k, so n>=4k-6+2>=20. For k=2, t=2 and (2) gives n>=4 while (1) gives n<=3. For k=3, t=3 and n>=8 while (1) gives n<=7. For k=4 we need t>=3; t=3 gives n>=11 but n<=9, so t=h=4 (otherwise n<=10), and d=4 (if d>=5, replace kt by dt in (2), giving n>=16>13). Thus 12<=n<=13.

For k=5, t>=4. If t=4, (2) gives n>=16, (1) gives n<=16, so h=t=4 and d=5. The remaining selected hub has degree 1,...,4. If t=5, then n>=18; h<=4 would give n<=17. Thus h=t=5 and n<=19 implies d=5 (d>=6 gives n>=23). These are all three regimes to test.

## 4. Exhaustive finite search

The [standard-library enumerator](../sims/minimum_order_agent32.py) covers every graph in these three regimes up to relabeling:

- The induced hub graph G[S] has minimum degree one and girth >=5. Up to isomorphism on four vertices the possibilities are 2K2, K1,3, P4; on five vertices P3+K2, K1,4, the three-leaf T-tree, P5, C5. This follows by the connected-tree list and the only possible cycle C5, and the partitions 2+2 or 3+2 into nontrivial components.
- Choose every possible modal subset and the remaining hub degree (1,...,4) in the (k,h)=(5,4) case. An outside vertex must be attached to a nonempty subset of hubs in which any two are at hub-graph distance >=3 (infinite distance allowed). In each listed hub graph there are no three pairwise eligible hubs, as directly checked. Thus labels are singletons or pairs. A pair can occur at most once (otherwise C4). Enumerate every subset of eligible pairs, then fill singleton labels to the required hub degrees. The resulting finite attachment graphs are all possible bases up to permutation of identically labelled outside vertices. Reject only bases whose order is out of the prescribed interval.
- Extend each base by all possible edges between outside vertices. Reject additions if a path of length 2 or 3 already joins the endpoints, exactly the triangle/four-cycle obstruction. Finalize one vertex at a time; branch on every allowed subset of edges to other unfinalized vertices. For pruning, its current degree and number of possible new neighbors bound its eventual degree, and only degree classes with residual frequency capacity are allowed. The Hall-capacity pruning checks each subset of degree classes: if more vertices must use those classes than their combined residual capacities, no extension exists. This is necessary, so cannot discard a valid extension. Any target extension appears in a branch since adding its edges in any order cannot create a forbidden cycle that is absent in the target.

The enumerator's exact output (Python 3.13, standard library only):

    EXCLUDED 4 4 4 12 13 bases 6 nodes 186
    EXCLUDED 5 4 5 16 16 bases 9 nodes 9
    EXCLUDED 5 5 5 18 19 bases 8 nodes 22307
    PASS: all 23 bases and 22502 search nodes excluded

The search permits disconnected graphs at this stage, so connectivity cannot invalidate the exclusion. Section 2 applies to all orders and section 4 covers only the finite residual regimes; there is no untested order below 20. It also excludes every k<=4 at arbitrary order, since their permitted orders were exhausted. Combined with Section 1 this proves both sharp minima. This computational minimality claim is a companion, not part of the original disproof, and is not formalized in Lean. No additional original count.
