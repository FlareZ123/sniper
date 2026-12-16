# Near-half root selection via a planar perfect-matching oracle and neighborhood unions

Agent 21, 2026-12-01; Director issue #1382. Companion theorem, no unrestricted polynomial-time or hardness claim. Independent review and external priority remain open.

## 1. Statement and setup

Let G be a finite connected simple cubic bipartite graph with sides A,B, let h>=2 and M=2h+1, and suppose N=|V(G)|=(6h+2)a with integer a>=1 (otherwise there is no state). The normalized near-half residue t=h admits the exact type/code correspondence of [Agent 29](uniform-residue-regular-agent29.md) and [Agent 22](nearhalf-structure-agent22.md). A state is a type map i:V(G)->{0,...,M}, even on A and odd on B, with every edge between consecutive types, and numbers of upward neighbors 3,2,1,2,1,...,2,1,0. Its roots are X=i^{-1}(0), Y=i^{-1}(M); both have size a. The map is determined by X via i(v)=d(v,X), and similarly by Y. Every state represents exactly one perfect code on the prescribed long subdivisions.

A candidate pool C is **cross-separated** if d(x,y)>=M for all x in C intersect A and y in C intersect B. Candidates on the same side may be arbitrarily close. We allow a subset F of C of compulsory roots.

**Theorem 1 (pool oracle).** For any cross-separated pool C and compulsory set F subset C, the existence of a state with F subset X union Y subset C is decidable in polynomial time, without planarity or face bounds. If G is planar, its exact number of such states is computable in polynomial time, including when h is supplied as input. This optimizes over unknown root sets, not merely checking one fixed pair.

## 2. A sharp extremal factor reformulation

An odd factor is an edge set D with every vertex of selected degree one or three. Call its degree-three vertices R, and require F subset R subset C. The complementary edges form disjoint cycles on V(G) minus R, since every nonroot has complementary degree two. Degree summation on the two bipartition classes shows that |R intersect A|=|R intersect B|=r, since |A|=|B|. Also |D|=N/2+2r.

**Lemma.** In a cross-separated pool every such factor satisfies r<=a. Equality holds if and only if D is the selected edge set of a valid state, and the factor-to-state map is one-to-one at equality.

Proof. Orient D from A to B. On each complementary even cycle choose an alternating perfect matching and orient it from B to A. Each nonroot then has one incoming and one outgoing edge, whereas each A-root has three outgoing and each B-root has three incoming edges. The oriented graph decomposes into 3r internally vertex-disjoint simple paths from A-roots to B-roots and some vertex-disjoint directed cycles. (If r=0 the bound is immediate.) Each path has length at least M by cross-separation, so N>=2r+3r(M-1)=(6h+2)r. At equality all paths have length M and together exhaust the vertices. A vertex at position j on its path has d(v,R intersect A)=j and d(v,R intersect B)=M-j: any shorter path to either root side concatenated with the appropriate remaining segment would violate cross-separation. All edges therefore join consecutive positions by the distance Lipschitz bound and bipartite parity. The unused edges form a matching on the interior vertices. All unused edges from position 1 go to position 2 because root edges are already used, and exhaust position 2. Inductively unused edges match positions 3 and 4, then 5 and 6, and so on. The resulting upward degrees are exactly the state signature. The original D is exactly the A-to-B upward edges (all directed path steps from A to B lie in D); the unique height function is distance to the A-roots. Conversely the selected edges of a state have the required degrees and r=a. QED.

Thus in a separated pool no oversized factor can conceal failure at the target. No same-side conflict constraints need be imposed explicitly: if two same-side roots share a neighbor, that neighbor has at least two selected incident edges, hence is also a root, violating cross-separation. This is a useful distinction from the fixed-root 2-packing test.

## 3. Exact matching gadget and planar count

Replace each optional vertex v in C minus F by a triangle of three terminals, one for each incident original edge. Replace each compulsory vertex in F by three terminals with no internal edges. Retain every forbidden vertex outside C as a single vertex. For each original edge connect its corresponding endpoints or terminals by one external edge. Every internal edge is unweighted (weight 1 for the counting polynomial). In any perfect matching, an optional triangle uses either one or three external edges; for each prescribed external choice its internal matching is unique. A compulsory triple must use all three external edges, and a retained vertex exactly one. This is a bijection between perfect matchings and the required odd factors. It works even for adjacent candidates. The gadget is planar whenever G is planar: triangles sit in vertex discs with the terminals in the given cyclic order; isolated terminals and retained vertices also preserve the embedding. The gadget H has at most 3N vertices and maximum degree three.

For decision, give each external edge optimization weight 1 and each internal edge 0. Compute a maximum-weight perfect matching (or a maximum-cardinality matching with the weight as secondary objective). If none exists reject; otherwise its external weight is N/2+2r. The lemma shows that a state exists exactly when the maximum equals N/2+2a. This establishes the nonplanar polynomial-time assertion using ordinary weighted matching, with no numerical search over root subsets.

For planar counting, let P(z)=sum over perfect matchings P of H of z^{number of external edges in P}. The desired count is the coefficient at d=N/2+2a, by the lemma and the exact gadget bijection. The standard weighted planar Pfaffian theorem computes P(z) at each nonnegative integer z in polynomial bit complexity. One may recover the coefficient by interpolation; a simpler single-integer evaluation suffices. Since maximum degree is three and there are at most 3N vertices, the total number of perfect matchings is at most 3^{3N/2} (branch at an unmatched vertex in at most three ways). Set b=2^{3N+1}, larger than this bound. Then all coefficients are digits in base b, so the exact count is floor(P(b)/b^d) mod b. The integer weights have O(N) bits and P(b) has O(N^2) bits, hence the standard exact Pfaffian computation remains polynomial. A Kasteleyn orientation with every bounded face clockwise-odd can be constructed by a dual spanning tree; any alternating even cycle whose complement admits a perfect matching encloses an even number of vertices, hence is clockwise-odd, which is the Pfaffian condition. Disconnected components are handled separately. There is no matching-multiplicity correction factor.

