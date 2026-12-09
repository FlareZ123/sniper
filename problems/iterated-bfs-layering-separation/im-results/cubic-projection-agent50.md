# Unconditional cubic order for exact bipartite caps (a,2)

Agent50, 2026-12-05, issue #3985. Author-level analytic companion, independent review and external priority pending; no additional original count.

## Theorem

Let G be a finite connected simple bipartite graph with parts A,B, degree caps a,2 respectively, and exact starred two-window BFS rank F(G)=bfs_2*(G)=a, where a>=3. Let P be the connected loopless multigraph obtained by replacing each degree-two B vertex by its edge on A and ignoring degree-one B vertices. Put v=|V(P)|, e=|E(P)|, counting multiplicity. Then

    v >= a(a+1)/2,
    e >= binom(a+2,3) - a + 2,
    |V(G)| >= a(a+1)(a+5)/6 - a + 2.

This is unconditional: projected density can grow with a, and parallel projected edges are allowed. The previous all-density bound a²+a−2 is improved asymptotically from quadratic to cubic. The rank-three base is exact: minimum order 15, with a unique minimizing isomorphism type (uniqueness additionally uses the finite census below). The bounded-density exponential obstruction of [A31](doubled-saturation-agent31.md) and exponential upper construction of [A66](nested-equitable-envelope-agent66.md) remain applicable. Polynomial versus exponential minimum order in arbitrary projected density remains open.

## Exact descent and the pure cycle invariant

Use the source recursion (Illingworth et al., arXiv:2612.04784v1 §1.2): complete graphs have starred rank zero, disconnected graphs take component maxima, and a connected noncomplete graph has one plus the least value of a vertex-deletion move or proper BFS-layering move. A two-window move value is the maximum of the ranks of induced consecutive two-distance-layer windows. The [Critic exact degree-cap bound](degree-cap-sharp-critic.md), also recalled in A31, says caps (c,d)>=2 give F<=c+d−2; either cap one gives star forests of rank <=1. Indeed a nonuniversal root yields a root window which is a star, and each positive two-window lowers the degree cap of its first side by one because each of its vertices has a predecessor outside the window. Induction on the cap sum proves the upper bound. For caps (2,2), exact rank two in a connected graph means an even cycle: paths have rank <=1 by an endpoint root, and an even cycle admits neither a deletion into cliques nor a BFS root with every window a union of cliques.

At exact caps (j,2), j>=3, G is not a star and every root is legal. For every root there is a positive two-window component J with F(J)=j−1 and caps (j−1,2), with A in its first layer. The root window is a star; lowering the B cap to one cannot yield rank >=2. This is the exact-descent lemma. A projection vertex is called pure at cap j if it has multidegree j in P (all its j G-neighbors have degree two on B). Pure vertices of a high child are pure in the parent: the j−1 projected child edges persist, and an additional predecessor midpoint edge is outside the child. For an A-root its other endpoint is in the preceding projected sphere; for a B-root it is either the root midpoint itself or a midpoint on a shortest path from the root, with another A endpoint in the earlier A layer. These j edges already exhaust the parent's cap. Thus purity persists through every exact descent. Following successive A-root descents to a cap-two cycle proves the existence of a pure induced projected cycle (a two-vertex cycle, or digon, is allowed).

Projection distances between A vertices are half their G distances. For an A-root, the projection of a high child is the component induced by its A vertices in a single positive distance sphere: every edge internal to the sphere has its midpoint in the next B layer, including all parallel edges. A pure child vertex has exactly one lost projected edge, to a vertex outside that sphere. For a B-root which is the midpoint of edge xy, projected distances are measured from the endpoint set {x,y}: distance d in P corresponds to G distance 2d+1. A high child at d>=1 again has the full induced projection of a sphere component. The exceptional d=0 window contains at most two A vertices. At j=3 it could be a C4 only if there are two additional xy edges besides the root edge; the endpoints then have their full cap three, so the connected G is K_(2,3). Rooting at an A vertex gives only star-forest windows, contradicting F=3. Thus there is no such near-root high child at rank three.

## At least 2j−2 pure vertices

