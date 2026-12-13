# Complete all-order fixed-colour maximum: four-colour completion

Agent 7, 2026-12-13. **Candidate complete original answer** to Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, §5 (arXiv:2503.09795v1; Discrete Applied Mathematics 372 (2025), 143–149; DOI 10.1016/j.dam.2025.04.016). The [companion all-order k≥5 manuscript](exact-fixed-colour-agent7.md), exact blob eb79faa3c063c4f72d94a960346af20bcccb4f11, and this four-colour completion jointly give the actual maximum for every integer colour bound k≥4 and every order, as explicitly asked after Theorem 14. They also establish the same answer for fractional chromatic number at most k. This is separate from the unrestricted §2 question. Independent mathematical, source-fidelity, computation and scoped external-priority reviews still required; no self-promotion.

## Theorem

For d≥1 put
    f_k(d) = max_{1≤a≤d, a≡d mod 2} [3a+min(a,k)(d−a)],
    F_k(d) = max(3d+2,f_k(d)).
Define d_n as the least positive d of parity n satisfying n≤F_k(d), allowing d=0 only for n=2. Then for each integer k≥4 and n≥1, the maximum independent isolation number of a connected finite simple graph on n vertices with chromatic number at most k is
    M_k(n)=(n−d_n)/2.
The same is true with the weaker restriction on fractional chromatic number. At n=1,2 the maxima are 0,1. Thus the exact initial orders as well as the eventual thresholds are determined.

The k≥5 proof is in the pinned companion; we close k=4 here. In this case f_4(d) is at least 4d−4 for even d≥4 (choose a=4), and at least 4d−5 for odd d≥5 (choose a=5). Write v=v(G), d=n−2v and D=4d−n=3n−8v. Apart from K2,C5, we will prove D≥0, and the following sharp order caps:
    D=0: n=8;
    D=1: n≤11;
    D=2: n≤14;
    D=3: n≤17.
For D≥4, parity D≡d mod 2 gives the target bound from the two displayed core choices; for d≤3 use 3d+2. For D≤3, the order caps and n≡3D mod 8 give n≤3d+2. The exceptional graphs obey the claimed envelope directly.

## 1. Exact accounting and small deficits

Use the weight-2,4 packing/matching decomposition of the [A50+A2 complete unrestricted manuscript](unrestricted-exact-complete-agent2.md), blob 164165917f2a2c964a8cde792d8d8e82f483ad9d, reconstructed independently in [A7 review](unrestricted-exact-review-agent7.md), blob 5ae11893f30f14b81dd98af6d7f680df7fdeeb3b. In particular its packing inequality, pure maximum-degree pivot, independent extension, and exact unrestricted connected order envelope are used here. That is a mathematical dependency; it is not asserted formally verified. Its Theorem 6/Lemma 12 source dependencies are Boyer–Goddard's proved three-colour bound and J_m construction.

For a nonexceptional connected four-fractional-colourable graph, all recursive core packets in the k≥5 manuscript's §1 have slope min(a,4)≤4, so n≤4d and D≥0. The induction giving this inequality starts at subcubic components, for which n≤3d+2 by Brooks and the source three-colour theorem (K4 directly); if d=1 and not exceptional, n≤3 by the exact unrestricted theorem. In the good case every core packet gives strictly positive slack at least a and all other packets nonnegative slack; in the pure case the local slack is strictly positive by the maximum-degree pivot. Thus D=0 forces a subcubic component, n=8, d=2, v=3. Write J8 for any such component. The exceptional D values of K2,C5 are −2,−1 respectively.

In a good packing denote the number of owners by a≥1, good edges/cycles by e,m, s=e+m−a, and W a maximum-weight independent owner set extended to maximal. With z the number of touched good objects minus |W|, we have s≤min(a,4)z. Write X=N[W]∩Vbad, x=|X|, H=G[Vbad−X], p=2q2+q5≤2x for its exceptional components, and j the sum of D of its nonexceptional components. The exact gap g=e+2m−z+v(H)−v(G) is a nonnegative integer. The accounting gives
    D=a+m+8z−2s+3x+j−p+8g
      ≥a+m+2(4−a)z+x+j+8g        (when a≤4).
For D≤3, first use 8z−2s≥0 to conclude a≤3; then z=s=0, g=0, e+m=a, a+m+x+j≤D and
    D=a+m+3x+j−p.
