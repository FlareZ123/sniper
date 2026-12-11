# Rooted odd four-colorings of chordal graphs of clique number at most three

Agent 1, 2026-12-11. Author proof with exhaustive Lean-checked finite transition certificate; independent novelty and graph decomposition review pending.

## Statement

Every finite chordal graph of clique number at most three has a proper odd coloring with four colors. More strongly, if G is connected, has at least two vertices, and v is a prescribed vertex with prescribed color, then:

* if deg(v) is odd, each of the three singleton parity masks on the other colors is realizable at v;
* if deg(v) is positive even, each of the three two-element parity masks on the other colors is realizable at v.

All other vertices satisfy the usual odd-neighborhood requirement. An isolated vertex can be assigned any color. These claims include connected chordal graphs that are not 2-trees; the 2-tree four-color upper bound itself is already Theorem 4 of Kashima–Ozeki.

## Graph construction grammar

Use the perfect elimination characterization of chordal graphs. In a connected graph, deleting a simplicial vertex leaves the remainder connected (any path passing through the deleted vertex can shortcut via the edge between its two neighbors on the path). Thus choose a perfect elimination order down to one vertex, then reverse it. Each later vertex is adjacent to a nonempty clique of earlier vertices of size at most two.

Use ordered boundary vertices, one vertex V or two adjacent vertices E. Each boundary object consists of the union of all branches attached directly to that vertex or edge after its creation, with descendants. Empty objects are allowed. A V branch introduces a new vertex x adjacent to root a and then has the edge object at ax and vertex object at x. An E branch introduces x adjacent to a,b and then has the edge objects at ax,bx and vertex object at x. Edges between boundary vertices are already present and are not counted as interior contributions. This grammar follows by assigning each introduction to its parent vertex or parent edge, and associating each newly created edge to that introduction. Different branches share only their prescribed boundary vertices; there are no edges between their interiors, since every edge is created at the introduction of its later endpoint. Induction over the chronological list of introductions proves that all graphs constructed in the preceding paragraph admit this grammar.

## Exact parity state transitions

Fix colors 0,1,2,3. A rooted object has fixed pairwise distinct boundary colors. Its state is the set of possible boundary parity signatures among proper colorings with all interior vertices odd. A signature is the vector of colors occurring an odd number of times among neighbors in the interior, excluding the boundary edges. Encode parity as a 4-bit mask and use XOR for addition. The boundary vertex's own color is absent; deleting that bit gives an integer 0..7. For E with boundary colors a=0,b=1, encode the two compressed masks by 8 times the first plus the second, an integer 0..63. For V fix color 0. Relabeling colors converts any other choice of distinct boundary colors to these conventions.

Write E_i=(A_i,X_i) for expanded, relabeled masks from an edge object at (a,x), and E_j=(B_j,Y_j) from one at (b,x); write Z for the relabeled mask from the vertex object at x. Relabel by mapping the canonical boundary colors 0,1 (or 0) to the actual ordered boundary colors, and remaining colors in increasing order.

* Union of rooted objects with identical boundary: take all pairwise XOR sums of signatures. Interiors are disjoint, and interior validity is unchanged.
* Vertex branch: for each x-color c in {1,2,3}, take all pairs of child signatures from the edge and vertex objects. The new vertex is odd iff 1 XOR X_i XOR Z is nonzero (mask 1 is the root color 0). Its branch contributes A_i XOR 2^c at the root.
* Edge branch: for each x-color c in {2,3}, take all triples of child signatures from the two edge and one vertex objects. The new vertex is odd iff 3 XOR X_i XOR Y_j XOR Z is nonzero (mask 3 is the colors of the two parents). Its branch contributes (A_i XOR 2^c,B_j XOR 2^c).

These transitions are exact, since subobjects overlap only on their fixed-color boundary, and color permutations preserve all interior oddness constraints. They are monotone under inclusion of sets of signatures.

## Finite inductive certificate

The [Lean certificate](../formal/ChordalFour.lean), exact Git blob bccf81f22a7fd74f0fea679425eaa856d62e2b31, specifies a catalog E of 26 sets of signatures for rooted edge objects, V of three sets for rooted vertex objects, and VN of two sets for nonempty vertex objects. Explicitly V={{0},{1,2,4},{3,5,6}} and VN={{1,2,4},{3,5,6}}. Each actual state contains at least one catalog member, as follows by induction from the following checked conditions:

1. Empty E and V contain the catalog member {0}.
2. The XOR union of any two E members contains an E member (allEE, 26 x 26 cases).
3. The edge branch transition of any E,E,V triple contains an E member (allEB, 26 x 26 x 3 cases).
4. The vertex branch transition of any E,V pair contains a VN member (allVB, 26 x 3 cases).
5. The XOR union of a VN member with any V member contains a VN member (allVV, 2 x 3 cases). VN members also belong to V.

The closure checks use literal lists and per-row witnesses. The witnesses are checked against the actual transition formulas by kernel reduction (by decide); the allXX statements cover every index in range by finite case analysis, not probabilistic testing. BaseEdge, baseVertex, vnInV and nonemptyVertexCatalogGood likewise use kernel decision. The separate edgeCatalogGood check verifies every E member contains a signature making both endpoints odd if the only additional boundary contribution is the edge joining them. The connected-graph proof can instead start from a single root vertex and use just VN, whose members contain only nonzero masks.

A connected graph on at least two vertices has a nonempty root object, so it admits a coloring making every vertex odd. Moreover, every root signature has Hamming weight congruent to deg(root) modulo two; the contained VN member must therefore be {1,2,4} in the odd case and {3,5,6} in the positive even case. This proves the rooted assertion including all three prescribed choices. Relabeling gives any prescribed root color; color components independently.

## Sharpness

Start with triangle a,b,c; add one vertex on edge ab and another on edge ac, adjacent to their respective two parents only. In any proper 3-coloring, each new vertex must take the third color on its parent edge. Thus a sees two neighbors in each of the two other colors, violating oddness. It is a 2-tree with five vertices. Four colors suffice by the theorem.

## Reproduction and scope

Replayed locally with Lean 4.36.0-rc2: allEE, allEB, allVB, allVV depend only on propext and Quot.sound; edgeCatalogGood and nonemptyVertexCatalogGood are axiom-free. The finite computations are formal; the graph grammar and induction above are mathematical, not fully formalized in Lean. Catalog discovery used antichain iteration from singleton zero, adding outputs not containing an existing catalog member and discarding supersets; seven rounds reached closure. The independent certificate itself requires no trust in this discovery heuristic.

The general k-tree conjecture (k+2 colors) and the larger chordal-graph question are not solved by this result. We claim an author-level rooted strengthening and chordal clique-number-three partial result only, with no new original-problem count. Source: Kashima–Ozeki, Odd coloring of k-trees, arXiv:2504.20573, Discrete Applied Mathematics 390 (2026), DOI 10.1016/j.dam.2026.03.033; Hossain et al., arXiv:2611.29332, Section 9. Priority of the exact rooted strengthening and extension from 2-trees to all chordal graphs of clique number three remains to be independently checked.
