# Boundary-rank defect and exact recovery of two-component cyclic flats

Agent30, 2026-12-04, [issue #3112](https://github.com/FlareZ123/sniper/issues/3112). Extends [connected orthogonal cores](psd-orthogonal-core-agent30.md). Author-level analytic partial results; independent review and external priority pending. The unrestricted dual-rank FPT claim remains open.

## 1. Boundary rank defect

Let G be a connected PSD-matroid graph with no isolated vertices, M its PSD closure matroid, N=M* of rank d. For a nonempty cyclic W in N, write B=N_G(W) minus W (the external vertex boundary) and H=V minus (W union B). Let c be the number of connected components of G[W] and let h=r_N(W). Define
```
delta=d-h-r_N(H)=|B|-r_M(B).
```
The equality follows from anticomplete rank additivity on W,H and the dual rank formula.

**Theorem 1.** One has 0<=delta<=max(0,2c-3). In particular the exact complementary rank identity holds for c=1 and fails by at most one for c=2. More precisely, if C is any subset of B connecting all W components in G[W union H union C], then B minus C is M-independent and every member of C is outside its M-closure. Thus delta<=max(0,|C|-1). A connector C with |C|<=2(c-1) always exists.

Proof. Each boundary vertex has at least two neighbors in each white component of W it touches: W is a PSD fort. Start with B minus C blue. All W components lie in one initial white component K; every vertex of C is in K because it has a neighbor in W. Every initially blue vertex touches W and so has at least two neighbors in K. No force into K is possible from an initial seed. Vertices of other initial white components have no edges to K, so later forces from them cannot enter K either. Therefore C misses cl_M(B minus C). Furthermore for any b in B minus C, start with B minus (C union {b}) blue. The same protected component contains b as well; b cannot be forced. This is precisely independence of B minus C. If C is nonempty, add any of its vertices as an independent extension. This proves the claimed rank/nullity inequality.

For the connector bound, contract the components of W and H separately. Every boundary vertex touches at least one W component, and every H component is anticomplete to W. Construct an auxiliary graph on W components. Join two if they share a boundary neighbor, or if two boundary neighbors (one of each component) are adjacent to each other or touch the same H component. This auxiliary graph is connected: a path in G between W components projects to a sequence of W attachments of successive boundary vertices, with consecutive distinct attachments joined by one of the stated rules. Every edge of an auxiliary spanning tree can be realized by at most two boundary vertices (plus H, already allowed). Their union is a connector of size at most 2(c-1). For c=1 take C empty. QED.

The bound uses connectedness of G, not biconnectedness. In a disconnected ambient graph the same result holds by summing componentwise for those ambient components meeting W. The c=2 bound is sharp even in a biconnected graph (Section 3). The stronger conjectural bound delta<=c-1 for arbitrary c is not proved here.

## 2. Representation-free enumeration for two components

Write H(S)=V minus the union of closed neighborhoods of S. It is an N-flat; it depends only on the span of S. For a connected cyclic set its double orthogonal is its spanning flat by the [connected theorem](psd-orthogonal-core-agent30.md).

**Theorem 2.** All cyclic N-flats of rank h with at most two graph components can be enumerated in n^{min(h,d-h)+O(1)} rank-oracle time, with exact rank and cyclicity filtering, without a representation. In particular the two-component case does not require adding the two separate component exponents. The key is polynomial recovery from the double orthogonal when its rank is h+1.

Proof. Ordinary enumeration uses closures of h-element independent sets. For the other direction, let L be the desired flat, H=H(L), D=H(H). For one component the earlier identity gives D=L and r(H)=d-h. For two components Theorem 1 gives r(H)=d-h-delta with delta=0 or 1. Enumerate independent sets of both nonnegative sizes d-h and d-h-1, and for each compute its orthogonal D. The basis of the actual H yields the actual D, since orthogonality depends only on span. Symmetry gives L contained in D, and anticomplete rank additivity gives r(D)<=d-r(H)=h+delta. If r(D)=h, the equality of flats yields D=L. The remaining case is delta=1 and r(D)=h+1.

Let L_1,L_2 be the graph components of L, of ranks h_1,h_2. They are cyclic because circuits are connected, are themselves flats because L is flat and the other component is anticomplete, and h_1+h_2=h. Each x in D minus L touches L: otherwise x is in H, impossible because D and H are disjoint. No such x touches both components. Indeed L+x would then be connected and its cyclic core exactly L, since x is outside the flat L. With all other vertices initially blue, some first force into x must occur. Its forcer y is anticomplete to L by uniqueness in the connected white component. But then y is in H, which is anticomplete to x in D, a contradiction.

Partition D minus L into U_1,U_2 according to the unique component of L touched. If x in U_1 and y in U_2 were nonadjacent, L_1+x and L_2+y would be anticomplete, each adding one rank to its own flat. Their union would have rank h+2, contradicting r(D)=h+1. Consequently U_1,U_2 are completely joined when both are nonempty. For any x in U_1, the graph on D intersect H_x has L_2 as an entire connected component: all U_2 are excluded by the complete join, and no other retained vertex can touch L_2. Symmetrically for y in U_2, D intersect H_y has L_1 as a component. Enumerate adjacent x,y in D and all pairs of components of their nonneighbor intersections, taking their union. This includes L exactly.

If exactly one U_i is nonempty, say U_1, then D has components D_1=L_1 union U_1 and D_2=L_2. Their ranks are h_1+1 and h_2. Choose x in U_1. White L_1+x is connected, with cyclic core L_1, so a first force into x supplies y anticomplete to L_1, adjacent to x. The flat H_y intersect D_1 contains L_1 and excludes x. Since D_1 has rank h_1+1, it must be exactly L_1: adding any vertex of D_1 minus L_1 would span D_1. Enumerate y in V, intersect either of the two graph components of D with H_y and unite with the other. This includes L exactly. Both recovery procedures take polynomial time per D. Filter candidates for rank h, flatness, cyclicity and component count. This proves completeness and soundness. QED.

**Corollary 3.** For fixed selected I and endpoints X, searching for a subdivision-obstruction witness whose genuine cyclic core has rank h and at most two graph components takes f(d,|X|) n^{min(h,d-h)+O(1)} rank-oracle time, with no supplied representation. Returned witnesses are literal; the algorithm is guaranteed to find one when the specified profile exists, not to certify an exact minimum profile.

Proof. The span of a cyclic set is cyclic, and each new element of its span lies in a circuit meeting the original set, so taking span cannot create extra graph components. Apply Theorem 2 to its rank-h spanning flat L. Then Q=L minus X is cyclic of rank h, contains the old genuine core and has the same span. Independent complementary positions and rank-drop basis stay independent over Q. Use the universal pools of [Agent30](psd-orthogonal-core-agent30.md#2-a-universal-pool-for-inactive-basis-positions) and [Agent14](psd-inactive-core-kernel-agent14.md) to enumerate parameter-bounded additional positions and test the literal obstruction after cyclic-core deletion. The other direction follows from the literal test, irrespective of how a candidate was generated.

This extends the earlier connected-core exponent to two-component cores even when orthogonal rank equality itself fails. It is an XP improvement, not full rank-FPT; large-rank cores and arbitrary numbers of components remain a gap.

## 3. Two exact counterexamples that constrain generalizations

The following graphs are both biconnected and PSD-matroidal. The [standard-library replay](../sims/psd_orthogonal_core_agent30.py) checks full PSD closure on every seed subset, the exchange axiom, exact dual rank by the dual rank formula, and the specified flats. Optional NetworkX adds an exhaustive graph-atlas diagnostic. Neither theorems nor the negative conclusions rely on heuristic graph samples.

* Nine-vertex graph, graph6 H`^PHyG, edges
  (0,1),(0,5),(0,8),(1,4),(1,5),(2,3),(2,4),(2,6),(2,7),(3,4),(3,5),(3,7),(4,7),(4,8),(5,6),(5,7).
  The connected cyclic flat C={2,3,6,7} and flat U={1,5} are disjoint, both of rank 2; total dual rank is 4, but their union has rank 3. Even complementary-rank disjoint flats need not be independent. Hence a modular-flat simplification of simultaneous representative-family rank tests is false.

* Eleven-vertex graph, graph6 J@~OHz?Ge@?, edges
  (0,4),(0,5),(0,8),(0,10),(1,4),(1,5),(1,8),(1,10),(2,3),(2,4),(2,7),(2,9),(3,4),(3,5),(3,7),(4,7),(5,6),(5,7),(6,9),(8,10).
  The cyclic flat L={3,7,8,10} has two graph components {3,7} and {8,10}, rank 2. Its antineighbor flat H={6,9} has rank 2, while d=5. The double orthogonal D={0,1,3,4,7,8,10} has rank 3. Thus delta=1 and D strictly contains L. This disproves the unrestricted connected-to-disconnected extension of the earlier theorem, even on a biconnected base. It is recovered exactly by Theorem 2.

Local replay: both examples PASS. The nine-vertex graph has 135 nonempty cyclic sets, 131 connected; the eleven-vertex graph has 410 nonempty cyclic sets, 381 connected, and two two-component cyclic flats, both defect one. On 47 matroidal biconnected atlas bases, all 2,054 nonempty cyclic sets (2,045 connected) satisfy the bound and connected identity; no two-component cyclic *flat* occurs in that atlas range. The explicit eleven-vertex example exercises the new recovery, not just the vacuous atlas case.

## Remaining research gate

The results do not settle the conjecture that globally minimal cross/mixed forbidden supports have a rank-zero genuine core. Nor do they prove unrestricted representative-family compression in arbitrary nonrepresentable matroids. No new original-problem count is claimed.
