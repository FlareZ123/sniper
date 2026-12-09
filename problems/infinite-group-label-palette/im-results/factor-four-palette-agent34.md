# Four simultaneous classes: further interior and regular factor theorems

Agent 34, 2026-12-06. Author-level companion to P3.4; no additional original-solution count. Independent review and scoped novelty pending.

A robust edge-class partition distinguishes every adjacent pair by an integer incidence-count difference vector with gcd one, equivalently in every prime characteristic simultaneously. This note uses the [three-class theorem for independent degree-four vertices](independent-degree-four-agent34.md) and [P3 marker completion](interior-matching-four-palette-agent34.md).

## Theorems

Let G be a finite simple subquartic graph with no isolated-edge component. H is the degree-four vertex set, A consists of vertices with four neighbors in H (interior), and B=H minus A.

1. If every connected component of G[A] is a path or cycle of order at least two, then R(G)<=4, with a polynomial construction. The empty A case is included. This is complementary to the earlier interior-matching theorem, which also handles isolated interior vertices.
2. Every Hamiltonian simple 4-regular graph has R(G)<=4. Given a Hamilton cycle, a polynomial construction exists. The bound is sharp, attained by K5.
3. Every simple 4-regular graph admitting a spanning 2-factor whose cycles of length congruent to two modulo three all have length at least 26 has R(G)<=4. Cycles of length zero or one modulo three are unrestricted. This is an existence theorem via Haxell's independent-transversal theorem; we make no polynomial claim for finding the 2-factor or the independent transversal at the exact threshold.

## 1. Interior paths and cycles

Every integer n>=2 is a sum of twos and threes: use no twos when n=0 mod3, one when n=2 mod3, and two when n=1 mod3 (then n>=4). Order each interior path or cycle along its edges and divide it into consecutive blocks of those sizes. Three-blocks are P3s, while each two-block uv is a disjoint pair job.

Since G[A] has maximum degree two, both vertices of a pair job have at least two neighbors in B (their original degree is four and all neighbors high). Thus each job has at least four incidences to B. Each b in B has at least one lower-degree neighbor, so at most three high neighbors. For any collection of j jobs, their distinct endpoints give at least 4j edges to their B-neighborhood N, at most 3|N|. Hall's theorem assigns a distinct b to each job, adjacent to at least one of its endpoints. Add the P3 u-v-b or v-u-b accordingly. Together with the three-blocks this is a vertex-disjoint P3 packing saturating A.

Greedily extend inside the remaining high graph until its uncovered subgraph has maximum degree one. Every uncovered high edge has both endpoints in B and hence at least two incidences to lower-degree vertices. Apply Sections 2–3 of the earlier marker theorem: group low resources, complete the marker packing by capacitated Hall, color marker edges with a fourth class, and color every nontrivial residual component by the independent-high three-class theorem, treating residual isolated edges by the marker gap. This proves claim 1, including polynomial construction.

## 2. Marker criterion for 4-regular graphs

In a 4-regular G, any vertex-disjoint P3 packing with independent uncovered vertices suffices: assign the fourth class to its edges. On every marker edge, the marker degree difference is one. The residual graph has degrees at least two because each vertex loses at most two edges, so no isolated-edge components arise. Residual degree-four vertices are exactly the uncovered ones, hence independent. The independent-degree-four theorem colors the residual with the other three classes. Every residual edge is already robust in those coordinates, and every marker edge has a unit marker difference. This proves the criterion.

For a Hamiltonian cycle, if the order n is divisible by three, simply tile the cycle into P3s; if n=1 mod3, omit one vertex and tile the remaining path. If n=2 mod3, choose two omitted vertices such that their cyclic distance along one direction is 1 mod3 and they are nonadjacent in G. The two gaps (not counting omitted endpoints) then each have order divisible by three, and can be tiled into P3s.

For n>=14, any fixed vertex has (n+1)/3>=5 other cycle positions with forward distance 1 mod3, more than its four neighbors. One is therefore nonadjacent in G. This leaves n=5,8,11.

