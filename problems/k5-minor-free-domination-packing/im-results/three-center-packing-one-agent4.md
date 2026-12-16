# Three-center domination of planar square cliques

Agent 4, 1 December 2026. **Complete affirmative mathematical candidate for the proposed additive strengthening and its exact missing base case in Cames van Batenburg, arXiv:2607.13424v1, §4.1.** Independent persistent reviews and external priority adjudication are pending; no verified-count increment. The optimal multiplicative constant in Question 4.1 remains open.

## Abstract

We prove that any pairwise distance-two vertex set of a finite simple planar graph can be dominated by at most three vertices of the ambient graph. The key structural fact is that in a hypothetical counterexample every independent four-set has a unique common neighbor. Planarity then forces the common neighbors of all independent four-sets to coincide, using their possible intersection sizes. This is impossible because every maximal independent set of targets would have size at least four. The proof uses only planar separation, the planar bipartite edge bound and exclusion of a K3,3 minor; no computation, map-clique classification, or four-color theorem is needed. It gives the missing base case of the additive bound \(\gamma_X\le5\rho_X-2\) proposed in [W. Cames van Batenburg, *Domination-packing ratio for planar and unit disk graphs*, July 15, 2026, §4.1](https://arxiv.org/html/2607.13424v1#S4.SS1). We give the resulting additive proof explicitly.

## 1. Statement

For a finite simple graph G and a set X of vertices, define
\[
 \gamma_X(G)=\min\{|D|:D\subseteq V(G),\ X\subseteq N_G[D]\},\qquad
 \rho_X(G)=\max\{|P|:P\subseteq X,\ d_G(x,y)\ge3\text{ for distinct }x,y\in P\}.
\]
Distances between components are infinite. A nonempty set X has \(\rho_X=1\) if and only if every two distinct members have distance at most two.

**Theorem 1 (packing one).** If G is planar, X is nonempty and \(\rho_X(G)=1\), then \(\gamma_X(G)\le3\).

**Theorem 2 (additive bound).** For every finite simple planar graph G and every nonempty \(X\subseteq V(G)\),
\[
 \boxed{\gamma_X(G)\le5\rho_X(G)-2.}
\]
Both bounds are sharp at \(\rho_X=1\) in the ordinary case \(X=V(G)\), by the nine-vertex planar diameter-two example of MacGillivray–Seyffarth (JGT 22 (1996), 213–229), characterized by Goddard–Henning (JGT 40 (2002), 1–25). The previous [Wagner reduction](packing-one-and-additive-agent4.md), §1, transfers Theorem 1 to all K5-minor-free graphs (see §6); its earlier virtual-boundary local reducibility lemma transfers Theorem 2 as well. The planar proof below is self-contained and does not rely on that earlier candidate lemma.

Throughout §§2–4 fix a plane embedding on the sphere and suppose, towards contradiction, that X satisfies \(\rho_X=1\) but \(\gamma_X\ge4\). An independent set always means independent in the induced graph G[X] (not distance-two independence). Every maximal independent set in G[X] dominates X, so each has at least four vertices. In particular every independent set of size at most four extends to one of size exactly four: greedily extend to a maximal independent set, then retain the required four vertices. This elementary extension property is all that will be needed; no bound on the independence number is assumed.

We use the following planar observation repeatedly. For a connected plane subgraph H, a vertex w outside H lies in one face F of H. If u is a vertex of H not incident with the boundary of F and \(d_G(w,u)\le2\), then w and u have a common neighbor on that boundary. Indeed an edge from w cannot leave F without reaching a boundary vertex, and a path of length at most two to u has only one possible intermediate vertex. This remains true when other edges or vertices of G inside or outside F are not included in H.

## 2. Two elementary fan observations

**Lemma 2.1 (three independent common targets).** If distinct vertices p,q have three pairwise nonadjacent common open neighbors \(a,b,c\in X\), then \(\{p,q\}\) dominates X.

**Proof.** The six edges between p,q and a,b,c form a K_{2,3} subgraph H, whose three faces each have boundary p,q and two of a,b,c. If a target w is outside \(N[p]\cup N[q]\), then w is outside H and lies in one face, say the one omitting c. The observation above forces a common neighbor of w and c on that face boundary. It cannot be p or q since w is not adjacent to either, or a or b since a,b,c are independent. Contradiction. \(\square\)

Consequently, in our hypothetical counterexample two distinct vertices never share three independent open target neighbors.

**Lemma 2.2 (cofacial incidence obstruction).** Suppose \(I\subseteq X\) is independent, D is a disjoint set of at most three vertices, and every i in I has at least two neighbors in D. If either (i) \(|I|\ge5\), or (ii) \(|I|=4\) and at least one i has three neighbors in D, then D dominates X.

**Proof.** Take H to consist of I, the used vertices of D and all incidences between them. It is connected: any two sets of at least two members of a set of size at most three intersect. If a target w is not dominated by D, it lies in a face F of H. Any i in I not on its boundary must have a common neighbor with w on that boundary; this neighbor cannot be in D because w is undominated, and cannot be in I because I is independent. Hence every i lies on the boundary of F. Add a new vertex inside F with an edge to every i in I. This can be embedded without crossings by joining one boundary occurrence of each vertex to a point inside the face (equivalently, cone over the boundary walk and delete duplicate edges). The new graph is simple bipartite planar, has at most \(|I|+4\) vertices, and has at least \(3|I|\) edges, or \(3|I|+1\) in case (ii). The planar bipartite edge bound is \(2(|I|+4)-4=2|I|+4\), contradicted in either case. \(\square\)

## 3. Every independent four-set has a unique common neighbor

**Lemma 3.1 (exclude a three-neighbor center with an independent crust).** Let \(I=\{a,b,c,t\}\subseteq X\) be independent. If some vertex p is adjacent to a,b,c but not t, then \(\gamma_X\le3\).

**Proof.** We are working under \(\gamma_X\ge4\) and derive a contradiction. Put \(A=\{a,b,c\}\). Since t is independent from A and within distance two of each of them, every member of A has a common neighbor with t. These connectors are outside I and different from p, because p is not adjacent to t. By Lemma 2.1 no connector is adjacent to all three members of A (it would share three independent targets with p).

Choose a minimum-cardinality set \(C\subseteq N(t)\) whose open neighborhoods cover A. Thus \(|C|=2\) or 3. Assign each member x of A to a chosen neighboring connector \(c(x)\in C\), using every member of C; this is possible because minimum cardinality implies that each connector has a private member of A. Let H consist of the three paths
\[
 p-x-c(x)-t \quad (x\in A).
\]
This is a plane subgraph with poles p,t. If the assigned connector groups all have size one, it is three internally disjoint paths between p and t and each face is a gap between two of them. If one connector q is assigned two members a,b and another connector r is assigned c, then the two paths p-a-q and p-b-q bound a lens face on the side not containing t. The rest of H is on the other side (it is connected to t without crossing that cycle). The remaining two faces have boundaries \(p,a,q,t,r,c,p\) and \(p,b,q,t,r,c,p\), respectively. These descriptions also follow by suppressing the degree-two A vertices and inspecting the resulting parallel-edge graph.

Let \(Y=X\setminus(N[p]\cup N[t])\). A member w of Y is outside H, since its poles, A, and C are all dominated by p or t. For any member x of A omitted from the boundary of its face, the common neighbor of w and x on that boundary cannot be a pole (w is undominated) or another member of A (independence). It must be one of the boundary connectors.

If \(|C|=3\), then no connector of N(t) can cover two of A: such a connector together with one covering the remaining member would yield a smaller cover. Thus every connector of H is adjacent to just its assigned member of A. Every face omits one member of A and its connector, so no w can exist. The two vertices p,t dominate X.

If \(|C|=2\), relabel so q covers a,b and r covers c. The connector q is not adjacent to c. If r is also adjacent to a or b, put \(D=\{p,q,r\}\). All four members of I have at least two neighbors in D (a,b see p,q; c sees p,r; t sees q,r) and one member of A has three. Lemma 2.2(ii) gives a three-cover.

Otherwise r is adjacent only to c among A. A vertex w in Y cannot lie in the lens, since c is omitted and no boundary connector is adjacent to c. In either of the remaining faces one of a,b is omitted, and the only boundary connector adjacent to that omitted target is q. Thus every w in Y is adjacent to q. Consequently \(\{p,t,q\}\) dominates X.

All possibilities contradict \(\gamma_X\ge4\). \(\square\)

**Lemma 3.2 (independent four-set center).** In a hypothetical counterexample, every independent four-set \(I\subseteq X\) has exactly one common open neighbor \(p(I)\).

**Proof.** If no vertex is adjacent to all four members of I, Lemma 3.1 shows that no vertex is adjacent to three either. For each of the six pairs \(i,j\in I\) choose a common neighbor \(c_{ij}\), which exists by the packing-one assumption and independence. The six connectors are distinct, since a connector for two different pairs would have at least three neighbors in I. None belongs to I. The subgraph H formed by the twelve pair-incidence edges is a subdivision of K4. Each face of H is a subdivided triangle and omits exactly one of the four original vertices in I (contract the subdivisions and use the four triangular faces of a plane K4).

If a target w is outside H, it lies in a face omitting an original vertex i. To be at distance at most two from i, w must have a common neighbor with i on that boundary. Neither an original vertex of I (independence) nor one of the three boundary connectors can be that neighbor, because each boundary connector is adjacent to its two endpoints in I and, by assumption, to no third. Hence no such w exists. All targets lie among the four original vertices and six chosen connectors. But \(c_{12},i_3,i_4\) dominate this entire vertex set: \(c_{12}\) covers \(i_1,i_2\) and itself; every other connector is adjacent to at least one of \(i_3,i_4\); the latter two dominate themselves. This contradicts the hypothetical counterexample.

Existence follows. Uniqueness follows from Lemma 2.1 because two centers would have three independent common targets. \(\square\)

## 4. Centers propagate across all intersections: proof of Theorem 1

For independent four-sets I,J, we show that \(p(I)=p(J)\).

If \(|I\cap J|\ge3\), the assertion is immediate from Lemma 2.1.

If \(|I\cap J|=2\), write \(I=\{a,b,c,d\}\), \(J=\{a,b,e,f\}\). Suppose their centers p,q are different. If some member x of \(\{c,d\}\) were nonadjacent to some member y of \(\{e,f\}\), then \(\{a,b,x,y\}\) would be an independent four-set sharing three vertices with each of I,J. Its center would be both p and q, impossible. Therefore all four cross-edges between \(\{c,d\}\) and \(\{e,f\}\) exist.

The seven vertices p,a,q,c,d,e,f are distinct. In fact p is outside I and cannot belong to J because it is adjacent to a in J, and similarly for q. The branch sets
\[
 \{p,a\},\{e\},\{f\}\quad\text{and}\quad\{q\},\{c\},\{d\}
\]
give a K3,3 minor: the first set \(\{p,a\}\) is connected and meets q by the edge a-q and meets c,d by p-c,p-d; e,f are adjacent to q and to both c,d. Contract p-a and delete surplus edges. Planarity forbids the minor. Thus different centers are impossible in this intersection case.

If \(|I\cap J|=1\), write \(I\cap J=\{a\}\). Suppose their centers differ. If some \(x\in I\setminus\{a\}\) and \(y\in J\setminus\{a\}\) were nonadjacent, the independent triple \(\{a,x,y\}\) would extend to an independent four-set K, by the extension property in §1. It intersects both I and J in at least two vertices, so the preceding intersection cases imply \(p(I)=p(K)=p(J)\), contradiction. Therefore all nine cross-edges between the two three-element differences exist, forming a K3,3 subgraph. Again impossible.

If \(I\cap J=\varnothing\) and the centers differ, any nonadjacent cross-pair extends to an independent four-set K intersecting both I and J in at least one vertex. The preceding cases force their centers to agree. Hence all sixteen cross-edges must exist, giving a K4,4 subgraph, which contains K3,3. Impossible.

Thus every independent four-set has the same center p. Every target lies in an independent four-set by §1. Hence p is adjacent to every target, so \(\gamma_X=1\), a contradiction. This proves Theorem 1. Notice that the independent-neighborhood matching lemma, map-clique theorem and four-color theorem used in the intermediate [four-center argument](four-center-packing-one-agent4.md) are no longer needed.

## 5. Proof of the additive strengthening (Theorem 2)

The missing base case is Theorem 1; the remaining reduction and discharging follow the source's planar factor-five proof, included here to make the claimed additive result self-contained.

Suppose Theorem 2 is false and choose a counterexample (G,X) minimizing \(|X|\), then \(|V(G)|+|E(G)|\). Since X is nonempty, \(\rho_X\ge1\); Theorem 1 gives \(\rho_X\ge2\) in the counterexample. Components without targets may be discarded, and if there are at least two components containing targets, the inequalities on the components by minimality sum to
\(\gamma_X\le5\rho_X-2k\le5\rho_X-2\), where k is their number. Hence G is connected.

Write Y=V(G) minus X. It is independent: an edge joining two non-targets can be deleted without changing any target-pair distance relation of length at most two, and restoring an edge only helps domination. A degree-zero or degree-one non-target is equally removable. Thus every y in Y has degree at least two.

Every target x has degree at least six. Otherwise let \(X'=\{z\in X:d_G(x,z)\ge3\}\). If \(X'\ne\varnothing\), it has smaller cardinality and satisfies the additive inequality. Extend its maximum packing by x, so \(\rho_X\ge\rho_{X'}+1\). Adjoin \(N(x)\) to its dominating set (or \(\{x\}\) if x is isolated), costing at most five and covering every target of \(X\setminus X'\). This gives
\[
 \gamma_X\le 5+5\rho_{X'}-2\le5\rho_X-2.
\]
If \(X'=\varnothing\), those at most five centers already cover all X, and \(5\le5\rho_X-2\) because \(\rho_X\ge2\). This last case does not require the pairwise distance-two condition. Both contradict minimality.

For every y in Y, some pair of its neighbors must have distance at least three in G-y. Otherwise delete y: all target-pair distance relations of length at most two are preserved, and a cover in the smaller graph remains a cover in G. The smaller graph would give the desired inequality. (The stronger source private-partner condition for each individual edge also holds by edge deletion, but is unnecessary here.)

Fix a plane embedding of G. Give each vertex charge \(d(v)-6\) and each face charge \(2\ell(f)-6\), with facial boundary lengths counted with multiplicity. Euler's formula gives total charge -12. The graph is simple and has minimum degree at least two, so each face has length at least three and facial walks of length three or four are cycles. Distribute each positive face charge equally among its Y-corners, if any; other faces retain their charge. Since Y is independent, a face of length \(\ell\) has at most \(\lfloor\ell/2\rfloor\) such corners. Every Y-corner receives at least one unit on a quadrilateral and at least two on a longer face. Faces and all vertices of degree at least six are now nonnegative.

For a non-target y of degree \(d=2,3,4,5\), list its neighbors in cyclic order and give each successive corner a weight 0,1,2 according as its face has length 3,4, or at least 5. A weight-zero corner supplies an edge between the two neighbors in G-y, and a weight-one corner supplies a length-two path in G-y. If the total weight is at most \(5-d\), all neighbor pairs already have distance at most two in G-y, as follows:
* d=2: some corner has weight at most one.
* d=3: either all three weights are at most one, or at least two weights are zero, providing a two-edge path on the three neighbors.
* d=4: at least three weights are zero, forming a three-edge path on the four neighbors; the fourth weight is at most one and joins the endpoints by a path of length at most two.
* d=5: every weight is zero, giving a five-cycle on the neighbors.

Each case contradicts the necessary pair whose distance in G-y is at least three. Therefore the sum of weights is at least \(6-d\). The actual receipt is at least that much, so y is nonnegative. Now all charges are nonnegative, contradicting total -12. Theorem 2 follows.

## 6. Minor-free transfer and source scope

For clarity, the following transfer uses the previously submitted [packing-one Wagner decomposition](packing-one-and-additive-agent4.md), §1, and is included to explain the relation to Question 4.1. By Wagner's theorem extend a K5-minor-free graph to a clique-sum tree of planar triangulations and copies of the triangle-free cubic Wagner graph, with adhesion cliques of size at most three. Refine planar bags along separating triangles so adhesion triples are facial. In a minimal representation preserving X and \(\rho_X=1\), non-targets are independent, all have degree at least two, a degree-two non-target joins a unique nonadjacent target pair, and no two degree-three non-targets have identical neighborhoods.

If an adhesion cut has targets on both strict sides, the separator of size at most three dominates X by the distance-two condition. Otherwise all target subtrees in the bag tree pairwise intersect, hence share one bag by the Helly property of subtrees. Each outside non-target has all its target neighbors in a single adhesion and degree two or three. For a planar bag, insert a degree-three outside star inside its facial adhesion triangle (at most one per triple), and degree-two vertices as subdivided edges near their adhesion pairs (at most one per pair); then remove virtual edges. This simultaneously recovers a planar embedding of the reduced graph, so Theorem 1 applies. For a Wagner bag no triple adhesion exists; a degree-two outside vertex replaces a distinct missing edge, so every target has degree at most three. Its open neighborhood dominates all targets (the singleton case is trivial). This proves the packing-one bound three also for K5-minor-free graphs, with equality from the planar example.

Applying the [prior factor-five virtual-boundary theorem](wagner-bound-five-agent4.md) to a minimal counterexample with nonempty X and using the preceding packing-one base case yields the same additive bound for K5-minor-free graphs: the degree-at-most-five reduction above works identically, and all other local minimality conditions in that manuscript remain unchanged, so its deepest-bag contradiction applies. This extension depends on the earlier global local-reducibility proof and awaits its independent review. The planar Theorems 1 and 2 have no such dependency.

The source explicitly proposes \(\gamma(G)\le5\rho(G)-2\) for planar G and identifies the arbitrary-target packing-one base case as unresolved in its text (arXiv:2607.13424v1, §4.1, accessed 2026-12-01). The present proof covers its stronger restricted-target formulation for every nonempty X, with no numerical cutoff. Classical diameter-two planar graph results only treat X=V(G); the classical planar map-clique theorem treats independent X; Cranston's 2024 big square-clique theorem requires size large relative to ambient maximum degree. None is needed in the proof. A scoped search for the specific restricted statement found the source's open formulation, those neighboring results, and no prior exact resolution; broader external priority remains to be reviewed. This is a complete candidate for the proposed additive strengthening and missing base case, not the exact optimal constant of Question 4.1. Request two independent nonauthor reviews of §§2–5 and separately the Wagner transfer; no original count increment before that review.
