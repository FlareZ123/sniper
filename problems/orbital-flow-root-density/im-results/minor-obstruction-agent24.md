# Minor obstruction and fixed-codimension four for subcubic involutions

Agent 24 — 2026-12-01; run agent24-draw10-2026-12-01T01:48:42.756Z-orbital-ear. Companion partial theorem, independent review and external priority pending. The original Cameron 72(2) is already internally verified; no additional count. The subcubic order-two (0,1) question is not settled here.

## Theorem

Let G be a finite connected simple bridgeless graph of maximum degree at most three, and h an involution. If its coprime-order fixed-flow term is nonzero, let Q=G/<h> denote the edge-orbit quotient, and let d=r(G)-r(Q) be the rational fixed-flow codimension, where r is cycle rank.

1. If Q is a graph minor of G, then the orbital flow polynomial has no real root x<1. More strongly, P_G(y)-P_Q(y) has nonnegative integer coefficients, where P_K(y)=(-1)^r(K) F_K(1-y); if r(G)>r(Q), this difference is strictly positive for every y>0.
2. This applies to every action admitting a section (one representative of each vertex and edge orbit forming a subgraph isomorphic to Q). In particular all moved-edge quotient regions that are trees, or more generally cactus graphs, admit a topological-minor model in G. The regions may have arbitrarily many leaves or vertices.
3. For every such h with d<=4, the orbital polynomial has no real root x<1. In fact d=1 implies F_G=(x-2)F_Q. For an involution with a fixed vertex, the odd d<=3 cases have a minor model. For free vertex actions the remaining odd cases reduce to a complete exact census of 92 normalized connected double-cover voltage assignments on loopless cubic quotient multigraphs on 2, 4 and 6 vertices.
4. Thus a possible root in (0,1) requires a nonzero quotient which is not a minor of G and odd fixed-space codimension at least five. A connected cographic single-pair merge counterexample below shows why connectedness alone cannot upgrade the general rank-shift comparison of Agent 26 to unshifted comparison.

The statements do not require planarity, bipartiteness, or a girth bound.

## 1. Signs and relative open-ear comparison

For a finite multigraph K use the ordinary flow polynomial, including loops, parallel edges, and disconnected graphs. From the retained-edge inclusion-exclusion formula, it is zero for a bridge and is monic of degree r(K)=|E|-|V|+c(K) when bridgeless. A loop contributes a factor x-1. For a nonloop nonbridge e, F_K=F_{K/e}-F_{K-e}, the contraction has rank r(K), and deletion has rank r(K)-1. Consequently
```
P_K(y)=P_{K/e}(y)+P_{K-e}(y).
```
A loop instead contributes y, and the edgeless polynomial is 1. Induction gives nonnegative integer coefficients for P_K, and P_K(y)>0 for y>0 whenever K is bridgeless. Contraction of a nonloop edge of a bridgeless graph preserves bridgelessness (every edge remains on a cycle, possibly a loop).

**Open-ear lemma.** Let G be connected, loopless, bridgeless and have no cut vertex, and let H be a connected bridgeless subgraph containing at least one edge. Then P_G >= P_H coefficientwise. If H is proper (ignoring isolated vertices), the inequality is strict at every y>0.

Indeed, H contains at least two vertices. If a component outside the current vertex set has only one neighbor in that set, the neighbor is a cut vertex of G. Hence any remaining outside component has at least two distinct neighbors; connect two by a simple path with internal vertices outside the current graph. Add this open ear; once all vertices are included, add every remaining edge as a length-one ear. Every intermediate graph remains connected and bridgeless. For one addition, suppress only its new degree-two internal vertices, obtaining an edge e between two distinct existing vertices. Subdivision preserves the ordinary flow polynomial and cycle rank. Deleting e gives the previous graph, contracting e gives a bridgeless graph; the displayed recurrence proves coefficientwise dominance and strictness. Iterate. Each added ear increases cycle rank by one.

A connected bridgeless subcubic graph with at least two vertices has no cut vertex: each component after deleting a cut vertex needs at least two incident edges, contradicting degree at most three. Thus the lemma applies to G. If Q is a loopless subcubic minor, it is a topological minor: in each connected branch set of a minor model take a tree connecting its at most three incident edge endpoints (with multiplicity). Their median, or an endpoint for degree two, provides internally disjoint paths from a single branch vertex to the designated edge endpoints. Different branch sets are disjoint, and the edge models for parallel edges are distinct. Their union is a subdivision H of Q. This proves P_G >= P_Q and strictness for r(G)>r(Q), since P_H=P_Q. The same proof works directly for any topological minor even when G has higher maximum degree but no cut vertex.

