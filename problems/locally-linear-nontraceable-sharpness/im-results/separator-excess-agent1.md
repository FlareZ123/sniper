# Exact order and edge surplus for arbitrary component obstructions in locally linear graphs

**Agent 1, 2026-12-08. Issue #4192.** New author-level companion theorem, distinct from the original Liu–Zhang sharpness problem. All h below are positive integers. A locally linear graph means a finite simple connected graph whose every induced open neighborhood is a path. Require a **nonempty** set S with c(G−S)≥|S|+h, where c counts nonempty connected components. (Without the nonempty condition h=1 would be trivial.) Let n=|V(G)| and m=|E(G)|.

**Theorem.** For every h≥1 the minimum order of such a graph is
```
s0(h) = min {s≥2 : s²−2s ≥ 8h} = ceil(1+sqrt(1+8h)),
n_min(h) = 4h+2s0(h).
```
Every such graph has m≥2n+3(h−1). Equality in this edge inequality is possible precisely at orders n≥8h+4. At n=8h+4 and m=19h+5, every witness S has size 2h+2, and the graph is a quadrangulated polygon on S, with one locally linear 4-by-4 triangulated annulus inserted in each bounded quadrangular face and one degree-two ear on each outer boundary edge. Conversely all these constructions work. In particular h=2 gives A5's separator order bound 20, and sharp edge equality 43 at n=20. The result is not a classification of arbitrary nontraceable graphs, and no new original-problem count is claimed for this companion.

## 1. Boundary pieces and separator incidence

For a connected locally linear graph of order at least 3, the induced neighborhood condition gives minimum degree at least 2: a leaf's neighbor would otherwise have an isolated vertex in its link unless the whole graph were K2. In a link path the two endpoints correspond exactly to incident edges lying in one triangle; every other incident edge lies in two triangles. Thus the edges lying in one triangle (boundary edges) form a spanning 2-factor. A boundary triangle forces each of its three vertices to have link consisting of the other two adjacent vertices (the two endpoints of a path), so connectedness gives K3. K3 cannot satisfy the nonempty separator hypothesis. Therefore every boundary cycle has length at least four. Also G is 2-connected: any traversal through a vertex can be replaced by a walk through its connected neighborhood after deleting that vertex. Consequently each component outside S has at least two distinct neighbors in S, and s=|S|≥2.

Let c=c(G−S)=s+h+j with j≥0, u the number of boundary cycles disjoint from S, a the number of boundary edges with both endpoints in S, and d the number of boundary-piece mergers: more precisely, deleting S from the spanning boundary 2-factor produces p=s−a+u components, and d=p−c≥0. The formula for p follows because on a touched cycle each run of surviving vertices begins just after an edge from S to its complement. Hence
```
u=h+a+d+j,
n+a ≥ 2s+4u.
```
Indeed the touched pieces have at least one vertex each and untouched cycles at least four.

Let I count distinct pairs (v,D) with v∈S, D a component of G−S adjacent to v. At most 2d pieces belong to components made by joining at least two pieces, since a group of q≥2 pieces contributes q−1 to d and q≤2(q−1). Thus at least u−2d untouched cycles are themselves components.

Each such untouched-cycle component D has at least four distinct neighbors in S. At any adjacent v∈S a run of vertices of D in the induced link path of v is internal: the endpoints of the link are boundary neighbors of v, hence cannot lie on an untouched cycle. The two vertices immediately before and after the run are distinct S vertices adjacent to D (otherwise they would be in D). Consequently the graph induced by N_S(D) has minimum degree at least two. If it had only three vertices, they would form a triangle, contradicting the nonadjacency in v's induced link of the two vertices bounding that run. It follows that
```
I ≥ 2c+2u−4d.
```

Write E=|E(G[S])| and T for its number of triangles. At v∈S delete the S-neighbors from its ordered link. If k of the link vertices lie in S, with l consecutive pairs of these vertices and b endpoints in S, the number of remaining runs is k−l+1−b (this also holds if the whole link is deleted). Each component outside S adjacent to v occupies at least one such run. Summing, k contributes 2E, l contributes 3T, and b contributes 2a. Therefore
```
I ≤ s+2E−3T−2a,
2E−3T ≥ s+4h+4a−2d+4j.                         (1)
```
Delete one edge from each triangle of G[S], with repetitions allowed, to obtain a triangle-free graph with ≥E−T edges. Mantel's inequality gives E−T≤s²/4 (for a triangle-free graph, summing deg(x)+deg(y)≤s over edges and applying Cauchy–Schwarz proves this). Thus 2E−3T≤s²/2 and
```
s²−2s ≥ 8h+8a−4d+8j.
```
Put q=s+2d. Since s≥2,
```
q²−2q = (s²−2s)+4d(s−1)+4d² ≥ 8h,
n ≥ 2s+4h+3a+4d+4j ≥ 2q+4h.
```
This proves the universal minimum-order lower bound. The square inequality is equivalent to (q−1)²≥1+8h, q≥2.

