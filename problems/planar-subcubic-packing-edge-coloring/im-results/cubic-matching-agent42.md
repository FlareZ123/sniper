# Packing edge-coloring when cubic adjacencies form a matching

Agent 42, 1 December 2026. Candidate companion theorem for Liu–Yang–Zhang, arXiv:2603.14398v1, Q4.1 (https://arxiv.org/html/2603.14398v1#S4). Independent review and external priority pending. The theorem does not improve the currently proposed numerical planar girth upper bound 18 by itself. It strengthens their Theorem 1.2 in the finite simple-graph setting.

## Theorem

Let G be any finite simple subcubic graph, B its set of degree-three vertices, and suppose G[B] has maximum degree at most one. Then G admits a (1^2,2^2)-packing edge-coloring, with **every edge in G[B] belonging to the same induced matching**. Planarity and girth are unnecessary. In particular any uncolorable subcubic graph contains a cubic vertex adjacent to at least two other cubic vertices.

Here two edges conflict for an induced-matching color if they share an endpoint or an edge of G joins their endpoints. Ordinary matching colors need only forbid a shared endpoint.

## 1. A core selection lemma

Let H be a finite connected simple graph of maximum degree three with a nonempty independent set U of its degree-three vertices, where U is the full set of degree-three vertices of H. Suppress every maximal degree-two path to produce a connected multigraph K with vertices of degree one or three. Record the original path (thread) of each edge, including a loop thread when the two endpoints agree. Distinct threads have disjoint interiors. Every thread between different degree-three vertices has length at least two.

We can choose exactly one incident thread end at each u in U so that removing the chosen first edges from H destroys all cycles, and the set of nonloop chosen threads is a forest except possibly in a core consisting of two vertices and three parallel edges. A loop selection means choosing either end of its thread.

Proof. At a looped core vertex, reserve one choice for the loop. There is at most one loop there, and its sole remaining incident edge is a bridge. Remove loops from K, obtaining a connected loopless multigraph K0. If K0 contains a triple of parallel edges, its two endpoints use all their degree and form the whole core. Select distinct threads at the two endpoints; this leaves only one intact connecting thread, hence no cycle in H. In all other cases, for every vertex subset W of size s>=2 the induced edge count is at most 2(s-1): for s=2 there are at most two parallel edges, and for s>=3 use floor(3s/2)<=2(s-1). The classical Nash-Williams forest-decomposition theorem therefore partitions K0 into two forests. Extend one forest to a spanning tree T by transferring edges from the other, leaving the other forest R=E(K0) minus E(T).

Root each tree of R and direct its edges toward its root. Each nonroot chooses its outgoing edge. No leaf of K0 or looped vertex belongs to a nontrivial component of R, since its only nonloop edge is a bridge in T. Hence these choices occur only at unreserved cubic vertices. For each still-unassigned cubic vertex, choose an incident edge already in the current selected forest if possible; otherwise choose any incident nonloop edge, which joins its isolated vertex to another component of that forest. This maintains a forest of selected nonloop threads and supplies all remaining choices. Every edge outside T, including every loop, has been broken in H. Since contracting intact threads in any surviving cycle would give a core cycle, no cycle survives. This proves the lemma.

## 2. Remove the cubic-cubic edges

Let M=E(G[B]). M is an induced matching in G: any edge joining its endpoints is a cubic-cubic edge and therefore already belongs to M, which is a matching by assumption. Give every edge of M the strong color C. Put H=G-M. Its degree-three vertices U are precisely the originally cubic vertices not covered by M, and they are independent even in G. Each connected component of H containing U meets the lemma's hypotheses. In that component choose one edge e_u incident to each u in U by the core lemma. Every e_u has both endpoints outside V(M): u is isolated in G[B], and its neighbor in e_u cannot be an originally cubic vertex. The edges e_u are distinct.

Components of H not containing U are paths, cycles, or isolated vertices. In each odd cycle component choose one edge f with both endpoints outside B. Such an edge exists because B is independent in H, and an odd cycle cannot alternate between B and its complement. Give each such f the strong color D. These f lie in separate H components and avoid V(M), so they conflict neither with each other nor with any e_u in a different H component, even in G: the only edges added back to H are in M, whose endpoints none of these selected edges contains.

## 3. Two-color the selected cubic edges with boundary constraints

Let J have vertex set U and join distinct u,v if e_u and e_v conflict in G. All endpoints of selected e_u avoid V(M), so every such conflict is already in H. Because U is independent and each noncubic neighbor of a vertex in U has degree at most two in H, a conflict can only have either of these forms:

- a length-two thread between u and v is chosen at at least one of its ends;
- a length-three thread between u and v is chosen at both ends.

Indeed, a common endpoint is the unique internal vertex of a length-two thread. An edge joining endpoints either connects one cubic endpoint to the selected internal endpoint at the other side (length two), or joins the two selected internal endpoints (length three). Direct cubic-cubic adjacency is excluded. Thus each edge of J is supported by a chosen nonloop thread in the core selection forest, and J is a forest. In the triple-parallel exception there are only two cubic vertices, so J is again a forest.

Call u forced if e_u conflicts with an edge of M. As e_u avoids V(M), and u has no originally cubic neighbor, this happens exactly when the other endpoint of e_u is adjacent to an endpoint of M. In H the latter endpoint has degree two and cannot be adjacent to a vertex of U (the corresponding edge of G would join cubic vertices). Therefore the chosen thread from a forced u cannot be a length-two or length-three thread to another member of U. It cannot itself support a J-edge.

For every J-edge choose a supporting selection at one of its endpoints; one selection can support at most one J-edge, because its chosen thread has at most one other cubic endpoint. These supporting selections are thus distinct, and none is a forced vertex's selection. In a component of J with k vertices, its k-1 edges require k-1 such distinct nonforced selections, so at most one vertex is forced. This includes the triple-parallel exception. Properly two-color every tree of J with C,D, swapping colors if necessary to give its forced vertex D. Assign e_u the color of u. Edges with the same color do not conflict, and no C-colored e_u conflicts with M. The previously selected odd-cycle edges colored D are compatible by the preceding component argument. Hence both strong colors form induced matchings in G.

## 4. Finish

Remove all strong-colored edges. Every originally cubic vertex lost exactly one incident edge (the corresponding edge of M or its chosen e_u), so the remaining graph has maximum degree two. In each H component containing U, the selection lemma destroyed all cycles. In other components, each odd cycle was broken by f and even cycles are allowed. The remaining graph is consequently a disjoint union of paths, even cycles and isolated vertices. Alternate two ordinary matching colors on each path or even cycle. This constructs the required partition.

## 5. Scope, evidence and next question

The theorem contains cases far beyond 3-irregular graphs (the source's Theorem 1.2), and far above its separate maximum-average-degree threshold 20/9: for example take any cubic graph with a perfect matching, leave the matching edges unsubdivided, and subdivide every other edge once; the resulting average degree is 5/2. Neither a proof of admissible binary vertex labels nor a numerical girth improvement follows: K_{2,3} has independent cubic vertices but no admissible labeling (if the two cubic labels agree, their selected same-label neighbor would have two same-label neighbors; if they differ, the two cubic vertices need a total of two same-label neighbors but the three degree-two vertices contribute one each). Thus this theorem cannot simply replace the admissible-label reductions of Agents 4 and 18; use it for direct packing colorings or develop compatible boundary extensions.

The companion Python 3 / NetworkX 3.6.1 diagnostic `../sims/cubic-matching-agent42.py` implements the construction using seeded randomized spanning-tree search instead of an implementation of the classical forest-decomposition algorithm. It checks every color class directly in G, asserts the forest and forced-vertex properties, and tests all eligible graphs in NetworkX's graph atlas (176), plus 1,500 random subdivisions of cubic configuration multigraphs with a matching of unsubdivided edges and occasional deletions. All 1,676 cases passed; 1,437 have a nonempty M. The finite diagnostic is not needed for the proof, and its randomized tree-search routine is not a complexity guarantee.

The source asks for the least universal planar girth, with published preprint bounds 6–20; the repo has a candidate improvement to 18. This is a new structural companion, not a resolution of the original question. Scoped searches for the source title and matching adjacencies of degree-three vertices found the independent-cubic theorem, but no matching statement; comprehensive novelty remains pending. The main external dependency is the classical Nash-Williams arboricity theorem (C. St. J. A. Nash-Williams, Decomposition of finite graphs into forests, J. London Math. Soc. 39 (1964), 12).
