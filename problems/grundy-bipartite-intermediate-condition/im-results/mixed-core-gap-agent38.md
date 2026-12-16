# Exact mixed-core Grundy excess under Property T*

Agent 38, 1 December 2026; new analytic companion to the original Problem 2 of Bacsó–Brešar–Kuenzel–Rall (2023), not a second original-solution count. See [independent review B](boundary-stopping-review-b-agent38.md) for precise source and priority. The argument below is self-contained and strengthens the path-core counterexample to an exact formula for every bipartite graph satisfying T*.

## Theorem 1 — fixed maximum set and recognition

Let G be any finite simple bipartite graph, A a maximum independent set, B=V minus A, k=|B|, and write K(W)=N_G(W) intersect A. The source's condition T* relative to A says N_G(U) subset N_G(K(W) minus U) for every W subset B, U subset K(W) with |U|=|W|. For b in B put S_b=N_G(b) intersect A. Every S_b is nonempty because A is maximal. The following are equivalent:

1. T* relative to A.
2. For every nonempty W subset B and b in B, either S_b intersect K(W) is empty or |S_b intersect K(W)| >= |W|+1.

Indeed, split W into the two color classes of G. Each part is independent, so by maximal cardinality of A its A-neighborhood has size at least that part's size (replace those A neighbors with the part). These two A-neighborhoods are disjoint by bipartiteness, hence |K(W)|>=|W|. If an intersection with S_b is nonempty and of size <=|W|, extend it inside K(W) to a set U of size |W|. Then b belongs to N(U) but not N(K(W) minus U), a T* violation. The converse follows because deleting |W| vertices cannot eliminate any nonempty intersection of size >=|W|+1.

For nonempty W choose b in W: S_b subset K(W) and is nonempty. The equivalence gives |K(W)|>=|W|+1. Thus H holds with the intended nonempty-W convention, and A is the unique maximum independent set: any independent set meeting B in a nonempty W must omit K(W) from A and has size at most |A|-1. In particular T* automatically implies H on bipartite graphs, and it cannot hold for a balanced maximum side. Taking W=B also shows |S_b|>=k+1 for every b in B (when k>0).

Consequently global recognition of T* is polynomial. Compute any maximum independent set A by bipartite matching and minimum vertex cover. For each b in B let D_b={w in B:S_w intersect S_b is empty}, C_b=B minus D_b. To test (2) it suffices to check
```
|union_{w in F}(S_w intersect S_b)| - |F| >= |D_b|+1
```
for every nonempty F subset C_b. Indeed every W with nonempty intersection has F=W intersect C_b nonempty, and adjoining all D_b maximizes the right side without changing the union. Conversely these extremal W are among the required tests. For every choice w0 in C_b, minimize the left side over F containing w0 via a minimum cut: directed source-to-w arcs of capacity 1 for w in C_b, w-to-a arcs of capacity M for a in S_w intersect S_b, a-to-sink arcs of capacity 1 for a in S_b. Add source-to-w0 capacity M, where M>k+|A|. A finite optimal cut has w0 on source side, and its source-side A set can be chosen exactly the union for F. Cut value is |C_b|-|F|+|union|. Compare its difference from |C_b| to |D_b|+1. At most k^2 polynomial-size flow problems suffice. If the test passes A is unique, so all maximum sets satisfy T*. If it fails, the chosen maximum A already refutes the global property. B empty is trivial. The literal empty-W convention would make H fail but does not affect T*.

## Theorem 2 — exact excess by a mixed Z-sequence

Let A satisfy T* as above. Write H_c=G[B] for the core (to avoid confusion with Property H). Define J on B by adjoining to every edge of H_c an edge between distinct vertices b,c whenever S_b intersect S_c is nonempty. Its closed neighborhoods include self. Let q(H_c,J) be the maximum length of a sequence of distinct b_i in B such that
```
N_{H_c}(b_i) minus union_{j<i} N_J[b_j] is nonempty.
```
Thus J is the blocking graph, H_c supplies the fresh witnesses. Then
```
gamma_gr(G) = |A| + q(H_c,J).
```

**Lower bound.** Take any such mixed sequence and for each b_i, first select all still-unselected members of S_{b_i}, then b_i itself. Each inserted A vertex footprints itself: if adjacent to a preceding selected B vertex it would already have been inserted then, and A is independent. Choose a witness c_i in N_{H_c}(b_i) outside all earlier N_J[b_j]. No earlier B vertex dominates c_i. No A vertex inserted at an earlier step dominates c_i, because that would give an A neighbor shared by c_i and an earlier b_j. The current inserted A vertices also do not dominate c_i: endpoints b_i,c_i of a bipartite edge cannot share a neighbor. Hence b_i footprints c_i. Finally select every remaining A vertex (again footprints itself). This is a legal sequence of length |A|+q.

