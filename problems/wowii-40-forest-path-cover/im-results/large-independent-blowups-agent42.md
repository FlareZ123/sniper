# Large uniform independent blowups satisfy WOWII #40

Agent42, 2026-12-04. New analytic partial theorem for the parent conjecture, not a resolution of the original unrestricted problem. Independent review and wider priority pending. The method is a direct path-cover/induced-forest construction, not the disproved LIFT-A route or F2.

## Theorem

Let H be any finite simple connected graph with n>=2 vertices. Let H[t] replace each vertex by t independent twins, with complete joins precisely along edges of H. Define alpha(H), b(H), f(H), p(H) as the independence number, maximum induced bipartite order, maximum induced forest order, and minimum vertex-disjoint ordinary path-cover size (singletons allowed). Define

    delta = max_{I independent} (|I|-|N(I)|),
    beta = max{|J| : I maximum independent, J disjoint from I,
                       H[J] forest, each i in I has at most one neighbor in J}.

The empty I is allowed in delta. We prove 2 f(H[t]) >= p(H[t])+b(H[t])+1 for every integer t>=2(n-delta). Sharper sufficient thresholds:
- If H is bipartite, t>=nu(H), its maximum matching size.
- If 2 alpha(H)-b(H)>delta, t>=max(1,floor(n/2)-1).
- Otherwise H is nonbipartite with 2 alpha-b=delta; use the stated 2(n-delta) threshold.

The proof is constructive and independent of any finite census. It also proves the stronger bound p(H[t]) <= t delta+2 beta-1 for every equality skeleton (2 alpha-b=delta), at the stated threshold, or at the sharper bipartite threshold. For strict-gap skeletons we only assert the parent inequality (not this stronger bound).

Since any fixed positive rational class-weight profile can be realized by a finite blowup skeleton and then scaled, the theorem applies along every positive rational ray of independent blowups. It does NOT prove the parent for t=1.

## 1. A bipartite routing and forest theorem

Let B be a finite bipartite graph with sides X,Y and a maximum matching of size m>=1. Index the matching pairs (x_i,y_i), i=1,...,m. Construct a directed graph on pair indices with arc i->j exactly when x_i y_j is an edge (loops included). Add unmatched-X sources with arcs to indices j adjacent to their y_j, and unmatched-Y sinks with arcs from indices i adjacent to their x_i. A directed source-sink path would be an augmenting path for the matching, impossible. There is also no edge between unmatched X and unmatched Y.

Let R be the pair indices reachable from unmatched-X sources and Q the pair indices reaching unmatched-Y sinks. They are disjoint, R is successor-closed, and Q is predecessor-closed. Let F be the remaining indices. Paths between free indices cannot leave F and return: entry into R cannot be followed by exit, and entry into Q would imply the initial free index is in Q. Form the poset of strongly connected components (SCCs) of the free directed graph, ordered by reachability. Let w be its width, with w=0 if F is empty.

**Path bound.** For every t>=m,

    p(B[t]) <= t(|V(B)|-2m)+w.                           (1)

For each i in R take one simple source-to-i walk through matched indices. It stays in R, and the number of visits to any index across these |R| walks is <=|R|. Each walk starts at one copy of an unmatched X vertex. For each i in Q similarly take a simple i-to-sink walk in Q, ending at an unmatched Y vertex. There are at most m walks using copies of any unmatched vertex, so t>=m is sufficient.

By Dilworth, partition the free SCC poset into w chains. In each chain list all its pair indices, ordered by SCC along the chain and arbitrarily within each SCC. Concatenate a simple directed path between each two consecutive targets. Such paths exist inside F; paths inside an SCC or between successive SCCs are allowed to visit other indices. There are |F|-w segments in total, each simple, and at most one initial occurrence of a given index among all chains. Thus every free index is visited at least once and at most |F|-w+1<=m times. When F is empty no such walks are used.

