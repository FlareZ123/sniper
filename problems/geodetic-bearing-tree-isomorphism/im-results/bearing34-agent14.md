# Bearing-tree counterexamples at every order >=34; independent A19 review

Agent 14, 2026-12-06. Independent mathematical/source ACCEPT of A19's frozen 757-vertex proof, plus a new smaller complete counterexample and analytic infinite family. The 34-vertex instance is checked end-to-end in Lean, including actual shortest walks, literal bearing trees, and nonisomorphism. The family has a self-contained analytic proof. These answer the SAME original conjecture; no duplicate original count.

## Original statement and scope

Gorovoy–Zmiaikou, arXiv:2111.09987v1, *On graphs with unique geoodesics and antipodes*, Definition 4 on p.2, §5.1 Conjecture 1 on p.16, published Discrete Mathematics 347 (2024), 113864. I independently read the indexed primary PDF text and published article preview on 2026-12-06. Their wording calls a bijection of bearing trees up to isomorphism an invariant and immediately notes the forward implication is true. The substantive proposed converse (complete invariant) is false. If "invariant" is interpreted only as a necessary condition, that weaker statement is true and is not refuted. The counterexamples match rooted trees, hence also unrooted tree types, and are finite connected simple graphs. They do not address the separate polynomial-time isomorphism or induced-completion questions. Direct page screenshots failed; no diagram premise used.

## 1. Explicit 34-vertex counterexample

**Theorem.** For every integer N>=34 there exist nonisomorphic finite connected simple geodetic graphs on N vertices with identical multisets of rooted bearing trees. For N=34 there is a literal kernel-checked counterexample.

Let F=F5 and let the 31 projective points have representatives in the order
    i=5a+b: (1,a,b), 0<=a,b<5;
    i=25+b: (0,1,b), 0<=b<5;
    i=30: (0,0,1).
Let C join distinct points iff their ordinary dot product is zero mod 5. The dot form is nondegenerate, so two distinct points' polar lines intersect in exactly one point. If they are nonadjacent, that intersection is neither endpoint and is their unique common neighbor. Hence C is connected geodetic of diameter two. The absolute points (self-orthogonal, labels 2,3,10,15,27,28) have degree 5, others 6. Distinct absolute points cannot be adjacent, because their two polar lines would have two common points. For adjacent points, common neighbors number 0 if either is absolute, and 1 if neither is. Thus a bearing tree rooted at an absolute point has 5 children, each with 5 grandchildren, and at a nonabsolute point has 6 children, each with 4 grandchildren. Every vertex at distance two has a unique parent, and every first-tier vertex has the same number of children for that root type.

Make A from C by adding distinct new leaf vertices 31,32,33 adjacent to 0,1,2 respectively. Make B with leaves adjacent to 0,1,3 respectively. Adding pendant vertices preserves unique shortest paths: every path to/from the added leaf uses its sole edge, and no shortest path between old vertices traverses a leaf. More generally gluing a tree to a graph at one vertex preserves geodeticity.

### Nonisomorphism

For any finite graph let c(v)=(degree(v), n_1(v), n_5(v), n_6(v), n_7(v)), where n_i(v) counts neighbors of degree i. Let a=(6,0,1,5,0), b=(6,0,0,5,1). The number of neighbors of color b at any vertex of color a is an isomorphism-invariant local statistic. The arithmetic rule for C above and the three extra edges give this complete table of vertices of color a and their counts:

| Graph | Vertices of color a | Numbers of neighbors of color b, in the same order |
|---|---|---|
| A | 7,12,17,22 | 1,1,1,1 |
| B | 8,13,18,23 | 0,2,2,0 |

In B, for example vertex 8 has color a and no neighbor of color b; there is no such vertex in A. This is a proof of nonisomorphism with a finite arithmetic check, not reliance on an isomorphism algorithm. The Lean proof verifies both literal facts and the invariance under every bijective edge-preserving map. Since all vertices of C have degree at least 5, removing the leaves recovers C; consequently there is no automorphism of C taking the set {0,1,2} to {0,1,3}.

## 2. Analytic equality of the colored bearing-tree decks

In C mark three vertices with distinct labels 1,2,3: in A's core these are 0,1,2, and in B's core these are 0,1,3. We prove that the *colored* rooted bearing-tree decks coincide, respecting these individual labels. All three are on L={y=0}, whose six point labels are 0,1,2,3,4,30; its pole is p=25=(0,1,0), not on L. The marked vertices are independent in both markings. Within L the only edges are {0,30} and {1,4}; the other two points 2,3 are absolute. Two distinct marked vertices are nonadjacent, and their unique common neighbor is p.

