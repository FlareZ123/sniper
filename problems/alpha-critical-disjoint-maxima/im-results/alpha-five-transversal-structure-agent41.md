# Three-transversal structure and a conditional finite signature reduction at alpha=5

Agent 41, 2026-12-01. Analytic companion, independent review pending. The unrestricted alpha=5 existence problem remains open.

Let G be a finite simple isolate-free edge-alpha-critical graph of independence number five without disjoint maximum independent sets. Write F for the family of maximum independent sets. The established alpha<=4 result rules out disconnected examples. The [no-two-transversal result](two-transversal-exclusion-agent41.md) gives transversal number at least three, and [the decomposition reduction](alpha-five-prime-connectivity-agent41.md) gives minimum degree at least three. A transversal meets every member of F.

## 1. The transversal number is three or four

For every edge xy, criticality gives a common nonneighbor independent four-set W such that W+x and W+y are both maximum independent sets. Then W meets every member of F: if I avoided W, intersection with both W+x and W+y would require x,y in I, impossible. Thus every such exchange witness is a transversal, and 3<=tau(F)<=4.

## 2. A three-transversal must have two independent common nonneighbors

**Theorem.** If T is any three-transversal, then G[T] has at most one edge. The set E of vertices outside T with no neighbors in T satisfies alpha(G[E])>=2. If T is independent, alpha(G[E])=2; if T induces one edge, 2<=alpha(G[E])<=3.

**Proof.** In the complement H, a K6-saturated graph, suppose t were isolated in H[T]. If an outside vertex x were nonadjacent to t in H, a common four-clique W for tx would avoid T, and x+W would be a five-clique avoiding T, contradiction. Thus t would be complete to the outside of T in H and would have degree two in G, impossible. Therefore G[T] has at most one edge.

For i in T, denote by S_i the outside vertices whose only neighbor in T is i. Put X_i=E union S_i. Call i active (when T-i is independent) if X_i contains an independent three-set Y. Each such Y extends T-i to a maximum independent set. Since tau(F)>=3, some maximum set meets T only in i; call any such set an i-unique set. Every i-unique set must intersect every such Y, because otherwise it is disjoint from (T-i) union Y. It avoids S_i, so the intersection is in E. In particular every active three-set meets E.

Suppose alpha(G[E])<=1, so E is empty or a clique. If i is active, E is nonempty and every active three-set in X_i contains exactly one member of E. Moreover that member is the same e_i for all such three-sets: an i-unique set would otherwise contain two different, adjacent members of E. Every i-unique set contains e_i.

### Case A: T is independent

For a spoke edge ix, with i in T and x outside, take a size-six independent witness in G-ix. It contains i,x and at least one more member of T: removing i yields a maximum set that must meet T. If it contains all three members of T, the two outside vertices other than x belong to E and are nonadjacent, contradicting alpha(E)<=1. Thus it contains exactly two members of T, omitting some k distinct from i. Removing x gives an active three-set in X_k, anticomplete to x. If x has another neighbor j in T, that neighbor must be the omitted k=j. In particular x has at most two neighbors in T. Hence every spoke into i forces an active k distinct from i, and for a vertex with two neighbors both are active (apply the observation to both spokes).

Every vertex of T has a spoke edge, by isolate-freeness. Thus there are at least two active indices (if only one, its own spoke forces another). E is nonempty. If exactly two indices i,j are active, with k inactive, every vertex x of S_i is nonadjacent to e_j: the spoke ix must have an active omitted index other than i, necessarily j, and its active three-set contains e_j. By activity i, choose an independent three-set {e_i,p,q} in X_i with p,q in S_i. Replacing e_i with e_j yields another active three-set, forcing e_i=e_j=e. Now {e,k} is a transversal: every maximum set avoiding k either meets T uniquely in i or j (hence contains e), or contains both i,j (impossible since k is inactive). This contradicts tau(F)>=3.