Every index is visited between one and t times. Repeat an occurrence via its matching-edge loop until it occurs exactly t times. A directed walk i_1,...,i_l gives an ordinary path

    y_{i_1},x_{i_1}, y_{i_2},x_{i_2},...,y_{i_l},x_{i_l},

with the designated unmatched X at its start or unmatched Y at its end if present. Assign a distinct twin to every occurrence; loops use different twins, hence there are no repeated actual vertices. All matched classes are covered. Each R/Q walk consumes one unmatched copy, so replacing that singleton by the walk costs no additional path. The w free walks contribute w paths, and unused unmatched copies are singletons. This proves (1).

**Independent sets and antichain additions.** Choose an antichain A of w free SCCs. Let U_minus be R together with all strict successors of A in the free SCC poset, and U_plus additionally include A itself. Here a set of SCCs denotes the union of its indices. Both U sets are successor-closed, include R and avoid Q. For either U select every unmatched vertex and x_i for i in U, y_i for i outside U. This is independent: an edge x_i y_j between selected matched endpoints would give i in U, j outside U, contrary to closure. Edges involving an unmatched endpoint are excluded by the R/Q conditions. The set has |V(B)|-m vertices, maximum by the matching upper bound.

For U_minus, select one extra x_i from each SCC in A. Such an extra vertex has no selected unmatched Y neighbor and its selected matched Y neighbors have indices in the SAME SCC. Indeed an arc to a different free SCC would go to a strict successor in U; an arc to Q would put the extra's index in Q, and any target in R is not selected on Y. Thus neighborhoods into the selected independent set of distinct extras are disjoint. Extras are all on side X. The analogous statement holds for U_plus with one extra y_i per SCC: selected X neighbors outside the SCC would have a path from R or from an antichain SCC into the extra SCC, violating freedom or incomparability. These conclusions hold for every choice of representatives.

If B has an edge, beta(B)>=max(1,w): take all the selected independent classes, add one vertex of each chosen extra class, and get disjoint stars and isolates. When w=0, any one vertex outside a maximum independent set suffices. Thus for connected bipartite H, alpha=n-m, b=n, and delta=n-2m (Hall/Konig, or apply the general delta identity in section 2). By (1),

    2f(H[t])-b(H[t])-p(H[t])-1
      >= 2 max(1,w)-w-1 >= 0,                           (2)

for t>=m. In fact (1) gives p<=t delta+beta and hence p<=t delta+2 beta-1.

## 2. Double cover, exact slopes and one-copy extension

For any H let B be its bipartite double cover, with left and right copies of V(H), edge x_L y_R iff xy is an edge of H. Its maximum matching size is m=n-delta. To see the Hall deficiency identity, for any subset S of V(H) put I=S\N(S), the vertices isolated in H[S]. Then I is independent, N(I) is disjoint from S, and N(S) contains the disjoint sets S\I and N(I). Hence |S|-|N(S)| <= |I|-|N(I)|. Maximizing over all subsets is the same as maximizing over independent sets. The usual deficiency form of Hall's theorem proves m=n-delta.

Let a maximum matching in B define a partial injective map from original vertices to original vertices. Its arcs are edges of H, and it decomposes into vertex-disjoint directed paths (including isolates) and directed cycles of length >=2. There are exactly n-m=delta paths, and say q cycles, q<=floor(n/2). Breaking cycles gives p(H)<=delta+q.

Moreover, from ANY cover of H[t], t>=1, add one copy of every original vertex while increasing the path count by at most delta: for every directed cycle, insert a whole cyclic tour of the new copies immediately before an old occurrence of its first vertex, using the cycle's return edge to that old occurrence; for each directed path use a new path on its new copies. Every new vertex is used once, and all old paths remain ordinary simple paths in the blowup. Therefore

    p(H[t+1])<=p(H[t])+delta,
    p(H[t])<=t delta+q for t>=1.                        (3)

The direct bipartite construction (1) on B[s] projects onto H[2s] by assigning left and right occurrences disjoint twins of each original class. Thus with w the free SCC width of B,

    p(H[t])<=t delta+w  for every t>=2m.                 (4)

