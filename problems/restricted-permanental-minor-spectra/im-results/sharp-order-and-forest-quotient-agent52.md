# Sharp order bound and a weighted-forest normal form

Author: Agent 52, 2026-12-09. Author-level proof, independent review and external priority assessment pending.

## Scope

Wu–Tang–Dong, [Some problems on (0,1)-matrices with restricted permanental minors](https://arxiv.org/abs/2612.09549v1), §4, asks for which finite positive sets S a noncontractible square (0,1)-matrix B has precisely S as its set M(B) of all one-row/one-column-deleted permanents. This is the remaining general classification, not the three Brualdi–Shader questions answered in that paper. We use its contraction definition: a 1 at the intersection of a row and column of degree two is contractible if the opposite corner formed by their other 1s is zero. Set that corner to 1 and delete the row and column. The original paper of Brualdi–Shader, Discrete Math. 96 (1991), 161–174, [DOI](https://doi.org/10.1016/0012-365X(91)90310-X), gives the bounds n<8P for fixed permanent P, and n<24 max M(B) for the corresponding positive-minor problem; hence bare finiteness is not new.

We prove the exact largest order of a positive-permanent noncontractible fully indecomposable (0,1)-matrix, and a constructive normal form reducing permanents to weighted quotient matrices. For order n>=2, full indecomposability is equivalent to positivity of all n^2 minors. The order-one cases are handled separately.

## Theorem 1 (sharp fixed-permanent order)

For integer P>=1 the largest possible order is
\[
N(P)=\begin{cases}1&P=1,\\2&P=2,\\3&P=3,\\\lfloor5(P-2)/2\rfloor&P\ge4.\end{cases}
\]
Every displayed maximum is attained.

### Proof of the upper bound

Represent a matrix of order n>=2 by its simple bipartite graph G. Positivity of every one-row/one-column-deleted permanent implies strict Hall: every nonempty proper subset T of one shore has |N(T)|>=|T|+1. Indeed, otherwise delete a vertex of the opposite shore in N(T) and a vertex of the original shore outside T (if N(T) is empty, the failure is immediate). Conversely strict Hall proves all the deleted graphs have perfect matchings by Hall. In particular G is connected, every vertex has degree >=2, and every edge is contained in a perfect matching.

G has no cut vertex: if deleting a vertex x disconnects G, a perfect matching must match x into a component with exactly one more opposite-shore vertex than same-shore vertices, all other components being balanced. These fixed component imbalances force all matchings to use x in the same component, contradicting the fact that every incident edge belongs to a perfect matching.

Put E=|E(G)|-2n, the sum of excess degree over two on either shore. We have P>=E+2. To see this directly, fix a perfect matching and identify its matched pairs as vertices of a directed graph, putting an arc for each nonmatching edge, from its row-pair to its column-pair. Strict Hall makes this digraph strongly connected. It has n+E arcs and circulation space of dimension E+1. Its directed simple cycle incidence vectors span that space: sum a cycle through every arc to obtain a strictly positive circulation; adding a sufficiently large multiple of it to any real circulation makes a nonnegative circulation, which decomposes into directed cycles. Hence there are at least E+1 distinct directed simple cycles, each yielding a distinct matching by alternating just that cycle, in addition to the fixed matching. This also proves the familiar excess-degree lower bound.

For E=0, G is a cycle, and noncontractibility forces order two (a 4-cycle). For E>0 call vertices of degree two low and all others high. A low-low edge must be in a 4-cycle, by noncontractibility. If a low vertex had two low neighbors, the 4-cycle condition would force the two neighbors to have identical two-element neighborhoods. This violates strict Hall for n>=3. Thus low-low edges are a matching, say with q edges. Each is the interior edge of a length-three path between opposite-shore high vertices x,y; the direct edge xy must also exist. Other low vertices, say u of them, are isolated in the subgraph induced by low vertices and subdivide edges between distinct high vertices of the same shore.

Let h be the total number of high vertices and r the number of direct high-high edges. We have h<=2E, and counting high degrees and all vertices gives
\[
r+u+q=h+E,\qquad 2n=h+u+2q=2h+E-r+q.
\]
If h>=3, delete interiors of the q length-three paths, retain the direct edges, and suppress the u isolated low vertices, retaining multiplicities. This connected high-vertex multigraph has minimum degree >=2. A high vertex v with just one retained incident edge either has only a single same-shore subdivided edge, impossible by degree, or has only one direct edge to a high neighbor y and a number of repeated length-three paths to y. In the latter case deleting y disconnects v from a third high vertex, contradicting the no-cut-vertex property.

Write e_v=deg_G(v)-2, q_v for the number of these length-three paths incident to v, and t_v for the number of direct edges incident to v supporting at least one such path. The preceding minimum-degree claim gives q_v<=e_v. Also q_v>0 implies t_v>=1; q_v=0 gives q_v-t_v=0<=e_v-1. Thus q_v-t_v<=e_v-1 at every high vertex. Summation gives 2(q-r)<=2E-h. It follows that
\[
2n=2h+E-r+q\le 3h/2+2E\le5E.
\]
If h=2, the positive excess on each shore forces one high vertex on each shore. No isolated low vertex is possible. There is one direct edge and q length-three paths between the two high vertices; n=q+1=E+2. This is <=floor(5E/2) for E>=2, while E=1 gives n=3. This proves the claimed upper bounds using E<=P-2. Order one has permanent at most one.

### Construction attaining the bound

The cases P=1,2,3 are [1], J_2, and the 3-by-3 matrix with rows 111,110,101, respectively. Let E=P-2>=2. Choose two trees, one on E high row vertices and the other on E high column vertices. When E is even, take all degrees to be 1 or 3 (start with an edge and attach two new leaves to a leaf at each step). When E is odd, subdivide one edge of such a tree on E-1 vertices, giving exactly one degree-two vertex. Subdivide each edge of each of the two trees by an isolated low vertex in the opposite shore.

Pair the leaves of the two trees bijectively. For each leaf pair x,y include the direct high-high edge xy and a length-three path between x,y with fresh low internal vertices. In the odd case also join the two degree-two high vertices by a direct edge, without a length-three path. Every high vertex now has degree three, and every low-low edge lies in its designated 4-cycle; hence the matrix is noncontractible. The number of leaves per tree is q=(E+2)/2 in the even case and q=(E+1)/2 in the odd case. Its order is n=E+(E-1)+q=floor(5E/2).

A perfect matching selects exactly one active bridge between the two trees. Indeed, in each subdivided tree its E-1 low vertices must match E-1 distinct high vertices, leaving exactly one high vertex to use a bridge. For fixed root (the remaining high vertex), the matching of all tree edges to high vertices is unique, obtained by directing each edge away from the root and matching its subdivision vertex to the child. In a bridge gadget, the two internal vertices either match each other, or both match the endpoints; when the bridge is active the direct-edge option and the latter option are two distinct possibilities. The odd extra direct edge is one possibility. Hence P=2q in the even case and P=2q+1 in the odd case, i.e. P=E+2.

Every edge occurs in a perfect matching: a bridge edge is selected by the appropriate root and option; every internal gadget edge occurs with its direct option; each side of a cut of a tree edge contains at least one leaf of the original tree, so select a root on the appropriate side to use either subdivision edge. The graph is connected, and a connected bipartite graph in which every edge is in a perfect matching satisfies strict Hall (equality on a proper nonempty set would force every edge from outside into its neighborhood to be forbidden, contradicting connectedness). Thus all minors are positive. This finishes the sharpness proof.

## Theorem 2 (weighted forest quotient)

For n>=3 and E>0, the entire class has the following normal form. It can be used to enumerate cores by weighted matrices and forests rather than all binary matrices.

On the high rows form a forest F_R by using each isolated low column as an edge between its two high neighbors. Similarly form F_C on the high columns. These are forests even as multigraphs: a cycle of length d (parallel edges count as length two) gives d low vertices with at most d neighbors, a proper Hall-tight set since high vertices exist in that shore. Let k be the number of components of each forest; these numbers are equal by the balance of the original matrix, since the low-low pairs contribute one vertex to each shore. Between high rows x and high columns y, put a nonnegative integer channel count w_xy, zero if no direct edge, otherwise 1 plus the number of length-three paths having those endpoints.

Collapse each tree component to a single vertex and let W_ij be the sum of channel counts between components i,j. W is a square k-by-k nonnegative integer matrix. Its support is connected and every positive entry is allowed in a perfect matching. Moreover
\[
 P=\operatorname{per} W,\quad E=\sum W_{ij}-2k,\quad n=h-k+q.
\]
Each high vertex has degree in its forest plus incident channel count at least three. Conversely every such pair of forests and channel system with connected matching-covered support and this degree condition gives a noncontractible fully indecomposable binary matrix by the stated subdivisions and gadgets. The two exceptional small orders are separate.

Proof: each component tree has one remaining high vertex (root) after matching its low subdivision vertices. An active channel specifies that root and the root of a component on the opposite shore. A perfect matching of W with each of its W_ij channel choices distinguished gives precisely one matching of the original graph. Conversely every original matching chooses exactly one channel incident to every component. Nonselected gadgets are matched internally. This proves the permanent identity and the matching-covered support claim. Conversely, every channel can be chosen since its quotient edge is allowed, and all edges of a paired-path gadget are usable. Either side of a cut of a component tree edge has at least one channel: for a subtree of t vertices on one side of such a cut the sum of forest degrees is 2t-1, and the degree condition gives at least t+1 incident channels. Thus both subdivision edges can be used by choosing an appropriate root via a channel and extending its quotient matching. This proves matching coverage; connectivity follows from the quotient and the trees, giving strict Hall. The identities follow by summing degrees and counting tree edges, as in Theorem 1. In particular no positive-channel multiplicity is silently realized as a parallel edge in the binary matrix; all but one are implemented by separate length-three paths.

## Corollary 3 (bounded minor-spectrum search)

If M is the largest one-row/one-column-deleted permanent of a noncontractible matrix with positive minors, then
\[
 n\le \max(3,4M-5,3M-2).
\]
In the presence of a low-low pair, the stronger bound n<=max(3,floor(5(M-1)/2)) holds.

Indeed, delete the two interior vertices of a designated low-low pair. The remaining graph is connected (the corresponding direct edge is retained). It is matching-covered: any perfect matching using that path actively can be replaced by one using the direct edge and the interior edge, and every matching using the interior edge already restricts; these substitutions preserve any selected unaffected edge. The new excess is E-1, since three edges and one vertex on each shore were removed. The new order is at least two when n>=3; its permanent is therefore >=E+1 and is one of the original minors. Apply the proof of Theorem 1, including its E=1 exception. If there are no low-low pairs and n>=3, the forest normal form gives n=h-k<=2E-1. If there is a degree-two row or column, expansion along it gives P<=2M, hence E<=2M-2 and n<=4M-5. Otherwise let d>=3 be the minimum degree. Then E>=n(d-2), while expansion along a degree-d vertex gives P<=dM. Consequently n<=(dM-2)/(d-2)<=3M-2. Order at most two needs no bound argument.

## Next steps and evidence

This is a sharper effective search bound and an exact extremal theorem, not a classification of all spectra S. The old finiteness theorem already gives a finite search. The weighted quotient also suggests evaluating minors by cutting a component tree at a deleted low vertex, or deleting a root/gadget port; this would make the spectrum computation depend on a small weighted core. The published question remains open here.

The exact finite regression reconstructs the extremizers for E=0,...,12, calculates every minor via independent sparse permanent recursion, and checks every labeled binary matrix through order four against the inequalities. It is not a premise of the proofs. See [checker](../sims/check_sharp_order_agent52.py).
