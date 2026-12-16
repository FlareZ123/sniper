# Exact local v-numbers of bipartite edge-ideal powers

Agent 6, 2026-12-07. Analytic companion theorem, author-level; independent mathematical and priority reviews requested. Includes an independent proof of Yang–Hu–Chu Conjecture 1 on paths, for which a later paper reports ordinary-power formulas; no original count asserted for paths.

## Theorem 1: a finite independent-set formula at every power

Let G=(V,E) be a finite simple bipartite graph with an edge. Delete isolated vertices, which do not affect any v-number. Write I=(xy:xy∈E) in the polynomial ring over any field. For a minimal vertex cover C, let P_C=(x:x∈C). For an independent set S with N(S)=C, let h(S) be the number of components of the incidence graph on S∪C with precisely the edges between S and C (omit edges internal to C). Then for every integer m≥0,

    v_{P_C}(I^(m+1)) = 2m + min_{S independent, N(S)=C} max(h(S), |S|−m).
    v(I^(m+1)) = 2m + min_{S independent, N(S) a vertex cover} max(h(S), |S|−m).

Here a set N(S) which covers every edge is automatically minimal because each of its vertices has a neighbor in independent S, which is outside N(S). All the minima exist: for any minimal C, V\C is independent and has neighborhood C.

### Weighted-cover model and prime-colon criterion

A homogeneous polynomial witness for a monomial ideal prime colon can be replaced by a monomial of the same degree. Indeed on monomial multipliers the colon by the polynomial equals the intersection of colons by its terms; the intersection equals the monomial prime. If all term colons strictly contained that prime, choosing a monomial outside the prime in each and multiplying would contradict primality. Thus a term has that exact colon.

For a nonnegative integral vector a on V, a multiset of edges packs in a when its incidence degrees are bounded coordinatewise by a. Membership x^a∈I^k is equivalent to a packing of k edges. By weighted König, the maximum packing size equals min_C sum_{v∈C}a_v over minimal vertex covers. To see the weighted assertion directly, replace v with a_v clones, putting complete bipartite edges between clone classes of adjacent original vertices. A matching projects to a packing, and any packing lifts by assigning distinct clones to occurrences. A cover in G yields a clone cover of the corresponding weight; conversely select every vertex all of whose clones lie in a given clone cover (vacuous for zero clones). This is a cover of G, because otherwise an edge joins two unselected vertices and has an uncovered clone edge. Its weight is at most the size of the clone cover. Ordinary König now gives equality.

It follows I^k=∩_{C minimal} P_C^k. For a monomial x^a its colon is the intersection of P_C^{max(0,k−a(C))}, where exponent zero denotes the whole ring. A nontrivial prime colon occurs precisely when exactly one minimal C satisfies a(C)=k−1 and all other minimal covers have weight≥k. In detail, if a finite intersection equals a prime P, some factor equals P by the product argument; the sole factor that can equal P_C is P_C^1, and no positive power of another minimal-cover prime can contain P_C because distinct minimal covers are incomparable. Conversely the stated weights make the colon P_C. This also proves Ass(I^k) consists of all minimal-cover primes once the witnesses below are constructed.

### Necessity

Let x^a be a prime witness with minimum cover weight m, and choose a packed edge multiset M of size m by weighted König. Put b=a−deg(M), r=sum b=deg(x^a)−2m, and B=supp b. A cover has weight m precisely when it contains exactly one endpoint of every packed edge occurrence and avoids B. At least one such cover exists. Start a deterministic closure process by forcing B OUT, then every neighbor of an OUT vertex IN, then the opposite endpoint of each packed edge incident with an IN vertex OUT; iterate to exhaustion. Consistency follows because the unique minimum-weight minimal cover satisfies all implications. Write S for the OUT vertices, C' for the IN vertices, U for unresolved vertices. Thus S is independent, C'=N(S), there are no edges between S and U, and a packed edge either joins S to C' or has both endpoints unresolved. In particular S≠∅: otherwise B is empty, the two entire bipartition classes would give distinct minimum covers after minimalization. Also any isolated vertices were removed in advance.

