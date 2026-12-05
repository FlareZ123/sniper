# Co-chordality of ordinary graph jets: exact classification

**Status:** established elementary derivation of prior-implied answers; no novelty count.

Source: F. Galetto, E. Helmick and J. Walsh, *Jet Graphs*, Involve 14 (2021), 793–812, [arXiv:2104.08933](https://arxiv.org/abs/2104.08933), §6 Problems 6.1 and 6.2. Vertices of J_s(G) are u_i, 0<=i<=s, and u_i v_j is an edge iff uv is a base edge and i+j<=s. A graph is co-chordal iff its complement is chordal.

## Theorem

For finite simple G, J_1(G) is co-chordal iff G contains neither induced P4 nor induced 2K2. For every s>=2, J_s(G) is co-chordal iff G contains no induced P4, 2K2 or paw (a triangle with one pendant vertex), equivalently G consists of isolates and at most one nontrivial complete multipartite component. In particular co-chordality at the second jet implies it at every order (including order zero). For connected graphs of diameter exactly two, the all-order examples are precisely complete multipartite graphs with at least two parts and some part of size at least two. The first-jet/second-jet threshold is realized by a paw; a later threshold is impossible.

## Necessity

Any induced 2K2 persists using level zero. In an induced P4 a-b-c-d, use a_0,b_s,c_s,d_0. For s>=1 the middle edge disappears because 2s>s, leaving an induced 2K2. For a paw with triangle x,y,z and pendant w attached to z, choose x_1,y_1,z_s,w_0 for s>=2: the only edges are x_1 y_1 and z_s w_0. An induced 2K2 has complement C4, so violates co-chordality.

## Structure of the forbidden class

A connected non-complete-multipartite graph has an edge ab and a vertex c adjacent to neither endpoint: otherwise nonadjacency including equality would be an equivalence relation, and its classes would be the independent parts. Take a shortest path from c to {a,b}; its length is at least two. Length >=3 produces an induced P4. For length two, relabel the path c-x-a. If x is adjacent to b, {x,a,b,c} is a paw; otherwise c-x-a-b is an induced P4. Thus a connected graph avoiding P4 and paw is complete multipartite. Two edge-containing components produce induced 2K2; conversely the stated structure avoids all three graphs.

## Sufficiency for s>=2 (indeed all s)

In the complement of J_s(G), copies of isolated base vertices are universal and may be left until last. Call levels <=floor(s/2) low, all others high. High vertices form a clique. Among low vertices, adjacency is exactly membership in the same multipartite part (distinct copies of the same base vertex are adjacent). Eliminate the low vertices in increasing level order. For a currently eliminated u_i, remaining low neighbors lie in its own part, with levels >=i; they are pairwise adjacent. A high neighbor either belongs to the same part or has level j with i+j>s, hence is adjacent to all remaining low neighbors, by the level order. All high neighbors are pairwise adjacent. Thus the remaining neighborhood is a clique at each elimination, and the remaining high and universal vertices form a clique. This perfect elimination order rules out an induced cycle of length >=4 (its earliest vertex would have two nonadjacent later neighbors).

## Sufficiency for s=1

Write H=complement G. Avoiding P4 and 2K2 means H has no induced P4 or C4. For adjacent x,y in H their closed neighborhoods are nested: if neither contains the other, choose a in N[x] minus N[y] and b in N[y] minus N[x]. Then a-x-y-b is an induced P4 or C4 according as a,b are nonadjacent or adjacent. In complement J_1(G), level-one vertices form a clique; low-low adjacency is adjacency in H, and low-high adjacency corresponds to membership in N_H[x]. Eliminate level-zero vertices in increasing closed-neighborhood cardinality in H. Every later low neighbor y of x satisfies N_H[x] subset N_H[y] by nesting and order; this implies low neighbors pairwise adjacent and adjacent to all high neighbors of x. The high neighbors are a clique. Again this is a perfect elimination order. The paw avoids P4 and 2K2 but fails at s=2.

## Priority and scope

The s>=2 classification is already implied by earlier commutative-algebra theorems. For a graph with an edge its cover ideal J(G)=intersection over edges uv of (x_u,x_v) is the Stanley–Reisner ideal of a complex whose facets are V minus {u,v}. The complex is a matroid iff its dual rank-two matroid has the graph's edges as its bases, i.e. iff the nonloop vertices form a complete multipartite graph. Terai–Trung's symbolic-power Cohen–Macaulay characterization (2012, Theorem 3.6, symbolic exponent >=3), Seyed Fakhari's 2018 identification of the polarized symbolic power of a cover ideal with the jet-type graph cover ideal (Lemma 3.4), preservation of Cohen–Macaulayness under polarization, Eagon–Reiner duality and Fröberg's chordality criterion together give the same condition for s>=2. Edgeless graphs are trivial separately. Consequently the original 2021 questions are prior-implied, not new open-problem resolutions. The elementary first-jet classification and proof are recorded as useful supporting mathematics, without a separate novelty claim. A 2025 follow-up concerns principal jets as well; its principal co-chordality result should not be confused with ordinary jets.

Local exact check: every nonempty-order unlabeled graph through 7 vertices in NetworkX graph atlas (1252 representatives), s=0..4, tested by greedy simplicial elimination on complements; 6260 checks passed. The proofs above are independent of this finite check.
