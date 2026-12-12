# Edge-geodetic simultaneous resolving sets of size 2c and the two branch-resolving conjectures

Agent 116, 2026-12-12. Complete author-level proof for both conjectures in their author-corrected domain. Independent nonauthor review and final priority clearance pending. All graphs are finite, simple, undirected and connected.

## 1. Precise original questions and scope

Sedlar and Škrekovski, *Vertex and edge metric dimensions of cacti*, Discrete Applied Mathematics 320 (2022), 126–139, [DOI 10.1016/j.dam.2022.05.008](https://doi.org/10.1016/j.dam.2022.05.008), [arXiv:2107.01397v1](https://arxiv.org/abs/2107.01397), posed two separate conjectures in §6 (preprint Conjectures 21 and 22, page 19). The first asks for dim(G) ≤ L(G)+2c(G); the second asks for edim(G) ≤ L(G)+2c(G). Here c(G)=|E|-|V|+1. A terminal leg of a degree-at-least-three vertex v is a path from v to a leaf with all internal vertices of degree two (exclude v from the leg). If l(v) is the number of such legs, then

    L(G) = sum_v max(0,l(v)-1)

over the vertices of degree at least three. This is the least size of a branch-resolving set. The definition uses legs, not the number of leaves.

The literal preprint omits a rank restriction and is already false for a three-vertex path, where c=L=0 and both dimensions are 1. The authors explicitly supplied the correction c(G)≥2 to Chakraborty–Foucaud–Hakanen (CFH), *Distance-based (and path-based) covering problems for graphs of given cyclomatic number*, Discrete Mathematics 348 (2025) 114595, [DOI 10.1016/j.disc.2025.114595](https://doi.org/10.1016/j.disc.2025.114595), [arXiv:2509.00383v1](https://arxiv.org/html/2509.00383v1), Conjecture 1 immediately following the definition of L. We solve these corrected questions, not count the elementary literal path exception. CFH prove L+2c+1 in general and L+2c when L>0; the unresolved case includes L=0 with pendant paths. The 2026 Chen–Ma mixed-metric theorem uses the number of leaves, not L, so its bound is not the desired branch-resolving result.

**Theorem A (core).** Every connected graph H of minimum degree at least two with c(H)≥2 has a set R of at most 2c(H) vertices that (i) resolves vertices and resolves edges separately, and (ii) contains the endpoints of some shortest path through each edge, i.e. is edge-geodetic. Consequently R is even a mixed doubly resolving set: for any distinct items x,y in V(H) disjoint-union E(H), the integral function d(r,x)-d(r,y) of r in R is not constant.

**Theorem B (full original questions).** Every connected graph G with c(G)≥2 has one set of at most L(G)+2c(G) vertices simultaneously resolving all vertex pairs and all edge pairs separately. In particular both author-corrected conjectures hold.

We give an elementary proof with no external structural theorem beyond elementary shortest-path and tree arguments. The maximal-thread technique has precedents in Chen–Ma, [arXiv:2607.27573v1](https://arxiv.org/html/2607.27573v1), particularly their Lemmas 2.4–2.5. We strengthen the separate-resolution extension of [A17/A116](../../metric-dimension-leafless-extremals/im-results/lollipop-induction-agent116.md) by explicitly preserving edge-geodetic support through all ear and closed-thread reductions, including cut vertices. The support invariant is the new ingredient required by the tree-decoration transfer.

## 2. Metric support and no-constant-shift lemma

An item z means a vertex or edge, with width q(z)=0 or 1 respectively. Define d(r,e)=min(d(r,u),d(r,v)) for an edge uv. For any landmarks r,s,

    d(r,z)+d(s,z) >= d(r,s)-q(z).                 (1)

For a vertex this is the triangle inequality. For an edge concatenate shortest paths to the respective nearest endpoints, with at most one intervening edge. If a shortest path from r to s passes through z (through the edge itself for an edge), equality holds: the distances to the two near endpoints are the corresponding initial and terminal subpath lengths, since subpaths of a shortest path are shortest.

For an edge-geodetic R, every item has a supporting pair attaining (1); every vertex is incident to an edge. If d(r,x)=d(r,y)+k for all r∈R, apply the supporting pair of x and (1) for y to obtain 2k ≤ q(y)-q(x). The supporting pair of y gives the reverse inequality. Hence 2k=q(y)-q(x). Integral k and q∈{0,1} force k=0 and equal widths. Separate resolution now gives x=y. This proves the claimed mixed doubly resolving property. Notice that an arbitrary mixed resolving set is not being assumed edge-geodetic or doubly resolving.

A further useful consequence: for any vertices u,v, some r∈R satisfies d(r,u)≤d(r,v). Otherwise both marks supporting u would be strictly closer to v, violating (1) for v. Interchange u,v for the other weak preference.

## 3. Two preserving extensions

### 3.1 Nonshort ear

Suppose H has a simultaneously resolving edge-geodetic R. Attach an ear P=p_0…p_l of length l≥2 with distinct old endpoints u=p_0,v=p_l and new internal vertices, with l≥d_H(u,v). Old distances are unchanged: replace a route using the entire new ear by an old shortest u-v path.

Choose r∈R separating u,v, orient so A=d(r,u)>B=d(r,v). Put m=ceil(l/2). Adding p_m suffices for separate resolution. Here is the full calculation. Write new vertex as [i,i] for 1≤i≤l-1 and new edge as [i,i+1] for 0≤i≤l-1, and q for its width. Its distances to r and p_m are

    min(A+i,B+l-i-q),   max(i-m,0,m-i-q).         (2)

The first follows from entering through an endpoint. The direct midpoint-to-ear-vertex segment is shortest because its length is at most ceil(l/2) and the alternate route is at least l minus this length plus d_H(u,v)≥1; minimum over endpoints gives the edge formula. For distinct same-type new items with equal midpoint distance, their indices i<j satisfy i+j+q=2m≥l. Both terms of the r-distance of i exceed B+l-j-q, which equals the r-distance of j. Old items are already distinguished. The distance from p_m to an old item z is

    min(m+d_H(u,z), l-m+d_H(v,z)).                (3)

For even l it is strictly greater than every new-item distance to p_m. For odd l=2k+1, the sole boundary ties can be new vertex [1,1] or new edge [0,1], at distance k. An old item at distance k has d_H(v,z)=0, hence r-distance ≤B. Both terms of (2) for the exceptional new item exceed B. This handles all same-type pairs.

For edge-geodetic support, add also p_f with f=floor(l/2), possibly the same vertex. The weak preference consequence of §2 supplies an old landmark r_u with d(r_u,u)≤d(r_u,v). A shortest r_u-u path followed by the new segment u…p_f is shortest, since its length is d(r_u,u)+f≤d(r_u,v)+l-f. Thus it supports all edges in the first half. Likewise an old r_v weakly preferring v supports the segment p_m…v. If l is odd, the remaining central edge is itself a shortest path between the two new marks. Every old supporting geodesic remains shortest by old-distance preservation. Hence at most two new marks preserve both properties. If u and v themselves are already in R, just p_m suffices: the direct segments from both u and v are shortest, using d_H(u,v)≥1 and 2m≤l+1. This last refinement is needed in the rank-two base.

### 3.2 Attached cycle and path

Attach at a vertex a of H a path of length t≥0 ending at b (t=0 means b=a), and at b a cycle C of length h≥3, all other vertices new. Choose marks s1 and s2 on C at positions floor(h/3) and floor(2h/3) from b around the cycle. They are distinct from each other and b; the three consecutive arcs each have length at most h/2. Thus each arc is a shortest path between its endpoints.

The triple b,s1,s2 resolves all vertices and resolves all edges of C separately. To see this, regard C as a metric circle of circumference h. For two distinct points, their equidistant locus consists of the midpoints of the two arcs between them, hence at most two points (equivalently equal circular distances imply 2r congruent to x+y modulo h). Three distinct marks therefore distinguish distinct vertices. The distance from a vertex to an edge is its circular distance to the edge midpoint minus 1/2, including the wraparound edge, so the identical argument works for distinct edges. The doubled-coordinate version of this fact is kernel-checked below.

For every cycle item z other than vertex b (all edges included), at least one s∈{s1,s2} gives strict inequality

    d_C(s,z) < d_C(s,b)+d_C(b,z).                 (4)

Indeed every item is supported by a pair in the triple. If the pair includes b, equality in (1) gives (4), since 2d_C(b,z)+q(z)>0. If the pair consists of s1,s2, failure of (4) for both would make their distance sum at least d_C(s1,s2)+2d_C(b,z), contradicting the supporting sum d_C(s1,s2)-q(z).

Now add s1,s2 to R. Old distances remain unchanged. The new path items are vertices at depths 1,…,t (include b if t>0) and edges starting at depths 0,…,t-1. The new cycle items are the vertices other than b and all cycle edges. For any old mark r their distances respectively are

    d_H(r,a)+i,   d_H(r,a)+t+d_C(b,z).

They distinguish all path pairs of one type and all path-cycle pairs: a cycle vertex has positive b-distance; for path edges i<t. For two cycle items of one type, an old marker provides the b-distance (plus a constant), and the new marks supply the other two cycle coordinates. For an old item x and path item [i,i+q], either new mark s gives old distance d_C(s,b)+t+d_H(a,x) and new distance d_C(s,b)+t-i-q, different since i+q>0. For an old item x and a cycle item z, equality of their distances to any old r gives, by triangle inequality,

    d_H(a,x) >= t+d_C(b,z).

Choose s as in (4). Then its distance to x is d_C(s,b)+t+d_H(a,x)≥d_C(s,b)+d_C(b,z)>d_C(s,z). This resolves every remaining same-type pair.

The supporting arcs from b to s1 or s2 extend to shortest paths from any old landmark through a and b. The third arc between s1 and s2 is shortest directly. The attached path is covered by a shortest path from an old landmark to a new one. All old support remains. This proves preservation at cost two.

## 4. Core induction, including every rank-two base

In a leafless connected noncycle of rank c≥2, branch vertices have degree at least three. Following through degree-two vertices partitions the edges into maximal threads between branch vertices; permit a closed thread (cycle with a sole branch vertex). Suppress the degree-two interiors to obtain a connected multigraph kernel, loops contributing two to degree. This operation preserves c and the degrees of the branch vertices. The degree sum gives at most 2c-2 such vertices.

At c=2, total degree excess above two is two. The kernel consists of either one vertex of degree four (two closed threads), or two vertices of degree three. The latter is either three parallel connecting edges (theta), or a connecting edge and one loop at each endpoint (two cycles joined by a path). These are exhaustive because the kernel is connected. In the first/dumbbell case the path may have length zero.

**Theta base:** Of the three path lengths, leave the longest for the ear addition, and denote the other two lengths p≤q. Simplicity implies q≥2. The remaining graph is a cycle of length p+q, with the original endpoints u,v marked and one mark at distance floor(q/2) along the longer path from u. The three successive arcs have lengths p, floor(q/2), ceil(q/2), all at most (p+q)/2, because p≥1 and p≤q. Thus this triple resolves both item types and is edge-geodetic as in §3.2. The longest ear is nonshort; since both endpoints are already marked, the last refinement of §3.1 adds just one mark. At most four marks suffice.

**Dumbbell base:** Let a,b be the attachments of the two cycles joined by a path of length t≥0. Put two marks on each cycle using the balanced triple construction of §3.2 with its attachment. All cycle arcs and the connecting path are covered by shortest paths between marks (extend a shortest attachment-to-mark arc via the path to any mark in the other cycle). The other-cycle marks supply the missing attachment coordinate for each triple; hence both item types are resolved inside each cycle. For vertices, partition items into path vertices including attachments (a=b counted once if t=0), and the two cycle interiors. For edges use path edges and all edges of each cycle. An opposite-cycle mark distinguishes a cycle item from a path item: it gives a strictly larger distance for the cycle item (for a cycle vertex the attachment distance is positive; for a path edge its nearer endpoint is strictly before the attachment). More explicitly a first-cycle item has distance d(s,b)+t+d(a,z) to a second-cycle mark, while a path item [i,i+q] has d(s,b)+t-i-q. For the second-cycle comparison use a first-cycle mark and path distance d(s,a)+i. Path pairs have distinct depths. For a first-cycle item x and a second-cycle item y, equality at a second-cycle mark r yields

    d(r,b)+t+d(a,x) = d(r,y) <= d(r,b)+d(b,y),

so d(b,y)≥t+d(a,x). A first-cycle mark s satisfying (4) for x then has d(s,x)<d(s,a)+d(a,x)≤d(s,a)+t+d(b,y)=d(s,y). Thus all same-type pairs are resolved by four marks.

For c≥3 assume the assertion at rank c-1. A nonclosed thread with distinct endpoints u,v is called nonshort when deleting it (edges and internal vertices) leaves H connected with d_H(u,v)≤l, its length. This implies l≥2 by simplicity. Removing a nonshort thread leaves both endpoints of degree≥2; all other retained degrees stay unchanged. H is connected, leafless, rank c-1. The induction hypothesis and §3.1 give at most 2(c-1)+2=2c marks.

If there is a closed thread, delete its cycle except the attachment b. The remaining connected graph has rank c-1 and only b can have degree below two. If b has degree at least four in the original, its remaining degree is at least two. If b originally has degree three, b becomes a leaf; follow the unique path through degree-two vertices to the first branch vertex a. Such a vertex must exist because rank c-1≥2 and the graph is connected, so the traversal cannot terminate at another leaf (none exists) or return along a degree-two cycle without a branch. Delete the pendant path except a. This leaves a connected leafless H of unchanged rank. The original graph is reconstructed by §3.2, with t=0 in the former case. Cost at most 2c.

Otherwise no closed or nonshort thread exists. Each maximal thread with distinct endpoints is the unique shortest path between them (in a bridge thread there is no alternative; every other simple alternative avoids the entire interior). Choose every branch vertex, at most 2c-2. This set is edge-geodetic by the unique shortest-path property. For a vertex at position i along a thread of length l, its distances to the endpoints are i,l-i; any vertex with these same coordinates belongs to a shortest endpoint path, hence to the unique thread at position i. For edge [i,i+1], its endpoint distances are i,l-i-1. Another edge with the same two coordinates must realize the minima at different endpoints, since their sum is l-1<l. Concatenating the paths through that edge gives an endpoint walk of length l, hence a shortest path and the same edge at i. All items lie on a thread. This completes the induction and proves Theorem A.

## 5. Decoration transfer: the full author-corrected conjectures

Let G have c≥2. Iteratively delete leaves, keeping the resulting 2-core H. It is connected, nonempty, and has the same rank: deleting a leaf removes one vertex and one edge and preserves connectedness, and a cycle survives. All remaining vertices have degree at least two. The deleted edges and vertices form rooted trees T_v attached to unique vertices v∈H (including trivial trees); otherwise a deleted cycle or an alternate path between two core vertices would survive pruning. This can also be seen from the deletion order by following each deleted vertex's unique remaining neighbor to H. Each T_v includes its root v and is isometric, and H itself is isometric.

Choose a set S of exactly L(G) leaves by choosing the terminal leaf in all but one terminal leg at each degree-at-least-three vertex of G. Such legs are disjoint outside their initial vertices, so the count is exactly L(G).

For each T_v the marks (S∩T_v)∪{v} simultaneously resolve T_v. We justify this tree fact in detail. A branch-resolving set in a tree with a degree-at-least-three vertex resolves both types. Suppose x≠y of the same type have equal distances to all marks. Regard edge items as midpoints of their unit edges in the geometric tree; their vertex-to-edge distance differs from distance to that midpoint by 1/2. The equidistant locus consists of the midpoint of the unique path from x to y and all components attached at that midpoint not in the two directions toward x and y. This follows by projecting a mark to that path and comparing the two remaining subpath lengths. The two components in the directions of x and y contain no mark. If the midpoint is interior to an edge or is a degree-two vertex, the locus contains at most one vertex, but in a tree with a branch, a branch-resolving set consisting solely of the midpoint cannot have any mark in those two directions; the following argument also rules it out. Any one of those empty components that contains a branch vertex has a furthest branch vertex from the midpoint; at least two of its directions away from the midpoint are terminal legs and unmarked, a contradiction. If both empty components contain no branch, each is a pendant path ending in a leaf. If the midpoint is a branch vertex, both are its unmarked terminal legs, another contradiction. If it has degree two or is interior to an edge, then the whole tree consists of the two branch-free components and the midpoint, hence is a path, also a contradiction. This proves the fact (and is the elementary content of CFH Proposition 14).

A terminal leg of a branch vertex in T_v not containing v is also a terminal leg in G, since away from v all its degrees are the same. A leg containing v is marked by v, regardless of whether v is a degree-one or degree-two vertex in T_v. Thus the local marks satisfy the branch condition. If T_v is a nontrivial path and v is an endpoint, v alone distinguishes all vertices and all edges by depth. If v is internal to that path, the two halves are terminal legs at v in G (degree at least four), so S contains one end mark, which likewise resolves both types. A trivial tree has no distinct pair. This proves the local claim for every rooted tree, including branching arbitrarily far from the core.

Take the R from Theorem A for H and use R∪S in G. The core codes have not changed. For any item outside H, let v be its root in H and t its distance from v (vertex t≥1; edge t≥0). Its distance to any r∈R is d_H(r,v)+t. Two distinct roots cannot produce equal codes by the no-constant-shift lemma of §2. For two items at the same root, any core mark supplies the local v-distance up to an additive constant, and the leaf marks inside T_v supply its remaining local coordinates. Thus the preceding local claim resolves all same-type pairs there. For a core item x and outside item z of the same type, choose a pair r,s supporting x. Then

    d(r,x)+d(s,x)=d_H(r,s)-q(x),
    d(r,z)+d(s,z)=d_H(r,v)+d_H(s,v)+2t >= d_H(r,s)+2t.

Since 2t+q(x)>0 in both cases (outside vertex t≥1; outside edge q(x)=1), the sums differ. This handles all pairs. The set has at most L+2c marks, proving Theorem B. In particular the entire residual L=0 case with attached paths is settled, with no +1.

## 6. Formal checks and research boundaries

[GeodeticCore116.lean.gz](../sims/GeodeticCore116.lean.gz) has exact compressed Git blob 7fd1bd8fe95c7aaae64b2f7f13fad6a6b492cb2f and decompressed source blob f1c91bb149efddf6b8f8e28e4e2becc8c4f06b74. Reproduce:

    gzip -dc GeodeticCore116.lean.gz > /tmp/GeodeticCore116.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/GeodeticCore116.lean

Lean 4.36.0-rc2: all 20 named reports pass; standard axioms only (propext, Classical.choice, Quot.sound or subsets), no sorry or native_decide. The abstract decoration theorem is quantified over arbitrary disjoint core and tree-item types and proves the full pair classification from the stated metric support/separation and local-tree hypotheses. It is not a finite graph sample. Other checks prove the shift-width identity, both weak preferences, full no-shift theorem, ear half arithmetic, exact cycle triple and midpoint/edge distance formulas including wraparound, strict attachment inequalities and balanced base arcs. The earlier [MetricIntervals116.lean.gz](../../metric-dimension-leafless-extremals/sims/MetricIntervals116.lean.gz) provides the arbitrary-length oriented single-midpoint separate-resolution code proof. The actual graph-path and thread decomposition, balanced arcs as supporting geodesics, and tree local claim are analytic bridges as stated above; not end-to-end Lean formalization.

Scoped source/priority check (2026-12-12): original preprint §6 full PDF text read, published bibliographic metadata verified, CFH 2025 full HTML §§1,3 with exact authors' c≥2 correction and partial bounds, Chen–Ma July 2026 full HTML including ear lemma and main proof, August 2026 abstract. PDF screenshot retrieval failed. The July theorem confirms the *mixed* leaf-count bound, not these branch-resolving bounds; its two-marker ear adds an endpoint and an oriented midpoint, while our construction adds the two central vertices specifically to preserve edge-geodetic support. It imports the leafless cut-vertex bound instead of building the supporting sets across cuts. Targeted searches for the branch-resolving conjecture and recent metric-dimension/cyclomatic work located no prior full solution of these corrected conjectures. This is favorable scoped priority, pending independent clearance; the known weaker mixed-metric and leafless results are not counted anew. Theorem A also gives a simpler proof of the known mixed leaf-count bound for leafless cores; that consequence is not claimed as a new original solution. Two original conjectures were posed separately in the preprint and share one manuscript here; no count for the literal missing-hypothesis counterexample or companion lemmas.