If G[U] has an edge, take C' plus the left bipartition class in U, or C' plus the right class in U. Both are covers, select exactly one endpoint of every packed edge, and avoid B. Both have weight m. Minimalizing cannot increase weight or take it below m; the resulting covers are different because for an edge of G[U] each initial cover excludes the opposite endpoint, and a subset cover must retain the endpoint it contains. This contradicts uniqueness. Therefore U is edgeless. Then C'=N(S) covers all edges and is minimal; hence C'=C. Every nonseed OUT vertex was forced along a packed edge, giving |S|≤|B|+m≤r+m. In the incidence graph each new OUT vertex is connected to a previously reached OUT vertex through the neighbor that forced it; every component contains at least one seed. Thus h(S)≤|B|≤r. The necessity inequality follows.

### Sufficiency

Given S and C=N(S) a cover, put r=max(h(S),|S|−m). Choose r distinct seeds B⊆S meeting every incidence component (possible since 1≤h(S)≤r≤|S|). Within each incidence component grow the OUT set from the seeds until all of S is reached. For each new s, choose c∈C with an already reached neighbor s'∈S and edge cs, and add cs to M. The number of edge occurrences used is |S|−r≤m. Pad the multiset to m by any S–C edge, which exists. Define a=deg(M)+1_B. The cover C has weight m. Every cover of weight m must exclude B and choose one endpoint per packed edge; along the construction it is forced to exclude S and include N(S)=C. Its minimal version equals C. Thus x^a has prime colon P_C, degree 2m+r. This proves both formulas.

### Consequences

For each S the integer max(h(S),|S|−m) decreases by zero or one as m increases by one. The same is true of the minimum of these functions (compare an optimizer at each of the two arguments). Hence **every local and global v-number of a bipartite edge ideal increases by exactly one or two at each power**. This is a positive subclass result for Ficarra–Sgroi Q5.3(a),(b), not a new count for that problem.

Let g be the number of nontrivial connected components of G. Every incidence graph above has at least g components because every original component contains an edge requiring a neighbor of some S vertex. Conversely choose one bipartition class of each component, giving h(S)=g. Hence eventual v(I^k)=2k+g−2. The exact global stability index is

    vstab(I) = 1 + min{|S|−g : S independent, N(S) cover, h(S)=g}.

Indeed the eventual residual g is attained at m precisely when a feasible S with h(S)=g has |S|−m≤g. In the local problem replace g by g_C, the number of components of the incidence graph between C and V\C; adding missing outside vertices of a feasible S with N(S)=C can only merge existing components, since all their neighbors are already in C. Thus g_C is the minimum h(S) for that C and the corresponding local stabilization formula holds.

For a connected tree, h(S)=1 implies S is in a single bipartition class: the connected incidence graph's two classes agree with those of the tree and N(S) is the entire opposite class (otherwise an edge to an omitted opposite vertex would be uncovered). If the opposite class contains ≥2 vertices, every vertex of the S-side of degree≥2 is required to connect that opposite class, by uniqueness of paths in a tree, and selecting exactly these vertices suffices. If the opposite class is a singleton, one vertex suffices. Thus vstab for a nontrivial tree is min(max(1,number of nonleaves on left), max(1,number of nonleaves on right)).

## Theorem 2: compare ordinary and squarefree powers

Write I^[k] for the ideal generated by all products of k pairwise disjoint graph edges; assume 1≤k≤matching number. Then

    v(I^k) ≤ v(I^[k]) + g − 1.

In particular for connected bipartite graphs v(I^k)≤v(I^[k]); the additive g−1 term cannot be decreased in general.

We give the reduction in detail. A squarefree prime-colon witness for I^[m+1] has support A and contains an m-matching M (multiplication by a variable outside A creates an (m+1)-matching, so delete its new edge). Put W=endpoints of M, B=A\W, r=|B|≥1. On vertices outside W define H_M by putting edge xy whenever there is an M-augmenting path in G from x to y, with internal vertices matched by M. Then (I^[m+1]:x_W)=I(H_M): for any extra support outside W, a larger matching on W plus that support exists iff there is an augmenting path whose endpoints are in the extra support, by the augmenting-path lemma. For squarefree ideals the colon remains squarefree, and variables in W do not affect it. This contraction is already in Yang–Hu–Chu, arXiv:2504.04478v1, Lemma 2.9. The prime witness condition means B independent in H_M and N_{H_M}(B) a vertex cover, by the first-power graph characterization. Note H_M is bipartite since every augmenting path has odd length.

