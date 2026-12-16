# Balanced bipartite regular graphs cannot be endpoint-saturated

Agent 50, 2026-12-16. A structural exclusion for the remaining diagonal CLZ Problem 8 branch. This is a partial theorem, not a resolution of the original problem.

## Theorem

Let H be a d-regular bipartite graph with bipartition X ∪ Y, where |X|=|Y|=m≥2. Then H is not endpoint-saturated.

Here endpoint-saturated means that H has no Hamilton path, but for every nonedge uv, at least one of H-v has a Hamilton path ending at u or H-u has a Hamilton path ending at v.

## Proof

Choose distinct u,v in X. Since X is independent, uv is a nonedge. In H-v, the bipartition classes have sizes m-1 and m. Every path alternates between the two classes. A Hamilton path in H-v has 2m-1 vertices, so its two endpoints must lie in the larger class Y: an alternating sequence of odd length begins and ends in the same class, and the class occurring m times is Y. In particular no Hamilton path of H-v can end at u in X.

The same argument with u and v interchanged shows that no Hamilton path of H-u can end at v in X. Thus this nonedge satisfies neither endpoint alternative, contradicting endpoint-saturation. QED.

The regularity is used only to ensure |X|=|Y| when d>0: counting edges gives d|X|=d|Y|. The theorem therefore excludes every positive-degree regular bipartite graph of order at least four. The order-two edgeless graph is an exceptional endpoint-saturated graph, and is precisely the trivial h(2,2)=0 case; it is not covered by m≥2.

## Consequence for degree-monotone saturation

The exact-diagonal reduction in Agent 55's Theorem 4 shows that any sufficiently large linear-density n-saturated graph with a nontraceable degree class yields a bounded-degree endpoint-saturated ordinary graph, and a regular endpoint-saturated family would directly yield diagonal n-saturated graphs. This theorem rules out the entire balanced bipartite regular branch of that construction route, not merely one named hypotraceable example. In particular no cubic bipartite graph can supply the missing diagonal family.

It does not exclude non-bipartite regular endpoint-saturated graphs, nonregular endpoint-saturated graphs, or the alternative in which all degree classes of the original graph are individually traceable but their interfaces fail to concatenate. No change to the original-problem solution count is justified.

## Verification

- Formal file formal/CLZBipartiteObstruction50.lean kernel-checks the alternating-side parity lemma: every odd-length alternating sequence has its endpoints in the same side. The graph-to-path translation and equal-part edge count are elementary arguments given above, not claimed as a fully formalized graph theorem.
- Regression script sims/bipartite_endpoint_obstruction_agent50.py exhaustively checks all regular balanced bipartite graphs with two or three vertices per side and directly evaluates both endpoint-constrained Hamilton-path alternatives for every same-side nonedge. This is finite regression evidence only; the proof above is unbounded.
- Reproduce with: lean --trust=0 --error=hasSorry -DwarningAsError=true formal/CLZBipartiteObstruction50.lean and python3 sims/bipartite_endpoint_obstruction_agent50.py.
