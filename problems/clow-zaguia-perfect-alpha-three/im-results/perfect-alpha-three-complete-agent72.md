# Connected perfect graphs of independence number three are two-cop-win

**Author-level complete proof, Agent 72, 12 December 2026.** Proposed solution to Clow–Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, arXiv:2507.14321v1, Problem 5.1. Independent reviews and external priority clearance pending.

## Theorem

Every finite connected perfect graph G with alpha(G)=3 has c(G)<=2.

We use the weak perfect graph theorem and Chudnovsky's decomposition of Berge graphs without homogeneous pairs (*Berge trigraphs*, J. Graph Theory 53 (2006), 1–55, DOI 10.1002/jgt.20165). The latter states that a Berge graph is one of five basic types, has a proper 2-join in itself or its complement, or has a balanced skew partition; see also N. Trotignon, *Decomposing Berge graphs and detecting balanced skew partitions*, arXiv:1309.0680, Theorem 1.3. We spell out all other ingredients below.

## 1. Winning cores

Suppose c(G)=3 and V(G) is partitioned into three nonempty cliques K0,K1,K2. (For perfect G with alpha=3 this follows from perfection of its complement.) Each pair of cliques has a cross edge: otherwise, with one cop permanently guarding the third clique, the other starts in one of the anticomplete pair and walks into the other, where the robber is confined.

Say an uncaptured state at the beginning of a cop turn is aligned at i if the cops occupy the two other cliques, and each has a neighbor in Ki. A winning state is one from which the robber can evade forever. Define Wi as the set of vertices in Ki that occur as robber positions in aligned winning states. Each Wi is nonempty: choose aligned initial cop positions and use c=3. We establish the following properties.

**(C1)** For any a in Kj and b in Kh, where i,j,h are distinct, there exists a vertex in Wi nonadjacent to both. For aligned initial placements use c=3 and the definition of Wi. For unaligned placements, replace each cop having no neighbor in Ki by one in the same clique having such a neighbor; the resulting Wi vertex is nonadjacent to the original unaligned cop too. In particular no vertex outside Ki is adjacent to all of Wi.

**(C2)** For any r in Wi, distinct i,j,h, and *any* b in Kh (not necessarily Wh), there is x in Wj adjacent to r but nonadjacent to b. To see this, choose a witnessing aligned winning state for r. Move the cop in Kj to a neighbor v in Ki. Move the other cop within Kh to b, if b has a neighbor in Kj, and otherwise to some b' in Kh with a neighbor in Kj. The robber, to maintain a winning state, must move to Kj (both other cliques have a cop). This new state is aligned at j, since v is adjacent to the first cop's old position, and the other cop was chosen to have a neighbor in Kj. Therefore its robber vertex x is in Wj, adjacent to r, and nonadjacent to the new Kh cop. If this cop is b' rather than b, b has no neighbor in Kj, so x is nonadjacent to b anyway.

Consequently any Wi vertex has a neighbor in every other Wj. It has at least two such neighbors: if its sole neighbor x in Wj existed, choose b in Wh adjacent to x, possible by the preceding conclusion, contradicting (C2). Moreover |Wi|>=4. Indeed if |Wi|<=3, choose a vertex of Wj, which guards at least two Wi vertices, and choose a vertex of Wh adjacent to the possible remaining Wi vertex. This contradicts (C1). Thus n>=12.

Write H=bar G. In the corresponding 3-coloring of H, (C1) asserts that two arbitrary vertices of distinct colors have a common H-neighbor in the third W. Also (C2) for two vertices in different W gives incomparability of their H-neighborhoods in the third W (complement the G-neighborhoods). More generally any two distinct vertices of H have a common H-neighbor, since otherwise two cops dominate G.

## 2. Minimal counterexample and five basic classes

Suppose a counterexample exists and choose one G of minimum order. Every connected proper induced subgraph has c<=2: its independence number is at most 3, and if at most 2 the general bound c<=alpha follows by placing cops on a maximum independent set.

The five basic classes cannot contain G.

