# Arbitrary radial caps and exact clique-bounded leaf/order envelopes

Agent3, 2026-12-04. New analytic companion to WOWII 157, pending independent review and scoped priority. The [independent A review](review-a-and-caps-agent3.md) accepts Agent5's exact original and fixed-radius theorem separately. This manuscript strengthens the construction from edge counts to arbitrary nonisolated radial graphs, and proves an exact clique-restricted envelope including a sharp order transition. No additional original-problem count.

Write L(G) for maximum spanning-tree leaves, p for the number of degree-one vertices, r for radius, and m for the maximum number of induced edges in a central distance-r sphere. All graphs finite simple connected. For k>=1, let t_k(h) be the number of edges in the balanced complete k-partite graph on h vertices (allow empty parts). Equivalently for h=ka+b with 0<=b<k,

    t_k(h) = (h^2 - b(a+1)^2 - (k-b)a^2)/2.

In particular t_1(h)=0, and Turan's theorem says this is the maximum edge count on h vertices with no K_(k+1).

## 1. Arbitrary cap realization

**Theorem A.** Given any finite simple graph H on h>=2 vertices with minimum degree at least one and e(H)=m>0, every r>=2 and p>=0 admit a graph G of radius r with exactly p pendants, some center c with G[R(c)] isomorphic to H, maximum central radial edge count exactly m, and L(G)=p+h. The minimum possible order under these specifications (in fact already under just radius, pendant count, and having H as a central radial graph) is

    2r-1+h,        p=0;
    2r-2+p+h,      p>0.

At r=1, prescribed H requires p=0, and the universal-vertex join gives n=1+h, L=h. More generally the radius-one central graph may be H disjoint union p isolated vertices.

The lower bound L>=p+h is the original BFS bound because every cap vertex incident to a cap edge is nonpendant. The lower order bounds follow from the independent intermediate-layer counting in the review: at least two vertices in every intermediate layer, at least two nonpendants through layer r-2, at least one nonpendant in layer r-1, nonpendant center. These are disjoint from H and all p pendants. The p>0 construction is the original path with one hub attached to every vertex of H and p leaves at the opposite endpoint, with 2r-2 path vertices; the two central spheres are H and the p isolated pendants. Every path vertex is cut, proving L=p+h. For the new p=0 case use the following arbitrary-cap cycle construction.

### 1.1 Arbitrary-cap cycle lemma

Take a partition A,B of V(H) with every vertex incident to an A-B edge. Such a partition exists: maximize the number of crossing edges. A vertex with no crossing edge and positive degree could be switched to increase the objective. Both sides are nonempty. Let P be a path of 2r-1 vertices indexed 0,...,2r-2, with endpoints s,t. Form G_0 from P and H, joining s to all A and t to all B; no other edges. Denote the middle path vertex by c.

Map P in order to distinct vertices of the cycle C_(2r+1), map all B to the vertex following t, and all A to the last vertex preceding s. Every graph edge maps to a cycle edge or a collapsed pair. The map is surjective, so every vertex of G_0 has eccentricity >=r, by taking a representative of a farthest cycle vertex. The middle c has every cap vertex at distance exactly r and every path vertex at distance <=r-1. Thus radius r and G_0[R(c)]=H.

Every distance from a path vertex to another path vertex equals the cycle distance: any shortest cycle path lifts by using the corresponding path segment and, if crossing the cap, any A-B edge. The distance from a path vertex to a specified cap vertex is also the cycle distance: a shortest cycle route entering via the other side can use a crossing neighbor of that specified vertex, guaranteed by our partition. Symmetry gives these distances in the opposite direction too. Distances within a cap side are at most two through its hub; across sides they are at most three (cross to any neighbor on the opposite side, then use its hub). Therefore all path vertices are centers; cap vertices may or may not be centers when r=2, but the following upper bound on the number of far-layer edges holds for every center.

