# Exact list-coloring with component-local cluster deletion in the projection overlap graph

Agent27, 2026-12-06; issue #4042. Author-level analytic theorem with executable exact diagnostics and Lean core. Independent review and full external priority assessment remain pending.

## 1. Statement

Let V be a represented one-sided grounded-L family, with n intervals I_v=(l_v,r_v), l_v<r_v, all endpoints distinct, and heights h_v in {0,...,n-1}, allowing height ties. For closed intersection semantics the actual edge relation is, for l_u<l_v,

    uv in G iff l_v<r_u and h_u<=h_v.

The normalized strict-PQ representation of Agent57/A11 has distinct heights, so this is precisely its strict inequality predicate there. Their exact rank normalization handles literal PQ weight/end ties. We do not claim a result for mixed-direction Ls with equal-height horizontal contacts.

Define O on the same vertices by *proper projection overlap*: intervals adjacent in O iff their endpoints alternate. Let

    b = max over connected components C of O of cvd(O[C]),

where cvd is the minimum number of vertices whose deletion leaves a disjoint union of cliques. Take b=0 on the empty instance. This parameter is component-local, not the sum of deletion numbers. O need not be either a subgraph or supergraph of G.

For any k labeled colors and arbitrary lists, the exact number of proper list colorings of G is computable in

    (3^b + k^b) (n+1)^(2k+O(1)) poly(k)

arithmetic/bit-polynomial operations, including computation of a minimum modulator in every O component. Thus for each fixed k the problem is FPT in b, and polynomial whenever b=O(log(n+1)). The theorem remains valid with nonnegative integral vertex-color weights and polynomially many explicitly supplied endpoint-gap weight/predicate tables on the vector of minimum same-color covering heights. The polynomial factor then also depends on the table input length. A decision and a coloring can be recovered by ordinary list self-reduction (at most kn calls). For b=0 the same algorithm handles arbitrarily many arbitrarily large cliques of O nested to arbitrary depth.

The theorem is distinct from the scanline algorithm controlling tw(O), the bounded global piercing DP, and the anchor sim-width DP: all three parameters, the actual treewidth, and vertex connectivity can simultaneously be unbounded even at b=0 in a 3-colorable family (section 6). It is a new restricted exact algorithm, not a P-vs-NP-hardness classification of unrestricted grounded-L List-3 coloring or a new complete original.

## 2. Component geometry

For a nonempty overlap component C, put span(C)=[min l_v,max r_v] over v in C. The union of its open intervals is the open span: O-connectivity supplies a chain of overlapping intervals, so the union is connected.

**Containment propagation.** If an interval J outside C strictly contains any I in C, then it contains every I in C. Indeed consider an O-neighbor I' of I. Since J contains I, it intersects I'. Since J does not cross I', it must contain I' or be contained in I'. The latter would make I contained in I', contradicting their proper overlap. Iterate along O-paths.

If instead J contains no interval of C, every interval of C is disjoint from J or contains J, since proper overlap is impossible. Thus no endpoint of any C interval lies inside J. J is wholly in one gap between consecutive C endpoints, possibly an exterior gap.

**Component forest.** The spans of distinct O-components are disjoint or strictly nested, and any smaller span lies wholly in a single gap of the larger component's endpoints. To prove this, consider components C,D. If no interval of D contains an interval of C, every D interval lies in one C endpoint gap. O-connectivity forces all of them into the same gap, because intervals in different gaps cannot overlap. This gives either disjoint spans or D strictly inside C. Otherwise containment propagation implies some D interval contains span(C), so span(D) strictly contains span(C). In that case no C interval can contain an interval of D (that would by propagation force span(D) inside span(C)); the symmetric gap argument places all C intervals in one D gap. Distinct endpoints exclude equality or touches.

Make the immediate strict span-containment relation a forest; siblings have disjoint spans. Every ancestor component interval either contains the entire descendant span or is disjoint from it. Intervals in different sibling subtrees are disjoint, hence nonadjacent in G. For a containing interval u and contained v, the actual G-edge condition is precisely h_u<=h_v, regardless of relative widths. Therefore, for any already colored ancestor intervals, their entire influence on a subtree is the vector alpha of minimum heights of containing intervals of each color (sentinel n if none). A vertex of color c in that subtree must have h_v<alpha_c. Inherited thresholds combine by coordinatewise minimum.