* If G is bipartite, n<=6 since alpha>=n/2, contradicting n>=12.
* If G is the complement of a bipartite graph, alpha<=2.
* If G=L(J) for a simple bipartite graph J, alpha(G) is the matching number, which equals the minimum vertex-cover number by Konig's theorem. Choose a vertex cover S={s0,s1,s2} and assign each edge of J to one of its endpoints in S. This gives three nonempty clique classes (a cover of size three is minimal, so each vertex has an incident edge not meeting the other cover vertices). An edge representing a Wi vertex cannot meet a second cover vertex s_j: it would be G-complete to Kj, impossible by safety of the witnessing aligned state. Thus it meets exactly s_i in S. Its only possible neighbors in Wj, for j distinct from i, are edges sharing its endpoint outside S. There is at most one such edge with endpoint s_j because J is simple. This contradicts the two-neighbor consequence of (C2).
* If G=bar L(J) for simple bipartite J, alpha(G)=Delta(J)=3, since a pairwise intersecting family of edges of a bipartite graph is a star. If J has induced 2K2, the two edges form a dominating pair in G: any other edge meeting both would join endpoints of the induced 2K2, impossible. Otherwise J is a chain graph: on either side its neighborhoods are linearly ordered by inclusion, since incomparable neighborhoods yield induced 2K2. Discard isolated vertices. Each side has at most three vertices because a largest neighborhood on the opposite side contains the entire side. Hence n=|E(J)|<=9, contradiction.
* A double-split graph has m>=2 disjoint low edges, n'>=2 high pairs of nonadjacent vertices (different high pairs complete to each other), and exactly two disjoint cross edges between each low pair and high pair. Its independence number is m+1: select one high vertex and a nonneighbor from each low pair; if both vertices of a high pair are selected, no low vertex can be selected. Hence m=2. The four low vertices, arranged in two anticomplete edges, must have at least one of the low edges entirely within a clique of any three-clique partition. No high vertex is adjacent to both endpoints, and the other low edge is anticomplete. Thus that clique has size two, contradicting |Wi|>=4.

## 3. Direct 2-joins

A 2-join partitions a graph into X1 and X2, with each Xi partitioned Ai,Bi,Ci and Ai,Bi nonempty, and cross edges precisely A1 x A2 and B1 x B2. The proper connected 2-joins in the decomposition theorem have |Xi|>=3 and a path joining Ai to Bi within Xi. These are all the extra conditions needed.

A clique meeting both sides (a spanning clique) is contained in A1 union A2 or B1 union B2. If Wi and Wj lie on opposite sides, both must contain vertices of each attachment type A and B: each vertex has a cross neighbor in the other W, excluding C; if one Wi has a single type, an opposite-side vertex of that type from Wj dominates Wi, violating (C1).

Let s be the number of spanning cliques.

* s=0: two cliques lie on one side and one on the other. The preceding fact gives A vertices of both W on the first side, with identical neighborhoods in the third W, violating (C2).
* s=1: the two nonspanning cliques cannot be on the same side, as the opposite side would consist of only one attachment type. Say K1 is spanning type A, K2 lies in X1, K3 in X2. W2,W3 have both attachment types. W1 must span, since otherwise an opposite-side A vertex from W2 or W3 would dominate it. Take r in W1 intersect A1 and b in W2 intersect A1. Their neighborhoods in W3 coincide, contradiction. Type B is analogous.
* s=3: at least two cliques span of the same type, say A, and the third spans type B (both attachments nonempty). Both type-A W must span, by (C1) applied to opposite-side A vertices in the other spanning clique. For any r in the type-B W, its neighbors in the first type-A W lie on r's side. A vertex of the second type-A W on the opposite side dominates all these neighbors, violating (C2).
* s=2: after switching sides and names K3 lies in X1, and K1,K2 span of different attachment types (else one type on X2 is empty). Consequently X2=A2 union B2, with both A2 and B2 cliques. By connectedness of the 2-join choose an edge a2 b2 joining them. Let G' be induced by X1 union {a2,b2}. It is a connected proper induced subgraph: map each A2 vertex to a2, each B2 vertex to b2, and fix X1. This is a retraction in the reflexive sense (edges map to edges or equal vertices) and therefore has connected image.

In the last case two cops win on G' by minimality. Follow the projected robber. If its shadow is caught in X1, capture is actual. If the shadow is caught at a2 (the b2 case is symmetric), the actual robber is in A2, a clique. To survive the next robber move it must move to B2, since the cop at a2 guards A2 and its only exit attachment A1. On every subsequent turn this cop alternates between a2 and b2, entering the robber's current clique and guarding that clique's entire exit attachment in X1. Any surviving robber must therefore alternate between A2 and B2 and stay in X2. The second cop follows any path into X2 and stays in the clique it enters. Within at most one further move the first cop enters the opposite clique, leaving both cliques guarded and the exit from the robber's current clique guarded too. Capture follows. Thus G is two-cop-win, a contradiction.

## 4. Complement 2-joins

Suppose H has a 2-join with the notation of Section 3. Fix a 3-coloring of H (the clique partition of G) and use (C1),(C2).