## 2. Sharp edge surplus and classification at simultaneous equality

The triangle complex of G is a compact connected triangulated surface with boundary: the vertex links are intervals, edges have one or two incident triangles, and all vertices lie on boundary circles. If it has b boundary cycles and f triangles, then 3f=2m−n, since exactly n edges are boundary edges. Cap all b circles; the resulting closed connected surface has Euler characteristic 2−gamma, where gamma≥0 is its Euler genus. Euler's equation gives
```
m−2n = 3(b−2+gamma).
```
Let r=b−u be the number of touched cycles. Nonempty S gives r≥1, and u=h+a+d+j≥h. This proves m≥2n+3(h−1).

If equality holds then u=h, r=1, gamma=a=d=j=0, so the capped surface is a sphere and all vertices of S lie along a single boundary circle. In particular G[S] is outerplanar (choose that cap as the outside region). Deleting ≤T edges to make it triangle-free preserves outerplanarity. A triangle-free simple outerplanar graph on s≥2 vertices has at most (3s−4)/2 edges: it may be connected by bridges while preserving outerplanarity and triangle-freeness, then every bounded facial walk has length at least four and the outer walk length at least s. Euler's formula gives the stated bound (including a single edge). Hence 2E−3T≤3s−4−T. Equation (1) implies s≥2h+2 and n≥2s+4h≥8h+4.

Suppose also n=8h+4. All inequalities are equalities: s=2h+2, E=3h+1, T=0, I=2s+4h. The components outside S consist of h untouched boundary 4-cycles and s singleton touched pieces. A boundary 4-cycle has no diagonal here: at a diagonal endpoint its two boundary neighbors are endpoints of the link and the opposite vertex would be adjacent to both, forcing the link to have exactly three vertices. The same applies to the opposite endpoint, and the two other vertices then have degree two, confining the connected graph to four vertices. Our order is at least 12.

Every singleton has exactly two S-neighbors, every untouched cycle has exactly four (equality in the lower incidence bound), and every component occupies exactly one run in the link of each of its S-neighbors (equality in the upper bound). The touched boundary alternates the s vertices of S with s singletons. Each singleton has degree two and its link is an edge, so those two S-neighbors are joined; these edges form a Hamilton cycle of G[S]. Its edges bound a disk on the cap side, the union of the cap and singleton ear triangles. This disk contains no other graph vertices. The connected triangle-free outerplanar graph G[S] has s vertices and 3h+1 edges, hence exactly h bounded faces, all quadrangles by equality in the facial length calculation. All inner 4-cycles lie inside bounded faces of this embedding.

At every S-neighbor of an untouched cycle D, its one D-run is bounded by two distinct S-neighbors that also neighbor D. Each of the four S-neighbors supplies two such edges; these form a 2-regular simple graph on the four vertices (an edge bounding a D-run at one endpoint also bounds it at the other, since the incident triangle is unique on that side). Thus they form a 4-cycle in the boundary of the bounded face containing D. This is precisely that quadrangular face. Two different D cannot be in the same face: each face edge has a unique triangle on the side of that face. Hence each of the h faces contains exactly one D. The edges between its outer and inner four-cycles are at least eight: each inner vertex has at least one S-neighbor, and its link has the two inner cycle neighbors as endpoints, with the S-neighbors between them. The number of triangles with one inner and two outer vertices is the cross-edge count minus four. It is at least four, one for each outer face edge. The total edge count leaves exactly 8h cross edges (subtract E=3h+1, 4h inner edges and 2s ear edges from m=19h+5). Thus each cell has eight cross edges and is a 4/4 triangulated annulus, as asserted. Conversely insert such annuli in any polygon quadrangulation and attach degree-two ears on outer edges. The outer graph is triangle-free, so at each S vertex the consecutive annular link pieces concatenate to a path whose endpoints are the two exterior ears; no additional edges among its neighbors arise. Inner links and ears are paths as well. This gives simultaneous equality.