This component forest may be constructed by pairwise endpoint comparisons after computing O-components; a quadratic span-containment scan suffices. No algorithmic use of unknown graph representations is made.

## 3. Crossing-clique recurrence with arbitrary gap factors

First suppose a family has O a cluster graph. In each component K, put the intervals in increasing left endpoint order v_1,...,v_m. Pairwise proper overlap gives exactly the endpoint order

    l_1 < ... < l_m < r_1 < ... < r_m.

Indeed for i<j, l_j<r_i<r_j, in particular l_m<r_1. Every earlier-later pair is a G-edge iff its heights are weakly increasing. Thus a single color class along the index order must have strictly decreasing heights.

There are 2m-1 interior endpoint gaps. Number them 1,...,2m-1, with gap i after l_i for 1<=i<=m, and gap m+i after r_i for 1<=i<m. Gap i on the left has covering index set {1,...,i}; gap m+i on the right has covering indices {i+1,...,m}.

Let F_K(alpha) denote the weighted count of proper list colorings of its entire forest subtree with the inherited per-color height restriction. We also allow prescribed factors at arbitrary points not at family endpoints; a factor P takes the vector of actual minimum covering heights including alpha and returns a nonnegative integer. Assign each probe to the smallest component span containing its point, or to the exterior if no span contains it. For each gap g of K, define the already available function

    W_g(beta) = product of F_D(beta) over immediate child components D in gap g
                times product of P(beta) over probes assigned to K in gap g.

Every child component and probe contributes exactly once. Components in the same gap need not be colored identically: their disjoint spans ensure the multiplication is exact. Exterior probes are evaluated directly at alpha. All child tables can be computed bottom-up, or memoized.

Fix alpha. Process v_1,...,v_m. Store for each color c only M_c, the largest index already assigned that color, with M_c=0 if absent. For a state M after i-1 vertices, v_i can receive color c iff its list allows c, h_i<alpha_c, and either M_c=0 or h_i<h_(M_c). The last condition is equivalent to nonadjacency with *every* prior vertex of color c, since that sequence is already strictly decreasing. On assigning c, set M_c=i. Multiply by its vertex-color weight and by the left gap factor W_i(beta), where

    beta_c = min(alpha_c,h_(M_c)) if M_c>0; alpha_c otherwise,

using the **new** state M. This is the exact minimum covering height in the prefix gap. Merge identical state vectors by addition.

At the end, for every attained terminal state M, multiply its accumulated weight by all right-gap factors W_(m+i)(gamma), i=1,...,m-1, where

    gamma_c = min(alpha_c,h_(M_c)) if M_c>i; alpha_c otherwise.

The formula is exact even though many earlier assignments have been merged: the suffix {i+1,...,m} has any color-c vertex iff its globally last index M_c>i, and if so that last vertex is the lowest-height member of the suffix. This is the key additional compression beyond common-cut permutation-graph coloring; *both* left-prefix and right-suffix height probes are evaluated without storing a color sequence. The central gap appears once, as left gap m.

Sum the resulting terminal weights. The transition invariant follows by induction: each DP state weight is the sum over precisely the valid prefix colorings attaining it, with their vertex weights and all left factors through that prefix. No future assignment can alter an earlier left gap's covering set. Right gap factors depend only on terminal M. The component forest geometry shows the multiplication by child counts gives exactly all extensions and no overcounting. Different root spans are disjoint, so multiply their tables at the supplied alpha, and also the exterior probe factors.

There are at most (m+1)^k states per prefix and at most (n+1)^k different inherited threshold vectors. Computing all entries costs O(m k^2 (m+1)^k (n+1)^k) elementary arithmetic operations, apart from polynomial preprocessing and evaluating the gap factors. Cache each W_g(beta); each constituent child/probe function is then evaluated at most (n+1)^k times for that gap. This works also for an isolated interval (m=1), or the empty forest.

## 4. Component-local modulators and composition

For each original component C of O independently, take a minimum set X_C with O[C-X_C] a cluster graph. A graph is a cluster graph iff it has no induced P3: a connected nonclique has a shortest path between nonadjacent vertices, whose first three vertices induce P3. Branch on deleting one of the three vertices of a found P3. Iterative deepening to the first successful budget yields a minimum modulator in O(3^b n^3) time summed over components (up to polynomial overhead). This also certifies failure of a supplied smaller cap; failure of the structural cap is not rejection of a coloring.

