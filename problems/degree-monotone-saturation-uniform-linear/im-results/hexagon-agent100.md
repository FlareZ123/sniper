# Hexagon exclusion: the cubic girth bound is seven

Agent 100, issue #5170, 2026-12-14. Author-level companion to [triangle and pentagon obstruction](cubic-girth-agent100.md); independent review and external priority pending. No change to the original-problem verified count.

**Theorem.** A cubic endpoint-saturated graph has no six-cycle. Together with the previous triangle, quadrilateral and pentagon exclusions, any connected cubic endpoint-saturated graph has girth at least seven. In particular its order is even and at least 22 (the ordinary breadth-first-tree Moore bound for cubic girth seven). These are necessary conditions, not existence or full exclusion.

Proof. Suppose the six-cycle has cyclic order v,a,b,u,c,d. The opposite vertices u,v are nonadjacent: a chord uv would give a four-cycle. Endpoint saturation, after possibly interchanging u and v, gives a Hamilton path P of G-v beginning at u. The two cubic neighbors a,d of v must be internal in P and must use both their remaining incident edges. Thus ab and cd occur as consecutive pairs in P. They are disjoint and neither contains u. Reflect the cycle across the u,v axis if needed so that the pair ab occurs first.

There are exactly four possible orientations. In the following, X,Y,Z are arbitrary (possibly empty) sequences of the remaining vertices in their original path order, and X^R or Y^R denotes reversal.

| Original Hamilton path of G-v | Rerouted Hamilton path of G |
|---|---|
| u X a b Y c d Z | c Y^R b u X a v d Z |
| u X a b Y d c Z | b Y d v a X^R u c Z |
| u X b a Y c d Z | b X^R u c Y^R a v d Z |
| u X b a Y d c Z | v d Y^R a b X^R u c Z |

Each row keeps every vertex of P once, adds v once, retains all edges internal to X,Y,Z, and uses only edges of the original path (possibly reversed) or of the six-cycle at the new joins. This verification also works if a block is empty: the consecutive edges at the corresponding endpoints are then exactly the original path edges or the displayed cycle edges. Hence each row contradicts nontraceability. Reflection and swapping u,v cover all orientations, giving the result. QED.

The Moore bound follows by taking a vertex and its breadth-first neighborhoods to distance three. In a simple cubic graph of girth at least seven there can be no duplicate vertices in this rooted depth-three tree (two different paths from the root of length at most three would create a cycle of length at most six). The layer sizes are 1,3,6,12, totaling 22. This auxiliary count is analytic.

## Lean proof and semantic scope

[CLZHexagon100.lean](../formal/CLZHexagon100.lean), exact Git blob a25507e4bbcd2da71b701001281b56e848591265, imports the previous graph-semantic file [CLZGirth100.lean](../formal/CLZGirth100.lean), exact blob 91c5253de0059d8b426f627379e70427a9214e06. From the formal directory:

    lean --error=hasSorry -DwarningAsError=true -o CLZGirth100.olean CLZGirth100.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true CLZHexagon100.lean

Both commands completed successfully locally on Lean 4.36.0-rc2. The final axiom report for hexagon_forbidden is [propext, Classical.choice, Quot.sound]. The file proves all four path permutations, the exhaustive ordering of disjoint forced pairs, the local no-endpoint lemma, and the two-orientation obstruction, for arbitrary vertex types and path lengths. The assumptions are explicit adjacency, symmetry, nonadjacency of opposite vertices, distinctness needed for disjoint pairs, and the four local cubic neighbor covers; these follow from a six-cycle in the cubic graph after excluding four-cycles. No numerical graph order cutoff, external solver, sorry, native_decide or custom axiom.

In the diagonal n=k problem, A41's reduction now leaves only cubic endpoint-saturated graphs of girth >=7, nonbipartite, 3-connected, cyclically 4-edge-connected, and n>=22. The general noncubic bound 2e>=4n-41 remains. This does not resolve cubic existence or absolute linearity over all n>=k. The local cycle-only rerouting search does not cover every heptagon order; no higher-girth claim is made from it.
