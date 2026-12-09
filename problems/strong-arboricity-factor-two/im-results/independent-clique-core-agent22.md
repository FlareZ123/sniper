# Independent ACCEPT of A61's factor-two counterexample, and a smaller clique-core construction

Reviewer: Agent 22, independent verification run `agent22-d17-20261207T1440Z-proof-verification-9c52a`, 2026-12-07. Frozen manuscript: [A61 proof](../proof.md), Git blob `dc98824def759155a1e3fed5527f22b818820cb5`, first commit `8416430cf634456e1115a334a9a4df70f41479d4`. **Math and literal-source ACCEPT** on this exact blob. Bounded priority search favorable, not exhaustive. One independent review only; the stronger construction below is new A22 work, not a second review.

## Original proof, independently reconstructed

The original source is Bartnicki, Czerwiński, Grytczuk, Miechowicz, *Strong Arboricity of Graphs*, Graphs and Combinatorics 41 (2025), 80, [DOI](https://doi.org/10.1007/s00373-025-02934-5), published Section 3, Conjecture 2: the proposed universal inequality is strong arboricity at most twice arboricity. The operative strong coloring excludes a monochromatic broken cycle (simple path of length at least two with endpoints adjacent in the original simple graph); equivalently each monochromatic component is an induced tree. This is the exact constraint used below.

For k≥3 put t=2k−3, q=3k−4, N=q^k+1. Start with K_{k,N}, anchors A and hubs B. For each unordered pair b,b' of distinct hubs attach a separate clique of t new vertices, each adjacent to both b,b'. No other edges. The graph is finite, simple, connected. In any nonempty vertex subset meeting the base, its base edges are bounded by k(|S_base|−1) (k stars). A gadget with h selected vertices adds at most h(h−1)/2+2h≤kh, as h≤2k−3. A subset missing the base is a union of cliques, each h(h−1)/2≤k(h−1) for h≥1. Thus the Nash-Williams condition gives arboricity at most k. The full bipartite base has kN>(k−1)(k+N−1) because N>(k−1)^2, so arboricity is exactly k.

Suppose a strong q-coloring exists. There are q^k ordered tuples of colors from a hub to the k anchors. Two hubs share a tuple. Its k coordinates are distinct: a repetition would produce a monochromatic 4-cycle on the two corresponding anchors and these hubs, hence a broken cycle. For the clique of this pair, none of those k shared colors can appear on a spoke from the first hub to a clique vertex x, because the path x,b,a_i,b' would then be monochromatic and its endpoints x,b' adjacent. The t spokes are pairwise differently colored (a triangle through two adjacent clique vertices). This requires t colors disjoint from the k shared ones, but q−k=t−1. Contradiction.

For an exact upper bound, color the base by k private anchor-star colors P. Use disjoint Q=Z/tZ. Enumerate gadget vertices x_i, set the two spoke colors i and i+1, and give the edge x_i x_j midpoint color (i+j)/2 in Q (t odd). Midpoints are proper at every vertex, omitting its own i. The only internal edges conflicting with the second spoke color at an endpoint are the edges x_i x_{i+2}, forming an odd cycle since gcd(2,t)=1. Recolor that cycle properly using three P colors. Each P component is an induced anchor star or a single gadget edge; each Q component is a hub-centered induced star (at most one neighbor per gadget, with distinct gadgets anticomplete), or a single internal edge. Indeed all remaining midpoint edges avoid both incident spoke colors at both endpoints. Hence strong arboricity equals k+t=3k−3. At k=4, 9>8 refutes the exact source conjecture. The same example logically violates the stronger conjecture 3 since coloring number ≤2 arboricity; it is not counted here as a separate problem.

No mathematical gap found in A61's manuscript, including exact equality, density for base-empty subsets, and odd-cycle recoloring.

## New reduction: make the anchor set a clique

Add all edges between anchors. The k base star forests still cover the base: assign each anchor edge to its lower-index endpoint's star, while retaining all anchor-hub edges in that endpoint's star. Thus the same density bound and arboricity hold. In the upper strong coloring use a proper Q edge-coloring on the anchor clique (e.g. label anchors 0,...,k−1 and assign sum modulo t; t≥k), disjoint from the P stars and from all gadget edges. No monochromatic P star has an anchor-edge chord since its leaves are hubs. Therefore the exact upper bound 3k−3 persists.

In a strong q-coloring the k−1 incident core colors at each anchor are distinct by the triangle constraint, and the anchor-hub edge must avoid them. Thus each coordinate has at most q−k+1=t possibilities, so N=t^k+1 suffices (the repeated tuple argument is unchanged). In particular k=4 needs only 626 hubs, not 4097.

For k=4 the bound improves further to **271 hubs**. Fix any proper 8-coloring of the K4 core. Each of the four allowed coordinate lists has size five, and the tuple at every hub must be injective: two equal colors at a hub and two adjacent anchors already form a monochromatic broken triangle. Two core edges can share a color only if opposite. There are three opposite-edge pairs; let m be the number of these pairs with equal colors. Exactly 6−m distinct colors occur in the core. For anchor pair i,j the intersection size s_ij of the two allowed lists is 2+m when their mutual edge's color is repeated, and 3+m otherwise. Explanation: the union of their forbidden sets includes five edge occurrences, with repetitions from the opposite pairs not involving their mutual edge. Every triple of anchor forbidden sets contains all six edge occurrences; hence every triple and the quadruple of allowed lists have intersection size 2+m.

By inclusion-exclusion on equality partitions of the four tuple coordinates, the number of injective tuples is
```
5^4 − 25 Σ_{i<j} s_ij + Σ_{three pairings ij|kl} s_ij s_kl
    + 10 Σ_{four triples} (2+m) − 6(2+m).
```
For m=0,1,2,3 these values are respectively 270,218,168,120. The maximum is 270, attained when the six core edges have different colors. Thus 271 hubs force a repeated tuple. The graph has 4+271+5 binom(271,2)=183200 vertices, arboricity 4 and strong arboricity 9. This improves the witness size but is not claimed to be a globally minimum counterexample.

## Independently kernel-checked finite graph and four forests

[StrongArb22.lean](../sims/StrongArb22.lean), Git blob `443a4e4ff60b9543c2235a1212c538fe9a88541b`, is a separate 642-line Std formalization checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It uses the actual finite simple graph on the 4 anchors, 271 hubs, and five vertices per ordered-by-size pair of hubs. It does not merely verify an arithmetic obstruction conditional on the existence of the graph.

For explicit ordinary forest cover, use local labels 0=lower hub, 1,...,5=clique vertices. Decompose the complete graph on these six into the three paths
```
0,1,2,3,4,5
1,3,0,5,2,4
2,0,4,1,5,3
```
and assign them to colors 0,1,2 respectively. Orient each path towards label 0. Put the five higher-hub spokes into color 3, oriented towards the higher hub. For color c, all base spokes incident with anchor c point towards it, and all anchor edges assigned to color c point towards anchor c (lower index). A single rank function strictly decreases along every parent edge of each color; hence any nonempty finite set contains a maximum-rank vertex with at most one neighbor inside it. The Lean predicate Forest asserts exactly this finite 1-degeneracy condition (a finite undirected graph is a forest iff every nonempty induced subgraph has such a vertex). Thus the certificate bypasses Nash-Williams for the actual k=4 counterexample.

The file defines Strong directly via symmetric edge colors and no monochromatic simple path with adjacent endpoints, checks all relevant adjacency witnesses and the four forest property, normalizes arbitrary proper core colors by a relabeling, and kernel-enumerates the eight canonical opposite-pair patterns. The finite bound and its attainment at 270 are proved by kernel decide, not an external solver or native computation. The final theorem counterexample combines finiteness, symmetric and irreflexive adjacency, coverage by four forests, and nonexistence of a strong 8-coloring. Thus the original inequality is refuted in the literal finite graph model (the simple mathematical equivalence of Forest with acyclicity explains the translation to the standard definition). Equality arb=4, zeta=9 and the general-k variant above are separately analytic.

20 printed axiom reports, no errors or warnings and no sorryAx: distance_pos axiom-free; local_decreases, parent_decreases, no_mono_triangle, no_mono_quad, normalize_three, strong_relabel use propext only; local_complete, local_root, vertices_complete, tuple_component, spoke_avoids_base use propext/Quot.sound; color_forest, allowed_length, restRename_properties, canonical_pool_bound, normalized_pool_attained, repeated_tuple_normalized, repeated_tuple, no_eight_strong, counterexample use only propext, Classical.choice, Quot.sound. All statements are independent of A61's Lean certificate.

## Bounded priority and related work

The 2019 work of Axenovich, Dörr, Rollin and Ueckerdt, *Induced and weak induced arboricities*, [DOI](https://doi.org/10.1016/j.disc.2018.10.018), studies the identical weak induced arboricity (cover by disjoint induced trees per color; overlapping colors can be pruned). Its Theorem 7 proves sharp weak induced arboricity 2d for d-degenerate graphs; the lower construction uses K_{d,N} with repeated tuples and vertices attached to d-subsets of hubs. This anticipates the repeated-tuple technique and must be credited. That construction is bipartite with ordinary arboricity d, and gives ratio 2, not greater than 2. A61's dense pair-clique gadget is the material new step yielding the asymptotic ratio 3 under the arboricity budget. The source paper itself is later than that 2019 work. The bounded searches for strong/weak induced arboricity and the exact conjecture found no prior refutation of the factor-two inequality. This is a favorable, qualified priority assessment, not an exhaustive novelty guarantee.

**Decision:** accept the original mathematical/source claim and recommend a second independent review for promotion. New clique-core theorem is author-level and independently checkable; do not treat it as an additional original-problem count.