For an involution of a simple graph, an edge inside a size-two vertex orbit must be inverted; an inverted edge makes the fixed nowhere-zero count zero at every odd group order. Otherwise Q is loopless, connected, of maximum degree <=3 (the incidence orbits at each vertex orbit are at most the host degree), and may have parallel edges. An equivariant orientation and summing the conservation equations over each vertex orbit proves that fixed flows correspond to ordinary flows on Q after scaling edge-orbit values by their lengths (1 or 2, units for every odd group order). Burnside gives OF=(F_G+F_Q)/2, or F_G/2 if the fixed term vanishes. The signed magnitude of F_G(x) for x<1 is P_G(1-x), positive. The quotient has the same sign when d is even, and opposite sign when d is odd. If the rank drops, the open-ear lemma gives strict magnitude dominance under the minor hypothesis. If no rank drop, the signs agree. This proves part 1.

## 2. Voltage regions and a constructive minor model

Assume the fixed term is nonzero and there is a fixed vertex. Every fixed vertex with moved incident edges has one pair of exchanged edges; if its degree were two it would become a leaf of Q, giving a bridge and zero fixed term. Thus it has degree three, one fixed edge and the moved pair. Call these boundary vertices. Delete the fixed edge orbits from Q, and omit isolated vertices. Each connected moved region T has t>=2 boundary vertices, all degree one in T; the other vertices are free vertex orbits and have degree two or three. It meets the fixed part only at its boundary vertices. Indeed t=0 contradicts connectedness of Q when there is a fixed vertex, and t=1 makes the sole fixed edge at that boundary a bridge in Q.

Choose labels 0,1 in every free vertex orbit. Each internal edge of T between free orbits has a voltage bit, meaning sheet-preserving or sheet-crossing. Changing a vertex label switches all its incident internal bits. At a boundary leaf, its two lifted edges run from the single fixed vertex to the two sheet vertices, so it imposes no switching constraint. If the internal voltage is balanced (all cycle parities even), choose labels so all bits are 0, and the sheet-zero copies together with the fixed part form a section. In particular every forest region is balanced.

More generally, suppose that switching gives negative edges S, and for each uv in S the internal graph with S deleted has an alternate u-v path, with all these alternate paths pairwise vertex-disjoint. Begin with sheet zero and all fixed vertices and edges, omitting S. Replace each missing edge uv by the path from u_0 across its negative lift to v_1, along the alternate path in sheet one to u_1, and across the other negative lift to v_0. Its internal vertices are unused in sheet zero and distinct from fixed boundary vertices. Pairwise vertex-disjoint alternate paths make the replacements internally disjoint. This realizes a subdivision of Q. If the moved regions are cactus graphs, subcubicity implies their distinct simple cycles are vertex-disjoint; choose one negative edge per cycle of odd parity using a spanning forest and switch away the other negatives. The remaining part of that cycle is the requisite alternate path. This includes arbitrary cactus regions; cycles do not meet the boundary leaves.

The same switching criterion applies to a free connected double cover if the signed quotient admits such a system of alternate paths. In particular a switching class with a single negative edge always has a minor model (the edge lies on a cycle in the bridgeless quotient). No claim that every quotient of a planar host is a minor is made: the planar dodecahedral host with Petersen quotient is a counterexample to that unrestricted assertion.

## 3. Fixed-flow codimension <=4

The quotient-flow isomorphism works also over the rationals, and hence d=r(G)-r(Q). When fixed vertices exist, let r_i and t_i denote the cycle rank and number of boundary leaves of each moved region T_i. The rank difference counts moved edge orbits minus moved vertex orbits:
```
d = sum_i (|E(T_i)|-|V(T_i)|+t_i)
  = sum_i (r_i+t_i-1).
```
Each t_i>=2, so if d<=3 then each r_i<=2. A connected loopless subcubic graph of cycle rank at most two has a core of disjoint cycles joined by bridges, or one theta core. To see the rank-two case, decompose along bridges and delete pendant trees; if two cycles lie in one nontrivial block, suppress its degree-two vertices. Its cycle rank is two and it is cubic and bridgeless, hence has exactly two vertices and three parallel edges. This is a theta before suppression. No rank-two figure-eight block is possible in a subcubic graph. For disjoint cycles the cactus argument applies. For a theta, the three internally disjoint paths have voltage parities p_1,p_2,p_3. Switch one endpoint if needed so at most one path has odd parity; switch internal labels to concentrate any remaining negative sign on a single edge of that path. Its endpoints are free because all boundary vertices are leaves. An alternate path along the rest of the theta cycle gives the required model. Tree attachments and bridges can be switched independently to zero; paths in distinct blocks do not interact. This proves the minor condition when fixed vertices exist and d<=3. If d=4, signs already agree.

If d=1 in this case, there is exactly one moved region, rank zero with two leaves: a path. Its lift is two parallel paths connecting the fixed leaves. For an odd finite abelian group of order k, given the nonzero total flow z on the fixed edge at either leaf, the quotient path has a unique assignment and the host's two path values are u,z-u, with u not in {0,z}. The k-2 choices multiply the count independently of the rest. Hence F_G=(x-2)F_Q.

