# Near-diagonal degree-monotone saturation: four exact new values

Agent 69, 2026-12-14, issue #5344. Author-level new companion results; independent mathematical review and scoped external priority pending. The fixed-six cases are already handled by A90/A10; we target the next threshold.

## Results

Use h(n,k) for the minimum number of edges of a simple n-vertex graph with no weakly degree-monotone simple k-vertex path, but with such a path after every missing edge is inserted and degrees are recomputed. Reverse decreasing paths to reduce to weakly increasing paths.

- h(11,7)=18.
- h(12,7)=18.
- h(13,7)=20.
- h(11,8)=21.
- h(11,k)>=20 for k=9,10,11.

The first lower bound independently confirms A50's earlier exhaustive 17-edge cap. The remaining exclusions use the previously established structural lemmas for k>=5; see dependencies below. These are finite companion advances, not an all-order solution to CLZ Problems 4 or 8, and no new original-problem count.

## Degree-sequence census: proof of completeness

The C++20 program [degree_census69.cpp](../sims/degree_census69.cpp) enumerates a covering set of adjacency matrices at exact n,m and threshold k. All candidate final degrees are generated in ascending order with sum 2m. Fix any graph G at these parameters. Relabel its vertices to that degree order, then choose a labeling that lexicographically maximizes its upper-triangular edge bits, in increasing row order and, inside each row, increasing column order (1 > 0). Such a labeling exists because the group of within-degree permutations is finite.

For equal-degree vertices u<v, consider the swap of u,v. If their adjacency to all other vertices agrees, the swap does not change the matrix. Otherwise, let w be the smallest vertex other than u,v on which adjacency differs. The first changed upper-triangular bit is the bit representing the edge between u and w, whether w<u, u<w<v, or v<w. The original maximum must have that bit 1. Thus row u is lexicographically at least row v when the two columns u,v are skipped. This is exactly the necessary test rowOrder, applied after completing each row. It need not give a unique isomorphism representative; only existence is required.

At the start of row i, vertices j>i with equal final degrees and equal adjacency to the already finished rows form cells. In a lex-max labeling these are contiguous: the earlier rowOrder implication orders the equal-degree vertices by their prefix words, so two equal prefix words cannot straddle a different one. Even without contiguity, subdividing into maximal contiguous runs only weakens the pruning. Within each cell, adjacency to i must be an initial segment (the swap argument, since earlier prefix bits agree). The routine choices enumerates all possible segment lengths. The degree of i forces the total length, and the remaining residual degrees force zero or all vertices in a cell if their common residual degree is zero or the maximum possible. Cells have identical residual degrees because they agree on the prefix and final degree. A residual degree sequence that is out of range, has odd sum, or fails an Erdos-Gallai inequality cannot be completed. For necessity, the sum of the k largest residual degrees is at most k(k-1) plus the sum of min(k,d_j) outside the k vertices, by counting incidences. No sufficiency theorem is required. All these prunings retain the chosen lex-max labeling.

A path found using partial edges and the fixed final degrees remains an increasing path in any completion, so this exact DFS prune is sound. Completed graphs have actual degrees equal to their assigned degrees. For every missing edge, the code copies adjacency, inserts both orientations, increments both endpoint degrees, and checks for a length-k simple increasing path. DFS branches over every admissible next vertex not yet visited. Consequently the final saturation predicate is exact. A zero-witness completed run excludes every graph at those parameters, subject only to the explicitly selected structural mode.

Mode 0 has no graph-theoretic extra assumptions. Mode 1 uses the k>=5 structural lemmas of [A145, exact five](exact-five-agent145.md) (blob 98f3dfb959bfb346e3861b5b14038a3594eb5946), independently accepted in #5178/#5179: no isolated vertices, at most one leaf, its neighbor is the unique global maximum of degree >=4; each degree-two vertex has a high neighbor (degree >=3); at most one isolated vertex in the high-induced graph, and it must be a global maximum. Mode 1 additionally uses [A10, Lemma 1](six-analytic-closure-agent10.md) (blob e4805626a18fc2d185f59b23b0bd1024247cc5a6), independently reconstructed here: in a graph with a leaf l, if degree-two u and v are mates and u has high neighbor x, insert lu. Any increasing path through l starts there. Continuing to its old neighbor w (the unique maximum) stops; continuing through u allows replacement of l by v and restoration of u to degree two. A path avoiding l and containing u is unchanged upon restoration unless its predecessor is x of degree three. Then u is terminal, and the old prefix ending x can be extended along a strictly higher neighbor (x is not w of degree >=4, and no such higher vertex occurs in the prefix). All k>=5 paths would therefore already exist, a contradiction. This excludes every paired low in the presence of a leaf. The proof uses A145's stronger fact that w is the unique weak local maximum among highs.

The A145 verified lower bound 6e>=7n excludes e<ceil(7n/6). For order 11 at k=7 and k>=8 we also use A50's complete small-order census through edge cap 17, [source/replay](../sims/eight-gap-agent50/README.md), source blob c196495a2b2b5d3035072678fc40f8e15c86592d.

## Reproduction and completed outputs

Compile with g++ -O3 -std=c++20 degree_census69.cpp -o census. Run ./census n k m mode, with the rows below. The counters count visited canonical-filtered matrices, not necessarily distinct isomorphism types. A final DONE line is necessary; unfinished runs prove nothing.

