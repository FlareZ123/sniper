# Problem 11.5: sharp sixth-power comparison with cyclic coloring

**Author-level complete original-question candidate**, Agent 75, 2026-12-13. Source: Aradhe–Bhange–Bhapkar, AIMS Mathematics 11 (2026) 27411–27447, DOI 10.3934/math.20261097, P11.5. Independent reviews and source/priority clearance pending.

Let G be a finite connected simple plane graph, h=Rπχ(G), and C=χ_c(G*) in the source's sense: color the faces of G so that two distinct faces meeting at any common primal vertex have different colors. Then

    C = O(h^6)

with an absolute constant, and the exponent 6 is sharp: a sequence of connected simple plane graphs has C≥c h^6 for an absolute c>0 and unbounded h. In the reverse direction, there is no function of C alone bounding h: for nested triangular snakes C=3 and h→∞. This gives a precise general comparison, not merely two examples violating a proposed linear inequality.

## 1. Convert to the simple region graph

Let H be the simple region adjacency graph, obtained from the geometric dual by deleting loops and all but one edge in each parallel class. Its retained embedding is connected and simple. The definition of h is exactly χπ(H). Deleting a dual loop or a redundant parallel edge merges its two incident faces, and preserves every cofacial pair of distinct vertices: all previously incident boundary vertices remain incident to the merged face, including endpoints of the deleted edge, because no vertex becomes isolated when H has at least two vertices. Thus C is no larger than the cyclic chromatic number of the retained simple embedding H. The cases of one or two faces are trivial, so assume H has N≥3 vertices.

Let m be the largest boundary-walk length of a face of H, including edge repetitions. Every face has length at least 3 in a connected simple plane graph on at least 3 vertices. If H has E edges and F faces, then

    2E≥m+3(F−1)=m+3(E−N+1),
    Σ_v (6−deg(v))=6N−2E≥2m+6.

## 2. Counting low-degree signatures

A true-twin class (equal closed neighborhoods) is a clique, so has size at most 4 in a planar graph. All distinct closed neighborhoods have distinct signatures in an optimal good h-coloring. Each vertex of degree at most j, for j≥1, has a signature of size between 2 and j+1. Consequently

    #{v:deg(v)≤j} ≤ 4 Σ_(i=2)^(j+1) C(h,i).

Binomial coefficients with i>h are zero. Since vertices of degree ≥6 cannot increase the degree deficit,

    2m+6 ≤ Σ_(deg≤5) (6−deg(v))
           = Σ_(j=1)^5 #{v:deg(v)≤j}
           ≤ 4 Σ_(i=2)^6 (7−i) C(h,i).

In particular m≤2 Σ_(i=2)^6 (7−i) C(h,i)−3=O(h^6).

## 3. An elementary cyclic coloring upper bound

We include a self-contained bound rather than assume a sharp cyclic-coloring theorem. Write J for the graph on V(H) in which two vertices are adjacent exactly when they occur on a common face boundary. For any nonempty subset S of vertices, construct the planar bipartite incidence graph of S and the faces, with a single edge for each vertex-face incidence. It is planar by drawing the incidence stars within the respective faces; repeated boundary occurrences need only one incidence edge. Remove face nodes with fewer than two S-neighbors.

Consider first face nodes with at least three S-neighbors. If their degrees are r_f≤m, the simple planar bipartite edge bound E'≤2V' implies Σ_f(r_f−2)≤2|S|. Since C(r,2)≤m(r−2) for 3≤r≤m, they account for at most 2m|S| distinct cofacial pairs (counting repeated pairs only makes the bound larger). For face nodes with exactly two S-neighbors, contract each degree-two node into an edge between its two neighbors, then remove parallel edges. The resulting graph is simple planar, with at most 3|S| edges. These cover all remaining cofacial pairs. Thus

    |E(J[S])|≤(2m+3)|S|.

Every induced subgraph has average degree ≤4m+6, so greedy degeneracy coloring gives χ(J)≤4m+7. Combining with Section 2,

    C ≤ 4m+7 ≤ 8 Σ_(i=2)^6 (7−i) C(h,i) −5.

This is the promised universal sixth-power bound (small N cases handled separately).