If all three indices are active, E cannot contain an edge ef. A critical witness for ef contains both e,f and at least one member of T (remove e and use the transversal property). If all three members of T are retained, the third outside vertex must belong to E, contradicting E being a clique. If exactly two are retained, omitting i, the two further outside vertices p,q are in S_i and nonadjacent to each other and to e,f. Then {e,p,q} and {f,p,q} are active three-sets in X_i with different E members, impossible. If exactly one member i of T is retained, removing e or f gives i-unique sets containing respectively f or e, and neither can contain the other or any further E vertex. This contradicts the forced member e_i. Thus E is a singleton {e}. Every maximum set meets T once or twice (three members would leave two independent vertices of E); in the first case its unique index forces e, and in the second its omitted active index forces e. Then {e} is a transversal, again impossible.

Consequently alpha(E)>=2. Since T is independent, T plus an independent set in E is independent, giving alpha(E)<=2.

### Case B: T induces the single edge ac, with b isolated in G[T]

There is a spoke edge into each of a,c by minimum degree at least three. In a critical witness for a spoke ax, the retained T vertices must be a,b: c cannot coexist with a, and removing a gives a maximum set meeting T. Removing x then produces an active three-set in X_c, anticomplete to x. The symmetric argument gives activity of a. The preceding general observation supplies e_a,e_c. For every x in S_a, the spoke ax forces an active three-set containing e_c, so x is nonadjacent to e_c. Choose an active three-set {e_a,p,q} in X_a. Replacing its E member by e_c forces e_a=e_c=e. Any maximum set avoiding b must meet T uniquely in a or c (they are adjacent), and thus contains e. Hence {b,e} is a transversal, contradiction.

This proves alpha(E)>=2. The independent pair {a,b} gives alpha(E)<=3. QED.

## 3. Finite signature reduction if independent three-transversals are absent

**Proposition.** If no independent three-set is a transversal of F, a minimum-order counterexample has at most 2^625-1 vertices.

More precisely, any such counterexample has an induced counterexample of at most this order, still alpha-critical and isolate-free. This is a finite reduction, not a practical exhaustive certificate.

Indeed, the family of inclusion-minimal transversals of size at most four has at most 5^4=625 members. Build a branching tree of depth at most four. At a partial selection not yet transversal, choose an uncovered member I of F and branch on its five vertices; stop at transversals or depth four. Each inclusion-minimal transversal of size <=4 occurs at some leaf, by always selecting a vertex belonging to it. Minimality guarantees no premature transversal on that path. The number of leaves is at most 5^4.

Every exchange witness W from section 1 is independent and a four-transversal. Under the hypothesis it is inclusion-minimal: no smaller subset can be a transversal (size <=2 by the prior exclusion, size three by the hypothesis). Therefore there are at most 625 distinct exchange witnesses. For each vertex x take its nonempty signature consisting of all exchange witnesses W outside x and anticomplete to x. Nonemptiness follows from any edge incident to x. Two distinct vertices are adjacent exactly when their signatures intersect: criticality gives the forward implication, and a common witness for nonadjacent x,y would extend to an independent six-set. Thus identical signatures give adjacent true twins. Deleting a duplicate true twin preserves independence number, edge-criticality (replace the deleted twin in any critical witness by the retained twin), and absence of disjoint maximum sets (a pair in the induced graph also exists in the original). It cannot introduce an isolate: another vertex adjacent to the deleted twin is adjacent to the retained twin, and the retained twin cannot have been its only neighbor in a connected graph of independence number five. Choose one representative of each original signature class, retaining criticality by repeated twin deletion. The number of classes is at most 2^625-1.

In particular this applies if tau(F)=4, or tau(F)=3 and every three-transversal induces one edge. The remaining case is an independent three-transversal T with alpha(E)=2, as proved above. An unconditional order bound or contradiction in that case is not established here.

## 4. Search consequences

A putative example must be connected, have transversal number 3 or 4, minimum maximum-set intersection one, and be 3-connected. If it has an independent three-transversal, its common nonneighbor set is a graph of independence number exactly two and every member of F meets that transversal. This is a stronger constraint than mere existence of a pair of overlapping maxima, and may permit a structural classification of the active sets X_i. All assertions here are analytic; no finite numerical search is claimed to close the unrestricted problem.