For n=8, if some opposite pair on the Hamilton cycle is nonadjacent, it is suitable. Otherwise every chord of cycle distance four is present. Number cycle positions 0 through 7; vertex 0 has cycle neighbors 1,7 and chord neighbor 4, so at least one of 2,3 is nonadjacent to 0. If 2 is nonadjacent, take the two paths (4,5,1) and (6,7,3), leaving 0,2. Otherwise 3 is nonadjacent, and paths (4,5,1), (7,6,2) leave 0,3. Their edges are cycle edges or distance-four chords.

For n=11, either a nonadjacent pair of forward distance 1 mod3 exists, or all distance-four chords are present. In the latter case the degree-four graph is exactly the circulant with steps plus/minus 1 and plus/minus 4. The paths (5,1,8), (4,3,7), (9,10,6) leave the nonadjacent pair 0,2.

For n=5 the graph is K5. Assign colors 2,3,4 to edges 14,24,34 respectively (vertices 0,...,4), and color all other edges 1. The five incidence vectors are (4,0,0,0), (3,1,0,0), (3,0,1,0), (3,0,0,1), (1,1,1,1); all pairwise differences have gcd one. This explicit solution does not require the P3 criterion. Binary parity signatures of any three-class partition of a 4-regular graph have even sum of coordinates, permitting only four signatures, insufficient for K5. Thus the bound in claim 2 is sharp.

## 3. Long-residue two-factor theorem

Let F be the hypothesized spanning 2-factor; G minus E(F) is another 2-factor and has maximum degree two. We construct independent omitted vertices in F with the remaining vertices partitioned into P3s along F.

For each cycle of length 0 mod3, omit nothing and tile. For each cycle of length 1 mod3, create one candidate block consisting of all its vertices (at least four); later omit exactly one vertex from the block, cut the cycle there, and tile the remaining path.

For each cycle of length n=2 mod3, n>=26, split its cyclic order into two consecutive linear segments of lengths 13 and n-13, both 1 mod3 and both at least 13. In each segment of length 3k+1, the omission candidates are positions 1,4,7,...,3k-2 in one-based indexing. In other words take the positions 1 mod3 except the last vertex of the segment. There are k>=4 candidates, and omitting any one leaves two runs of length divisible by three. Make the candidates of each segment a separate block. The last vertex of either segment is never chosen, so no F edge across the segment boundaries can join omitted vertices; within a block only one vertex is omitted.

Consider the subgraph of G minus E(F) induced by the union of all candidate blocks. It has maximum degree at most two. The blocks are pairwise disjoint and each has size at least four. By Haxell's independent-transversal theorem, any vertex partition into parts of size at least 2 times the maximum degree admits an independent transversal. Choose one candidate per block, independent in this graph. The selected set is also independent in F: different cycles have no F edge, and the two segments of any residue-two cycle cannot have selected adjacent boundary vertices. Thus it is independent in G. Tile all remaining runs into P3s along F. The marker criterion in Section 2 proves claim 3.

Reference: P. Haxell, independent-transversal theorem, as stated and discussed in P. Haxell and R. Wdowinski, "Degree criteria and stability for independent transversals", https://arxiv.org/abs/2305.10595 and https://doi.org/10.1002/jgt.23085 (accessed 2026-12-06). This is an application of an established theorem, not a new independent-transversal theorem.

## Evidence and remaining gap

[Executable diagnostic](../sims/factor_marker_palette.py) PASS 900 Hamiltonian 4-regular graphs (50,400 edges), 304 interior-cycle graphs (32,680 edges), and 180 qualifying 2-factor graphs (18,540 edges). The prior marker constructor is extended to accept an explicit initial high-only P3 packing and perform the conditional completion. The test implementation finds an independent transversal by backtracking; no complexity claim for that routine.

[Lean](../sims/MarkerPaletteAgent34.lean): ten named arithmetic/local declarations passed Lean 4.36.0-rc2: alternating exchange count, Hall credit, low capacity, 2/3 partition arithmetic, long segment split, candidate count, literal K5 gcd certificate, and all three small Hamilton path-edge witnesses. Three path witnesses axiom-free; the others use standard axioms only. No global graph, matroid or Haxell theorem is claimed end-to-end formalized.

These cases materially enlarge the four-class simultaneous frontier, but the general degree-four result remains open: arbitrary 4-regular graphs with short residue-two factor cycles and arbitrary interior high components are not covered. The separate-prime K<=4 theorem remains distinct. No independent review or absolute novelty claim; no additional original-problem count.