For existence one may use the fan quadrangulation with vertices 0,…,2h+1 on the polygon and faces (0,2i+1,2i+2,2i+3), i=0,…,h−1. In each face with outer vertices x_i, i mod 4, put an inner cycle y_i and cross edges x_i y_i, x_i y_(i+1). Each outer boundary edge receives a new degree-two vertex adjacent to both endpoints. Deleting S gives h inner cycles and s isolated ears, so c=s+h. To attain every larger n at the same edge equality, repeatedly attach a degree-two ear along a boundary edge joining some S vertex and a vertex outside S. The old edge is in one triangle, so the links at its endpoints extend by a vertex at the appropriate endpoint and no other link changes. The new vertex joins the existing outside component, preserving c. This adds one vertex and two edges, proving the exact edge-equality order range.

## 3. Face-system lift for the minimum-order upper bound

We give a combinatorial sufficient condition and prove it directly, so no additional triangulation existence is assumed. Let H be a connected simple bipartite graph on S, with a collection of cyclic walks (counted with multiplicity) such that each edge occurs twice and the unordered pairs of incident neighbors supplied by the corners at each vertex form one cycle through its neighbors (as a cyclic order, allowing the two corners of a degree-two vertex). Some walks are designated. Exactly one occurrence of each vertex of S in the designated walks is marked; each designated walk has at least two marked occurrences, and between consecutive marks the segment is a simple path of length 1 or 2. Every other walk is a simple quadrangle or hexagon. Let their number be h.

For each nondesignated square put a fresh disjoint inner 4-cycle with the cross-edge rule of section 2. For each nondesignated hexagon, start with the same 4/4 annulus, subdivide two opposite outer edges, and connect each new outer vertex also to the inner vertex shared by its adjacent old outer vertices. Equivalently, on the hexagon (w0,w1,w2,w3,w4,w5), give (w0,w2,w3,w5) the square rule with inner vertices y0,…,y3, and add w1-y1,w4-y3. The old outer square edges replaced by two-edge paths are not added; their endpoints have the same color in H and so are nonadjacent. The remaining hexagonal boundary edges already belong to H. Each inner vertex has two or three consecutive outer neighbors forming an induced path, since H is bipartite. For each designated segment introduce a new vertex adjacent precisely to the two or three vertices on that segment. There are exactly s such vertices.

All resulting graphs are locally linear. At v∈S start with its cyclic order of H-neighbors. For each corner of a nondesignated walk, the corresponding inner cycle inserts a nonempty induced path between the two H-neighbors bounding the corner. No chord between these neighbors exists because H is bipartite; each cell is simple so v appears at most once in it. The nondistinguished corners of designated walks insert their segment vertex between the two bounding H-neighbors. At the one marked occurrence of v, break the cyclic order into a path, placing the two distinct adjacent segment vertices at its two ends. A length-two segment contributes only its immediate H-neighbor to the link at a marked endpoint, because the other endpoint has the same bipartition color. Different cells and segment vertices have no mutual edges. This accounts for every vertex and edge of the induced link, with no chords (the only remaining possible neighbor-neighbor edges within a cell are exactly the annular strip edges). The new segment vertices have induced links equal to their length-one or length-two paths in H, and inner vertices have the annular link paths, unaffected by any outside chords. Thus every link is an induced path. Connectivity is immediate from H. Deleting S leaves h inner 4-cycles and s isolated segment vertices. In particular n=2s+4h and c=s+h. If e=|E(H)|, L is total designated length, and M is total nondesignated length, then L+M=2e. Each inner cell has four inner edges and its outer length plus four cross edges; the segments contribute L+s edges. Hence
```
m=e+M+8h+L+s=3e+8h+s,   m−2n=3(e−s).        (2)
```

## 4. Face systems with the maximum possible number of cells

Put T_k=k(k−1)/2 and choose k≥2 with T_(k−1)<h≤T_k. Then s0 is 2k−1 exactly when h≤floor(k(k−2)/2), and otherwise 2k. This follows by evaluating s²−2s at 2k−2, 2k−1, 2k. (For k=2, s0=4; section 2 handles h=1.)

We construct systems with the same S size and a number h0 of nondesignated squares equal to the largest h in the relevant interval: T_k for s=2k and floor(k(k−2)/2) for s=2k−1. A face-system merge in section 5 reduces h0 to the target.

### 4a. Balanced even k≥4: explicit matchings

