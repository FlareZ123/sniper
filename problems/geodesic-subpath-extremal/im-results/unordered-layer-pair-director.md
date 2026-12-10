# Unordered layer-pair rigidity strengthens the high-diameter exclusion for P15

Director, 2026-12-10. New analytic graph lemma plus kernel-checked combinatorial uniqueness and arithmetic. Supplement to the complete **candidate** [Agent 18 composite proof](half-square-weighted-agent18.md) (blob 9be007e558a102890110180455a805cbbe3efff5), particularly §6, and the [Agent 38 component review](p15-component-review-agent38.md). Not an independent whole-original ACCEPT (Director coauthored the earlier chain), not a new original count.

## Statement and source scope

For a finite simple connected bipartite graph G with bipartition A,B, let r=|A|<=s=|B|, n=r+s. The source [Counting Geodesic Paths in Graphs](https://doi.org/10.1007/s00009-026-03159-3), §4 Problem 15, asks for bipartite graphs maximizing the number g(G) of unordered shortest paths, including every singleton. Write H for the half-square on A (adjacent distinct rows have a common column in B), d=diam(H), and choose x of eccentricity d. Let w_1,...,w_d be its positive BFS layer widths (excluding x), sum r-1. Let J_G(x) count the G-geodesics containing x. As in A18, if all smaller-order bipartite graphs have g <= K_(n-1), a competitor of score at least K_n must satisfy J_G(x)>=K_n-K_(n-1): geodesics avoiding x survive induced deletion; join any resulting components by bridges, flipping bipartitions when needed, to bound the disconnected score. This is a conditional smaller-order bound, never a circular same-order classification.

Let B(k,p) be the largest product of k nonnegative integers of total at most p; B=0 if p<k, otherwise q^(k-t)(q+1)^t, q=floor(p/k), t=p mod k. For k>=1, the usual one-unit exchange from a larger factor to a smaller one differing by at least two proves the formula (zero-product cases cannot exceed a positive feasible product; the maximum uses the budget if positive).

Put b_j=s-max(0,d-j-1) for 0<=j<=d (so b_0=s-d+1), W_j=product_(a=1..j) w_a. Our stronger bound is

    J_G(x) <= 1+b_0+binom(b_0,2)
      + sum_(1<=j<=d) W_j B(j+2,b_j+2)
      + sum_(1<=i<=j, i+j<=d) [product_(a=1..i) binom(w_a,2)]
           [product_(a=i+1..j) w_a] B(i+j+2,b_j+2).

Unlike the previous ordered-pair bound, this uses unordered pairs in **every** doubled layer, with no residual orientation multiplicity for unequal arms. It improves the previous factor by 2^i for i<j and 2^(i-1) for i=j whenever the former factor is nonzero. The diameter restriction i+j<=d was already noted by A38; new content is the matching rigidity.

## Proof of the new trace injection

A shortest H path through x is simple and induced: an edge joining nonconsecutive vertices gives a strictly shorter walk between its endpoints. The path consists of one or two arms whose levels increase by one starting at x. For a single arm of length j, its sequence of chosen vertices determines it, giving at most W_j choices. For two arms, orient the longer one first when lengths i<j; if equal identify simultaneous reversal. They have distinct vertices at every doubled layer 1..i. Encode the unoriented path by its unordered two-element set at each doubled layer and the single vertex at each later layer.

For consecutive doubled layers, the two edges along the respective arms form a matching between the two pairs. The other two edges are absent: they join nonconsecutive vertices of the full shortest path. Thus among the two possible perfect matchings exactly one is permitted. The pairs determine these matchings uniquely. If i=j, choosing which of the two vertices at one layer belongs to the first arm determines all the others; the alternative choice just reverses the path. If i<j, the single vertex at layer i+1 is adjacent to its predecessor at layer i and not to the other vertex of that pair, because the latter is nonconsecutive on the full path. This uniquely anchors the longer arm at layer i and hence all earlier layers. So the encoding is injective for unordered paths in either case. The number of possible codes is the product of binomial(w_a,2) over doubled layers and w_a over later layers. Codes not forming paths are harmless overcounts. The two-arm path length i+j cannot exceed d.

## From row traces to G-geodesics

Each column support is a clique in H; distance between connected rows in G is twice their H-distance, by projecting an alternating path and lifting a shortest row path. The row trace of a G-geodesic containing x is therefore shortest in H. For a trace with k>=2 rows, the k-1 internal column categories and two optional endpoint categories are pairwise disjoint, exactly as A18 §2: a support meeting nonconsecutive trace rows would shorten the row trace; an endpoint extension support must be at distance at least k-1 from the opposite endpoint, so it cannot be internal or both endpoints. Count internal choices by their multiplicities and optional endpoint choices by one plus each multiplicity, dropping any incompatibility between the two optional endpoints. A clique spans at most two successive BFS levels. Every one of the d transitions requires a different column. A marked column meets a trace row at level <=j and cannot cover a transition ending at level >=j+2, because its row at that ending level would be nonadjacent to the trace row. Hence at most b_j columns belong to the marked categories, and the relaxed product of k+1 factors has total at most b_j+2. Its value is <=B(k+1,b_j+2). For the singleton row x there are at most b_0 incident columns by the same reservation; its exact trace contribution is 1+degree(x)+binom(degree(x),2). Summing the caps over trace codes gives the displayed theorem. No assumptions of complete layers, column independence, or equality are used.

## Exact finite inequalities and verification scope

Let K_n be the canonical counts in A18 §1 (n>=11, so n=15's predecessor n=14 is covered): (121*3^k+66k-9)/4 for n=3k+6, (529*3^k+66k+31)/4 for n=3k+10, (253*3^k+66k+11)/4 for n=3k+8.

The [standalone Lean source](../sims/GeodesicPairDirector.lean) exact blob ebfb1daf554c0f0ab516e62fb5225fabdb242e91, SHA-256 f0ef5aea411adae388a8d127d724c1575d48486b7ffc2b0fe166a649a9ca65b5, proves:
- `chain_unique_up_to_swap`: abstract adjacency relation, every pair-sequence step requires both matched edges and both cross-nonedges; identical unordered pairs force equality or simultaneous swap (propext only).
- `anchored_chain_unique`: the next single vertex fixes the head pair and the full sequence (axiom-free).
- `profiles_complete`, sorting invariance/monotonicity, and `literal_pair_exclusion`: for all n in [15,30], 0<r<=n/2, threshold(n)<=d<r, positive list w of length d and sum r-1, the strengthened cap is strictly below K_n-K_(n-1). The old descending-width rearrangement is reused: a pair factor is w(w-1), single factor w, then the whole paired product is divided by 2^i. Moving a larger width earlier cannot decrease any term, and division by the fixed positive power preserves monotonicity. The division is exact since every w(w-1) is even. Partition completeness is proved, not assumed. All sixteen finite checks use ordinary `decide`, not native_decide. Final transitive axioms propext, Classical.choice, Quot.sound only. Local Lean 4.36.0-rc2 run exit 0; initial ordered-composition attempt timed out, so only the sorted partition source is retained. The kernel checks the matching uniqueness and universally quantified scalar inequality; the shortest-path-to-matching, trace cardinality product and marked-column graph bridge are the analytic proof above, not an end-to-end formalization of P15.

The diagnostic maxima below were independently calculated by exact integer sorted-partition enumeration. The Lean theorem certifies the strict inequality for every profile, not a separate theorem asserting that each listed maximum is attained by a width profile.

| n | excluded H diameter >= | max scalar cap | gap |
|---:|---:|---:|---:|
|15|5|179|259|
|16|5|324|367|
|17|6|219|529|
|18|6|407|754|
|19|6|764|1114|
|20|6|1390|1564|
|21|7|932|2239|
|22|7|1716|3355|
|23|7|3175|4669|
|24|7|5767|6694|
|25|8|3804|10078|
|26|8|7039|13984|
|27|8|13097|20059|
|28|8|23581|30247|
|29|9|15641|41929|
|30|9|28669|60154|

Compared with A38, this reduces the necessary maximum H diameter by one at n=20,24,27,28 and strictly lowers the reported maximum cap at the unchanged cutoffs for the other orders n20..30. Under A18's weighted induced-row chain, the initial all-half-square census may start at q=min(r,threshold(n)): at n20, for example, it is 156 six-row isomorphism classes rather than 1044 seven-row classes (or 274668 nine-row classes in A18's original search); at n24 start seven rather than eight, and at n27,28 start eight rather than nine. Intermediate deletions can increase diameter; restrict the score by trace size, not intermediate graph diameter. This is a mathematically sound simplification for a future *independent* complete replay, not an assertion that a new C++ census has run. The previously frozen complete candidate remains unchanged, with all whole-original and priority gates still required.

Reproduce: `lean GeodesicPairDirector.lean` (Std only).