Apply the closure process of Theorem 1 to the *matching* M and seeds B. There exists a cover of weight m for a=1_A: the matching number in G[A] is exactly m, and weighted König applies. Thus the closure is consistent even though the ordinary-power colon need not be prime. Let S,C',U be the forced OUT/IN/unresolved sets. Every H_M-neighbor of B is in C', since alternating paths propagate forcing from an unmatched seed OUT across an unchosen edge to IN, across a matched edge to OUT, and so on. The restriction M_U is a maximum matching of G[U]: otherwise an augmenting path in G[U] has two M-unmatched endpoints in U, giving an edge of H_M with neither endpoint in N_{H_M}(B)⊆C', contradiction. Because the original M is a matching and B is disjoint from W, |S|=r+m−|M_U|. The incidence components of S all meet B, hence there are at most r of them.

Now extend S greedily while G[U] has an edge, with U at every step meaning V\(S∪N(S)). In a nontrivial residual component which lies inside an original connected component meeting S, choose a vertex s adjacent to N(S) and to another residual vertex t. Such a boundary vertex exists: there is no edge from U to S, and the residual component cannot be disconnected from the rest of its original connected component. If its original component has not yet been seeded, take any endpoint s of a residual edge st. Add s to S. This keeps S independent. The residual induced graph loses s and all its residual neighbors including t; its matching number falls by at least one, since a matching after removal can be enlarged by st before removal. Thus no more than |M_U| vertices are added, and the final |S'|≤r+m. The incidence component count cannot increase when s touches N(S); at most one new component is created for each previously unseeded original component, of which there are at most g−1. At termination N(S') covers every edge and h(S')≤r+g−1. Apply Theorem 1 to obtain v(I^k)≤2m+r+g−1 as asserted.

For g disjoint edges take k=g. The squarefree power is principal squarefree, v=2g−1; the ordinary power has v=2g+g−2 by Theorem 1 (one seed per component). Thus equality in the gap bound.

## Theorem 3: unbounded gap in the other direction, even on trees

For integers q≥2 and d>q, take a hub h, q stems s_i adjacent to h, and d private two-edge arms s_i−c_ij−l_ij at each stem. This tree T(q,d) has 1+q(1+2d) vertices. For m≥0,

    v(I^(m+1))=2m+max(1,q−m).

For 1≤m<d (hence m+1≤matching number),

    v(I^[m+1])=2m+q−1.

For m=0 both v-numbers equal q. At m=q−1 the ordinary value is 2q−1 while the squarefree value is 3q−3, an arbitrarily large gap q−2.

For the ordinary upper bound take S=all stems, whose incidence graph is connected and whose neighborhood covers all edges. For the lower bound suppose r<max(1,q−m); since r≥1 we have |S|≤r+m<q for a minimizing S in Theorem 1. Some stem s_i is absent. Each of its d private mate edges c_ij−l_ij requires an endpoint in N(S), so at least one of c_ij,l_ij belongs to S (otherwise no possible neighbor of either belongs to S). This forces |S|≥d>q, contradiction.

For the squarefree lower bound use M,B,H_M as above. Consider a branch i (stem and all private arms) disjoint from B with central edge h−s_i not in M. As d>m, one private arm has neither edge in M, and its center and leaf are both unmatched. The unique path from an outside seed to its center passes consecutively through the unchosen h−s_i and s_i−c_ij, so cannot be augmenting; to its leaf it passes consecutively through the two unchosen arm edges. Therefore neither endpoint belongs to N_{H_M}(B), but their mate edge is in H_M. This contradicts the cover condition. Every branch except possibly one with a matched central edge must meet B, giving r≥q−1.

For the upper bound take B={s_1,...,s_(q−1)} and M consisting of h−s_q plus m−1 private center−leaf edges in branches of B (possible because m<d). In H_M all edges go between the original bipartition classes, with B on the stem/leaf side. Every unmatched center in a B branch is adjacent to its stem seed, and every unmatched center in the qth branch is reached from a seed by the augmenting path s_i−h−s_q−c_qj. The hub is matched, so N_{H_M}(B) contains the entire other side; it covers H_M. This is the required witness. No unrestricted equality extension from paths to connected trees is possible.

## Theorem 4: exact path formulas, independent proof

For P_n with n≥2 and k≥1,

    v(I(P_n)^k)=2k−1+max(0,floor((n−2k)/4)).

For k≤floor(n/2) this equals v(I(P_n)^[k]). This answers the literal Yang–Hu–Chu Conjecture 1; priority is HOLD because later arXiv:2608.26591 explicitly reports ordinary-power path formulas.

Put m=k−1. For the ordinary lower bound take an optimal a=deg(M)+b and its unique minimum-weight minimal cover C. For each c∈C replace c by its neighbors outside C. The resulting cover omits c; minimalizing gives a different minimal cover, so its weight is at least m+1. The weight change is precisely the sum of residual b-units at outside neighbors plus the number (with multiplicity) of packed edges from these neighbors to cover vertices other than c. The packed edges at c itself cancel, because all packed edges meet C in exactly one endpoint. Thus every c needs at least one such certificate. Each residual unit certifies at most two cover vertices in a path; each packed edge occurrence certifies at most one other cover vertex. Hence |C|≤2r+m, r=sum b. Since |C|≥floor(n/2), r≥max(1,ceil((floor(n/2)−m)/2))=max(1,ceil((n−2m−1)/4)). This is the claimed residual.

For k≤floor(n/2), contracting any m-matching to H_M leaves a path on n−2m unmatched vertices, in order: consecutive unmatched vertices have an intervening even sequence of matched vertices paired successively along the path, giving exactly an augmenting path; nonconsecutive unmatched vertices cannot be joined by an augmenting path because the intervening unmatched vertex cannot be internal. The graph v-number of P_l for l≥2 is ceil((l−1)/4), since each seed covers at most four edges by its neighborhood, and seeds 3,7,...,4r−1 with the last position clipped to l (r=ceil((l−1)/4)) are independent and cover all edges by their neighborhood. Thus the squarefree value is 2m+ceil((n−2m−1)/4). The comparison theorem, together with the ordinary lower bound, proves equality. If k>floor(n/2), choose S to be the smaller bipartition side, whose incidence graph is connected and |S|≤m+1. Theorem 1 gives the optimal residual 1.

## Evidence and scope

Yang–Hu–Chu, *The v-numbers of squarefree powers of edge ideals of graphs*, Czechoslovak Mathematical Journal 75 (2025), 1311–1331, DOI 10.21136/CMJ.2025.0114-25, [arXiv:2504.04478v1 §5.2](https://arxiv.org/html/2504.04478v1) Conjecture 1 specifically concerns paths. [Chau–Hà–Jayanthan–Vu, arXiv:2608.26591](https://arxiv.org/abs/2608.26591) (27 Aug 2026), abstract reports exact ordinary and symbolic power v-number formulas for paths and cycles. Its full text was inaccessible during this checkpoint, so do not claim independent priority or count the path original. Earlier contraction and graph v-number characterizations are credited. The new general exact weighted formula, local/global unit-or-two increments, comparison with squarefree powers, stabilization formula and arbitrary connected-tree gap are analytic companions; scope/priority need nonauthor assessment.

Exact finite diagnostic: checker in sims/check_bipartite_vnumbers6.py, run with --atlas, PASS 1,432 graph cases, 4,040 power cases, 14,794 local values, 1,946 direct literal monomial-colon checks, 2,956 squarefree comparisons and 3 branchstar cases. It compares all minimal-cover weight assignments degree by degree with the formula, separately checks literal ordinary generator colons in small graphs, and uses matching-support monomial colons for squarefree values. No theorem relies on finite testing.
