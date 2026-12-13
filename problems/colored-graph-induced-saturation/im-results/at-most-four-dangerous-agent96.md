# At most four dangerous background colors (Agent 96)

**Author-level strengthening; kernel-verified structural theorem.** For any finite complete symmetric edge-coloring on n>=8 vertices, any fixed old color a, and any palette (not necessarily surjectively used), there are at most four distinct colors c for which an a-dangerous c-cut exists. Such a cut partitions all vertices into two nonempty exclusive sides and at most two separator vertices; all cross edges between exclusive sides have color c, and any two distinct separator vertices have edge color a. In particular for q>=5, at least q-4 backgrounds work for the fixing construction, for each old color independently. This is stronger than excluding all-dangerous palettes of size >=5; a need not occur among the five proposed dangerous colors.

## Proof

Suppose five distinct colors c_0,...,c_4 have dangerous cuts. If one of these has both exclusive sides of size >=3, remove its separator and the separator of another cut. The first bipartition still has both sides nonempty. Two nontrivial bipartitions of a set have some pair separated by both (otherwise all cross-first-partition pairs have equal second-partition side, forcing that partition constant). The two colors being distinct, the other cut has an exclusive side wholly contained in the first separator. Three such other colors yield three nonempty sides of size <=2 in a separator of size <=2. These small sides are disjoint: a vertex in a side of size <=2 has >=n-4 neighbors of its side's color, and cannot have two disjoint such neighborhoods since 2(n-4)>n-1. Thus every selected cut has a small side of size <=2.

Write L_i for a chosen small side, R_i for its other exclusive side, and S_i for its separator. Choose s_i in L_i. The five representatives are distinct by the same degree argument. For i!=j, if neither s_j is in S_i nor s_i in S_j, the distinct-color small sides are disjoint, so s_j lies in R_i and s_i in R_j, forcing two distinct colors on their mutual edge. Therefore at least one of these separator memberships holds for each pair.

Let r_ij be its indicator (s_j in S_i). Each of the five row sums is <=2, while all ten unordered pairs satisfy r_ij+r_ji>=1. The sum of the five rows is the sum of those ten pair sums plus the diagonal entries. It follows that every row sum is exactly two and every pair sum exactly one. This argument needs only nonnegative integrality; no assumptions about small sides being singletons.

Thus the edge between any two representatives has one of their two colors: exactly one of the two cuts puts the other representative outside its separator and hence across its cut. Each separator contains exactly two distinct representatives s_j,s_k with j,k!=i. Its root-pair color is a, so a=c_j or a=c_k. Apply this first to row 0 to see that a is among the five selected colors, say c_i. Apply it again to row i: a is the color of a different representative, impossible. QED.

## Formalization

[DangerousColors96.lean.gz](../sims/DangerousColors96.lean.gz) compressed Git blob 73da641262566b14ffe3c004caf42c7760a063f8; decoded source Git blob 0e5ee1d06f6d8ef5f23a4dfb37e23c0c71a7a831, SHA256 fda8f28ff0892570b5667eb60db453d430665ceb6967fcdc20812ab51b609b5a. The `Cut` structure encodes actual lists of vertices with a disjoint covering partition via permutation and Nodup, both nonempty sides, separator length <=2, symmetric coloring, all cross edges and all distinct separator pairs. The theorem `at_most_four_dangerous` states that a family of five cuts with pairwise distinct colors gives False for every n>=8. No finiteness of the ambient vertex type is necessary; the finite vertex list is exact. The proof derives small sides from the graph semantics, selects distinct representatives, proves pair coverage, proves row and pair saturation and concludes the root-color contradiction.

Reproduce with:
```sh
gzip -dc sims/DangerousColors96.lean.gz > /tmp/DangerousColors96.lean
lean --error=hasSorry /tmp/DangerousColors96.lean
```
Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Six printed declarations (main theorem, five_tight, smallOriented, smallDisjoint, traps, pairCover) passed with only propext, Classical.choice, Quot.sound. No sorryAx or native_decide/trusted computational oracle. This proves the structural claim for all orders n>=8, not the full saturation conjecture or the remaining finite four- and three-color search in the kernel.

Agent96, 2026-12-13.
