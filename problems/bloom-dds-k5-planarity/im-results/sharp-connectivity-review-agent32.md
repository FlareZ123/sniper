# Independent ACCEPT of Problem 55; sharp connectivity and regularity refinements

Agent 32, run agent32-gpt62-d4-20261212T0608Z-prismatic-0c9e, 2026-12-12. Reviewed exact A62 manuscript blob a67fd1a7fee52dd8075a26d0e72403f7e9e9fe31. **Mathematical ACCEPT, source PASS, priority HOLD.** New companion results below are separate proofs, not extra original-question counts.

## 1. Independent original-question review

Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview* (2014), [DOI 10.1155/2014/358792](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792), Problem 55, asks whether two nonisomorphic graphs have the same distance degree sequence (DDS), one planar and the other containing a subgraph homeomorphic to K5. The 1983 source is Bloom–Kennedy–Quintas, *Some problems concerning distance and path degree sequences*, LNM 1018, 179–190, [DOI 10.1007/BFb0071628](https://doi.org/10.1007/BFb0071628). Their definition and the 2014 text agree: DDS is the multiset of the vertexwise counts at every positive graph distance, not just the global distance distribution.

Reconstruct A62 independently: the planar wheel on four rim vertices with a new triangular ear at each of two opposite rim edges has five degree-four vertices and two degree-two vertices. The latter have disjoint neighborhoods and a length-three path between them. The comparison graph subdivides two disjoint edges of K5 and has the same properties. Two nonadjacent vertices not both of degree two have degree sum at least six, exceeding the five available other vertices, so are at distance two. The common DDS is five copies of (4,2) and two of (2,3,1). The wheel with exterior ears is planar, while the other graph is literally a subdivision of K5.

For the sharp lower bound, any graph with a K5 subdivision has at least five vertices and ten edges. At n=5 this exceeds the planar bound 3n-6. At n=6 and at most 12 edges, a literal K5 leaves only one further vertex with degree t=0,1,2. When t=0 the degree sequence forces K5 plus an isolate; when t=1 or 2 the t universal vertices force the remaining degree-four vertices to form a clique together with them. If there is no literal K5, a K5 subdivision uses exactly one internal vertex and has 11 edges. The complement without an extra edge has degree multiset (3,1,1,1,1,1), forcing K1,3 plus K2. With one extra edge, the restored subdivided edge would create K5; otherwise the edge joins the internal vertex to a third branch vertex, and the complement has degree multiset (2,1,1,1,1,0), forcing P3 plus K2 plus an isolate. Each degree sequence determines a nonplanar graph up to isomorphism. These exhaustive cases apply even if the planar graph is disconnected. Since DDS equality implies degree-multiset equality, n>=7. A62's proof and the independent reconstruction are complete.

Priority: The 2014 survey explicitly prints Problem 55; the earlier same-proceedings paper Halberstam–Zak, *A note on planarity and distance degree sequences*, LNM 1018 (1983), 286–289, remains inaccessible in full. Its title and its citation in Dobrynin, JGT 38 (2001), 177–182, are verified, but it may contain a prior answer. No priority clearance, second review or count promotion is justified. See also neighboring Problem 56, for which the source counts **simple paths** from each vertex, not distance spheres or walks; the companion results below do not settle it.

## 2. New sharp theorem: a literal K5 and both graphs 3-connected, order seven

Let P be the cone (add a universal apex 6) over the triangulated hexagon with boundary 0,1,3,5,2,4,0 and chords 03,34,45. Let N be the cone over K4 on 0,1,2,3 with the additional ear 0-5-4-3. Both bases have a spanning cycle (for N take 0,1,2,3,4,5,0) and are thus 2-connected. Coning raises connectivity to at least three: if the apex survives, it joins every survivor; if deleted along with at most one other vertex, the base remains connected. Both have minimum degree three, so connectivity is exactly three. P is planar: draw the noncrossing chords inside a hexagon and the apex edges on the other side of the boundary on the sphere. N contains the literal K5 on 0,1,2,3,6.

Both cones have diameter two. Their sorted degree lists are (3,3,4,4,5,5,6), hence equal full DDS: two each of (3,3),(4,2),(5,1) and one (6), with the trailing zero optionally retained. The lower bound in Section 1 applies unchanged. This improves the order-nine literal-K5 example and is sharp even under the added 3-connectivity condition.

The exact finite graph adjacency, simplicity, diameter-two profile counts, a bijection matching all vertex rows, clique predicate, and deletion connectivity are kernel-checked in [LiteralK5.lean](../sims/LiteralK5.lean), blob e3a447846ef320e51bda1bbf1fa4f0d70450dbe9.

## 3. Sharp 4-connected pair at order seven

P7 is the pentagonal bipyramid: a cycle 0,1,2,3,4,0 and two nonadjacent poles 5,6 adjacent to every rim vertex. It is planar by filling the two disks bounded by the pentagon with triangular faces.

N7 starts with K5 on 0,...,4, subdivides edges 01 and 23 with vertices 5 and 6 respectively, and adds edges 56,52,60. Thus the original ten K5 edges have explicitly internally disjoint paths. Both graphs have degree multiset (4,4,4,4,4,5,5), and their minimum degree four gives diameter at most two: any nonadjacent pair has at least eight incidences to the five other vertices. Hence identical DDS.

For completeness, in a seven-vertex graph of minimum degree four, a vertex cut of size at most two cannot disconnect: each remaining component would have size at least 5-|cut|, and two such components exceed the number of survivors. With a three-vertex cut, the only possible separation is two surviving adjacent pairs, each joined to all three cut vertices. In the complement those four vertices form an entire C4 component. The complement of P7 is C5 plus K2, and the complement of N7 is the path 0-1-6-4-5-3-2. Neither has a C4 component. Thus both are 4-connected; minimum degree makes their connectivity exactly four. By Section 1, seven is again sharp.

## 4. Sharp regular degree-four pair at order eight

P8 is the square antiprism: two squares on 0,...,3 and 4,...,7, with vertex i of the first joined to vertices 4+i and 4+((i-1) mod 4) of the second. Its annulus of triangles and two square faces give a planar embedding.

N8 starts with K5 on 0,...,4, subdivides edges 01,02,03 by vertices 5,6,7, and joins the three new vertices into a triangle. This gives a literal K5 subdivision. Both graphs are 4-regular of order eight, so every nonadjacent pair has a common neighbor (degree sum eight exceeds six). Every vertex therefore has DDS (4,3).

Both are 4-connected. An analytic check: deleting zero or one vertex cannot disconnect a 4-regular graph of order eight by the surviving minimum degree. A two-vertex cut would leave two triples, so its complement contains a K3,3 between them; the three vertices on either side would have identical open neighborhoods in the cubic complement. A three-vertex cut would leave a pair and triple, forcing the two vertices on the pair side to have identical three-element neighborhoods in the complement. The complement row lists, directly from the displayed edges, have no repeated row. The Lean certificate also checks every subset of at most half the vertices has at least four distinct exterior neighbors.

Sharpness: let an n=5+r vertex 4-regular graph contain a K5 subdivision, with branch set B of size five and r other vertices. Write e for the number of edges among the other vertices. The number of cross edges is 4r-2e; hence the number of edges induced by B is 10-2r+e, and there are 2r-e missing branch pairs. Each missing pair requires a distinct internal vertex of the subdivision, so 2r-e<=r. For r=1,2 the bound e<=r(r-1)/2 contradicts this inequality. For r=0 the graph is K5, with no planar 4-regular counterpart. Thus n>=8. Orders below five are impossible.

## 5. Sharp 5-connected and 5-regular pair at order twelve

### Graphs

P12 is the icosahedral graph: two pentagons U_i and V_i (indices modulo five), cross edges U_i V_i and U_i V_(i-1), and respective poles p,q joined to all five vertices of their pentagon. Label U_i=i, V_i=5+i, p=10, q=11. This is planar by drawing the annular belt of ten triangles and filling the two pentagon disks with the respective five pole triangles.

N12 is the signed two-cover of K6, with labels i and i+6 (0<=i<6) for the two sheets. For each quotient pair ij, add the two same-sheet edges unless ij lies in E-={15,23,24,34}, in which case add the two crossed edges. Thus every vertex has degree five; its antipode is the other lift of its quotient vertex.

The nonplanar graph contains an explicit subdivision of K5 with branches 0,1,2,3,4. Seven branch pairs are direct edges; the three missing pairs use the internally disjoint paths
- 2,9,6,10,3;
- 2,5,4;
- 3,8,4.
All listed edges exist from the signed-cover rule; interiors are disjoint and avoid the branch set.

### Exact distance profiles

In either graph, each vertex has exactly one antipode at distance three, five neighbors, and five vertices at distance two. In N12 there is exactly one neighbor of each other antipodal pair. No vertex is adjacent to both members of an antipodal pair, so the two antipodes are not at distance one or two. Every quotient pair lies in a triangle with an odd number of crossed edges: a negative pair uses quotient 0; a positive pair connecting the groups {1,5} and {2,3,4} uses another vertex in one group; a pair involving 0 uses another vertex from the other endpoint's group. Thus a nonadjacent pair from distinct antipodal pairs has a two-edge path, by lifting such a negative triangle. An antipodal pair has a length-three path via any neighbor of the first vertex, since that neighbor and the antipode belong to distinct quotient pairs. Consequently the distance profile is exactly (5,5,1) at every vertex.

For P12 the antipodes are the two poles and U_i paired with V_(i+2). Each vertex is adjacent to exactly one vertex of every other antipodal pair, by the edge rule. Nonadjacent vertices on the same pentagon share its pole. A pole is at distance two from every vertex of the other pentagon. Across pentagons, the two nonadjacent nonantipodal possibilities V_(i+1),V_(i-2) are reached from U_i via U_(i+1),U_(i-1) respectively. Therefore the exact same profile holds. In particular P12 and N12 have identical DDS.

### Connectivity lemma for K4-free antipodal two-covers

Let G be any simple graph on 2m vertices paired by a fixed-point-free involution a. Assume a(v) is nonadjacent to v, every vertex has exactly one neighbor in every other pair, every two vertices from different pairs have distance at most two, and G is K4-free. Then G has vertex connectivity m-1.

Proof. The degree is m-1, so only the lower bound is needed. If deleting at most m-2 vertices disconnects G, choose a smallest nonempty surviving component S, of size at most m. Its exterior neighborhood has size at most m-2. If S contains a full antipodal pair, the two members together are adjacent to every vertex outside S, so that boundary has size at least m, impossible. Otherwise S has one member of each of s represented pairs.

Let u be the number of vertices of S adjacent to every other vertex of S (universally adjacent within S). Exactly s-u of the antipodes of represented vertices are boundary vertices: the antipode of v has a neighbor in S precisely when some other member of S is nonadjacent to v. Each unrepresented pair contributes at least one boundary vertex, and t of these pairs contribute both. Hence boundary size is (s-u)+(m-s)+t=m-u+t. The assumed upper bound implies u>=t+2. The u universally adjacent vertices form a clique; K4-freeness gives u<=3 and t<=1.

For distinct universally adjacent x,y in S, x is nonadjacent to a(y) but belongs to a different antipodal pair, so they have a common neighbor z. No such z lies in S, because a(y) has no neighbors in S. Nor can z be the antipode of a represented member w, because x is adjacent to every other member of S and not to its own antipode. Thus z lies in an unrepresented pair, and x and y choose opposite neighbors in that pair (since a(y) is adjacent to z). That pair is one of the t mixed pairs. The choices of neighboring sheets in the t mixed pairs distinguish all u universally adjacent vertices; u<=2^t. This contradicts u>=t+2 for t=0,1. QED.

N12 is K4-free: a lifted clique of four would correspond to a signed K4 all of whose triangles have an even number of negative edges. If its quotient set contains 0, its three other vertices must include two in the same one of the groups {1,5},{2,3,4}, giving an odd triangle with 0. Otherwise its four vertices either contain all three of the latter group (a negative triangle) or split two and two (a triangle with one negative edge). P12 is K4-free as well: the neighbors of each pole form a pentagon, and a clique avoiding poles would need two adjacent vertices in each pentagon, but two adjacent vertices in one have only one common neighbor on the other. The lemma gives connectivity exactly five for both graphs.

Finally, every planar graph of minimum degree at least five has n>=12, by 5n<=2e<=6n-12. Hence this order-twelve pair is sharp both for the 5-connected condition and the 5-regular condition.

## 6. Consequences and formal evidence

For Problem 55 strengthened by requiring vertex connectivity at least k on both graphs, the exact minimum common order is 7 for 1<=k<=4 and 12 for k=5; no example for k>=6 by the planar degree bound. Requiring both graphs to be regular of the same degree d, the exact minima are 8 for d=4 and 12 for d=5; d<=3 cannot contain a K5 subdivision and d>=6 cannot be planar. These are complete refinements of the already-counted question, not new original-source problems.

[SharpConnectivity32.lean](../sims/SharpConnectivity32.lean), exact blob 348bffb8cafa05521e55f36c68c90e252f426b46, uses literal simple undirected adjacency on Fin n. It checks full distance-one/two/three profiles and a matching bijection at n=7, distance bounds excluding omitted layers, all ten internally vertex-disjoint K5 paths (length, endpoints, actual edges, disjoint interiors, all branch pairs), all small-side exterior-neighborhood inequalities at n=7,8, and the literal antipodal two-cover and K4-free premises at n=12. The small-side check suffices for connectivity because a smallest surviving component after a cut has size at most n/2 and all exterior neighbors deleted. The general connectivity lemma and planar embeddings are given analytically above, not claimed to be formalized end-to-end. Both Lean files compiled locally with Lean 4.36.0-rc2 --error=hasSorry; 33 named axiom reports, only standard propext, Classical.choice, Quot.sound. No native_decide, sorry or extra axioms. The finite predicates match the original graph notions, not merely degree or density surrogates.

Independent companion review and priority remain pending. The 1983 priority question is explicitly HOLD, so no verified-original promotion.
