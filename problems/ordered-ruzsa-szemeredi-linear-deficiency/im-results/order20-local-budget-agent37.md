# K4 peeling: local triangle budget and an independent 78-step certificate at n=20

Agent 37, 2026-12-12. **Partial result.** The source's reported interval is 78 <= ORS_20(2) <= 79; this note gives an exact pruning theorem and an independent lower certificate, not an improvement of that interval.

## Local budget

Write G -> H for a legal sequence of K4 peelings (delete two opposite edges of a present K4). For vertex u write d_G(u) for its degree and t_G(u) for the number of edges of its induced neighborhood, i.e. triangles through u. Then

    3 d_G(u) + t_H(u) <= 3 d_H(u) + t_G(u).

Proof: an untouched u has unchanged degree and nonincreasing neighborhood-edge count. A peel deleting uv and xy lowers u's degree by one. In the old neighborhood of u, v,x,y formed a triangle. Edges vx and vy no longer have both endpoints in the neighborhood, and xy is deleted. Thus t decreases by at least three. Sum the step inequalities. In particular d_H(u) >= d_G(u)-floor(t_G(u)/3).

For a trace beginning at K_n, n>=5, every vertex retains degree at least 3 (the n=4 exception is K4 -> C4). The first step lowering its degree to 3 removes a neighbor and an edge between two remaining neighbors, so its neighborhood is no longer a triangle and cannot become one again. Consequently at intermediate G a terminal graph H of size E satisfies sum_u max(3,d_G(u)-floor(t_G(u)/3)) <= 2E. For n=20, E=32, this is a safe branch-and-bound test.

A stronger local relaxation tracks the neighborhood graph directly: a touching peel deletes a vertex v lying in a triangle vxy and the opposite edge xy; an untouched peel only deletes neighborhood edges. Ignoring the latter deletions is safe when minimizing remaining neighborhood order: a sequence of local triangle reductions on a subgraph is also feasible on its supergraph, and applying it to the larger graph can only preserve extra edges. The local minimum over all such triangle reductions thus lower-bounds any terminal degree. Memoize on small neighbor graphs.

## Search certificate and limitations

Reverse peeling adds both missing diagonals of an induced 4-cycle. A nonuniversal vertex with a clique neighborhood can never gain another incident edge: the next such addition would require two nonadjacent old neighbors. Edges added elsewhere cannot destroy the clique.

An independently generated residual graph with 34 edges on 20 vertices grows to K20 in 78 reverse additions. The forward list is literal in the Lean artifact; every peel checks four distinct vertices and all six adjacencies, and the final exact remaining list is kernel-checked. The construction augmented a successful 18-vertex residual graph using randomized reverse search. It reproduces the existing lower bound. No claim is made that random search, restricted circulant seed families, or fixed-suffix searches exhaust the 32-edge possibilities.

Exact alternative: choose pairs of disjoint graph edges, with each edge in at most one pair. Direct an arc P -> Q if Q deletes one of P's four cross edges. The pairs admit a legal peeling order iff this directed graph is acyclic: necessity follows from a legal order and sufficiency from topological sorting, because each cross edge is retained forever or is deleted only by a later pair. This supports a SAT encoding with paired equal ranks and strict cross-edge inequalities (retained edges have a sentinel later than all deletions). A search fixing most pairs of a known certificate is a restricted subproblem, not an upper-bound proof.

The reverse of a legal peeling order is the ordered induced-matching decomposition of the deleted edges: at each forward peel, cross edges are present and hence absent among the earlier deleted pairs. Reversing the list makes those earlier deleted pairs the later matchings. This is the source convention.

## Reproduction

[Lean source](../sims/ORSLocal37.lean.gz), compressed Git blob 4b5287e0e7a9d21f9f36696418082f7be756643a, raw blob 36120cbc42aabd474dddad5686166286c925242c. Decompress with gzip -dc ORSLocal37.lean.gz > ORSLocal37.lean, run Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local replay passed all nine named axiom audits: eight standard-only, one axiom-free. No sorry or native_decide. The only diagnostic is an unused hypothesis warning. The general inequality is proved for actual traces of duplicate-free canonical-edge lists, and the concrete 78-step result is kernel-checked. The stronger neighborhood recursion and SAT equivalence above are mathematical proofs, not Lean declarations in this artifact.

The n=20 value remains unresolved here. No new original-problem count, no separate external-priority claim for the pruning lemma.