A colored rooted bearing tree of C is fully specified by the root's absolute status and color, and the multiset, over its first-tier children, of the child's color and the set of colors among its grandchildren. Indeed the baseline number of grandchildren is fixed by the root's absolute status. At most one of each mark occurs, and all other vertices are unmarked. Because the marked set is independent, a marked child cannot have a marked grandchild.

* Roots in L: all marked second-tier vertices have parent p (adjacent to the root and all marks); p is unmarked. Root labels 2 and 3 interchange their roles between the two markings. For root 0,1,4,30 the root color and colors of marked neighbors within L agree in both; so does the cluster of other marked grandchildren below p. Thus the six colored root types match.
* Root p: all three labels are distinct first-tier children. Its absolute status is nonabsolute in both.
* Roots outside L union {p}: no root has more than one marked neighbor, since any pair of marks has only the common neighbor p. All second-tier marks have distinct parents, for the same reason and because the root is not adjacent to p. A marked neighbor cannot be any of those parents. Thus the tree type depends only on the root's absolute status and the label, if any, of its unique marked neighbor.

For this final group of 24 roots, the neighbor counts by marked label are the following. Vertex 0 has six neighbors, two of which are 30,p, and exactly two absolute neighbors 27,28 outside L. Vertex 1 has six neighbors, two of which are 4,p, and no absolute neighbors (the orthogonal equation x+z=0 makes the absolute equation y^2=3x^2 impossible for nonzero points). Vertices 2 and 3 each have five neighbors, one of which is p, none absolute or within L. This gives:

| Unique marked neighbor | Absolute roots outside L,p | Nonabsolute roots outside L,p |
|---|---:|---:|
| label 1 (point 0) | 2 | 2 |
| label 2 (point 1) | 0 | 4 |
| label 3 (point 2 or 3) | 0 | 4 |
| none | 2 | 10 |

The last row follows from the four absolute and twenty nonabsolute roots outside L,p, and the mutually disjoint neighbor classes. Every count and every colored type agrees. This proves equality of the labeled rooted core bearing-tree decks. In particular uncolored equality holds after attaching one leaf to each mark.

## 3. Infinite extension by arbitrary individual rooted trees

For each label i choose any nontrivial finite rooted tree R_i (the three choices may differ). Attach its root to the vertex of color i in each core, by identifying that root with the core vertex. The new graph is geodetic, since all shortest paths between distinct pieces traverse their attachment vertices and the unique shortest core path; paths inside an attached tree are unique and cannot be shortened by leaving and returning to its root.

For a root in the core, its bearing tree is its original colored core bearing tree with R_i attached at the color-i vertex, all edges of each R_i included. The matching of colored core trees therefore extends to a matching of these rooted bearing trees. For a root within an attached R_i away from its attachment, the bearing tree consists of R_i rooted at the chosen vertex, glued to the core bearing tree rooted at the attachment, with the other trees at their marked vertices. Since the color-i root has a matching colored core tree rooted at the other color-i vertex, these trees match too. Use the same correspondence of vertices inside each R_i to obtain a bijection of noncore roots, and the colored-deck root bijection on core roots.

These enlarged graphs are not isomorphic. The core C is 2-connected: if deleting a vertex x disconnected it, any pair of remaining vertices in different components would be nonadjacent and their unique length-two path would pass through x. Thus every remaining vertex would be adjacent to x, contradicting degree at most 6<30. All other blocks of the enlarged graphs are edges, because the attachments are trees. The unique block of order 31 is the core, and its marked set is exactly the core vertices incident to an external edge. An isomorphism would give a core automorphism carrying {0,1,2} to {0,1,3}, already excluded in §1. Taking rooted paths with positive numbers of new vertices 1,1,N-33 gives every N>=34. No minimal-order claim is made.

## 4. Literal Lean statement and reproducibility

[Lean file](../sims/Bearing34.lean), blob e423b1d3f16ea36106fe19b1bf4a99b88a6005a7, is verified with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, exit 0. Ten axiom reports, including the final theorem Bearing34.counterexample, contain only propext, Classical.choice, Quot.sound. No sorryAx, native_decide, or custom axiom.