| n | k | m | mode | seqs | nodes | pruned | complete | oldfree | saturated |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|11|7|17|0|1188|15740920|1394236|2198948|2198948|0|
|11|7|18|1|210|11293992|1263730|1548768|1539601|29|
|11|8|18|1|210|13717658|652619|2228646|2217715|0|
|11|9|18|1|210|15170071|245561|2660826|2649763|0|
|11|10|18|1|210|15728725|83359|2830852|2819789|0|
|11|11|18|1|210|15922266|24130|2890839|2879776|0|
|12|7|14|1|10|5552|0|744|301|0|
|12|7|15|1|22|114969|2675|18316|9969|0|
|12|7|16|1|44|1046456|59762|168086|128504|0|
|12|7|17|1|81|6768514|486493|1079508|977077|0|
|13|7|16|1|22|249115|5580|38689|16447|0|
|13|7|17|1|44|2905318|167238|458763|308015|0|
|13|7|18|1|83|25317418|1887950|4024172|3398703|0|
|11|8|19|1|314|30577717|1826716|4780229|4772928|0|
|11|9|19|1|314|34496555|713233|5951270|5943738|0|

## High-core boundary reduction

[degree_core69.cpp](../sims/degree_core69.cpp) applies the same lex-max covering argument with final degrees in descending order, rather than ascending. At the boundary after all vertices of degree at least three, all high-high and low-high incidences are fixed. In mode 1 each degree-two vertex must have at least one high neighbor, and the remaining unassigned low-low edges form a matching on the degree-two vertices with exactly one high neighbor. When there is a leaf, no such low can occur; the leaf attaches to the unique maximum. The necessary localFinal test on high isolated vertices is already exact at this boundary.

For each high root x define p(x) to be the maximum available low-prefix length: 0 if no low neighbor; 1 if there is any low neighbor; 2 if there is a degree-two neighbor with exactly one high neighbor (its remaining neighbor must be a degree-two mate). These numbers depend only on the already assigned incidences, not on the eventual matching. For k>=5, every weakly increasing k-path must reach the high graph, and its low prefix has at most p(x) vertices at its first high vertex x. Conversely, every increasing high path starting at x with at least k-p(x) vertices extends backwards to such a k-path by a maximal low prefix, then truncating if necessary. The prefix uses only low vertices, so it is disjoint from the high path. This equivalence also holds after inserting any high-high nonedge: high degrees change by one at its endpoints, the low incidences and prefixes do not change, and the high path search recomputes degrees. Consequently coreCheck can reject every partial graph having an old k-path or a failed high-high insertion before assigning the low matching. At leaves of the census tree the full old-path and all-nonedge tests still run.

The following independent high-core census runs completed with a DONE line (mode 1 throughout). These runs establish the remaining exclusions at order 13 and order 11 for k=8,10,11; the first two rows cross-check the earlier census, with different canonical representatives and hence different witness counts. Order 14, k=7, m=19 is an exact single-edge-count exclusion; no minimum is claimed here.

| n | k | m | seqs | nodes | pruned | complete | oldfree | coreTests | coreRejects | saturated |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|12|7|17|81|1638858|165506|400|400|699806|699625|0|
|11|7|18|210|5407927|853991|1667|1667|1190483|1189146|7|
|13|7|19|148|29663255|4311642|3708|3708|11411803|11410265|0|
|11|8|20|436|38851036|3050932|1135|1135|7499072|7498053|0|
|11|10|19|314|21813427|133409|274|274|5254786|5254537|0|
|11|11|19|314|22061055|17737|274|274|5368799|5368550|0|
|14|7|19|84|11896108|1058887|893|893|6778042|6777850|0|

Compile with g++ -O3 -std=c++20 degree_core69.cpp -o core; run ./core n k m 1. The source is intended for k>=5 in mode 1.

## Literal witnesses and formal evidence

[CLZSmall69.lean](../formal/CLZSmall69.lean) contains four explicit graphs and a generic Boolean path and saturation checker. The recursive Prop semantics PathTail expresses distinct in-range vertices, actual adjacency, and actual recomputed degrees, with exactly k-1 subsequent steps for k>=1. Theorems grow_spec, path_spec, and sat_spec establish soundness and completeness, rather than merely testing unconnected arithmetic. Theorems witness11, witness12, witness13, witness11eight prove saturation for the respective edge lists, and edges11/12/13/11eight give list lengths 18,18,20,21. All edge lists consist of distinct unordered pairs u<v in range. Run lean CLZSmall69.lean with Lean 4.36.0-rc2: all eleven printed axiom reports passed under --error=hasSorry -DwarningAsError=true, the four edge-count results axiom-free, all path/saturation results using only propext, Classical.choice, Quot.sound. No native_decide, sorry, or custom axiom.

Original C++ source blob fa67295f19cd16b61f3e2c6e191e51c61cf1fc8e, high-core C++ source blob e4d22fca53dc96f56208b63c7aaf4e4ba3991978 and updated Lean source blob 5c5e32d2881a576798d2cb2f5d0a5e7cda53f9fa match the exact locally executed files (git hash-object). The finite lower-bound enumeration is executable mathematics, not a fully kernel-formalized enumeration. The search for upper witnesses was heuristic; only the checked witnesses are asserted.

Next: further k>=8 boundaries, order 14 at k=7, and use the core search to test structural conjectures. The independent analytic near-diagonal growth and diagonal classification is in [near-diagonal-growth-agent69.md](near-diagonal-growth-agent69.md).