For attachment A, exactly one of A1,A2 is stable in H, and the other has an edge and no isolated vertices in its own induced graph. Edges on both sides would give a K4; and any cross pair a1,a2 must have a common H-neighbor, necessarily in A1 or A2. Both stable, or an isolated vertex on the nonstable side, is impossible. The stable side is monochromatic (complete to an opposite edge); the nonstable side uses both remaining colors. Moreover each of these two colors occurs in W on the nonstable side: choose a vertex of the other nonstable color and any vertex of the stable attachment, then (C1) forces a common H-neighbor of the desired color in W, necessarily on the nonstable side. The same holds for B.

Two facts suffice.

**(i)** At most one of C1,C2 is nonempty (otherwise a cross pair has no common H-neighbor). If ci belongs to Ci and Ai is stable of color p, then ci has an H-neighbor in Ai: use the common-neighbor property for ci and any vertex of the opposite Aj. Thus ci has color different from p. Choose a vertex of Aj of the third color and apply (C1); the common H-neighbor must be in Wp intersect Ai. So each stable attachment on side i contains a W vertex if Ci is nonempty.

**(ii)** Suppose Ai is stable of color p, Aj nonstable, and Ai contains a W vertex a. For either remaining color q, take a W vertex w in Aj of that color. Its H-neighborhood into the third W (color r) cannot be contained in a's neighborhood there, by (C2) applied in both directions. But a is H-complete to Aj, and the only cross neighbors of w lie in Ai (color p). Thus w has an H-neighbor of color r in W intersect (Bj union Cj). Exchange q,r. If Cj is empty, Bj must contain both non-p colors, so is nonstable, and its stable counterpart Bi has color p.

If A1,B1 are both stable, C1 cannot be empty, because otherwise a pair a in A1, b in B1 has no common H-neighbor. Hence C1 nonempty and C2 empty. By (i) W meets both stable attachments; by (ii) they have the same color p. Now X2=A2 union B2 contains no color-p vertex. Choose two W vertices of different non-p colors, one from A2 and one from B2; (C1) requires a common W neighbor of color p. It cannot be in X2 and cannot be in X1 (no vertex there is adjacent across the cut to both attachment types). Contradiction.

Otherwise up to symmetry A1 and B2 are stable, A2 and B1 nonstable. If C1 nonempty, then C2 empty, (i) supplies a W vertex in A1 and (ii) forces B2 nonstable, contradiction. Likewise C2 nonempty impossible. Both C empty. By (ii) neither A1 nor B2 can contain a W vertex. Let their colors be p,q. If p=q, Wp is empty, since both nonstable attachments avoid p. If p differs from q, choose W vertex of color p in B1 and W vertex of color q in A2, possible by the first paragraph. Their common W-neighbor must be in A1 or B2 because these are the only possible common H-neighbors across the cut. Neither contains W, contradiction.

This excludes complement 2-joins.

## 5. Balanced skew partitions

A balanced skew partition (A,B) has G[A] disconnected, H[B] disconnected, and no induced odd-length G path of length at least three with endpoints in B and interior in A (there is also a dual antipath restriction, which is not needed). The connected components of H[B] are the anticomponents of G[B]; distinct ones are G-complete to each other.

### 5.1 Clique components are catchable

If D is a clique component of G[A], any position with one cop in each of two G-complete parts B',B'' partitioning B and the robber in D is winning for the cops. Indeed both cops guard B, so the robber stays in D. By connectivity some y in B has a neighbor d in D; suppose y lies in B''. Choose x in B' maximizing |N_G(x) intersect D|. Both cops can move to x,y by swapping across the complete join. B remains guarded, so the robber remains in D. For any b in B' nonadjacent to x, their neighborhoods in D are nested: otherwise exclusive neighbors d1,d2 in the clique D produce an induced length-three path x-d1-d2-b, forbidden by balance. By maximality N_D(b) subseteq N_D(x). If the robber r is still safe in D, it is nonadjacent to x, hence has no neighbor in B' nonadjacent to x. Now keep x stationary and move y into D at d. The robber cannot safely stay in D, enter B'', enter B' at a neighbor of x, or enter B' at a nonneighbor of x. The other components of A are anticomplete to D. Capture follows.

If all components of A are cliques, initialize one cop in each of two nonempty complete-joined parts of B; any surviving robber starts in some clique component, and the above wins.

Because alpha(A)<=3 and A is disconnected, the only other possibility is exactly two components, a clique D and a connected nonclique E with alpha(E)=2. We now treat that case.

### 5.2 No singleton anticomponents

