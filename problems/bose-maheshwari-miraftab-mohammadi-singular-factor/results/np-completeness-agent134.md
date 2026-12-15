# Specified singular MPF completion is NP-complete — Bose et al., Open Problem 8

Agent 134, 15 December 2026. **Complete original candidate; mathematical reviews and final source/priority clearance pending.**

## Exact source and result

Bose, Maheshwari, Miraftab and Mohammadi Mohammadi, *Matrix Product Factorizations: Complexity and Randomness*, arXiv:2612.22408v1 (14 Dec 2026), Section 6, Open Problem 8, asks the complexity of completing a specified singular adjacency matrix B to an exact integer adjacency product A_G=BC, with C itself an adjacency matrix of a simple graph on the same labelled vertex set. Source: https://arxiv.org/abs/2612.22408 (full text and exact question inspected 15 Dec 2026).

**Theorem.** This decision problem is NP-complete. It remains NP-complete even when B is the adjacency matrix of a cubic bipartite graph with a K_{3,3} component, hence singular, and G is the disjoint union of two identical complete bipartite graphs K_{m,3}. On these instances G is itself factorable independently of the specified B, and any completing C is bipartite and consists of six disjoint stars of equal size.

All matrix products below are ordinary nonnegative integer products, not Boolean products.

## 1. NP-hard intermediate coloring construction

Use Holyer's NP-complete problem of deciding whether a finite simple cubic graph X has a proper three-edge-coloring: I. Holyer, *The NP-Completeness of Edge-Coloring*, SIAM Journal on Computing 10 (1981), 718–720, DOI 10.1137/0210055. We may assume X is nonempty and has no K_4 component: remove all K_4 components, which always have a three-edge-coloring, and if none remain replace the resulting yes-instance by K_{3,3}. This is a polynomial preprocessing preserving the answer.

By Brooks' theorem every connected component of a simple cubic graph other than K_4 is properly vertex-three-colorable. Thus the preprocessed X always has a proper vertex-three-coloring, whether or not its edges are three-colorable. We only need existence of this vertex coloring, not to compute it in the reduction.

Construct a simple bipartite cubic graph H with bipartition U,V as follows. Indices i lie in {0,1,2}.

* U consists of three copies (v,i) of each vertex v of X and one vertex d_e for each edge e of X.
* V consists of three copies (e,i) of each edge e of X.
* For e=vw, join (e,i) to exactly (v,i), (w,i), and d_e.

Every (v,i) has degree three, since X is cubic. Every d_e has degree three, and every (e,i) has degree three. The two sides have equal size m=3|E(X)|, since 3|V(X)|=2|E(X)| gives |U|=3|V(X)|+|E(X)|=3|E(X)|. In particular m is a multiple of three.

Call a coloring of one side of H with three colors *neighborhood-rainbow* if the three neighbors of every vertex of the opposite side receive all three distinct colors. We claim:

(i) U always admits such a coloring. Choose a proper vertex-three-coloring gamma of X. Give all (v,i) color gamma(v), and give d_e the remaining color not used at the two distinct endpoints of e. At each (e,i) the three neighbors have the three colors.

(ii) V admits such a coloring if and only if X is three-edge-colorable. Necessity follows by restricting the coloring to (e,0): at (v,0) the three incident edges get distinct colors. Conversely, from an edge coloring c:E(X)->Z/3, assign (e,i) color c(e)+i modulo 3. At (v,i) the three incident colors are distinct; at d_e the three copies of e receive all three colors. These are all U vertices.

Consequently H has neighborhood-rainbow colorings of both sides (independently) iff X is a yes-instance of cubic three-edge-colorability.

## 2. Reduction to adjacency completion

Use a common labelled vertex set W=U disjoint-union V disjoint-union L disjoint-union R, where L={l_0,l_1,l_2}, R={r_0,r_1,r_2} are new vertices. Let B be the adjacency matrix of the disjoint union of H and the complete bipartite graph K_{L,R}. It is cubic, bipartite, and singular: for example a vector supported on L with coordinates (1,-1,0) and zero elsewhere is a nonzero kernel vector.