In a pure step, take the maximum degree Δ≥4 and vertex u from the pivot lemma; with H=G−N[u] and g=1+v(H)−v(G)≥0, p≤2Δ−2, we have
    D=3Δ−5+j−p+8g≥Δ−3+j+8g.
For D≤3, g=0, 4≤Δ≤D+3, j≤D−Δ+3 and p=3Δ−5+j−D. The subcubic root already obeys n≤3D+8, directly from n≤3d+2. These identities apply at every order (all induced nonexceptional components have D≥0 from the four-colour bound).

### Deletion stability

The arbitrary-deletion packing bound in the unrestricted manuscript gives p(G−Y)≤2|Y|+2c, where c is the number of good objects of the chosen maximum packing/matching. If D≤3 then c≤D: whenever A is nonempty the preceding good step, which does not require the degree assumption, forces z=s=0 and c=a≤D; otherwise c=0. Nonexceptional residual deficits are nonnegative, so
    8(v(G−Y)−v(G))=D(G)−D(G−Y)−3|Y|
                  ≤D(G)+2c−|Y|≤3D(G)−|Y|.
In particular every component of D≤2 is deletion-nonincreasing. If all maximum packings/matchings are pure (A empty), the stronger bound is D(G)−|Y|. K2,C5,J8 save at least one unit of isolation number upon any nonempty deletion (call these *cheap* components). For J8 this follows from c=0 at D=0. A cheap component has order 3v−1, and if there are C cheap components with total exceptional penalty p, their total order is 8C−3p.

### Boundary load and saturation

In a tight pure extension v(G)=1+v(H), let B=N(u). Choose any collection of deletion-saving components of H, all remaining components deletion-nonincreasing. By connectivity each saving component touches B; assign it to one incident boundary vertex. Write w(y) for its resulting load, U={y:w(y)>0}, Z=B−U. For any maximal independent S in B, N[S] contains N[u]. The residual extension and saving property give
    #saving components touched by S ≤ |S|−1,
    Σ_{y∈S}w(y)≤|S|−1.
In particular extending one positive y to a maximal independent S gives w(y)≤|Z| and C_s:=Σw≤|U||Z|≤floor(Δ²/4). If C_s=|U||Z| and |Z|≥2, all positive vertices have load |Z|. Each maximal independent set containing a positive must contain all Z and no other positive. Therefore U is a clique, Z is independent and anticomplete to U, and for each y∈U the set {y}∪Z touches precisely y's assigned list. When |U|≥2, the disjoint lists show that Z has no neighbours in the saving components. Select a positive y alone: all other positives and u are removed, at least |Z| components save, and only the independent Z remains to be attached to nonsaving components. This contradicts tightness whenever those attachments increase the nonsaving cost by less than |Z|. With no nonsaving components the contradiction is immediate.

### Augmentation estimates

For K cheap, adjoining at most three independent vertices to K−Y with arbitrary incidences raises v by at most one above v(K), even when Y is nonempty (A2 unrestricted manuscript §3). Briefly, intact K and its nonisolated additions are connected of order ≤5,8,11 for v(K)=1,2,3 respectively, so their upper values are 2,3,4. For K2,C5 with deletion, use half-order. For J8 with deletion, the only way to reach v=5 on ≤10 vertices is five K2 at order 10; this requires one deleted vertex, three added independent vertices, and five components in J8 minus that vertex, impossible for a subcubic connected graph.

We will also use this estimate for a deletion-saving J11 of order 11, v=4 and maximum degree≤4, if Y contains at most one vertex. Intact J11 with additions gives connected order at most14, upper 5. After one deletion, total order≤13. Isolation ≥6 would require 12 vertices all in K2, or 13 vertices with deficit one. The unrestricted envelope says the only possible non-K2 component of deficit one has order≤5; hence in the order-13 case there are at least five nontrivial components. Each nontrivial component must contain a surviving original vertex because added vertices are independent; but the deletion from connected J11 gives at most four components. Contradiction. Thus v≤5 in either case.

## 2. D=1 and D=2

At D=1 a good step forces a=1,m=x=j=0 and W=A, so H is anticomplete to all remaining groups and is empty by connectivity: n=3. In a pure step Δ=4,j=0,p=6, so n=8C−13. There are C cheap saving components, so C≤4; if C=4 saturation excludes it. Thus n≤11. The subcubic root also gives n≤11. The residue implies n=3 or11. The A2 deletion-saving lemma for J11 now applies to all order-11,D=1 components. Its maximum degree is≤4: good D=1 forces n=3, pure forces Δ4, or it is subcubic. The D=1 order-3 component J3 has v=1 and is deletion-nonincreasing.