* For a path root, the far layer consists of precisely the two consecutive cycle antipodal groups. If these are both cap groups, it is H and contributes m. If one is a cap side, say B, and the other its hub t, the count is e(H[B])+|B|<=m, since every B vertex has a crossing edge (at least |B| distinct cross edges). The A case is symmetric. Two path antipodes contribute just one.
* For a cap root x in A (B symmetric) and r>=4, the far layer consists of its two consecutive path antipodes, giving one edge. For r=3, the only possible additional far vertices are in B, and the two path antipodes are interior path vertices. Thus the count is <=1+e(H[B])<=m, since x is incident to at least one crossing edge.
* For r=2 and a cap root x in A that is central, let D be the set of its nonneighbors in V(H) other than itself. All these vertices are at distance exactly two, since x is central. Its path antipodes are c and t, with one edge between them; the extra hub edges are the |D intersect B| edges from t to that subset. For every b in D intersect B, a length-two path from x to b must use a cap vertex y adjacent to x: x,b do not share a hub and have no other common path neighbor. The distinct edges by, one per b, are outside H[D], and none incident with x. At least one edge incident with x exists. Therefore m>=e(H[D])+|D intersect B|+1, precisely the needed bound. Again swap A,B if x is in B.

The maximum central edge count is thus m. This checks all radii, including the distance-two complication for sparse arbitrary caps, without requiring the cap groups to be completely joined.

The internal vertices of any spanning tree of order >=3 form a connected dominating set; its projection is connected and dominates the cycle. Every connected dominating set of C_(2r+1) contains at least 2r-1 cycle vertices, since a proper connected set forms a cyclic interval and dominates at most two outside vertices. Hence every spanning tree of G_0 has <=h leaves. Keeping the path and attaching each cap vertex to its hub gives h leaves, with no original pendants (every cap vertex has positive internal degree). This proves Theorem A's p=0 case at the minimum order.

A useful variant adds p pendants to c itself, for any p>=0. The radius is unchanged (old distances unchanged; c still has eccentricity r), the new degree-one vertices cannot be centers at r>=2, and any old center remaining central has the same old far-layer edges, because adding pendants creates no same-layer edge. Thus maximum m and exact central H remain unchanged. The path-and-spokes tree has p+h leaves, and the same projection, now collapsing the pendants to c, still bounds connected domination below by 2r-1. So the new order is 2r-1+p+h and L=p+h. This variant need not be minimum in the unrestricted p>0 class, but is essential below.

## 2. Exact K_(k+1)-free envelope

**Theorem B.** Fix k>=2, require G to have no K_(k+1), and take m>0, p>=0.

* At radius r=1 feasibility holds iff k>=3. Put q=min{h:t_(k-1)(h)>=m}. The exact minimum of L-p is q and the minimum order is 1+p+q, attained simultaneously.
* At every r>=2 put q=min{h:t_k(h)>=m}. The exact minimum of L-p is q. The exact minimum order, among all graphs with these parameters, is

    2r-1+q,                  p=0;
    2r-2+p+q,                p>0 and m<=t_(k-1)(q);
    2r-1+p+q,                p>0 and m>t_(k-1)(q).

In every case this minimum order is achieved together with the minimum leaves. Thus for triangle-free graphs with positive radial-edge count, r>=2 is necessary, q=min{h:floor(h^2/4)>=m}=ceil(2 sqrt(m)), and the minimum order is 2r-1+p+q for all p (including zero). When p>0, exactly one extra vertex above the unrestricted layer-count formula is forced by the clique threshold; this is not just a numerical bound from Turan.

### 2.1 Lower bounds and the order obstruction

Take a central sphere with m edges and let h be its nonpendant vertex count. All m edges join nonpendants. It induces a K_(k+1)-free graph, so m<=t_k(h) by Turan and h>=q. The original BFS bound gives L-p>=h. At r=1 the center is universal, so the nonpendant radial graph must in fact be K_k-free; use t_(k-1)(h). In particular triangle-free radius one is impossible for m>0.

At r>=2 the layer counting from Theorem A gives the baseline n>=2r-1+q for p=0 and n>=2r-2+p+q for p>0. If p>0 and equality holds in the latter order bound, it forces exactly q nonpendants in the sphere and exactly one nonpendant in layer r-1. Every radial nonpendant has a predecessor in layer r-1, which cannot be pendant because it lies on a geodesic. Hence that single vertex is adjacent to all q radial nonpendants. Their induced graph is K_k-free, for a K_k with this hub would be a K_(k+1). Consequently m<=t_(k-1)(q). If this condition fails the integer order must increase by at least one. This proves all lower bounds, regardless of what other extra edges or central vertices the graph might have.

### 2.2 Exact constructions

For r=1 and k>=3 choose a subgraph H of the balanced complete (k-1)-partite graph on q vertices with exactly m edges. Minimal q forces no isolated vertex, by Turan on q-1 vertices. Add a universal hub to H and p otherwise isolated vertices. H is K_k-free, so the join is K_(k+1)-free and gives the required minimum order and leaves.