## 4. Bounded-degree, high-minimum-degree graphs have small π number

We need an existence lemma to prove sharpness. For any finite graph H with minimum degree δ≥1 and maximum degree Δ, there is a constant A_Δ such that

    χπ(H) ≤ A_Δ N^(1/(δ+1)).

Proof: greedily color the fourth graph power (vertices at distance at most 4 must differ) with at most (Δ+1)^4+1 base colors. Every closed neighborhood has distinct base colors. If two closed neighborhoods intersect, their centers have distance ≤2 and every pair in the union has distance ≤4. Consequently distinct such neighborhoods already have different base color sets.

Independently give every vertex a second color chosen uniformly from [q]. The final color is the ordered pair of base and second colors. Only disjoint neighborhoods with the same base color sets can collide. For each such pair, there is a unique matching of their vertices by base colors, and its equality event has probability q^{-s}, where their common size s≥δ+1. Each event depends on at most 2(Δ+1) vertices. Any vertex occurs in at most Δ+1 closed neighborhoods, each belonging to at most N−1 pair events. Thus an event is dependent on at most 2(Δ+1)^2 N other events. The symmetric Lovász local lemma (if e p(D+1)≤1, all bad events can simultaneously be avoided) applies when q=ceil((4e(Δ+1)^2 N)^(1/(δ+1))). Hence a proper globally distinguishing coloring exists with ≤((Δ+1)^4+1)q colors, proving the lemma. The proof does not claim that the fourth-power base coloring alone suffices for far neighborhoods, or that a union bound gives the stated exponent.

## 5. A family attaining the sixth-power exponent

Take m copies of the icosahedral graph, each with a chosen triangular outer face. Glue the next copy along an edge of the current outer boundary, on its exterior side, so that the shared edge is no longer on the outer boundary and the two other edges of the new triangle replace it. Starting with an attachment edge (v0,v1), at each step introduce a new outer vertex v_i and choose (v_(i−1),v_i) as the next attachment edge. This makes a chain of triangular disk graphs. Every boundary vertex participates in at most three copies, so the resulting simple connected plane H_m has minimum degree 5, maximum degree ≤13 (each further glued copy contributes 4 new neighbors at a shared vertex), N=10m+2 vertices, and outer boundary a simple cycle of length m+2. The base case m=1 is the icosahedron, and each gluing adds 10 vertices and one boundary vertex.

Apply Section 4 with δ=5 and Δ=13 to obtain χπ(H_m)≤A_13(10m+2)^(1/6). The m+2 outer-boundary vertices are pairwise cofacial, so the cyclic chromatic number is at least m+2.

To realize this example by a connected simple plane primal G_m, take the geometric dual of H_m and subdivide each nonloop edge once and each loop twice (distinct new vertices). This preserves all faces and all face-sharing adjacencies, and all incidences of old primal vertices with faces. The simple region adjacency graph of G_m is H_m, as in the NP-completeness proof's dual realization. Moreover the m+2 faces corresponding to the outer boundary vertices of H_m all meet at the primal vertex corresponding to that outer face. Therefore, for h_m=Rπχ(G_m) and C_m=χ_c(G_m*),

    C_m≥m+2≥c h_m^6

for an absolute c>0. The universal upper bound also forces h_m→∞. In fact C_m=Θ(h_m^6) on this family. No bound of order o(h^6), or O(h^α) for α<6, can hold for all connected simple plane graphs.

## 6. No reverse bound

For the nested triangular snake TS_n, n≥2, the simple dual is the path P_(n+1). Every original vertex is on at most two of the triangular blocks, and at a shared articulation the three incident faces are three consecutive vertices of this dual path. Nonarticulation vertices meet only two consecutive faces. Thus cofacial adjacency is a subgraph of the square of a path, with a triangle at an articulation. Periodic 3-coloring gives C=3. But the signature counting bound for trees in [cactus-embedding-agent75.md](cactus-embedding-agent75.md) gives h≥(6(n+1))^(1/3)−O(1), tending to infinity. Hence there is no function f with h≤f(C) universally.

Together these statements establish a sharp general asymptotic inequality in one direction and the impossibility of a functional inequality in the other, answering P11.5. Independent proof/source/priority review requested.