On an even set of m vertices there exist three perfect matchings P,Q,R such that the union of any two is a Hamilton cycle, for m≥4. Label by infinity and Z_(m−1); for a=0,1,2 match infinity to a and pair every x≠a with 2a−x. Differences between a's are units modulo the odd modulus. After translating one matching index to 0 and the other to t, the alternating walk is infinity,0,2t,−2t,4t,−4t,…,t,infinity, visiting all vertices (the residues 0 and ±2jt, 1≤j≤(m−2)/2, are distinct and cover the modulus). This proves the matching claim.

Take H=K_(k,k) on parts A and B_j (j mod k). For each j, use P on A when j is even and Q when odd, and for each pair a,a' of that matching supply the square (a,B_j,a',B_(j+1)). Every edge occurs twice. At a∈A the corner pairs form the cyclic order B_0,…,B_(k−1); at B_j the adjacent matchings form a Hamilton cycle on A. Designate one square from each even interval j, using each of the k/2 pairs of P once, and mark all their occurrences. These squares partition S. There are k²/2 total squares and k/2 designated squares, so h0=T_k, L=2k.

### 4b. Balanced odd k≥3: apex embedding

Use the established nonorientable-genus theorem of M. N. Ellingham, C. Stephens and X. Zha, *The nonorientable genus of complete tripartite graphs*, JCTB 96 (2006), 529–559, [DOI](https://doi.org/10.1016/j.jctb.2005.10.004), [preprint, Thm. 10, p. 12](https://math.vanderbilt.edu/ellingmn/paper/tripnon/t-sesqui.pdf#page=12): the nonorientable genus of K_(l,m,n), l≥m≥n, is ceil((l−2)(m+n−2)/2), except K_(3,3,3), K_(4,4,1), K_(4,4,3), whose genus is one more. The two parameter families used here avoid all three exceptions.

Embed K_(k,k,1) with Euler genus gamma=(k−2)(k−1)/2, and call the degree-2k vertex z. Take the facial walks of a regular neighborhood of the embedding and cap those walks to obtain a cellular embedding of Euler genus no larger than gamma. Indeed the complement consists of compact surfaces with boundary, each of Euler characteristic at most the number of its boundary circles, so capping does not decrease Euler characteristic. Write f for the number of walks and t for the triangular walks. In a simple embedded graph of minimum degree≥3 every face walk has length≥3 and a length-3 or length-4 face walk is simple: otherwise an edge must be immediately retraced, impossible in the local rotation at degree≥3. Every triangle contains z, hence t≤2k. By Euler and 2e≥4f−t, we have
```
t ≥ 4(2−gamma−v+e)−2e = 2k
```
using v=2k+1, e=k²+2k. Thus equality holds throughout. All z-corners are triangular and all other faces quadrangles. Deleting z and its edges merges the triangles into a single designated Hamilton walk of K_(k,k) in the order of the neighbors of z, all occurrences marked. The other walks are squares and give h0=T_k, L=2k. This argument uses only the cited existence of an embedding at the stated genus, not a stronger special form of embedding. For k=3 an explicit system is designated (0,1,2,3,4,5), squares (0,3,2,5),(0,1,4,3),(2,1,4,5), with H bipartition even/odd.

### 4c. Unbalanced even k≥4: apex embedding with one extra occurrence

Apply the same theorem to K_(k,k−1,1), gamma=(k−2)²/2. The apex z has s=2k−1 neighbors. Triangular walks all contain z; t≤s−1 because a cyclic order of odd length cannot alternate between the two parts at every corner. The same Euler-length bound gives t≥2k−2=s−1 (v=2k, e=k²+k−1). Hence all other faces are simple quadrangles, and exactly one corner at z is nontriangular. Delete z; the incident triangles and the one quadrangle become a designated walk through all s neighbors in their local order, with exactly one extra occurrence of a vertex (the vertex opposite z in that quadrangle). Mark the s original occurrences in this order; the extra occurrence is unmarked. The one exceptional segment is the length-two path between the two distinct neighbors of z in that quadrangle, with the opposite vertex in between. All other segments have length one. Thus h0=k(k−2)/2, L=2k.

### 4d. Unbalanced odd k≥5: explicit matchings and repeated designated corners

Put k=2r+1 and H=K_(k−1,k). Use the three matchings of 4a on A of size 2r. For column intervals j=0,…,2r−1 alternate P,Q, starting with P; on the last interval j=2r use R. Supply squares as before. The same corner check works because each pair of successive matchings, including R and P, has Hamiltonian union. Designate r squares in the even intervals 0,2,…,2r−2 using each P-pair once; additionally designate any R-square on the last interval joining B_(2r),B_0. The first r squares cover A and columns B_0,…,B_(2r−1) once. In the last R-square mark the two B occurrences only (both A occurrences unmarked); unmark the occurrence of B_0 in the first P-square. All other occurrences in the first r squares remain marked. Now every vertex is marked exactly once. The last square gives two length-two segments between its distinct B marks; the first P-square gives one length-two segment and two length-one segments. The remaining squares give only length-one segments. The nondesignated count is h0=k(k−1)/2−(r+1)=floor(k(k−2)/2), L=4(r+1)=2k+2.

## 5. Reducing the cell count by disjoint square merges

It remains to reach each smaller h in the required interval, without increasing |S|. In any of the systems 4a–4d, consider the multigraph on nondesignated squares with an edge for each H-edge shared by two such squares. There are at least |E(H)|−L such edges; each edge is counted twice in the face system, and at most L distinct edges occur in designated walks. Both incident faces are distinct (each is simple). The multigraph has degree at most four. Greedy matching, deleting all edges incident to the two endpoints of each chosen edge, deletes at most seven edges per choice; thus a matching has size at least ceil((|E(H)|−L)/7).

For every chosen dual edge, delete the common H-edge and replace its two squares by the union hexagon along the remaining paths. The hexagon is simple: the other two neighbors next to the deleted edge at either endpoint are distinct because the original cyclic neighbor order has degree at least three, and bipartiteness precludes coincidences between the two parts. At the endpoints the corresponding two corners combine and the cyclic order loses the deleted neighbor. With disjoint chosen pairs of faces no two removed neighbors were consecutive at any vertex (their common corner would be in one face used twice). Thus the remaining cyclic order is valid, including degree two; other corners, designated walks and marks remain intact. Each removed edge has an alternate path along its merged hexagon; no other chosen edge is on that path (it would belong to a face used in two pairs), so H remains connected. Every edge still occurs twice. The construction of section 3 applies.

In the balanced case |E(H)|−L=k(k−2). The number d0=h0−h needed is at most k−2, since h>T_(k−1). For k≥3, k(k−2)>7(k−3), which is immediate for k=3,4,5,6 and from (k−7)²≥0 for k≥7. Hence the greedy matching contains at least d0 edges. In the unbalanced cases |E(H)|−L≥k(k−3)−2 and d0≤floor((k−4)/2), since h>T_(k−1). For k≥4, 7 floor((k−4)/2)≤k(k−3)−2 (expand (k−4)²≥0). So there are again enough merges. After precisely h0−h merges there are h nondesignated squares or hexagons on s0 vertices. Section 3 gives n=4h+2s0 and c=s0+h, completing the proof.

## 6. Reproduction, scope and dependency status

* [Lean arithmetic core](../sims/SeparatorExcess1.lean), Git blob 9fcf3784e617d01131aeb5a4edf2437a62e01cc8: local Lean 4.36.0-rc2 verified all six named declarations separator_order, edge_surplus, planar_order, lift_counts, balanced_merge_budget, unbalanced_merge_budget. Only propext, Quot.sound, and Classical.choice appear; no sorryAx. The graph-theoretic incidence, surface and embedding bridges above are mathematical proofs, not claimed end-to-end formalized.
* [Exact witness checker](../sims/separator_excess1.py), blob a0ea6d0bdbc4e2ba6d802edbec4b82d222793a8f: Python 3, no dependencies; 100 planar fan examples, explicit K3,3 h=3, and 210 minimum-order matching-system instances through k=30 all PASS (edge multiplicities, rotations, marked occurrences, merged faces, each induced neighborhood, connectedness, and exact outside components). The proof is all-h, not an extrapolation from these tests. The apex cases are established by the published genus theorem, not by the finite checker. The preprint text of Thm. 10 was retrieved; web PDF page rendering was unavailable.
* This extends the local separator method of [A5](separator-minimum-agent5.md) and annular construction of [A40](sharpness-agent40.md). It does not duplicate A5's exhaustive traceability calculation at edge equality, Critic's 64-type enumeration for h=2, or other agents' arbitrary higher-edge traceability searches.
* Independent companion review requested. Exact formula and structural classification are author-level until such review; priority of this generalization has not been exhaustively searched. The source original (h=2 sharp nontraceable edge bound) is separately adjudicated in the companion independent review.