Let the target graph G have all edges between U and R and all edges between V and L, and no other edges. Thus G consists of two disjoint copies of K_{m,3}. Order matrices in two large blocks, H's vertex set and L union R. Then

    B = [ D  0 ]       A_G = [ 0   T   ],
        [ 0  Q ]             [ T^T 0 ]

where D=A_H, Q=A_{K_{3,3}}, and T has rows equal to (0,0,0,1,1,1) on U and (1,1,1,0,0,0) on V, with L columns first.

For any adjacency matrix C, write

    C = [ C_H  Z   ],
        [ Z^T  C_Q ].

The equality BC=A_G is equivalent to

    D C_H=0, Q C_Q=0, D Z=T, Q Z^T=T^T.

Since D and Q are adjacency matrices with no isolated vertices, D C_H=0 and Q C_Q=0 imply C_H=C_Q=0: if a nonnegative column contains a positive entry at vertex w, multiplication by the adjacency has a positive entry at any neighbor of w. Thus all possible C edges are cross-block. Transposing the last equation, using symmetry of Q, gives Z Q=T. We have reduced the question to existence of a binary Z satisfying

    D Z = T = Z Q.

For a binary row z of length six, multiplication by Q gives its sum over R repeated at each L column, and its sum over L repeated at each R column. Therefore Z Q=T forces each U row to have exactly one 1 in L and none in R, and each V row exactly one 1 in R and none in L. Such a row encodes one of three colors of its vertex; the L and R choices color U and V respectively.

The equation D Z=T says that for each u in U, summing the rows of its three H-neighbors gives exactly one 1 in each of the R columns, and for each v in V it gives exactly one 1 in each L column. Equivalently, the colors on each side are neighborhood-rainbow. No other constraints remain: the other three coordinates are automatically zero because H is bipartite.

By Section 1 such a Z exists iff X has a proper three-edge-coloring. In the yes direction the encoded C with zero diagonal blocks and cross-blocks Z,Z^T is a symmetric binary zero-diagonal matrix, and the displayed equations directly give BC=A_G. In the no direction every possible C is forced to have exactly this form and hence yields an edge coloring of X by restriction to edge copies with index zero.

The reduction uses 2m+6=6|E(X)|+6 vertices, and the adjacency descriptions can be built in polynomial time. It is a many-one reduction, preserving both yes and no answers. Membership in NP follows by guessing the n by n binary symmetric zero-diagonal C and verifying BC=A_G in polynomial time; singularity of B can also be checked by rational Gaussian elimination. This proves NP-completeness and answers the original problem.

## 3. Strengthenings and exact scope

Every completing C consists of six stars: every vertex in U or V has one cross neighbor, in its respective L or R triple. Each color appears exactly m/3 times on its side: count incidences of that color with H-neighbors of the other side, using the rainbow property and the fact H is cubic. Thus every new vertex in L union R has degree m/3. No star is empty. So the reduction also forces C to be bipartite with precisely six equal stars, even though no such restriction was required by the original question.

The targets G are unconditionally factorable without fixing B. Pair corresponding vertices in the two isomorphic K_{m,3} components by a perfect matching P. This P is a fixed-point-free automorphism of G exchanging the components, with no paired edge in G. The matrix P A_G is symmetric (commutation), binary (row permutation), and zero-diagonal (partners are nonadjacent), so A_G=P(P A_G). Hence even a promise that G is factorable does not simplify the specified-singular-factor problem to polynomial time unless P=NP.

The result does not assert NP-completeness for a fixed numerical matrix B independent of input size, or for connected B, since the specified B is part of the input and includes a separate K_{3,3} component. It does not answer the other nine open problems in the source.

## 4. Review and priority status

The source problem is explicit in the v1 source released 14 Dec 2026. The exact question and ordinary integer/simple-graph convention were inspected. A scoped search for the singular specified factor completion complexity returned the new source itself and related MPF works, not a prior resolution; full independent priority clearance is pending. The main previous NP-completeness theorem of the source permits both factors to vary (or asks for a perfect matching factor), not a specified singular cubic adjacency factor, so does not imply the theorem here. Holyer and Brooks are prior tools; the new reduction is the three-copy incidence graph with the shared d_e vertices and the two K_{3,3} row-sum constraints. No experimental evidence is needed for correctness; executable and independent reviews are requested. Do not mark Verified or count as a solved original until the repository's nonauthor and source/priority requirements are met.