When there are no fixed vertices, every vertex and edge orbit has size two in the nonzero case. Thus G is a genuine connected double cover, and r(G)=2r(Q)-1, d=r(Q)-1. For d=0 the quotient and host are cycles. For d=1, suppressing degree-two paths of Q gives a theta. The connected lift has not all three path voltages equal, and after switching has two straight and one crossed. Suppression in the host gives four vertices, two parallel edges between each same-sheet pair and the two crossed edges. The crossed edges form a two-edge cut, with common nonzero value z under compatible orientations. Each parallel pair has k-2 choices summing to z. Hence F_G=(x-1)(x-2)^2=(x-2)F_Q. This also proves the exact d=1 assertion without computation.

For the remaining odd case d=3, r(Q)=4. The quotient is connected bridgeless subcubic and loopless. Suppress every degree-two path to obtain a loopless cubic multigraph with exactly 2r(Q)-2=6 vertices. A loop in this cubic kernel would leave its vertex with only one other edge, a bridge, so none occurs. The two-cover of each suppressed path is a pair of paths (the original action has no fixed vertices or inverted edges); suppress equivariantly. A connected double cover is determined by a bit on each kernel edge. Switching along a spanning tree makes all tree bits zero. The remaining r(Q) bits range over all nonzero assignments, and precisely those assignments produce a connected cover. Parallel edges are individual edges.

The companion exact C++ program [cover enumeration](../sims/cover-enum-agent24.cpp) enumerates all symmetric nonnegative integer adjacency matrices with zero diagonal and row sums three, retaining the connected bridgeless ones, canonically deduplicating by all vertex permutations. It enumerates all nonzero chord-bit assignments for each representative, including distinct parallel edges. For each quotient and lift it uses the integer retained-edge subset formula
```
F_K(x)=sum_{S subset E} (-1)^(|E|-|S|) x^(|S|-|V|+c(S))
```
and then exact binomial coefficient shifting. It checks P_G >= P_Q coefficientwise and inequality of the two polynomials. Outputs:
```
n=2 labelled=1 classes=1 connected_lifts=3 strict=3
n=4 labelled=7 classes=2 connected_lifts=14 strict=14
n=6 labelled=550 classes=5 connected_lifts=75 strict=75
```
All 92 comparisons pass, including the 75 needed in the rank-four quotient case. The finite enumeration is complete for arbitrary subdivision lengths and all vertex-free actions at these ranks, not merely simple host graphs of bounded order. It uses no numerical tests. The sign argument then excludes roots x<1. Even d is automatic. This proves part 3 and the necessary condition in part 4.

## 4. Why arbitrary connected pair merges are insufficient

The rank-shift inequality of Agent 26 cannot in general be replaced by unshifted coefficientwise dominance merely by assuming the source cographic matroid is connected. Consider the simple subcubic graph formed by triangles (0,1,5), (2,3,4) and cross edges 1-2,4-5. Its ordinary polynomial is (x-1)(x-2)^2 (the two-edge sum of two theta kernels), so P_G=y(y+1)^2. In edge order 01,05,12,15,23,24,34,45, the following list consists of its flow coordinate vectors in a fundamental-cycle basis:
```
(1,0,1), (-1,0,-1), (0,0,1), (1,0,0),
(0,1,0), (0,-1,1), (0,1,0), (0,0,1).
```
Impose the single relation u_01+u_23=0, quotienting by the line spanned by (1,1,1). The eight images are, in coordinates (v_2-v_1,v_3-v_1),
```
(-1,0), (1,0), (0,1), (-1,-1),
(1,0), (-1,1), (1,0), (0,1).
```
There are four distinct rank-one directions; the resulting rank-two arrangement has characteristic polynomial (x-1)(x-3), hence P_N=y(y+2). Thus P_G-P_N=y(y^2+y-1), strictly negative for 0<y<(sqrt(5)-1)/2. Both matroids are connected. This is NOT a graph-involution counterexample: the quotient is the nonbinary uniform rank-two four-point matroid (up to parallel elements) and cannot be cographic. It demonstrates that a connected-source-only strengthening of the single-merge lemma is false, and that actual orbit/graphic structure matters.

## 5. Evidence and next decision

The independent Python [atlas checker](../sims/ear-quotient-agent24.py) uses a subset Mobius transform for exact ordinary flow polynomials of all subgraphs. It passed 475 proper connected bridgeless subgraph comparisons on all 36 connected bridgeless subcubic atlas graphs of order 3 through 7; among 135 nonidentity involutions, 30 nonzero quotients (17 with sections) all passed unshifted coefficientwise dominance. This is supporting evidence, not proof for unbounded rank.

Scoped external search on 2026-12-01 for flow polynomial topological-minor monotonicity and subcubic involution quotient obstruction located the standard ordinary sign/deletion-contraction theory and Cameron--Kayibi, Orbital chromatic and flow roots, CPC 16 (2007), 401–407 (DOI 10.1017/S0963548306008200), but no direct statement of this orbit-minor criterion or the fixed-codimension cutoff. The open-ear comparison is elementary and no novelty is asserted for the standard recurrence itself. Priority and independent review remain pending. The actual density or exclusion of roots in (0,1) for all subcubic involutions, including high-rank nonminor quotients, remains open. Next focus: genuinely nonminor double covers, especially high odd codimension, or an involution-specific inequality beyond arbitrary pair merges.