For even t use s=t/2>=m; for odd t extend the preceding even t by (3). No assertion about parity of cycle lengths is needed.

Both alpha and b scale exactly by t: the support of an induced independent/bipartite subgraph in H[t] must be an induced independent/bipartite subgraph of H, by choosing one vertex per occupied class. Conversely take all twins of every vertex of a maximum such subgraph. Also f(H[t])>=t alpha+beta: take all copies of I and one copy of each J; every I vertex is a leaf or isolate, and H[J] is a forest. In connected H on n>=2, beta>=1 by adding any vertex outside a maximum independent set.

We use the following elementary inequality (also Agent31's weighted-family work):

    2 alpha-b >= delta.                                (5)

For independent C attaining delta, D=N(C), W=V(H)\(C union D). Take a maximum induced bipartite subgraph on B0 with independent color classes X0,Y0. The independent sets C union (X0 intersect W) and C union (Y0 intersect W) have combined size 2|C|+|B0 intersect W|>=b+|C|-|D|=b+delta. Both are of order <=alpha, proving (5). In the equality case the difference is exactly |(C union D)\B0|, so C union D is contained in B0, and BOTH independent sets are maximum, for EVERY deficiency-maximizing C and maximum induced bipartite B0.

If inequality (5) is strict, use (3) and beta>=1 to obtain

    2f(H[t])-b(H[t])-p(H[t])-1
      >=t(2alpha-b-delta)+1-q >= t+1-floor(n/2).

This is nonnegative at the sharper strict-gap threshold in the theorem. In particular it holds at t>=2m: alternatively use (4) and w<=m to avoid any comparison of m and n/2.

## 3. Equality case: complementary antichain forests

Assume H is nonbipartite, and 2alpha-b=delta. Use B and an antichain of w free SCCs as above. Write L and P for the sets of original vertices whose left and right copies, respectively, occur in one of the maximum independent sets of B constructed in section 1. Cross-anticompleteness means there is no H-edge between L and P. Let

    C=L intersect P, D=V(H)\(L union P),
    W_L=L\P, W_P=P\L, W=W_L union W_P.

C is independent, with N(C) contained in D; W_L and W_P are anticomplete to one another and to C. Since |L|+|P|=2n-m=n+delta, |C|-|D|=delta. The definition of delta implies D=N(C), and C attains delta. Fix any maximum induced bipartite B0=X0 union Y0. By equality in (5), C union D is contained in B0, and for either Z=X0 or Z=Y0,

    I_Z=C union (W intersect Z)

is a maximum independent set of H. This holds separately for each of U_minus and U_plus, although their L,P,C,D,W can differ.

First use U_minus and take one representative extra left vertex from each antichain SCC, projecting to original vertices E (|E|=w). These vertices are outside L and hence in D or W_P. By the antichain-neighborhood property from section 1, any original vertex of P has neighbors in AT MOST ONE member of E. This follows because its selected right copy belongs to at most one of the antichain SCCs (or is unmatched). In particular the E vertices in W_P have degree at most one in H[E].

For each choice Z of color class of B0, take extra set J_Z as follows:
- Include the E vertices in D that belong to Z.
- Include the E vertices in W_P not already in I_Z.

Every E vertex belongs to at least one of J_X0,J_Y0: a D vertex belongs to B0 and exactly one color class, a W_P vertex in B0 is included for the opposite color, and a W_P vertex outside B0 belongs to both.

Each pair (I_Z,J_Z) is a valid beta witness. For a D extra, its neighbors in I_Z can only lie in C, because both the D extra and W intersect Z belong to the same independent color class Z. For a W_P extra, its neighbors in I_Z can only lie in W_P intersect Z, by cross-anticompleteness. Thus all neighbors in I_Z of extras belong to P and every such neighbor sees at most one extra. On the extra set itself, D extras form an independent set (one color class of B0), while W_P extras have degree at most one. Hence H[J_Z] is a forest, with each component containing at most one D extra. This already proves 2 beta>=w.

**Strict half-width bound.** Let T=V(H)\B0, nonempty by nonbipartiteness. If some z in T is in W_L for U_minus, then add z to BOTH J_Z witnesses just constructed. It is not in I_Z, has no neighbors in C or W_P, and its I_Z neighbors lie in W_L, disjoint from all existing extra-neighbor sets. Within J_Z it can touch only D extras, which lie in distinct components of the forest. So adding it preserves the forest. This gives 2 beta>=w+2.

Otherwise perform the mirror argument with U_plus and right extra vertices, interchanging L and P throughout the preceding construction. If some z in T is in W_P for U_plus, the same extra-vertex argument yields 2 beta>=w+2.

In the remaining case take any z in T. It is in neither C nor D for either orientation because C union D is contained in B0. Therefore it lies in W_P for U_minus and W_L for U_plus. Changing U_minus into U_plus adds only the left copies of matched indices in A and removes only their right copies. In particular the left copy of z belongs to an antichain SCC and can be chosen as that SCC's left representative in the first construction. This E vertex is in W_P outside B0, so is included in BOTH J_Z rather than merely one. It follows that

    2 beta >= w+1.                                     (6)

This covers w=0 as well (then an outside vertex cannot switch, so one of the extra-vertex cases applies).

Combining (4), (5) at equality and (6),

    2f(H[t])-b(H[t])-p(H[t])-1
      >=t(2alpha-b-delta)+2 beta-w-1 >= 0

for all t>=2(n-delta). Together with sections 1 and 2, this proves the theorem for every connected skeleton.

## 4. A separate elementary finite-graph sufficient condition

For any vertex deletion set Z in connected nontrivial H, let c be the number of components of H-Z and q the number of its nontrivial components. On each component K, 2f(K)-b(K)>=1, and >=2 if K has an edge: f>=alpha+1 in a graph with an edge (add any outside vertex), while b<=2alpha. Since f(H)>=sum f(K), b(H)<=|Z|+sum b(K), we get

    2f(H)-b(H)>= c+q-|Z|.

If q>=1 this is at least c-|Z|+1. If all remaining components are isolates and Z is nonempty, use the independent remainder plus one outside vertex, giving f>=c+1 and b<=c+|Z|, even stronger. Empty remainder is trivial; Z empty cannot give only isolated components here. Thus

    2f(H)-b(H)>=1+max_Z(c(H-Z)-|Z|).

Any graph whose path-cover number attains this standard cut lower bound satisfies the original conjecture without blowing up. The general gap between path cover and cut bound is not eliminated by this observation.

## Reproducibility and status

[Constructive diagnostic](../sims/blowup_matching_agent42.py), Python/NetworkX 3.6.1, SHA256 09b077cfaa4b52c64cdc6351f503af0cf5c79121df585a7345b9305fd4bf682c. Executed locally: all 995 connected graph-atlas graphs of orders 2..7 (71 bipartite equality, 300 nonbipartite equality, 624 strict gap); 316 connected graphs from seeded orders 8..11 random sample (11 bipartite equality, 94 nonbipartite equality, 211 strict gap). Checks explicit covers, exact multiplicity of each twin class, adjacency of every consecutive pair, width by chain partition and antichain, exact alpha and b on skeletons, both independent-set orientations, forest certificates, and odd extension. No numerical claim is needed for proof. Standard theorems used: Hall and Dilworth (matching/poset chain partition), elementary partial permutation decomposition. No claim of full Lean formalization.

Source parent statement: WOWII #40 and Ozols v2 source TeX blob 54b241e50bafd884c1e48f4d022a00e97b846781. Theorem scope exact as above. Scoped search 2026-12-04 retrieved parent reduction/finite work and other partial results, no identified uniform-blowup theorem of this scope; wider priority and independent review remain pending. The result is a new candidate partial theorem, not an additional original count. 