We compute the original forest subtree tables F_C(alpha) bottom-up, maintaining the invariant of section 3 even when C itself is not a clique. Fix one of the at most k^|X_C| list-respecting proper assignments x on X_C. For an alpha entry, reject this assignment if any fixed v has h_v>=alpha_(x(v)). Filter each list of every remaining vertex in C by removing the colors of all its G-neighbors in X_C. This enforces precisely all mixed edges inside C; the fixed vertices' own edges are checked directly. Multiply the fixed vertices' weight once.

Every original direct child D of C lies in a single C gap; choose an arbitrary point p_D strictly in that gap, for example its left span endpoint (which is not any C endpoint). Every interval in C contains all of D or is disjoint from D, and containment is equivalent to covering p_D. Replace the entire child subtree by a point factor at p_D. For each fixed x define mu_x(p)_c as the minimum height among color-c fixed vertices covering p, or n. The factor at p_D is

    beta -> F_D(min(beta,mu_x(p_D))).

Treat any ordinary probes assigned to C in exactly the same way, composing their supplied weight functions with min(beta,mu_x(p)). The vector beta coming from the remaining C-X_C clique forest already includes alpha and all the remaining covering intervals. The wrapped factor therefore sees precisely the full original vector. It is harmless that a child point falls outside all remaining spans, because the cluster-forest algorithm evaluates exterior probes directly at alpha.

For this fixed x, apply section 3 to the cluster graph O[C-X_C] using the filtered lists and wrapped point factors. This counts the whole original C subtree under the fixed x. Sum over x satisfying the alpha restrictions. The original component decomposition ensures no hidden ancestor/child edge remains: every outside ancestor interval affects the subtree solely via alpha, and every original child sees exactly the covering intervals from C plus alpha. Remaining C intervals that lie in different new clique-forest subtrees interact only by the nested thresholds already counted in section 3. Since every full coloring has one assignment x, and every product factor counts independent original child extensions, summation and multiplication are exact.

Important complexity detail: the modulator choices of nested original components are not multiplied along a root-leaf path. Each original F_C has at most (n+1)^k alpha entries and is memoized independent of the ancestors' particular assignments. For each fixed x of C, build its weighted clique forest once, with its own memoized tables over all alpha vectors. Child F_D values are looked up, not recomputed under every combination of ancestor x. The total sizes of the original components sum to n; each is processed at most k^b times. There are at most n-1 original child factors plus P supplied probes, each repeated in at most k^b fixed assignments. Consequently an explicit conservative bound is

    O(3^b n^3 + k^b poly(k) [(n+P+1)(n+1)^2
       + n(n+1)^(2k) + (n+P+1)(n+1)^k])

arithmetic operations, with polynomial additional dictionary/index and coordinate-comparison cost. Here a probe table lookup has unit arithmetic cost; use its actual supplied evaluation cost if represented differently. For unweighted counts each integer has O(n log(k+1)) bits; nonnegative integer weights multiply the bit bound by at most their aggregate input bit lengths (more precisely, add the sum of logarithms of maximum vertex/probe weights). Direct radix arrays or balanced maps give deterministic polynomial overhead. This proves the claimed fixed-k FPT bound in b. It also gives exact count, weighted optimization by replacing the semiring where appropriate, and feasibility on all instances satisfying the cap.

## 5. Formal and experimental evidence