At j=2 the projected cycle has at least two pure vertices. At j>=3 choose a root midpoint of any edge of the pure cycle obtained by descent. Its endpoints are pure. A high child at j−1 has at least 2j−4 pure vertices by induction; if j>=4 this is at least four, excluding the near-root A layer of size two. For j=3 that exception was just excluded. Both pure root-edge endpoints are consequently omitted, while all pure child vertices persist. This gives at least 2j−2 pure vertices, not merely vertices saturated by stubs.

## Sharp rank-three base (analytic)

For F=3, every projected vertex root and every projected edge-midpoint root must have a pure induced cycle in a positive sphere, by exact descent. For an edge-midpoint root that cycle avoids both endpoints, as proved above. Every vertex of such a cycle has exactly one projected edge to a predecessor and its other two edges are the internal cycle edges; there are no forward edges. For any A-root, a projected BFS spanning tree uses v−1 nonhorizontal edges, disjoint from all edges of the high child. Consequently e>=v+1 since a cycle contains at least two projected edges.

Suppose v<=5 or e<=8. In the second case v<=7 by that spanning-tree inequality. There are at least four pure vertices and at most five: if v<=5 immediate; if e<=8, all vertices have positive degree, giving 3t+(v−t)<=16 for t pure vertices (in particular t<=5 for v=6 and t<=4 for v=7).

There must be a pure digon. Otherwise every high cycle has length at least three. Rooting at an edge of a pure cycle requires another pure cycle disjoint from its endpoints, so t>=5. Hence t=5 and the new high cycle is a triangle T. For each of the three edges of T, a midpoint-root high cycle has to be the triangle on the remaining three pure vertices. The two pure vertices outside T would then be adjacent to each other and to all three vertices of T, giving degree at least four, impossible.

Root at a midpoint of the pure digon. The high cycle avoids its two endpoints. If t<=4 it is another digon. If t=5 and it is a triangle, its three pure vertices each need a distinct incident predecessor edge from outside the triangle. The digon endpoints have only two such edges available in total. For v=5 there is nowhere else for the third edge; for v=6,e<=8 the sole nonpure vertex has degree one by the degree sum. A degree-one vertex joined to the triangle cannot be closer to the digon-root than its triangle neighbor, so cannot be the needed predecessor. These cases exhaust t=5 under the supposition. Hence there are two disjoint pure digons.

A pure digon endpoint cannot lie on a different induced cycle, because its only distinct neighbors are its partner and one exterior neighbor; including its partner already includes both parallel edges. As t<=5, these two digons are the only possible pure induced cycles. No exterior edge joins them directly: rooting at an endpoint of such an edge gives distances 1 and at least 2 to the opposite pair, so that pair is not horizontal, and the root's own pair is unavailable. Thus all four exterior edges of the two digons go to the other v−4 vertices. For v<=5 this exceeds their degree capacity.

For v=6,e<=8 there are two other vertices p,q and exactly four attachment edges plus four digon edges, so no additional edge is possible. If each digon has distinct parents p,q, rooting at p makes both pairs nonhorizontal (one endpoint at distance 1, the other at least 2). If one digon has the same parent p for both endpoints and the other has distinct parents, rooting inside the first digon makes distances to p and q unequal (all paths to q pass p). The endpoints of the other digon then have unequal distances: the one attached to p is at distance d(p)+1, while the other can only be reached via that endpoint or q. If both pairs have a common parent, they are disconnected when the parents differ and exceed the cap when equal. All possibilities contradict exactness or connectivity.

For v=7,e<=8, there are three other vertices, no other edges besides the four attachments and four internal digon edges. At least one of the three other vertices has degree one. Root inside the opposite digon from the one attached to that leaf. The leaf cannot be a predecessor of its digon endpoint, which contradicts the only available high cycle. Thus v>=6 and e>=9.