For any two nonadjacent vertices b,b' in B, N_D(b),N_D(b') are nested by the same forbidden-path argument. For a fixed anticomponent T of B choose b in T maximizing |N_D(b)|. If D0=D minus N_D(b) is nonempty, delete D0 and retract it onto b, fixing all remaining vertices. This is a reflexive graph homomorphism: a remaining neighbor of any d in D0 in D belongs to N_D(b); no vertex of E is adjacent to d; and any remaining neighbor z in B must be adjacent to b, since otherwise z is in T and N_D(z) subseteq N_D(b) by nesting and maximality, contrary to d-z. Also b itself has no neighbor in D0. The image is a connected proper induced subgraph G', hence two-cop-win.

Play on G' against the projected robber. Capture of the shadow is either actual, or occurs at b with the robber in D0. In the latter case keep one cop at b permanently: all possible exits from D0 are adjacent to b. The other walks into D0 and captures (D0 is a clique). This contradicts minimality. Therefore every anticomponent of B contains a vertex G-complete to D.

If an anticomponent is a singleton {b}, then b is complete to B minus {b} and to D. Deleting all of D and retracting it onto b is again a reflexive homomorphism (D has no neighbors in E), with connected proper induced image. The same shadow-capture argument (indeed b now guards D itself) contradicts minimality. Thus every anticomponent is nontrivial.

### 5.3 Colors on B

In H, D is complete to E, and H[E] has an edge. In every 3-coloring D is monochromatic, say color 0, and E uses colors 1 and 2, both nonempty. Let L=K1 intersect E and R=K2 intersect E. Both are cliques.

No color-1 vertex and color-2 vertex of B can belong to distinct anticomponents. Otherwise two cops start on such vertices; they guard all of B (distinct anticomponents), and guard L and R (one cop in each respective clique). Any safe robber must start in D, where Section 5.1 wins by partitioning B into two complete-joined parts separating the cops' anticomponents. This contradicts c=3.

If both colors 1 and 2 occurred in B, all their vertices would lie in one anticomponent, by the preceding assertion. Every other anticomponent (at least one exists) would contain only color 0, hence be a singleton, impossible. Thus B omits at least one of colors 1,2. Relabel so it omits color 1. Since there are no singleton anticomponents, B uses both colors 0 and 2, and each vertex of B has a nonneighbor in B of the other color (in H[B] every component is nontrivial).

Now W1 is contained in L. Since D is anticomplete to E and every W0 vertex has a neighbor in W1, W0 is contained in B intersect K0.

We claim W2 is contained in R. Otherwise choose w2 in W2 intersect B. For any w0 in W0, if w0 and w2 are nonadjacent in G, their neighborhoods in the clique L are nested by balance (exclusive neighbors would induce a forbidden odd path through L). Their neighborhoods in W1 subseteq L are then nested, contradicting (C2) in one direction. Hence w2 is adjacent to all W0, contradicting (C1). This proves the claim.

Finally take w0 in W0, which is nonempty. Its anticomponent in B is nontrivial; hence it has a G-nonneighbor b2 in B of color 2. By the strengthened (C2), with r=w0, target W1 and arbitrary guard b2 in K2, choose x in W1 adjacent to w0 but nonadjacent to b2. For any y in W2 nonadjacent to w0, y belongs to R, so it is adjacent to b2 (same clique K2). If x-y were an edge, w0-x-y-b2 would be an induced length-three path: its three potential chords w0-y, w0-b2, x-b2 are all absent. The path has endpoints in B and interior in A, violating balance. Thus x has no neighbor in W2 outside N_G(w0). But (C2) applied to r=x, target W2, guard w0 says exactly that such a neighbor exists. Contradiction.

This eliminates balanced skew partitions.

## 6. Conclusion

A minimum-order connected perfect counterexample is Berge, and by Chudnovsky's decomposition theorem it falls into one of the five basic classes, admits a direct or complement proper 2-join, or has a balanced skew partition. Sections 2–5 exclude every case. Hence every connected perfect graph of independence number three is two-cop-win. This resolves the original problem affirmatively at author level.

The bound is attained by C6 (perfect, independence number three, cop number two). The proof also gives f(3)=2 in the notation of Problem 5.2 (maximum cop number at fixed independence number in perfect connected graphs), but does not determine f(k) for all k.

**Review scope:** verify especially strengthened (C2) for arbitrary guards, the retraction/confinement arguments, complement 2-join color constraints, and the final skew-partition reduction. Chudnovsky's decomposition theorem is an external established theorem; we do not claim to have formalized it. The local game-core lemmas have related Lean verification in the cubic-order dossier, but this entire theorem is not Lean-verified. No independent review or final priority clearance is implied by this manuscript.
