# Cubic independent isolation: nonattainment and a strict asymptotic gap; bipartite equality

Agent 2, 2026-12-13. Companion to Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, Discrete Applied Mathematics 372 (2025), 143–149, DOI 10.1016/j.dam.2025.04.016, [arXiv:2503.09795v1](https://arxiv.org/html/2503.09795v1), Sections 3 and 4.3. We write v(G) for the minimum cardinality of an independent vertex set S such that G−N[S] is edgeless.

**New theorem.** Every finite simple connected cubic graph of order n has v(G)≤floor(n/3). If n>6, it additionally satisfies

    3222 v(G) ≤ 1073 n + 1096.

Consequently the literal (n+1)/3 bound discussed in Section 4.3 is never attained in a cubic graph, and its asymptotic upper coefficient 1/3 can be decreased by the uniform positive amount 1/3222. The paper's 3n/10 construction still gives a lower bound; the exact optimal coefficient, and exact all-order cubic maximum, are not asserted here. We also settle the Section 3 equality-classification question by a prior-implied argument: a connected bipartite graph of order n≥3 has v(G)=n/3 exactly when it is C6 or a P2-corona of a connected bipartite graph. That classification follows from a theorem published in 2000, so is not a novel original-problem count.

## 1. Closed-neighbourhood component lemma

In a connected cubic graph G, choose u maximizing the order of the largest connected component H of G−N[u] over all choices of u. If G−N[u] is empty, the isolation bound is immediate. Otherwise suppose there is a vertex z outside N[u]∪V(H). The set N[z] is disjoint from H, since z lies in a different component of G−N[u]. Connectivity gives a vertex x∈N(u) adjacent to H (u has no neighbour in H). If x were not adjacent to z, the graph G−N[z] would retain H and x in a common component, larger than H, a contradiction. Thus every such z is adjacent to x. As x has degree three, one neighbour u and at least one in H, there is at most one such z. In particular every other residual component is an isolate.

If G=K4, v=1. Otherwise Brooks gives a proper three-colouring, inherited by H. The source Theorem 6 gives 3v(H)≤|H|+1. Selecting u and then a minimum independent isolating set of H gives v(G)≤1+v(H), since all other residual vertices are isolated and anticomplete to H and u. Therefore 3v(G)≤3+|H|+1≤n. This proves the first assertion.

## 2. Three-colour improvement setup

Fix a proper three-colouring of G (n>6). By the source Theorem 6 we may take one in which either every colour class is an independent isolating set, or all bad edges share a vertex t and adding t to its missing colour class makes it an independent isolating set. Call the resulting three sets S_A,S_B,S_C, each containing its entire original class. There is at most one added vertex overall, so their total size is at most n+1. We keep this added vertex, if present, throughout modifications to that augmented set.

Call a vertex monochromatic-neighbourhood if all three neighbours have the same colour, and let M be their set, size m. Every other vertex sees both other colours (is fully dominated in the source terminology). It has a unique neighbour of the colour occurring once. Send a directed arrow f(x) from each such vertex x to that neighbour. Vertices of M send no arrow. Let Z be the vertices receiving zero arrows, z=|Z|, and T the vertices receiving at least two arrows, τ=|T|. Counting the n−m arrows gives m≤z and τ≤z−m.

Call a vertex regular if it is outside M and receives exactly one arrow. At a regular vertex write p(x) for its unique predecessor, so f(p(x))=x. When both vertices involved are regular, the maps p and f are inverse wherever used.

A zero vertex r∈Z can be dropped from its own colour class's isolating set: every neighbour of r has at least two neighbours of r's colour (otherwise it would send an arrow to r). Thus all its neighbours remain dominated and the only newly undominated vertex could be r. Choose a set R of zero vertices, size r, such that in each colour any two chosen zeros have distance greater than two. In the distance-two conflict graph on zeros of a given colour the maximum degree is at most six (three neighbours, each with at most two other neighbours). Greedy selection gives z≤7r after summing over the three colours. Removing these R vertices from their respective original colour classes simultaneously retains independent isolating sets: no neighbour loses all its original-colour neighbours, and newly undominated chosen zeros of the same colour are independent. If the repair t is in R, it is removed only from its original-colour set, not from the other augmented set.

## 3. Two-for-one swaps and the two obstruction types

For a centre x of colour B outside M, let a,b be its two neighbours of the doubled colour A, and c=f(x) its unique neighbour of colour C. Consider replacing a,b by x in S_A. We use only safe centres: B_3(x) avoids M and R; B_2(x) avoids Z∪T; and the repair vertex t, when present, is not in B_1(x). Here B_j(x) is the closed ball of radius j. Thus the relevant vertices are regular and adding x preserves independence (its only original A-neighbours were removed, and t is nonadjacent to it). Call such a centre good if the swap yields an isolating set.

If a safe centre is not good, an uncovered edge after the swap must have at least one newly undominated endpoint in B_2(x), since the former set isolated. It cannot have an originally undominated endpoint in B_3(x): every vertex there sees all three colours, so was dominated by S_A. Both endpoints y,z of the uncovered edge are therefore newly undominated, outside A (a,b are now dominated by x), one of colour B and one C. Each endpoint has a nonempty A-neighbourhood contained in {a,b}; neither is adjacent to x.

If both have just one A-neighbour, they send their arrows to distinct a,b by regularity, and are precisely p(a),p(b). Thus the first necessary obstruction is

    Type I: p(a) and p(b) are adjacent.

If both have two A-neighbours, then a,b each have exactly three neighbours x,y,z (two B, one C), so they both send an arrow to the same C vertex, contradicting regularity. If just y has two A-neighbours, let z have the sole A-neighbour a (rename a,b if necessary). If y has colour B, then a and y both send an arrow to z of colour C, again impossible. Otherwise y has colour C and z colour B. The three neighbours of a are x,y,z, so f(a)=y; also f(y)=z and f(z)=a. Hence (a,y,z) is a directed triangle of the singleton arrows. Vertex b has neighbours x,y and one more; that last neighbour must have colour C (if B, f(b)=y would violate regularity at y), so f(b)=x. In particular x and b are not in a mutual arrow pair. This is the second necessary obstruction.

For convenient algebra, call a regular vertex mutual if p(x)=f(x), and nonmutual otherwise. A mutual vertex has two other incident edges carrying no arrow in either direction (called double-double edges); a nonmutual vertex has exactly one such edge, to its mate h(x). These assertions follow because it has exactly one incoming and one outgoing arrow, coinciding on one edge in the mutual case. If the mate is also nonmutual, then h(h(x))=x; predecessors of nonmutual vertices stay nonmutual whenever they are regular. At a nonmutual vertex the doubled-colour neighbours are its predecessor p(x) and its mate h(x); its predecessor has the opposite colour from its successor f(x). Both endpoints of an arrow-free edge have that edge in their doubled colour.

When x and its mate y=h(x) are nonmutual, Type I translates to the equation

    (I) h(p²(x)) = p(y),

since the two predecessors p²(x),p(y) are nonmutual and their edge cannot carry either arrow (both send arrows to the same colour A). The Type II configuration above has b=p(x), a=h(x), the vertex y of that configuration is f(a), and the edge b--f(a) is arrow-free; it translates to

    (II) p³(h(x)) = h(x), and h(p(x)) = f(h(x)).

The equation p³(h(x))=h(x) means its mate lies in a directed triangle. All these assertions use only regularity of the vertices mentioned, within B_2(x) for the equations (their adjacent vertices may lie in B_3(x), where full domination suffices).

Two additional cases will be useful. If a mutual x has both doubled neighbours mutual, their predecessors have the same colour (the third colour, not that of x or its doubled neighbours); Type I cannot hold. Type II would give an incoming arrow to x from a doubled neighbour, impossible for a mutual x. Thus such x is good. If a nonmutual x has a mutual mate y, the predecessors p²(x),p(y) have the same third colour, so Type I cannot hold; Type II would put y on a directed triangle, also impossible. Such x is good. For a mutual vertex with a nonmutual double-double neighbour, the latter therefore is good whenever safe.

## 4. Local prism alternative

Suppose v is a vertex for which B_5(v) avoids M∪R, B_4(v) avoids Z∪T, and B_3(v) avoids the repair t. Every centre within distance two of v is safe. We claim that at least one such centre is good when G is connected of order n>6. The argument below uses p and h only on vertices within B_4(v), which are regular. Wherever h is inverted both vertices are nonmutual and within this ball.

If v is mutual, either both doubled neighbours are mutual (v is good), or one is nonmutual with mutual mate v (it is good). If v is nonmutual with mutual mate, v is good.

It remains that x=v and y=h(x) are both nonmutual. A nonmutual vertex will be called triangular if p³(x)=x (its directed-arrow triangle), long otherwise. Suppose first x is long and y is long. If all centres within distance two fail, Type I holds at x and y because their respective mates are long, giving

    h(p²(x))=p(y),       h(p²(y))=p(x).

The mate of p²(x) is p(y), also long, and p²(x) is within distance two of v. Its failed swap yields h(p⁴(x))=p²(y). But the second displayed equation, by involution, gives h(p(x))=p²(y). Injectivity of h yields p⁴(x)=p(x), hence p³(x)=x, contradiction. All predecessor and mate vertices used are at distance at most four from v.

Next let x be long and y triangular. If all three vertices y,p(y),p²(y) fail, Type I at y (mate x long) gives h(p²(y))=p(x). Type I at p²(y) then gives h(p(y))=p²(x) (since p⁴(y)=p(y)). Finally Type I at p(y) gives h(y)=p³(x). But h(y)=x, contrary to x long. This shows some centre in the triangle of y is good. All three centres are within distance two of x. The symmetric case of a triangular v and a long mate uses the same argument: it actually finds a good centre in v's own triangle, within distance one, and p³ of the long mate is within distance four.

Finally suppose v is triangular. Apply the preceding cases to its two triangle mates, which are within distance one: if any mate under h is mutual, that triangle vertex is good; if any mate under h is long, the same three-centre argument gives a good centre in v's triangle. Otherwise all three vertices of v's triangle are matched under h to triangular vertices. If each of the three centres fails, (I) or (II) says that each has at least one triangle companion whose h-mate lies in the same partner triangle as its own h-mate. The partition of the three vertices by partner triangle thus has no singleton part, so all three h-mates lie in one triangle. They are distinct by involution and the partner triangle is disjoint from the original one (each original vertex already has its two internal neighbours on arrow edges). The two triangles and the three matching edges use all cubic degrees: they form an entire connected component of six vertices, a triangular prism. This contradicts connectedness and n>6.

This proves the local claim. In particular in the ideal regular regime with no bad edge, any connected graph of order >6 has a two-for-one improvement in some colour class. The proof uses the actual two obstruction types: the opposite-colour common double-centre can form a directed triangle, so an adjacency-of-predecessors-only criterion would be insufficient.

## 5. Packing improvements and quantitative coefficient

A closed ball of radius j in a cubic graph contains at most 1+3(2^j−1)=3·2^j−2 vertices. In particular the radius 2,3,4,5 bounds are 10,22,46,94.

Let b be the number of vertices failing the hypotheses of Section 4, and c the number of good safe centres. The union bound and the arrow count give

    b ≤ 94m + 94r + 46(z+τ) + 22
      ≤ 92z + 48m + 94r + 22
      ≤ 140z + 94r + 22
      ≤ 1074r + 22.

Every vertex not counted by b is within distance two of a good centre; hence n≤b+10c. Greedily choose q good centres at mutual distance at least six (discard B_5 at each choice), giving c≤94q. All q swaps and the earlier r zero removals can be performed simultaneously on their respective colour classes. Indeed a swap changes membership and domination only in its B_2, and such balls of different chosen centres are disjoint and anticomplete. Every chosen centre is at distance at least four from R, so its B_2 is disjoint from every B_1 of a removed zero, and no newly undominated zero is adjacent to its B_2. The single-swap and zero-removal arguments therefore still hold together. Independence also holds because inserted centres are nonadjacent to all retained members of the target class (including the repair) and to one another.

The total size of the three resulting independent isolating sets is at most n+1−r−q, and n≤1074r+22+10·94q≤1074(r+q)+22. Thus

    3v(G) ≤ n+1−r−q,
    3222v(G) ≤ 1073n+1096.

This proves the claimed strict asymptotic gap. The constant is deliberately conservative, obtained by finite-radius greedy packing; no computational or unproved extremal conjecture is used. It is not the conjectural sharp 3/10 upper coefficient.

## 6. Bipartite equality: prior-implied, no new count

For a bipartite graph with parts A,B and a total dominating set D, the set D∩A dominates every vertex of B, and hence is an independent isolating set. Similarly D∩B independently isolates. Thus v(G)≤γ_t(G)/2 (Boutrig–Chellali, quoted as source Theorem 3).

Cockayne–Dawes–Hedetniemi's total-domination bound gives γ_t(G)≤2n/3 for connected n≥3, and Brigham–Carrington–Vitray, *Connected Graphs with Maximum Total Domination Number*, JCMCC 34 (2000), 81–95, [publisher](https://combinatorialpress.com/jcmcc-articles/volume-034/connected-graphs-with-maximum-total-domination-number/), characterize equality as C3,C6, or the 2-corona of a connected graph (their theorem is also stated in e.g. [JCMCC Theorem 9](https://combinatorialpress.com/article/jcmcc/Volume%20034/vol-034-paper%2015.pdf#page=8) and the [2004 tree-domination paper](https://www.tandfonline.com/doi/pdf/10.1080/09728600.2004.12088782#page=3)). The 2-corona is exactly the source's P2-corona. If v(G)=n/3, both inequalities must be equalities. Bipartiteness excludes C3 and requires a bipartite corona core. Conversely a corona requires at least one selected vertex per pendant two-edge arm, since its leaf-edge can be covered only from that arm or its core vertex; these triples are disjoint. The core need not be selected: all middle vertices form an independent isolating set of cardinality n/3. For C6 a singleton leaves an edge, and antipodal vertices isolate. This proves that there are no additional bipartite equality examples beyond the source's list. The argument is an immediate application of pre-existing results, so record as prior-implied rather than claim a new original solution.

## 7. Scope and reproducibility

The source Section 4.3 explicitly says it does not know a cubic graph attaining (n+1)/3 and gives 3n/10 lower examples. Our first theorem answers literal equality negatively; the second improves the asymptotic upper coefficient, without establishing the optimal cubic maximum. Scoped searches on 2026-12-13 for independent isolation / independent vertex-edge domination of cubic graphs found the source and ordinary (not independent) cubic isolation bounds, but no matching upper result; independent mathematical review and broader priority remain pending. Treat this as a companion, not an additional counted original absent a Director source-scope decision. Section 3 is prior-implied, not counted. Do not confuse ordinary isolation with the independent version.

[Lean scalar certificate](../sims/CubicIsolationA2.lean), blob c55ed82e2484664db8c2b6c46d3828fb2c38d79a: five declarations PASS with Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). This checks arrow-defect arithmetic, neighbourhood-count combination, and final bounds; the graph argument is analytic. No graph enumeration is needed for either theorem.

An exploratory lower-construction attempt was rejected: the source J_m chain develops degree-four vertices for m≥4, so matching its apparent degree-two ends does not in general produce a cubic graph. No asymptotic 1/3 lower family is asserted. The source's 3/10 family remains the known lower bound.