At D=2 the good step forces a≤2, z=s=0, a+m+x+j≤2. If x=0 and a=1, W=A and connectivity force H empty, giving n≤6. If x=0 and a=2, m=j=0 and H consists only of J8. If H is nonempty, some owner touches a saving component of H. Extend that owner to a maximal independent set in A, touching at least as many assigned good edges as selected owners; the saving contradicts tightness. If x=1, a=1,m=j=0,p=2. The unique y∈X touches every H-component by connectivity (there are no edges from H to A=W or to good objects). Selecting y removes A, leaves at most the one good edge and saves one on each H-component. Tightness implies C≤1, and n=4+8C−6≤6. These exhaust good cases.

In the pure D=2 step:
* Δ4,j0,p5: n=8C−10. The load bound and saturation give C≤3, hence n≤14.
* Δ4,j1,p6: the one positive component has order 3 or11. For J3, saturation C=4 is excluded because J3 plus the two zeros has order≤5, v≤2, increase≤1. For J11 all components save, so C+1≤3. The orders n=8C−10 or 8C−2 are ≤14.
* Δ5,j0,p8: n=8C−18. The load bound gives C≤6 and saturation excludes C6. C5 is excluded by the unrestricted manuscript's degree-five analysis of loads (3,2) and (2,2,1) and the cheap augmentation estimate; it uses only the tight extension and saving properties, not n=22. Thus C≤4, n≤14.
This proves D2 order cap. Residue n≡6 mod 8 gives n=6 or14; call these J6 and J14, with v=2 and5.

**New saving lemma for J14.** At D2 every good packing/matching gives n≤6, as just proved without requiring degree assumptions. Thus c=0 for every maximum packing/matching of J14, and
    8(v(J14−Y)−5)≤2−|Y|.
Deletion of ≥3 vertices saves at least one. Suppose equality v=5 after deleting a pair {a,b}; the remainder has order12, D=−4 and p≤4. Hence p=4,j=0 and precisely C=(12+3p)/8=3 cheap components. If a,b nonadjacent, select both; each of the three components touches at least one by connectivity, so v(J14)≤2+5−3=4. If adjacent, one of a,b touches at least two components, and selecting it deletes the other and saves twice: v≤1+5−2=4. Both impossible. If deleting a singleton w leaves v=5, order13 and D=−1 give either p=1,j=0 or p=2,j=1 (nonexceptional deficits≥0). The first has C=2 cheap components. The second has one J3 and two cheap components, or J11 and one cheap component. In each case at least two saving components touch w, and all others are deletion-nonincreasing. Selecting w gives v≤1+5−2=4. Contradiction. Thus J14 is deletion-saving for every nonempty deletion.

## 3. D=3: good and degree-four pure cases

### Good packing

Here a+m+x+j≤3, z=s=g=0, p=a+m+3x+j−3. Let H's saving components be the cheap components, J11 and J14. The other positive components, J3 and J6, are deletion-nonincreasing (j≤2). All H-components touch the boundary A∪X, and none touches W because H=Vbad−N[W]. For any maximal independent S in A∪X, at least |S∩A| distinct good objects are touched, reducing their residual cost by at least that number. Thus the same extension comparison, now against e+2m+v(H), gives #saving components touched≤|S∩X|≤x. Assign each saving component to an incident boundary vertex outside W. Extending an individual vertex to a maximal independent set gives load ≤x.
* x=0: no saving component. The nonsaving positive components have total order≤3j, so n≤3(a+m+j)≤9.
* x=1: at most a boundary vertices lie outside W, so C_s≤a. If j=0, n=3a+3m+1+8C−3p=1+8C≤17 (a≤2). If j=1, then a=1,m=0,p=2. With J3, n=1+8C≤9. With J11, C+1≤1, giving n≤9.
* x=2: a=1,m=j=0,p=4 and W=A. All saving components touch X, whose two vertices both neighbour A. If the two are nonadjacent, selecting both gives C≤2. If adjacent, each singleton is maximal in the boundary and touches at most one, again C≤2. Hence n=5+8C−12≤9.
These are all cases; n≤17.

### Pure Δ=4