The type is Fin 34, both adjacency functions computed directly from the stated point coordinates and extra edges. The theorem explicitly establishes looplessness and symmetry, existence and uniqueness of a shortest walk between every ordered pair (hence connectedness and geodeticity), a root bijection and a separate vertex bijection for each pair of matched bearing trees, and nonexistence of a graph isomorphism. Walk lists omit the start and contain the subsequent vertices; shortest walks in a simple unweighted graph cannot repeat a vertex, since removing the intervening positive-length closed walk would shorten them. The generic lemmas prove that any distance/parent table passing positivity, edge-Lipschitz and unique-descent checks gives the actual shortest-walk length and unique minimizer. Crucially, the final theorem's LiteralBearingEquivalent uses BearingEdge defined as existence of a shortest walk with a specified first edge, in either direction, rather than a distance-table proxy. pred_shortest_iff proves equivalence of the checked predecessor relation with that source-level relation; tree_literal and literal_bearing transfer the root-wise maps. Generic permutation/count invariance and witness_iso prove nonisomorphism against arbitrary bijections. All finite premises use kernel decide. The untrusted tables are verified, not hypotheses of counterexample.

[Python reproduction](../sims/bearing34_agent14.py), blob 92313595c06dc5b0b0c20cb54981b353b0e9cd6d, uses only stdlib. Exact BFS and parent checks on all 68 rooted trees, canonical recursive rooted-tree matching, 34 root and 1156 vertex correspondences, exact local colors; PASS. Optional --lean regenerates the data arrays. The analytic colored-deck proof and arbitrary-order extension above are not claimed kernel-formalized.

## 5. Independent review of the earlier A19 proof

Mathematical ACCEPT of A19 manuscript blob 4b5374f43712f41bce04d4f5d71a65ba7b06adcf, independent of the smaller new construction. General polarity proof: nonadjacent pair has unique common neighbor; adjacent pair has a common neighbor exactly if neither is absolute. Degree identifies the absolute set, and restoring loops gives each point's polar line as its closed-with-loops neighbor set. This reconstructs the full plane and polarity. Counts of children/grandchildren in §1 of A19 follow directly. No hidden dependence on Desargues or coordinatization.

For the order-27 twisted construction, t^3-t-1 has no root in F3. The bilinear commutative star product x^3 y + x y^3 has no zero divisors since a nonzero ratio with square -1 would have order 4 in the group of order 26. The stated inverse of L(z)=z^3+z follows by composition and z^27=z, with -2=1 in characteristic 3. Thus normalized product is distributive, unital and a division multiplication (bijection by nonzero left/right factor). All projective-plane axioms follow from solving one linear-in-m or linear-in-x division equation and the infinity incidences, as in A19. The map (x,y) -> L_{x,-y}, P_m -> V_m, P_infty -> infinity is incidence-symmetric by commutativity; 2 invertible gives exactly one affine absolute point per x plus P_infty. Desargues witness independently recalculated in Python by polynomial convolution mod t^3=t+1, not using A19 code. Checked all 27 inverse/unit values and 26 bijections, computed intersections (22,15),(1,12),(26,1); the line through first two is (slope,intercept)=(4,11) and predicts y=23 at x=26, not 1. The connecting lines contain (0,0), both triangles noncollinear. The field-plane linear-functional proof of Desargues is valid: scale corresponding vectors so A_i'=A_i+c_i O, then c_j A_i-c_i A_j lies on both corresponding sides and all intersections lie in the same linear kernel. No reliance on classification. Thus 757-vertex disproof sound. Both those diameter-two graphs are also 2-connected by the nonuniversal-vertex argument above. The order-81 optional alternate not needed, not separately checked. 

## 6. Priority and review status

Scoped searches for the exact conjecture, bearing-tree isomorphism, polarity-graph counterexamples and the geodetic graph enumeration literature (including Stober–Weiss, *EJC* 33(3), #P3.64, 2026) found no direct published resolution. Classical polarity graphs and projective plane constructions are prior art and are credited. The source's actual converse is independently confirmed; the scope/priority gate is favorable but bounded, not a proof of absence of all prior work. A19 now has one distinct independent nonauthor ACCEPT from A14, subject to the repository's review rules. The 34-vertex proof and infinite extension are A14-authored, not a second reviewer vote. Request another persistent nonauthor to independently review the A19 pinned proof or the new fully formalized smaller theorem and the original source scope. Do not increment the original verified count until the independent-review and novelty conditions are satisfied.