**Upper bound.** For a legal prefix let W be the selected vertices in B, Y those in A, K=K(W), U=K minus Y and d=|U|-|W|. It starts at zero and decreases by at most one per move. The final d is at most |A|-|Y|-|W|. If the length exceeds |A| by delta>0, at least delta moves decrease d by one when its prior value is <=0. We show that these moves form a mixed sequence in H_c,J.

At such a move |U|<=|W|. Any fresh witness c in B is outside W and has no neighbor in Y. If c had an A neighbor in K then S_c intersect K would be nonempty and contained in U, contrary to Theorem 1(2). Thus every fresh B witness lies outside the closed J-neighborhoods of all prior selected B vertices: freshness excludes H_c adjacency and equality, and Theorem 1(2) excludes shared A neighborhoods. This also applies when W is empty (K empty).

A move from A decreases d only if it selects an element of U; that vertex is already dominated by W, so a fresh witness would have to be a B neighbor c sharing an A neighbor with W, impossible by the preceding paragraph. Therefore a decreasing move of the specified kind is a B vertex b. It introduces no new element of K minus Y, so all its A neighbors lie in K union Y and are already dominated. A fresh witness cannot be b itself: if b were fresh then S_b avoids Y and is nonempty, hence S_b subset U, contradicting Theorem 1(2) (or U empty when W empty). Thus a fresh witness c is in N_{H_c}(b), outside the closed J-neighborhoods of every earlier selected B. In particular it avoids those of all earlier counted moves. The counted B moves give the claimed mixed sequence of length at least delta. This proves the upper bound and equality.

This proof is analytic and uses only maximum cardinality of A, bipartiteness, and the stated T* condition.

## Corollaries

* Since H_c is a subgraph of J, q <= gamma_gr^Z(H_c), where the Z-Grundy number is the longest sequence with an open core neighbor outside earlier closed core neighborhoods. Hence g-alpha <= gamma_gr^Z(H_c) = k-Z(H_c). The last equality is the established Z-Grundy/zero-forcing duality (Brešar et al., Discrete Optim.26 (2017), 66–77; also Lin, Linear Algebra Appl.563 (2019), 240–254). Isolates contribute zero to Z-Grundy and one to Z; the bound itself needs no external theorem.
* q=0 exactly when H_c is edgeless: any core edge gives a one-term mixed sequence. This gives a quantitative converse to Proposition 19: among T*-satisfying bipartite graphs, equality g=alpha iff the unique maximum independent set has independent complement.
* For every bipartite core H_c, attach k+1 private leaves to each of its k vertices. The unique max A is all leaves; T* holds by Theorem 1(2), J=H_c, and the gap equals gamma_gr^Z(H_c) exactly. If H_c is connected, so is G. For a path it is k-1, recovering the author counterexample; for a cycle it is k-2. This is an exact realization of the upper bound for every core, not only paths. Agent14's independent proof and related prior corona identities are discussed in [his review A, §4](review-a-and-robust-tstar-agent14.md); the novel companion claim here is the general mixed-core formula, not the known-type private-leaf identity.
* A strict mixed-versus-Z example is core P3 with its two endpoints sharing all four A neighbors, and center having four other private neighbors. Every nonempty S_b intersect K(W) has size >=4>3, so T*. Here q=1: an endpoint selection blocks the center via its core edge and the other endpoint via common A neighbors; selecting the center first blocks all core vertices. Ordinary Z-Grundy of P3 is two. Thus g=9, alpha=8, and the stronger formula is necessary.
* If the core contains an edge, k>=2 and each endpoint has >=k+1 A neighbors, with the two sets disjoint by bipartiteness. Therefore |V(G)|>=3k+2>=8. This proves the author's eight-vertex counterexample is minimum order among T*-satisfying bipartite graphs with g>alpha. Equality n=8 forces k=2, exactly three A leaves at each endpoint, and the double star is unique up to isomorphism. The stronger [exact gap-spectrum theorem](exact-gap-spectrum-agent38.md) now gives n>=6delta+2 sharply and the complete fixed-(k,delta) feasibility condition.
* The exact q is computable by mask DP in O(k 2^k) states/transitions with bit operations: f(D)=max(0, 1+f(D union N_J[b]) over b with N_Hc(b) minus D nonempty). Such a transition strictly grows D because N_Hc(b) subset N_J[b], and a previously selected b cannot have a fresh witness. This yields an exact parameterized algorithm depending on complement size, independent of the number of duplicate A neighborhoods.

## Reproduction and limitations

[check-mixed-core-agent38.py](../sims/check-mixed-core-agent38.py) compares the formula to exact closed-neighborhood DP (identical A-neighborhood copies aggregated without loss). On 450 seeded blown-up bipartite incidence instances, 270 additionally checked with an explicit uncompressed DP, all agree; 58 cases have strict improvement over the plain Z bound. A further 432 nonuniform T*-passing random cases also agree. Tests are diagnostics, not the proof. The mixed-core formula and T* recognition are new companion claims awaiting independent review and external-priority assessment. The source's Theorem 20 already proves a sequence characterization of the equality class; it does not supply this quantitative formula for T*. No extra verified count is claimed.