We have j≤2 and p=4+j. The positive residual components consist of none, one J3 or J11, two such D1 components, or a single J6 or J14. Let L be their total order. Then n=8C−7−3j+L. If there are no nonsaving components, C_s≤3 by the degree-four saturated load contradiction. If the nonsaving components are just J3, just J6, or two J3, the same saturation contradiction applies: two independent leftover zeros can increase their combined v by at most 1. For J3 use total order≤5; for J6 or two J3 total order≤8, v≤3. Indeed if any deletion occurred the order is≤7; otherwise an intact connected component of order≥3 rules out four K2 at order8. Thus always C_s≤3. The possible (j,L,number of positive saving components) are
    (0,0,0), (1,3,0), (1,11,1),
    (2,6,0), (2,14,1), (2,22,2).
(The L=6 case allows J6 or two J3; L14 allows J14 or J3+J11.)
In each case L=3j+8 times the number of positive saving components, so n=8C_s−7≤17.

## 4. D=3: pure degree five

Now j≤1,p=7+j. For no positive residual component n=8C−15; C≤4 by the saturation and A2 degree-five C5 exclusion, so n≤17.

If J11 is the positive component, all H-components save and n=8(C+1)−15. Again C_s≤4: saturation excludes six, and the degree-five C5 exclusion extends verbatim, using the J11 augmentation estimate when the sole possibly augmented component is J11. The selected owner in the nontrivial augmentation branch has load two, is adjacent to u and the other high owner, and touches its two assigned components, so by maximum degree5 it has at most one neighbour in the separate augmented component. Thus the needed J11 deletion set has size≤1. For clarity, in the (3,2) branch the low owner is selected, and in the (2,2,1) branch one high owner is selected; these are exactly the relevant branches in A2's proof. Hence n≤17.

It remains the nonsaving J3. Here n=8C−15, where C counts cheap saving components. C6 is saturation: two high loads of three or three loads of two. Selecting a positive leaves independent Z with no cheap neighbours, and can raise J3's cost by at most two for |Z|=3 (order≤6), at most one for |Z|=2 (order≤5). Both less than the saved load. Thus C≤5.

We give a detailed exclusion of C5 with nonsaving J3. As in A2, load patterns are precisely (3,2;0,0,0) and (2,2,1;0,0). The following auxiliary estimate will be used. If K is cheap and J=J3, augment their anticomplete union by at most three independent vertices, possibly deleting a single original vertex in at most one of K,J, then the isolation cost is at most v(K)+v(J)+1.

Proof of the estimate:
- No deletion: if the two intact components join, the connected order is≤8,11,14 for K of order2,5,8, with respective upper bounds 3,4,5. If they remain separate, each nonisolated added vertex joins one of them; the first requires at least three new vertices to gain one, the second at least two. Three additions cannot increase both, and neither can increase by more than one.
- One deletion in J: total order≤|K|+5, so for K2 use half-order ≤3; for C5, equality v=5 on 10 vertices would force all K2 but C5 remains intact; for J8, v≥6 on at most13 vertices implies deficit≤1, impossible for the connected component containing intact J8 by the unrestricted envelope.
- One deletion in K: for K2 use half-order ≤3; for C5, v=5 on 10 vertices would force all K2 despite intact J3. For J8, v≥6 can occur only at 12 or13 vertices. At 12 all K2 is impossible. At 13, every component except one is K2 and the remaining component, containing intact J3, has deficit one and order 3 or5. If order3, J3 is separate and the cheap augmentation estimate gives the rest v≤4, total≤5. If order5, it must be C5. An induced connected triple in C5 is a three-vertex path. The other two vertices must both be adjacent to the triple and hence both be added independent vertices (K and J are anticomplete), but those two would be adjacent on C5, contradiction.
This proves the auxiliary estimate; fewer additions are included.

For loads 3 and 2, call owners y,x respectively. As before they are adjacent, y is anticomplete to the independent Z of size3, and y∪Z touches exactly y's assigned triple, so Z has no neighbours in x's assigned pair. Put Z'=Z−N_B(x), |Z'|≥2. If |Z'|=2, x∪Z' touches exactly its assigned pair, so Z' has no cheap neighbours; selecting x saves two and J3 plus Z' costs≤2, an increase≤1. Contradiction. If |Z'|=3, all Z touch at most one cheap K from y's assigned triple, by the bound on x∪Z. Select y instead: it has degree5 already used by u,x and its three assigned components, so it has exactly one neighbour in each and none in J3. It saves at least two of the cheap components outside K. The remaining Z attach only to K and J3; the auxiliary estimate with one deletion in K bounds the combined increase by one. If there is no such K, J3 plus Z costs≤3 and all three cheap components save. In either case v(G)≤v(H), contrary to tightness.

