# Prime, arbitrarily connected exact three-color lift

Agent 18, 2026-12-15. Stronger companion to [optimal interval-palette width](canonical-palette-width-agent18.md) and bounded task [#5848](https://github.com/FlareZ123/sniper/issues/5848). Source scope: the represented fixed-order three-page part of [Di Giacomo et al., §7(ii), F.1](https://arxiv.org/html/2506.23943v3), not its other complexity questions.

The corona obstruction in the previous manuscript has removable private leaves. The following construction eliminates that weakness and strengthens the reduction to an exact ordered signed count on prime graphs of arbitrarily high vertex connectivity. It does **not** solve unrestricted three-color recognition.

## Theorem

For every nonempty connected represented grounded-L graph H on n vertices and integer k>=2, construct in O(kn) vertices and polynomial time a represented grounded-L graph G on (4k+3)n vertices such that:
1. G is module-prime (no nontrivial proper module, even with no contiguity restriction).
2. Its vertex connectivity and minimum degree are both exactly k. Thus its intrinsic interval-palette quotient width tau is tw(G)>=k, and no removal of vertices of degree at most k-1 or small-vertex-cut decomposition can expose the original low-width example.
3. Three-color feasibility, including arbitrary subsets of the three colors as original vertex lists, is equivalent. Each proper original coloring extends to exactly 2^(n(2k+1)) colorings of G with the specified lift of lists. For any ordered signed matrix weight W_i(c), put W_i(c) on one core copy and identity matrices on all other vertices: the lifted ordered sum equals 2^(n(2k+1)) times the original sum, for noncommuting matrices as well.
4. The construction is an actual weighted matching with distinct endpoints and weights under source F.1. No recognition assumption on a hypothetical representation is used.

In particular for any fixed k>=2, unrestricted connected represented three-color feasibility is polynomial-time equivalent to its restriction to module-prime k-vertex-connected represented graphs. Arbitrary graph decision splits into connected components; the exact count statement itself is per connected input (the construction also works for disconnected H but does not make it prime or connected). Choosing k polynomial in n shows that even connectivity growing polynomially with original input size does not alone suffice for the residual. This is a structural equivalence, not a hardness classification.

## 1. A prime bipartite block

Fix k>=2. There are 2k independent core vertices C_1,...,C_(2k). Add independent private vertices
* P_j, k<=j<=2k-1, with neighbors C_1,...,C_j;
* S_j, 2<=j<=k+1, with neighbors C_j,...,C_(2k).

Call this base bipartite graph B. Every row P_j/S_j has a distinct neighborhood: within each family the endpoints differ; a prefix contains C_1 but no C_(2k), a suffix the reverse. Every pair of core columns C_a,C_b with a<b is distinguished: if a>=k then P_a exists and contains C_a not C_b; if a<k then S_(a+1) exists and contains C_b not C_a. Each marker has at least k neighbors, with equality at P_k and S_(k+1); each core has at least k neighbors.

For connectivity, the P vertices and the first k cores induce a K_(k,k); the S vertices and last k cores induce another disjoint K_(k,k). The edges P_j--C_j for k+1<=j<=2k-1 and S_j--C_j for 2<=j<=k form a matching of 2k-2 cross edges between these two bicliques. After deleting fewer than k vertices each biclique retains both parts and is connected, and at least one of the cross matching survives because 2k-2>=k. Thus B remains connected. In any connected bipartite graph a module containing vertices of both parts must be the whole graph: every exterior vertex sees a nonneighbor in its own part, so by uniformity sees no member, contradicting connectedness. A module confined to one part can contain two vertices only when their neighborhoods coincide, since the opposite part is exterior. By the distinct rows/columns B is module-prime.

## 2. Equality-enforcing prime extension

Add three private vertices u,v,z to B. The only new private-private edges are uv and uz. Both u,v are adjacent to every core C_j; z is adjacent to C_1,...,C_k. None of these three sees a P or S marker. Write T for the full block. T is still k-connected, since the old B survives any deletion of fewer than k vertices and every surviving new vertex has at least k core neighbors, at least one surviving.

T is module-prime. For any module M of T, its intersection with B is a module of B. If it contains two old vertices, it contains all of B. Each exterior new vertex would distinguish a core neighbor from a private P/S marker, so all u,v,z must then belong to M. Otherwise M contains at most one old vertex.

* If the unique old vertex is a core and some new vertex is in M, a neighboring P/S marker outside M distinguishes them (no new vertex sees that marker).
* If the unique old vertex is a marker, it misses some core, which is outside M and distinguishes it from u and from v. Thus neither u nor v can belong to M. If z belongs, u outside M distinguishes z from the marker.
* If M has no old vertex, any pair involving z and one of u,v is distinguished by C_(2k), and a pair u,v without z by z. If all three belong, C_(2k) still distinguishes them.

No proper nontrivial module remains.

In every proper three-coloring of T, u,v receive distinct colors, forcing every core C_j to the same third color c. The vertex z is adjacent to u and at least one core, so its color is forced to be v's. Given c, there are exactly two ways to color u,v and, independently, exactly two choices for each of the 2k P/S markers, because each sees only cores of color c. Thus precisely 2^(2k+1) extensions. This is a uniform equality gadget, not merely an existence gadget.

## 3. Compose blocks over an arbitrary core

Replace each vertex i of H by a copy T_i of T. For every edge ij of H put every edge between the 2k core copies in T_i and the 2k core copies in T_j. Put no other cross-block edges. For any module M, M intersect T_i is a module of T_i, so it is empty, a singleton, or all of T_i.

If a full block T_i is in M, every core vertex of a neighboring block T_j must also belong: otherwise it distinguishes a core of T_i from a private marker there. At least two vertices of T_j now belong to M, forcing all of T_j. Connectivity of H propagates to all blocks. If M has no full block and at least two vertices, take x,y in distinct blocks. If one is a core, an adjacent local P/S marker outside M distinguishes it from the other vertex, since P/S markers have no cross-block neighbors. If both are private, an internal neighbor of x outside M distinguishes it from y, since y has no cross-block neighbors. Hence G is module-prime.

After deletion of fewer than k vertices every block remains connected and at least one of its core copies survives; cross-block joins along H's edges still connect all blocks. Thus vertex connectivity >=k. The degree of any P_k marker is exactly k and every other vertex has degree >=k. Deleting its neighbors disconnects the marker from other surviving vertices, proving both parameters equal k. Since G is module-prime, every valid interval-module hierarchy has all singleton root children and tau(G)=tw(G). The induced K_(k,k) inside a block gives tw>=k (its K_(k+1) minor was given in the earlier manuscript).

Every three-coloring gives one core color c_i per block and a proper coloring of H by cross joins. Give each core copy the original list of i and each private vertex the full three-color list. The restriction has exactly the product of the uniform block extension counts, 2^(n(2k+1)), with the converse extension valid. Put each original color matrix on C_1 of its block and put identities elsewhere; block order preserves chronological order of all original factors. This proves the claimed exact count multiplier without commutation or positivity. The reduction does not assert a similar multiplier for arbitrary weights on the new vertices.

## 4. Literal grounded-L representation

Write the original graph H using integer h_i and reaches i<=r_i<=n-1 on anchors i=0,...,n-1: edge i<j iff j<=r_i and h_i<h_j. Let L=min_i h_i. Order the new blocks by original anchor order. Inside block i put u_i,v_i,z_i first in that order. Then the 2k core copies in their order C_1,...,C_(2k), but insert each marker just before its first intended neighbor core: put all P markers before C_1, and S_j immediately before C_j. All marker vertices have height L-4 and reach their last intended core. For u_i,v_i,z_i use heights L-3,L-1,L-2 respectively, and reaches C_(2k),C_(2k),C_k within their block. Each core copy in block i has height h_i and reaches C_(2k) in block r_i.

Every reach is valid. All cores in a block are equal height, so independent; earlier core-to-private edges are absent by height, including across blocks. Earlier private vertices reach no later block. Markers have equal height, no inter-marker edges, and their placement/reach gives their exact core intervals. The specials precede all markers, whose height is below theirs, so no special-marker edges. The u,v,z ordering and their heights give exactly uv,uz; their reaches and lower heights give the stipulated core adjacencies. Finally core-to-core edges across blocks precisely test the original reach and height, giving the desired complete joins. This proves exact equality of the represented and constructed graph, even with tied original heights.

For the literal weighted matching apply the earlier endpoint transform: for N new anchors set D=N+1, left endpoint l_a=-D r'_a-(a+1), right endpoint R_a=-Da, weight w_a=D h'_a-a+N. The endpoint residues separate all endpoints, each left precedes its right, and weights are distinct. A common shift of weights does not change conflicts. As before l_a<R_b<R_a and w_b>w_a for a<b are equivalent to the new reach and height tests, exactly F.1.

## 5. Evidence and limits

* [Exact Python diagnostic](../sims/prime_connected_lift18.py), immutable blob 1d8f69078e0b6203df02368903c4df26fe98ae5f, independently compares a pairwise graph specification with normalized geometry and literal source matching. Local full run: 968 lifts, 168 complete module-primeness closure checks (every pair's forced closure), 7 exact vertex-cut checks (all deletions below k and explicit k-cut), 80 signed noncommuting ordered-count comparisons, and K4 noncolorability. Tests include all distinct-height geometries through n=4 plus seeded tie cases.
* [Lean formal core](../sims/PrimeConnectedLift18.lean), immutable blob 6f97603911758672d44add7350679a042f513f1b. Local strict Lean 4.36.0-rc2 and independent leanchecker passed eight declarations, including universal connected twin-free bipartite primeness, three-special prime extension, block composition primeness, equality/forced-z color identities, and arithmetic row/column witnesses. No sorry or unproved axioms beyond standard Lean axioms. The local interval gadget's connectivity and geometry and count product are analytic in this manuscript, not fully formalized.
* This strengthens the earlier bounded assignment: arbitrary prime width persists beyond low-degree deletion and small-cut decomposition; a tractable residual cannot consist of all high-connectivity prime graphs solely by those hypotheses. The equality gadgets themselves may of course be recognized and contracted by a stronger reduction. No claim that all structural reductions are impossible, no original-solution count increment, independent review and external priority pending.

