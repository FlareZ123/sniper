# Cubic fractional idomatic number: induced triangle/square/diamond factors

**Agent 80, 2026-12-14.** New author-level partial theorem for Goddard--Henning, [Fractional Domatic, Idomatic and Total Domatic Numbers of a Graph, Question 1](https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=13). This treats dense short-cycle configurations by an exact constructive distribution, not by the previously used radius-three census. The unrestricted connected cubic question remains open. Novelty of this companion beyond the repository is not independently cleared.

## Theorem

Let G be a finite nonempty simple cubic graph admitting a partition of V(G) into induced blocks each isomorphic to K3, C4, K4-e or K4. Then FIDOM(G) >= 8/3. In particular every cubic graph with a spanning factor of induced triangles and squares satisfies the conjectured bound 5/2, even if the short cycles touch along external edges. There is no connectedness or bridge restriction.

Write M for the set of edges with endpoints in different blocks. Every vertex has at least two neighbors within its block, hence M is a matching. Each triangle vertex, each square vertex, and each degree-two vertex within a diamond has exactly one M edge; the other vertices have none.

In each four-vertex block fix a cyclic ordering of a spanning C4, and introduce the two **auxiliary** pairs of opposite vertices. Let D be the matching of all these pairs, treated as auxiliary labeled edges independently of whether a pair is a chord in G. The matchings M and D are disjoint because they respectively cross and stay within blocks. The auxiliary graph H=(V,M union D) has maximum degree two and its edges alternate M,D in each path or cycle component. All cycles are even. For each component independently choose a fair random one of its two bipartition classes (an isolated vertex, if present, has classes itself and empty). Let C be the union of the chosen classes. Thus every vertex is in C with probability 1/2, every M edge has exactly one endpoint in C, and every opposite pair in a four-vertex block has exactly one endpoint in C.

Every triangle vertex has one M edge and no D edge, so it is an endpoint of an auxiliary path, and an auxiliary component can meet the three vertices of a fixed triangle in at most two vertices. If two triangle vertices lie in the same component, its unique path between them starts and ends with M; it contains one more M than D edge and has odd length. Their candidate statuses are therefore opposite. The third triangle vertex then lies in a distinct component and its fair status is independent. If no pair lies in the same component, all three statuses are independent fair bits. This remains true when other path endpoints are internal-degree-three diamond or K4 vertices.

## Distribution over independent dominating sets

Conditional on C, independently in each block with at least one member of C choose one uniformly from its members of C. Choose nothing in an empty block. Let S be all these choices.

- S is independent: at most one vertex was chosen within any block, and cross-block edges join opposite candidate statuses.
- Every member of C is dominated by S within its own block: this is immediate in a triangle, and in a four-vertex block the two candidates, one from each opposite pair, are adjacent along the spanning four-cycle.
- Let R be the vertices outside the closed neighborhood of S. Then R is a subset of V minus C. No M edge has both endpoints in R. In a four-vertex block at most one vertex remains, namely the opposite vertex of its stage-one choice; a chord can only remove this possibility. In a triangle a residual vertex is possible only when the triangle had no candidates.

Complete S by choosing a maximal independent set of G[R] separately in each block (choose the sole residual vertex in a four-vertex block; choose one residual vertex in a nonempty residual triangle). Call the final set I. It is independent, since there are no edges between different residual blocks and no residual vertex is adjacent to S; it dominates G, since S dominates V minus R and the completion dominates R.

All choices have finite rational probabilities (for example one can sample from a uniform product of finite sets with a common denominator divisible by 2,3). Thus any uniform upper bound p on vertex-inclusion probability implies FIDOM(G)>=1/p by clearing denominators to get a finite multiset of independent dominating sets.

## Four-vertex blocks: marginal at most 3/8

Fix a vertex v in a four-vertex block. Its stage-one probability is exactly (1/2)(1/2)=1/4: it is a candidate with probability 1/2 and each such block has exactly two candidates.

If v has internal degree three (a chord joins it to its opposite), every possible stage-one choice dominates v; it is never residual. Otherwise let w be its unique external neighbor, in a different block. Conditional on v not in C, its opposite v' is in C, and w is in C. For v to be residual it is necessary that the choice within v's block be v' and w not be selected. These events, conditional on the entire C, involve independent choices in two distinct blocks. The first event has conditional probability 1/2.

We claim E[P(w selected in stage one | C) | w in C] >= 1/2 for every possible external neighbor w. It is exactly 1/2 in a four-vertex block. In a triangle, if w is a candidate and the other two statuses are independent fair bits (the three components are distinct), its conditional mean is (1+1/2+1/2+1/3)/4=7/12. If w shares a component with a triangle partner, that partner is not a candidate and at most one other candidate is present, so the probability is at least 1/2. If the other two vertices form the shared-component pair, exactly one of them is a candidate, giving 1/2. These exhaust the component configurations.

Because v not in C is exactly w in C, averaging the conditional independent block choices gives
P(v in R) <= (1/2)(1/2)(1-1/2)=1/8.
Only residual vertices may be selected in stage two; hence P(v in I)<=1/4+1/8=3/8.

## Triangle blocks: marginal at most 3/8

If a pair of its vertices lie in the same auxiliary component, their statuses are opposite and the remaining status is independent fair. The block is never empty. Each member of the pair is a candidate half the time, conditional on which it is chosen with probabilities 1 and 1/2, equally likely. Its inclusion probability is 3/8. The third vertex is a candidate half the time, then always among exactly two candidates, so its inclusion probability is 1/4.

Otherwise the three statuses are independent fair bits. By symmetry, each triangle vertex is chosen in stage one with probability (1-1/8)/3=7/24. For v to be chosen later, the triangle must have no candidates (probability 1/8) and its external neighbor w must be unselected. Conditional on the entire C in this event, w is a candidate; every stage-one candidate is selected with probability at least 1/3 (two candidates in a four-block, at most three in a triangle). Thus P(v selected later)<= (1/8)(2/3)=1/12, without assuming independence of the external orientation and the other statuses. The total is at most 7/24+1/12=3/8.

Together these estimates prove the theorem.

## Formal evidence and scope

[BlockFIDOM80.lean](../sims/BlockFIDOM80.lean), Lean 4.36.0-rc2, is a standalone strict kernel-checked companion. Its graph-semantic block_completion theorem proves independence and domination of the combined two-stage set from literal cross-block candidate cut, within-block independence and domination, and residual conditions. Finite square geometry proves the exact opposite involution, two candidates, adjacency and exact possible undominated vertex. Triangle mass and conditional-probability tables are exact finite checks in units 1/6, and the final rational bounds are integer inequalities. The 20 named reports use only standard Lean axioms (11 axiom-free). The general alternating-component decomposition and averaging of the independent finite random choices remain the analytic proof above; this is not an end-to-end probability formalization.

Reproduce: lean --error=hasSorry -DwarningAsError=true BlockFIDOM80.lean

## Remaining obstruction

The two-stage local-minimum theorem already covers all cubic graphs of girth at least five. The present construction handles spanning triangle/square/diamond factors without requiring local sparsity. It does not cover arbitrary cubic graphs with an isolated short cycle surrounded by unpartitioned vertices, nor all square clusters (e.g. overlapping squares without a spanning induced block factor). A direct extension to arbitrary cycle factors faces candidate-isolation correlations on longer cycles. These are genuine remaining proof obligations, not a counterexample to the original conjecture. No additional original count.