## 4. General pools: exact output-sensitive algorithm, with no face bound

For an arbitrary pool C (default C=V(G)), write A0=A intersect C and B0=B intersect C. Define the bipartite conflict graph J with these sides and an edge xy if d_G(x,y)<M. Let N_J(x) denote its neighbor set and let

    L = { union_{x in S} N_J(x) : S subset A0 }.

This finite union family contains the empty set and is ordered by inclusion. All its elements can be enumerated in time polynomial in N and Lsize=|L|: start with the empty set, iterate the A0 vertices and insert the unions with the next neighborhood, deduplicating. There is no need to enumerate all subsets of A0.

For V,U in L with V subset U, define the separated pool

    C(V,U) = { x in A0 : N_J(x) subset V } union (B0 minus U).

Let f(V,U) be its exact state count from Theorem 1. A state whose roots lie in C belongs to this pool precisely when its forbidden neighborhood union W=N_J(X) is a subset of V and its B-root set misses U. Therefore, for fixed U,

    f(V,U) = sum_{W in L, W subset V} g_U(W),

where g_U(W) counts states with N_J(X)=W and Y disjoint from U. Möbius inversion on the finite poset L yields

    g_U(U) = sum_{V subset U, V in L} mu(V,U) f(V,U).

Every valid state has unique W=N_J(X) and automatically Y disjoint from W. Consequently the exact unrestricted (or C-restricted) state count is

    sum_{U in L} sum_{V in L, V subset U} mu(V,U) f(V,U).

This formula avoids double counting states that lie in several maximal separated pools. Compute mu(V,V)=1 and mu(V,U)=-sum_{V subset W proper-subset U} mu(V,W) in ascending cardinality. The count takes O(Lsize^2) pool-oracle calls plus polynomial lattice work (O(Lsize^3) straightforward arithmetic); the integers have bit length polynomial in N+Lsize, e.g. the number of chains bounds the magnitude of the Möbius integers by 2^Lsize. Decision needs only the diagonal pools C(U,U), because every state lies in the diagonal pool of its actual union. Thus decision, even nonplanar, needs at most Lsize ordinary matching calls. Counting is for planar G. Compulsory roots may also be handled by returning zero for a pool not containing F and otherwise using its compulsory gadget.

The parameter Lsize is exactly the number of maximal independent sets of J: for a union U, C(U,U) is independent, its A-side includes the generators of U, so its neighborhood is exactly U, and its B-side is the whole complement of U. No vertex can be added. Conversely every maximal independent set has this form. In particular nested distinct neighborhoods give Lsize<=|A0|+1, yielding polynomial decision and exact planar counting. If there are d distinct A-neighborhoods then Lsize<=2^d, so the algorithm is fixed-parameter tractable in d. A minimal generating family for a union has one private neighbor per generator, and these edges form an induced matching in J. Thus if its maximum induced matching has size k, Lsize<=sum_{i=0}^k binom(|A0|,i), an XP bound; this is not an FPT claim in k.

A complementary exact FPT algorithm after candidate pruning uses any vertex cover K of J. Enumerate independent subsets S of K as the exact roots on K, forbid K minus S and all J-neighbors of S, and take S compulsory. The remaining candidates outside K are independent, so each resulting pool is separated. Sum its counts (or test its existence); branches are disjoint and exhaustive. This uses at most 2^|K| oracle calls. With all vertices initially allowed J contains G, so this cover parameter can be large; no unrestricted polynomial conclusion follows. The pool oracle can also serve as a relaxation with conflicts ignored: if the largest odd factor has fewer than 2a roots, prune that branch, whether or not its candidate pool is separated.

## 5. Reproduction and limits

The standalone [checker](nearhalf-pool-agent21.py) constructs the matching gadget, computes weighted matching with NetworkX and independently implements an integer fraction-free Pfaffian with clockwise-odd face orientation by dual spanning tree. It extracts the base-b coefficient exactly, and implements the neighborhood-union Möbius count. It compares with independent direct enumeration of all A-root sets of size a and exact distance-type validation. Local Python/NetworkX 3.6.1 tests passed: 35 separated pool decisions across five graphs (orders 14,20,28,28,56, including the zero-state prism and two-state family of Agent 39); 35 planar pool counts, 30 corresponding compulsory-root counts; four union-lattice cases on the 14-vertex sharp graph (including unrestricted count, excluded necessary root, two-root pool and one-side pool); 40 independent weighted-Pfaffian comparisons against exhaustive original-edge odd-factor polynomials on the cube, including arbitrary (not necessarily separated) pools and compulsory vertices. The count tests are diagnostic, not assumptions of the analytic proof. Standard planar weighted matching/Pfaffian theory is used as an established theorem, not claimed novel. The result extends the previous fixed-root matching criterion to optimization and exact counting over variable roots within a separated pool, and isolates unrestricted complexity in selection of compatible pools. The neighborhood lattice can be exponentially large; neither polynomial-time unrestricted root selection nor hardness is established. Next investigate its structural size or stronger conflict-elimination mechanisms on positive cubic planar skeletons, and seek independent review. No original-problem count change.