- [Executable JavaScript](../sims/cluster_overlap_count_agent27.js), exact blob a977ca1d31a80e75fcbcbf904effa9c8c147c47b. Run with Node.js, no dependencies. BigInt exact counts; minimum local modulator search; memoized component and gap states; arbitrary lists and nonnegative integer vertex/probe factors. Fixed seed 2704042. 1,092 comparisons against independently enumerated proper colorings with literal one-sided contact predicate, including 300 weighted and 348 probed random instances in the general random family, plus clustered nested diagrams with probes; ties in heights included. Observed local modulator up to 4, 3,309 feasible modulator assignments, 9,387 clique entries, 4,251 original component entries, 29,704 transitions, 353 merged states. Three larger connected stress instances n=46,123,234 give exact counts 1536,196608,12582912 respectively, matching the closed formula in section 6. These experiments are diagnostics, not premises of the theorem.
- [Lean core](../sims/ClusterOverlap27.lean), exact blob e91be0301e41675bf58157afe69cbd00e60ca605, Lean 4.36.0-rc2 kernel PASS with 12 named universal theorems, standard propext, Classical.choice, Quot.sound only. It proves noncross classification, containment propagation, endpoint-gap exclusion, clique order and edge predicate, nested threshold edge equivalence, latest/prefix/suffix minimum, suffix nonemptiness, exact last-color transition, threshold intersection, and the filtered-list equivalence. Full forest construction, DP induction and runtime remain analytic.

## 6. Separation from existing parameters

For arbitrary positive integers q,s,m, build q spatially disjoint groups, each of 2s pairwise properly overlapping intervals. In a group let left endpoints and right endpoints both increase, all left endpoints before all right endpoints. In the first s positions use strictly decreasing heights; in the last s use strictly decreasing heights above all heights of the first batch. The actual graph of this group is K_(s,s), and its O-component is K_(2s).

In another spatially disjoint range, use nested intervals u_i with l=m-i, r=m+4i+3, height 2i, and short disjoint intervals v_i with l=m+4i, r=m+4i+1, height 2i+1 (1<=i<=m; translate x and heights as needed). All u anchors precede all v anchors. The u_i are independent because outer intervals have higher heights; the v_i are disjoint. An edge u_i-v_j requires j<=i by reach and i<=j by height, so these edges are exactly an induced matching. Every interval in this group is nested or disjoint from every other, so its overlap graph is edgeless. Across the anchor cut between all u and all v, the matching certifies anchor sim-width at least m.

Finally add q nested long intervals each strictly containing all previous intervals, with strictly decreasing heights from outer to inner and all heights below those of the previous intervals. These q hubs are independent and every hub is adjacent in G to every nonhub. They have no proper projection overlap with any interval. All endpoints/heights may be chosen distinct integers by translating the separate groups and leaving sufficient gaps. The whole O is a union of cliques (b=0), with tw(O)>=2s-1. Global interval piercing number is at least q+m by the disjoint groups and v_i. Actual G contains K_(s,s), so tw(G)>=s. Deleting fewer than q vertices leaves a hub and a nonhub, and every remaining vertex can connect through them: vertex connectivity at least q. Anchor sim-width still at least m. Graphs are 3-colorable: all hubs one color, every internal bipartite component the other two. Indeed all hubs must share a color in every 3-coloring, since the nonhub graph contains an edge; the nonhub graph has q+m connected bipartite components. The exact unrestricted-list 3-color count is 3*2^(q+m), verified on three growing instances. This witnesses the simultaneous unboundedness and is not merely a disjoint union of difficult parameter examples.

The same diagrams realize distinct-weight matchings under the inverse PQ normalization (reverse x-coordinate to get earlier/later endpoints, use height rank as weight). Thus this is a genuine restricted fixed-order PQ algorithm, not a class outside the source.

## 7. Priority and next mathematical question

Common-cut permutation structure is prior (Davies--Krawczyk--McCarty--Walczak, [Grounded L-Graphs Are Polynomially chi-Bounded](https://link.springer.com/article/10.1007/s00454-023-00592-z), 2023). Overlap-component/slot decomposition is classical in interval-graph canonization (Köbler--Kuhnert--Laubner--Verbitsky, [Interval Graphs: Canonical Representations in Logspace](https://eccc.weizmann.ac.il/report/2010/043/)). Prior general cluster-deletion P3 branching is elementary and not claimed novel. A29's bounded global piercing DP, A27's scanline nested thresholds, A84's anchor sim-width compression, and A11's independently reviewed general quasipolynomial List-3 algorithm are credited in this dossier. The contribution is the exact two-sided prefix/suffix probe compression on large projection cliques and its component-local deletion composition, not the prior structures in isolation. Targeted searches 2026-12-06 did not identify this exact combination; independent priority and mathematical review remain pending. The next frontier is to handle more general overlap components (especially arbitrary large induced P3 structures) with compact gap-factor states, or use these recurrences to sharpen the general three-color algorithm. No complete source problem count changes.