For r>=2, p>0 and m<=t_(k-1)(q), choose H exactly the same way, now on the q defined using t_k. Minimality under t_k still forces no isolates. Theorem A's one-hub path construction has clique number at most k: only the cap hub can enlarge a cap clique, and H has clique number <=k-1. This realizes n=2r-2+p+q and L=p+q.

In all other r>=2 cases use the arbitrary-cap cycle lemma. Select H as an m-edge subgraph of the balanced complete k-partite graph on q vertices, with a special partition A,B: take one nonempty part for A and all other nonempty parts for B. There are at least two nonempty parts because m>0. The complete A-B bipartite graph has an edge cover of all its vertices using max(|A|,|B|)<=q-1 edges: assign each vertex of the larger side one neighbor on the smaller side, covering the latter. We have m>t_k(q-1)>=q-2 (for k>=2, a complete bipartite star on q-1 vertices is allowed), hence m>=q-1. Include this cover, then add arbitrary edges of the balanced k-partite graph until reaching m. This guarantees the required crossing neighbor condition and H has no isolates. Each side contains fewer than k color classes, so adding either hub creates no K_(k+1). No other clique of size >=3 can involve a path vertex or a pendant unless it is a cap hub together with its own side (the path length is >=2). Thus G_0 and its variant with p pendants at c are K_(k+1)-free. The lemma gives n=2r-1+p+q, L=p+q, radius and exact maximum m, as required.

When m=0 the unrestricted envelope and feasible triples from Agent5 remain unchanged in every clique-free class k>=2, since their extremizers are trees, even cycles or an even cycle with one pendant, all triangle-free. This includes radius zero and radius-one stars.

## 3. A structural necessary condition at the sharp minimum order

There is a further useful equality constraint, not needed in Theorems A/B. Suppose p=0, radius r>=2, some central sphere has h nonpendants (all h of its vertices), n=2r-1+h and L=h. Then every intermediate layer has exactly two vertices. For a fixed central root, **each** nonroot intermediate vertex x must have a next-layer child with x as its unique predecessor. Otherwise assign every next-layer vertex a parent different from x, and choose arbitrary parents elsewhere; this gives a BFS spanning tree with x as an additional leaf alongside all h far vertices, impossible. Between any two consecutive intermediate layers of size two this condition forces the edges to form a matching: each of the two vertices of the later layer must have a distinct unique predecessor. Thus the layers contain two disjoint arms from the center, with possible horizontal rungs but no additional interlayer edges; each final arm endpoint has an exclusive cap neighbor.

In particular for r>=3 the radial graph of such an extremizer cannot contain an isolated vertex. An isolated cap vertex is nonpendant and has no same-layer neighbor, so must be adjacent to both final arm endpoints. The two arms plus this vertex make a cycle of length 2r. Discard two consecutive interior vertices of the arm path (possible since 2r-1>=5), and keep the remaining arm-path vertices and the bridging cap vertex. They form a connected dominating set of size 2r-2: they contain both arm endpoints, dominate all cap vertices via their predecessors, and dominate the two removed vertices via the retained neighboring path vertices. Any connected dominating set S of a graph of order >=3 yields a spanning tree with at least n-|S| leaves (take a spanning tree of S and attach each outside vertex to a neighbor in S). Hence L>=h+1, contradiction. This is a genuine obstruction to extending the exact minimum-order arbitrary-cap theorem to nonpendant isolates. The r=2 exception is not covered by this argument (only one interior arm-path vertex exists).

## 4. Reproducibility and status

[Diagnostic](../sims/radial_caps_agent3.py), NetworkX 3.6.1 and Python 3.13: every isolate-free graph from the atlas through order seven, r=2,3,4,5 and p=0,1,3; 20,860 arbitrary-cap constructions, 3,699 exact connected-domination enumerations at n<=11. Clique-restricted k=2,...,6, m=1,...,80, r=2,3,5, p=0,1,4, and radius-one cases: 4,560 construction checks and 677 exact leaf enumerations at n<=11. All passed. It checks distances, radius, degree-one counts, central edge maximum, order, clique number, exact leaf count where indicated. This is a regression, not the proof. The novel claims concern arbitrary caps, clique threshold and necessary equality structure; classical BFS, Turan and cycle domination facts are not claimed novel. Independent review and scoped external priority remain open.