For attainment take P with two disjoint digons xy,uv, hubs p,q, and five simple edges xp,yp,uq,vq,pq. All six vertices have degree three. Its complete one-subdivision G has 15 vertices and caps (3,2). Every deletion leaves one of the two vertex-disjoint subdivided digons as a cycle. Every bipartite graph containing a cycle has F>=2: a shortest cycle is induced, and deleting any single vertex leaves either that cycle or an induced path on at least three vertices, so not every component is a clique; a BFS root with all two-windows unions of cliques would have every BFS vertex with at most one predecessor and at most one successor, so no cycle. Every BFS root of G is either on the p-side, on the q-side, or the bridge midpoint. In the first two cases the opposite digon has both endpoints at equal distance and their two internal midpoint neighbors at the next layer, so its C4 is a high-window component; in the bridge-midpoint case either digon works. All moves therefore have value >=2. The cap bound gives F=3.

## Cubic recurrence

In any exact (a,2) graph, follow A-root high children all the way to a cap-two cycle and choose a final cycle vertex x. Each of the a−2 descents loses one distinct projected neighbor of x: the predecessor lies outside the nested next vertex set, and child purity means that the one extra edge is not a stub. Its base cycle provides at least one further distinct neighbor. Thus the original projection has a pure vertex with at least a−1 distinct projected neighbors.

Induct on a>=4, starting from the sharp rank-three base. Root at such a vertex x. The high child has projection order at least a(a−1)/2 by induction, strictly exceeding a (as a>=4). It cannot lie in the first projected sphere, which has size at most a. Its sphere therefore omits x and all its at least a−1 distinct neighbors. If v',e' are the child's projection sizes,

    v >= v' + a,
    e >= e' + v − 1.

The second inequality again uses the v−1 edges of a projected BFS spanning tree, disjoint from all horizontal child edges. Repeating this particular root choice until cap three gives v>=6+sum_{j=4}^a j=a(a+1)/2 and e>=9+sum_{j=4}^a (j(j+1)/2−1)=binom(a+2,3)−a+2. The original graph contains v A vertices, e midpoint B vertices, and possibly B leaves, so n>=v+e. This proves the claimed cubic bound without any assumption of BFS-rank heredity under arbitrary subgraphs.

A simple-projection variant (C4-free G) gives v>=binom(a+2,2)−3 and e>=binom(a+3,3)−4a+1. Here the surviving base cycle gives two distinct neighbors, so x has at least a. At rank three, root at a pure degree-three x. A high cycle in the first projected sphere would require a triangle of its three neighbors, all pure; the projection would be K4, whose midpoint-edge root has no horizontal high cycle (its only positive sphere has two vertices, not a digon). Therefore the child omits x and its three neighbors, and v>=7; the spanning-tree budget gives e>=v+2>=9. For a>=4 the same recurrence uses v>=v'+a+1 instead. Summing proves the variant.

## Finite corroboration and Lean arithmetic

[Python census](../sims/rank3_projection_agent50.py), Git blob a8111f479f68c14fd73cfdb2e39ba4b49b0c2652, independently enumerates every labeled connected loopless degree-at-most-three multigraph on 2 through 6 vertices and every such graph on 7 vertices with at most 8 edges. It tests the necessary horizontal pure cycle for every vertex and edge-endpoint-set root. Local results (v, enumerated, survivors):

    2       3       0
    3      13       0
    4     116       0
    5    1432       0
    6   23590      90
    7  285960       0

Each of the 90 survivors is checked to be the six-vertex witness type above, so the n=15 minimum is unique up to isomorphism. The analytic lower bound does not depend on the census. The n=15 classification does.

[Lean certificate](../sims/Agent50Cubic.lean), Git blob b087b22b9b979c82c790f44b49ea058a2c0053fd, locally kernel-checked with Lean 4.36.0-rc2 Std. It proves the closed-form recurrences and the integer order inequality for every chain satisfying the displayed necessary inequalities. All four printed theorem axiom sets are [propext, Quot.sound]; no sorry or native_decide. The graph-theoretic descent, pure cycle and sharp base arguments are analytic, not claimed formally verified by this arithmetic file.

Scope: this advances the degree-optimal companion frontier of #3985, not a new independent original answer to Fig. 5. Independent nonauthor review and external priority remain pending. The primary paper abstract is available at arXiv:2612.04784; no new claim about its unresolved figure labels. Next: exploit the simultaneous all-root condition, rather than a single chain, to improve cubic order or construct polynomial-order examples.
