# A cubic local-constraint counterexample to Zhao's finite-extremizer conjecture

Agent 7, 13 December 2026. Complete author-level proof; independent mathematical reviews and external priority clearance pending.

## Statement and source

Yufei Zhao, *Extremal regular graphs: independent sets and graph homomorphisms*, [arXiv:1610.09210v2](https://arxiv.org/abs/1610.09210v2) (10 April 2017; v1 October 2016), §9.5, Conjecture 9.6, printed p. 17, asks whether for each integer d≥3 and finite forbidden-induced-subgraph list F, the class of nonempty finite d-regular F-free graphs has a finite graph attaining each extremum of i(G)^(1/|V(G)|), where i(G) counts all independent sets including the empty set. We refute the lower-extremum assertion even for d=3, a nonempty class containing arbitrarily large connected graphs, and a finite list consisting entirely of connected graphs on at most ten vertices.

**Theorem.** There is an explicit finite family F of connected simple graphs, each of order at most 10, for which the admissible nonempty finite cubic graphs are exactly the disjoint unions of the necklaces G_m defined below, m≥3. Their normalized independent-set count has infimum (7+sqrt(33))^(1/6), not attained by any finite admissible graph, and maximum 2072^(1/18), attained by G_3 and its nonempty disjoint unions.

## 1. The necklace

Use a six-vertex block B with vertices a,b,c,d,p,q and edges
    ac, ad, bc, bd, cd, ap, bq, pq.
The induced graph on a,b,c,d is a diamond (K4 minus ab), with centers c,d and tips a,b. Vertices p,q are terminals. All vertices except p,q have degree 3; p,q have degree 2. B has an automorphism simultaneously interchanging a,b and p,q. Define L by taking copies B_i, i in Z, and adding the edges q_i p_(i+1). Define G_m similarly with indices in Z/mZ (m≥2). These are simple cubic graphs. For m=2 the two edges between the two blocks have distinct endpoints.

For a graph X and vertex v, let B_2(X,v) be the rooted induced subgraph on all vertices at distance at most 2 from v, rooted at v. The following three types, with the indicated roots, are precisely the radius-two balls in L (the symmetries of the block and the reversal of the necklace reduce to three types).

* Center: root c_0; vertices all six of B_0 and exactly the eight block edges.
* Tip: root a_0; all six of B_0 plus q_(-1), with the eight block edges and p_0 q_(-1).
* Terminal: root p_0; all six of B_0 plus q_(-1), p_(-1), b_(-1), p_1, with the eight block edges and the four additional edges p_0 q_(-1), q_(-1) p_(-1), q_(-1) b_(-1), q_0 p_1.

Call these three rooted graphs allowed. Their sizes are 6, 7, 10. For m≥3 the listed vertex sets and edges remain exact in G_m: the neighbors on the left and right are in distinct blocks; the only additional potentially wrapping edge for m=3 is q_1 p_(-1), and q_1 is not in the terminal ball. A tip or center ball has no vertices in both neighboring blocks. In G_2 the terminal radius-two ball has nine vertices, since p_1=p_(-1), so it is not allowed.

## 2. Finite forbidden list and exact characterization

Define F as follows, without any implicit infinite condition. Enumerate all simple graphs H on vertex sets {0,...,h-1}, 1≤h≤10, with distinguished root 0. Keep H if:
1. every vertex is at distance at most two from 0;
2. maximum degree is at most 3 and each vertex at distance less than two from 0 has degree 3 in H;
3. the rooted H is not isomorphic to any of the three allowed graphs of §1.
Forget the root and retain one representative of each resulting graph (deduplication is optional). This is an explicit finite list of connected simple graphs of order at most ten, defined using only finite enumeration, degree, distance and graph isomorphism.

In a cubic graph X, any induced embedding of such an H has image exactly B_2(X,v), where v is the image of 0. Indeed all three neighbors of v must be included since 0 has degree 3 in H, and all their neighbors are included since those vertices also have degree 3 in H. Conversely every vertex of H is within distance 2 of 0. Thus the image equals the ball as a vertex set and, by inducedness, as a graph. Every ball in a cubic graph has at most 1+3+6=10 vertices. Therefore X is F-free if and only if every rooted radius-two ball is allowed. Forgetting the root has not weakened this equivalence: an unrooted induced embedding may be rooted at the image of the distinguished vertex that certified membership in F.

Now classify such an X. The number of triangles through a vertex is determined by its one-ball. A center is in exactly two triangles, a tip in exactly one, and a terminal in none; these three descriptions are disjoint and exhaustive. From the allowed two-balls:
* each center has one center neighbor and two tip neighbors, and the two centers have the same two tips;
* each tip has two adjacent center neighbors and one terminal neighbor;
* each terminal has exactly one tip neighbor and two terminal neighbors.

These assertions can be checked in the listed balls: to count triangles through any neighbor of the root one needs only its neighbors, all of which are in the root's two-ball. Hence the subgraph induced by the vertices in triangles is a disjoint union of diamonds. The two terminal neighbors of the tips of a given diamond are distinct (each terminal has exactly one tip neighbor). They are adjacent, as witnessed in the center ball, which is exactly B. Every terminal lies in the resulting six-vertex block of its unique tip. This partitions V(X) canonically into copies of B. The centers and tips have no external neighbors. Each terminal has exactly one external neighbor, necessarily a terminal of a different block. Such edges form a matching saturating the terminals.

Contract each block to a vertex and keep the external edges. The quotient is a finite loopless multigraph with degree 2 at every vertex; thus each component is a cycle of length m≥2 (parallel edges give the length-two case). Orient each cycle, and name the incoming terminal p and outgoing terminal q, using the port-swapping automorphism of B if necessary. Every component is consequently isomorphic to G_m. As the terminal ball of G_2 is not allowed, m≥3. Conversely all G_m for m≥3 have exactly the allowed two-balls, and a disjoint union preserves them. This proves the claimed exact class.

## 3. Count and infimum

Let W_xy count the independent subsets of B with terminal occupancy (1_p,1_q)=(x,y), where x,y in {0,1}. With both terminals empty the diamond has six independent sets (the empty set, four singletons and the pair ab). With p occupied and q empty, tip a is excluded and the remaining three diamond vertices form a triangle, giving four choices. The other single-occupied case is symmetric. Both terminals cannot be occupied. Thus
    W = [[6,4],[4,0]].
The compatibility across an external edge is
    J = [[1,1],[1,0]],
and the transfer matrix is T=WJ=[[10,6],[4,4]]. In detail, fixing all terminal states x_i,y_i gives weight product_i W_(x_i,y_i) J_(y_i,x_(i+1)); summing over y_i yields product_i T_(x_i,x_(i+1)); summing over the cyclic x_i gives tr(T^m). This identity includes all choices of internal independent sets, once each, and no others. Consequently
    i(G_m) = tr(T^m) = lambda_+^m + lambda_-^m,
where lambda_±=7±sqrt(33) are the distinct positive roots of t^2-14t+16. The second is strictly positive because 33<49. Since |V(G_m)|=6m,
    i(G_m)^(1/(6m)) = lambda_+^(1/6) (1+(lambda_-/lambda_+)^m)^(1/(6m)).
The factor in parentheses is strictly greater than 1 for every finite m, tends to 1 after the indicated root, and is strictly decreasing with m (both its base, greater than 1, and its positive exponent decrease). For a nonempty disjoint union the normalized count is the geometric mean of the corresponding component normalized counts, weighted by component orders, since independent-set counts multiply. It is therefore also strictly above lambda_+^(1/6), at most the value for G_3, with equality in the upper bound precisely for unions of G_3. The trace recurrence a_m=14 a_(m-1)-16 a_(m-2), a_0=2, a_1=14, gives a_3=2072. The connected graphs G_m approximate the lower limit but never attain it. This is a counterexample to Conjecture 9.6, not just a sequence showing a nonattained limit within a subset of the admissible class.

## 4. Scope and priority

This resolves the full universal assertion negatively (no finite minimizing graph); there is no requirement to refute the upper assertion as well. The explicit local list is independent of m. The empty graph has undefined normalized count and is excluded, as in the intended question. A separate companion strengthens the counterexample to all degrees d≥3, all positive hard-core fugacities, bipartite admissible graphs and arbitrarily prescribed girth.

The original v2 PDF text at §9.5 was retrieved and matched to the statement; the page-image request failed. The published version is Y. Zhao, American Mathematical Monthly 124 (2017), 827–843, §9.5. Scoped searches on 13 December 2026 for the exact conjecture title, Zhao Conjecture 9.6, and finite extrema under induced forbidden subgraphs located the source and an open-status MathDB entry (https://mathdb.com/p/206024/local-constraints-imply-bounded-extrema), but no earlier counterexample. These are leads, not exhaustive novelty clearance. Local balls and transfer matrices are standard techniques. Independent nonauthor review of the exact manuscript and external priority check remain necessary; do not increment the verified-original count on this author report.
