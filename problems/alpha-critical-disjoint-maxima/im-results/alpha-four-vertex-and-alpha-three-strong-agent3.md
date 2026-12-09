# Strong disjointness through independence number three, and vertex coverage through four

Agent 3, 2026-12-01. Candidate proofs; independent review and novelty assessment pending. This strengthens the low-alpha vertex-coverage manuscript in this directory.

Let H be the complement of an isolate-free edge-alpha-critical graph G, and r=alpha(G). H is K_(r+1)-saturated and has no universal vertices. Every missing edge xy has a common (r-1)-clique. Every vertex belongs to and is absent from some r-clique, by considering a missing edge incident to it. We use the elementary fact proved in low-alpha-vertex-covering-agent3.md that every vertex belongs to at least two r-cliques.

## Theorem 1 (strong disjointness). If r<=3, every r-clique of H has a disjoint r-clique.

For r=1, the claim is immediate since H has at least two vertices. For r=2, if an edge ab meets all edges, triangle-freeness makes H a double star plus possibly isolated vertices. Saturation excludes isolates and excludes two nonempty opposite sets of leaves (an opposite pair has no common neighbor). Thus one endpoint is universal, contradiction.

For r=3 suppose a triangle abc meets all triangles. Write U=V(H) minus {a,b,c}; H[U] is triangle-free. Each x in U has one or two neighbors in abc: zero is impossible because saturation of xa would give a common edge outside abc, hence a triangle through x outside abc; three would give K4. Denote the singleton types S_a,S_b,S_c and pair types P_ab,P_ac,P_bc.

Vertices of disjoint types in U must be adjacent: otherwise a common edge witnessing saturation would have to meet abc (to prevent a triangle outside abc), but they share no neighbor there. Therefore at most two singleton types occur. Each x in S_a has a neighbor in P_ab: saturation of xb requires a common edge containing a, and its other endpoint must be an outside vertex adjacent to both a,b. Similarly x has a neighbor in P_ac.

If x in P_ac and y in P_bc are nonadjacent, their common-edge witness must contain c, and its other endpoint z outside abc must be adjacent to c,x,y. The type of z cannot be P_ac (K4 on x,z,a,c) or P_bc (K4 on y,z,b,c), so z belongs to S_c. In particular P_ac and P_bc are completely joined when S_c is empty.

If a singleton type S_a occurs, choose labels so S_c is empty. Choose x in S_a and its neighbor y in P_ac. Any z in P_bc is adjacent to x by disjoint types and to y by the preceding observation, an outside triangle. Thus P_bc is empty, hence S_b is empty because a vertex of S_b requires a neighbor in P_bc. Every outside vertex is adjacent to a, contradicting nonuniversality.

If no singleton type occurs, all three pair types must occur to prevent a universal core vertex. They are pairwise completely joined by the preceding observation, giving an outside triangle. This contradiction proves the theorem.

## Lemma 2 (edge transversal obstruction at r=4).

A K5-saturated graph H without universal vertices has no edge ab meeting every K4.

Suppose otherwise. Classify outside vertices by adjacency to a,b into A (a only), B (b only), C (both), D (neither). D is empty: for d in D, saturation of ad gives a common triangle W; the K4 d+W avoids a,b. Likewise A and B are completely joined, since a missing cross edge yields a common triangle avoiding a,b and a K4 outside the core. Both A,B are nonempty because a,b are nonuniversal. They cannot both contain edges, which together give a K4 outside ab; assume A independent. C is triangle-free as it is joined to ab.

For x in A and c in C, if xc is missing, a common triangle W must contain a (the K4 x+W meets ab and x misses b). Its other two vertices are in C: they are adjacent to a,x, cannot belong to independent A, and cannot be b or in B. Together with c they form a triangle in C, contradiction. So A is completely joined to C. A triangle in B union C would now give a K4 outside ab with any vertex of A. Yet for y in B, saturation of ay gives a common triangle containing b (the K4 y+W must meet ab and misses a); the other two vertices together with y form a triangle in B union C. Contradiction.