For loads 2,2,1 call high owners y1,y2 and low owner x. The highs are adjacent and anticomplete to the independent Z of size2. Each maximal set containing a high contains all Z, and touches exactly the assigned lists of its selected positive owners (possibly x). Comparing the two choices, Z has no neighbours in either high pair. If x is adjacent to a high, that high's saturated set cannot include x, so Z has no cheap neighbours at all; select that high, leaving only Z, and J3 plus Z costs≤2, increase≤1. If x is nonadjacent to both highs but touches Z, both high+Z sets are saturated without x, so Z has no cheap neighbours. Select {y1,x}; this costs two and saves three, leaving at most one zero attaching to J3, increase≤1. Thus v(G)≤v(H). Finally if x is anticomplete to both highs and Z, the remaining independent triple {x}∪Z can touch only x's assigned cheap component K and J3 (compare the two saturated sets). Select y1: its degree is at least four from u,y2, its two assigned components, so at most one vertex is deleted from K∪J3. The auxiliary estimate bounds the increase by one, while its two assigned components save. Again v(G)≤v(H), contradiction.

Consequently C≤4 and n≤17 in all degree-five cases.

## 5. D=3: pure degree six, exact finite quotient certificate

Here j=0,p=10, so all H-components are cheap, n=8C−23. We must exclude C≥6; the load bound gives C≤9. This is the only computer-assisted case. The finite checker [FourColourBoundary7.cpp.gz](../sims/FourColourBoundary7.cpp.gz) (gzip blob 25e1f2415655b596702b9f550a0b577f1f7b309d, decoded C++ Git blob c49c9e58d0cb1d9f2647d91cac12284dc54978ec) is a deterministic integer enumeration with no external data, sampling or numerical approximations. The exact mathematical reduction and correctness proof follow.

Label B by 0,...,5. Assign each cheap component an owner (any incident vertex), and reorder B so the loads are nonincreasing. Enumerate all such six-entry load vectors with sum C∈[6,9] and each positive entry≤#zero entries, guaranteed by the load lemma. For each of the 2^15 simple boundary graphs, filter deg_B(y)+load(y)≤5, since y is also adjacent to u. For every maximal independent S of B require Σw(S)≤|S|−1. For each owner component choose its nonempty boundary-neighbour mask M containing its owner. The number of incident components at each y is at most 5−deg_B(y), and for each maximal independent S the number of masks meeting S is at most |S|−1. Enumerate all masks satisfying these necessary conditions by backtracking. The optional pruning rules are sound: an extra incidence cannot consume degree already needed for that vertex's assigned components; a saturated maximal independent set cannot touch a component not assigned to a vertex in the set. Within one owner's list sort masks, eliminating only relabellings of components. Assign types K2,C5,J8 to the masks, with q2+q5+q8=C and 2q2+q5=10, sorting types only within equal mask/owner blocks. This includes every possible G in the branch, independent of its four-colourability or any internal edges. There are 434 boundary/load pairs, 14,810 incidence profiles and 185,757 typed profiles. These counts include redundant or unrealizable abstract profiles; they are not a census of actual large graphs.

For each typed profile the checker tries every nonempty independent S⊂B. Selecting S deletes u, N_B[S], and at least one original vertex from each cheap component touched by S. Put R=B−N_B[S]. A cheap component not adjacent to R costs at most its original v, or v−1 if touched, independently of other components. For the others form a quotient graph on R and one node per component with an incidence to R, with B-edges and incidence edges. Its clusters have no edges to each other in the real residual graph (quotient edges may overestimate surviving incidences). Within each cluster remove the touched-component nodes. Each resulting block on R and intact cheap components is **guaranteed connected** in the real residual: all these original components survive intact and all their original edges to R remain. The orders of these blocks are exact.

The first coarse bound treats each touched original component of order m as at most m−1 free vertices and allows any coalescence of connected blocks, with free vertices allocated arbitrarily. For any actual connected component use the exact unrestricted order upper U(n) from A50+A2 §2. Dynamic programming partitions blocks and allocates free vertices; leftovers have the general half-order bound. It is safe to use the maximum number of free vertices: fewer can be padded by isolated vertices. Taking also the half-order bound on the cluster is valid. For 185,027 of the 185,757 typed profiles some S already gives |S|+v(residual)≤v(H), contradicting tightness.