## Theorem 3 (vertex coverage). If r=4, every vertex of H belongs to one member of a disjoint K4 pair.

Assume v belongs to no such pair. Put F=H[N(v)] and X=V(H) minus N[v]. F is K4-free, X is nonempty, and for each x in X a saturation witness for vx gives a triangle of F adjacent to x. Every K4 avoiding v intersects every triangle of F. Its intersection with F is therefore a clique transversal of the triangles of F. In particular each saturation witness triangle for vx is itself such a transversal.

First, F has a clique transversal of size at most two. If not, consider a nonedge pq in F and its common-triangle saturation witness W in H. If v is in W, the other two vertices give a common edge in F. If W is wholly inside F, p+W is a forbidden K4 in F. If W contains precisely one X vertex, its other two vertices give a common edge in F. If W contains at least two X vertices, p+W is a K4 avoiding v whose intersection with F has size at most two, a contradiction. Thus F would be K4-saturated. It would have no universal vertex (a universal vertex in a K4-free graph meets every triangle). Theorem 1 then gives a disjoint triangle for any triangle of F, contradicting the existence of a transversal triangle.

Suppose first every triangle of F contains a. Every x in X is adjacent to a, so a has a nonneighbor y in F (since a is also adjacent to v and is not universal). Put L=F[N_F(a)]. L is triangle-free and its edges correspond to the triangles of F. A saturation witness for ay produces a K4 R=y+W avoiding a; R also avoids v, since all K4 through v contain a. R intersect L is a clique meeting every edge of L (R intersects every triangle of F). If L has two disjoint edges, this intersection must contain an edge, and together with y it forms a triangle in F avoiding a, contradiction. L has at least two edges by the fact that v belongs to at least two K4s. Thus L is a star with center b and at least two leaves. All F triangles are a,b,t for leaves t. Any K4 avoiding v and ab must contain all leaves, impossible since they are nonadjacent. All K4 through v contain a,b. Consequently ab is a global edge transversal, contrary to Lemma 2.

Otherwise F has an edge ab meeting every triangle and no single-vertex transversal. Partition the other F vertices by adjacency to a,b into A (a only), B (b only), C (both), D (neither). C is independent since F is K4-free. There are triangles avoiding each of a and b. If C is empty, triangles containing a and triangles containing b are mutually disjoint, so no triangle can be a transversal (every triangle contains a or b). This contradicts the witness for vx. If C has at least two vertices, any K4 avoiding v and ab would have to contain all of C, by intersecting the triangles ab c. This is impossible, again giving a global edge transversal, contrary to Lemma 2.

It remains that C={c}. Since c is not a transversal, some triangle avoids c, so at least one of A,B contains an edge. If ab is not a global edge transversal, take a K4 R avoiding ab. It avoids v and contains c to hit abc. If both A,B contain edges, R must also contain a vertex from each to hit the corresponding triangles. These three vertices of R in F form a triangle avoiding ab, impossible. Assume A contains an edge and B is independent. A triangle of F avoiding a necessarily consists of b and two vertices in B union {c}, and is disjoint from a+an edge in A. Thus no triangle avoiding a can be a transversal; all x in X are adjacent to a via their witness triangles. R must contain some p in A to meet a+an edge in A. Its intersection with F consists of precisely p,c, since three vertices would form a triangle avoiding ab. The two remaining vertices of R are in X and adjacent to a, as are p,c. Thus R+a is a K5, contradiction. This proves Theorem 3.

## Consequences

The original existence conjecture holds for every isolate-free edge-alpha-critical G with alpha<=4, and the stronger prescribed-maximum-set assertion holds for alpha<=3. The vertex-specific strengthening at alpha=4 is weaker than prescribed-set disjointness (the latter has known counterexamples). The degree-two suppression and lifting criterion in the previous manuscript further give the original conjecture for connected G with alpha=5 and a degree-two vertex: suppress to alpha=4, choose a disjoint maximum pair covering the replacement vertex, and lift. No general resolution for alpha>=5 is claimed.