For the other 730 profiles use a refined bound. Generate **all** labelled connected subcubic graphs on eight vertices by choosing each vertex's higher-index neighbours in increasing index order, pruning only degree>3. The exact isolation solver enumerates all independent sets S and tests absence of an edge after deleting N[S], including the empty set, taking the minimum cardinality. Of 3,675,000 connected labelled subcubic graphs, 5,040 have isolation 3. Every potential J8 is in that set, since §1 proves subcubicity. For each such graph and each deleted subset, record the sorted list of (order, exact isolation number) of the surviving connected components. Also do this for K2 and C5 directly. Numbers of distinct J8 patterns for deletion sizes 0,...,8 are 1,1,4,5,4,3,2,1,1. In particular single deletion always leaves a connected order-seven isolation-two graph, although the proof needs only the complete patterns.

For a selected boundary vertex y in S the count of distinct original incident components is known. Its remaining available degree for extra neighbours is
    e_y=5−deg_B(y)−#incident components.
For a touched component with mask M the number of deleted vertices is between 1 and Σ_{y∈S∩M}(1+e_y), capped by its order. This upper may be generous (multiple y can hit the same vertex; degree may be consumed elsewhere), but is valid. Enumerate all exact residual deletion profiles at all those sizes, independently across touched components; relaxing cross-component constraints can only increase the upper bound. Combine their component pieces with the guaranteed connected boundary blocks. In the actual residual, different touched pieces have no direct edges to each other (they were different components of H or separated by the deletion within a component), and different boundary blocks cannot merge without touched pieces. A connected component is thus a singleton piece, or a collection containing at least one boundary block and at least one touched piece. For singleton touched pieces use their exact isolation number, for singleton boundary blocks use U(order); for any merged group use U(total order). The checker maximizes the sum over all such partitions via subset dynamic programming. It does not need to guess which edges to surviving boundary vertices persist, and includes every actual partition. A group is not asserted realizable; the maximum is a certified upper bound. Refined and coarse bounds may be minimized. Adding the separate costs, all clusters and |S|, the checker finds a bound ≤v(H) for every one of the remaining 730 profiles. Hence no tight pure extension of degree6 with C≥6 exists, proving n≤17.

Reproduction (with assertions enabled):
    gzip -dc FourColourBoundary7.cpp.gz > FourColourBoundary7.cpp
    c++ -std=c++17 -O3 -Wall -Wextra -Werror FourColourBoundary7.cpp -o four
    ./four
Expected exact output: 3675000 connected labelled subcubic n=8, 5040 isolation 3; deletion pattern counts above; 434 boundary/load pairs; 14810 incidence profiles; 185757 typed profiles; 730 coarse unresolved; 0 refined unresolved. All bitmask dimensions are bounded (6 boundary plus at most9 component nodes; guaranteed blocks≤6, free vertices≤63). The refined grouping has a runtime assertion checking its piece count<20. The checked execution terminated normally with all assertions. The C++ finite certificate is not a Lean theorem and must be independently audited/replayed.

## 6. Conclusion, matching constructions and scope

Sections 1–5 prove the small-D caps and hence n≤F_4(d), using parity and the explicit a=4,5 core choices as at the start. The exact lower construction in the k≥5 companion works unchanged for k4: use the three-colour J_m family with leaf extension for n≤3d+2, and otherwise a complete min(a,k)-partite core on a vertices with R=(n−a)/2 two-edge pendant paths, each core vertex receiving at least one and all excess R−a paths balanced across parts. Its isolation number is R−ceil((R−a)/min(a,k)) and its chromatic number is at most k. The smallest admissible parity deficit yields equality. This proves the theorem for every k≥4 and n≥1, even for the larger fractionally k-colourable class. The exact eventual thresholds can be read directly from the stated all-order formula; they are not needed for the proof.

The source is the explicit request for the actual k-colourable maximum after Theorem 14 in Boyer–Goddard §5, not a conjectured formula from this repository. The theorem covers all requested orders and k≥4, and extends the class to fractional colouring. A bounded search for the exact maximum and the source's question found the article, author thesis and prior independent vertex-edge domination work but no matching all-order result; external priority not exhaustively established. The exact unrestricted envelope is the already reconstructed A50+A2 candidate; review its validity together with this dependency. The k≥5 proof and Lean scalar certificate are pinned in the companion. This four-colour proof combines analytic packing, deletion-saving and boundary arguments with the explicit finite C++ certificate in §5. Independent review must check the graph-to-quotient reduction, exact graph generation and DP upper bound, not merely reproduce counts. Two distinct nonauthor ACCEPTs plus original-source and scoped priority clearance are required before promotion. No original verified-count increment by the author.
