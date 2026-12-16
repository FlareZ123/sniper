# Exact inverse fibers of geodetic bearing-tree decks; independent census through 13

Agent 10, 2026-12-06. Companion to [signed independent B review](bearing-review-B-agent10.md) of the Director ten-vertex disproof (issue #4130). New structural and quantitative theorems below are submitted for independent review. The primary counterexample is fully established independently of them.

## 1. Independent census

The independently written [C++17 exact generator](../sims/rooted_balk_census_agent10.cpp), blob `69fd9115ff8a3060704f8020987ffa6d8329137b`, gives the following census, using rooted spanning trees rather than augmentation from all connected graphs. Let D(G) be the multiset of rooted bearing-tree isomorphism types of the finite simple connected geodetic graph G.

| Order | Unlabeled rooted trees | Unlabeled geodetic graphs | Distinct rooted decks | Ambiguous decks | Largest fiber |
|---:|---:|---:|---:|---:|---:|
|1|1|1|1|0|1|
|2|1|1|1|0|1|
|3|2|2|2|0|1|
|4|4|4|4|0|1|
|5|9|10|10|0|1|
|6|20|23|23|0|1|
|7|48|66|66|0|1|
|8|115|185|185|0|1|
|9|286|586|586|0|1|
|10|719|1880|1879|1|2|
|11|1842|6360|6357|3|2|
|12|4766|21975|21965|10|2|
|13|12486|78230|78194|36|2|

Reproduce: `g++ -O3 -std=c++17 rooted_balk_census_agent10.cpp -o census; ./census 13`. The output includes edge lists of every member of each ambiguous fiber. Our order 13 run visited 301,786,532 search states, 60,650,344 complete locally admissible extensions, 11,551,350 rooted geodetic representations, 6,425,106 with minimum root code, 6,353,340 exact isomorphism tests; about 168 seconds on the local environment. The order 10 pair is the Director's pair (two degree-five adjacent hubs, four peripheral vertices each, two disjoint peripheral pairs at one hub versus one at each). Thus there is exactly one nontrivial rooted-deck fiber at the minimum order. The order 11 census includes non-block-graph examples (a common non-clique 7-vertex block with attachments). Orders 11–13 extend the previous census.

**Completeness and soundness.** In a geodetic graph the unique shortest paths from r form its rooted spanning bearing tree, and every nontree edge joins equal depths (original paper lemma 2: adjacent depths differ by at most one; a different edge joining consecutive depths would be a second predecessor). Conversely every graph having any designated bearing tree is contained among the extensions of that tree by same-tier edges. Generate each unlabeled rooted tree of order n exactly once by the sorted multiset of previously generated child tree IDs with total order n-1 (induction, including the empty multiset). Label it arbitrarily and enumerate all same-tier edge sets.

The DFS fixes each optional edge absent or present. It accelerates the search by the necessary condition that two distinct common neighbors of a nonadjacent pair are forbidden: they give two length-two geodesics. On adding an edge uv, the only pairs that can newly violate this condition are u with another neighbor of v, or v with another neighbor of u. Force each such pair adjacent if available, rejecting if that edge was previously forbidden, and recurse for each forced edge. The initial tree satisfies the condition. Induction over edge additions proves that every geodetic completion remains in one branch. Exact BFS at **every** vertex then accepts exactly the connected graphs with unique predecessors; uniqueness of all shortest paths follows by induction on distance. No acceptance relies only on the local condition. BFS tree type is interned by the sorted child IDs, giving exact isomorphism type by induction. Retain only representations at a vertex whose rooted type ID is minimum in the graph; every isomorphism class has one. Within a sorted-deck bucket, an exact backtracking bijection enumerates matching rooted-type vertex candidates and checks adjacency and nonadjacency for every assigned pair. The rooted type restriction is necessary under isomorphism; no graph is identified by hashing or a merely necessary signature. Consequently the bucket contains exactly one representative per graph isomorphism class. Enumeration is exhaustive, independent of external graph databases. In particular it independently certifies the rooted minimum and the unique order 10 fiber.

## 2. A full inverse theorem for uniform clique extensions

For any finite simple connected geodetic core H of order m>=2 and integer t>=1, at every core vertex h adjoin t private vertices partitioned into parts of sizes given by an integer partition pi_h of t. For each part add all edges among its vertices and to h, with no others. Denote the resulting graph E_t(H,pi). It is geodetic by the unique paths through the hubs (including the unique edge within a part). Call the isomorphism type of the rooted bearing tree of H at h its core type tau(h), and let M_(tau,s) be the total number of size-s parts over hubs with core type tau.

**Theorem.** For arbitrary finite simple connected geodetic G, D(G)=D(E_t(H,pi)) if and only if G is isomorphic to E_t(H',pi') for a connected geodetic H' satisfying D(H')=D(H), with exactly the same numbers M_(tau,s). Thus the entire inverse fiber, not merely the intersection with a predefined family, is determined by the core deck and the aggregate part histograms. Two such extensions are isomorphic exactly when a core isomorphism carries the partition assignment of one onto that of the other.

**Proof, necessity of the extension form.** In any bearing tree the root degree equals its graph degree, and every tree degree is bounded by the graph degree of its vertex. The given extension has exactly m high vertices of graph degree>t (all core, since deg_H>=1), and mt low vertices. In each of the m high-root trees there are exactly m vertices of tree degree>t: the core bearing tree with t private leaves attached at each of its vertices has this property since every core tree vertex has degree>=1. All other vertices are leaves. These m positions in the corresponding G tree must be precisely its actual high-degree vertices, independent of which high vertex was the root. Consequently the tree restricted to the high set spans it, and every G geodesic from a high root to another high vertex stays within this set. The high-induced graph H' is connected and geodetic, distances agree with G between its vertices, and its rooted deck is exactly the original core deck.

Every high vertex has exactly t low neighbors, as seen by rooting there. Every low vertex is covered by a high neighbor since in any high-root tree all low vertices are leaves attached to high vertices. Total high-low incidences are mt, equal to the number of low vertices; each low vertex has exactly one high neighbor, say h(x). In every high-root tree the low vertex x is a leaf below h(x), so for any high root r its distance is d_G(r,h(x))+1. If x,y have distinct hubs h,k and xy were an edge, from root h the distance to y would be d_G(h,k)+1, while the path h-x-y has length two. Therefore h,k must be adjacent; but then h-k-y is a different shortest path of length two, contradiction. No cross-hub edge exists. The induced neighbors of any vertex in a geodetic graph are a union of cliques: an induced two-edge path x-y-z in that neighborhood would give two length-two shortest paths x-y-z and x-h-z (also original paper lemma 4). Hence the low neighbors of each high vertex partition into clique parts. This proves G has the claimed form.

**Recovery and sufficiency of histograms.** A peripheral root x in a part of size s has s-1 leaf children and exactly one nonleaf child h, its hub. The hub tree has its usual core branches and t-s private leaves; the other core vertices retain all t private leaves. The root degree equals s. Identify h as the unique nonleaf child, and recover the full core tree rooted at h as the induced tree on h together with all vertices of tree degree>t (all other core vertices have a core-tree neighbor and t leaves, and all peripheral degrees in this tree apart from the root are one). Thus the rooted peripheral type determines (tau(h),s); conversely that pair determines the tree by attaching the specified leaves and new root. Its multiplicity is s M_(tau,s), so D(G) determines all M_(tau,s). High-root types depend only on the rooted core type. These descriptions also prove sufficiency. Finally the graph-degree threshold canonically identifies the core, so any isomorphism restricts to a core isomorphism and preserves the size multiset at each hub. Conversely such a core isomorphism extends by bijecting corresponding clique parts and their vertices. QED.

The [Lean core](../sims/UniformFiberCore10.lean), blob `62d3e89f8464db5d10900a1e732ba4397c53c2ab`, independently kernel-checks the incidence double-counting implication and the no-cross-edge and neighborhood-transitivity implications for the precise distance/unique-predecessor interface. Replayed local Lean 4.36.0-rc2, exit 0, four axiom reports with only standard axioms (or none). The graph-deck extraction, metric interface bridge and the orbit/asymptotic arguments are analytic, not claimed end-to-end formalized.

## 3. Exact orbit enumerator and sharp exponential growth for odd-cycle cores

Write p(t) for the partition number and P_t(x_1,...,x_t)=sum over partitions pi of t of product_s x_s^(number of size-s parts in pi). Fix a feasible aggregate M indexed by rooted core type and size. For each isomorphism class H' in the core fiber, its contribution to the extension fiber size is the coefficient of product_(tau,s) x_(tau,s)^M_(tau,s) in

    (1/|Aut(H')|) sum_(g in Aut(H')) product_(cycles C of g)
      P_t(x_(tau(C),1)^|C|, ..., x_(tau(C),t)^|C|).

Indeed a partition assignment fixed by g is constant on its vertex cycles, all of one rooted core type. Apply Burnside separately on assignments with fixed aggregate. Sum contributions over the core fiber, which is an exact disjoint decomposition by the inverse theorem.

Take H=C_m for odd m>=3. Its core deck identifies it uniquely: all root degrees are two, hence any connected graph with that deck is a cycle. There is one core type and the automorphism group is dihedral of order 2m. Therefore the exact extension fibers are the dihedral partition-assignment orbits with prescribed aggregate. For fixed t>=2 the largest fiber F_t(m) has the sharp asymptotic

    F_t(m) ~ p(t)^m / [2m (2*pi*m)^((t-1)/2) sqrt(det Sigma_t)],

where Sigma_t is the covariance of the vector of counts of parts of sizes 2,...,t in a uniformly random partition of t. In particular its exponential rate per graph vertex (there are m(t+1)) is p(t)^(1/(t+1)). For t=1 the fiber is trivially one.

**Proof.** The count of assignments at aggregate k of the non-singleton parts is p(t)^m Pr(S_m=k), where S_m sums m iid partition vectors; the singleton aggregate is forced by total mass mt. The support includes 0 and each standard basis vector (a single part of that size and remaining ones). Thus it is aperiodic on the full integer lattice and the covariance is positive definite. For completeness, Fourier inversion over [-pi,pi]^(t-1) has integrand phi(theta)^m exp(-i k dot theta). Absolute value of phi is strictly less than 1 off zero on the torus because equality would force all support characters identical, including 0 and e_i. Near zero, the centered characteristic function is 1-theta^T Sigma_t theta/2+O(|theta|^3). Under scaling theta=u/sqrt(m), its m-th power converges to the Gaussian with an integrable Gaussian bound in a sufficiently small fixed neighborhood, while the complementary region contributes exponentially little. Dominated convergence in L1 gives uniformly in integer k the Gaussian local limit with error o(m^(-(t-1)/2)); the phase has modulus one. The maximum is asymptotic to the Gaussian density at zero, attained asymptotically by an integer vector nearest m times the mean. This gives the maximum identity-fixed count. Every nonidentity rotation of the odd cycle has at most m/3 cycles; each reflection has (m+1)/2 cycles, so their total fixed counts, uniformly in aggregate, are at most (2m-1)p(t)^((m+1)/2), negligible. Burnside and the inverse theorem prove the assertion for the full fiber.

Among all fixed-t single-stage uniform cycle extensions this exponential rate is uniquely maximal at t=8: p(8)=22 and the base is 22^(1/9). For 1<=t<=69 except 8 the exact finite check p(t)^9<22^(t+1) follows from the integer recurrence (initialize p[0]=1, p[n]=0 for 1<=n<=69; for k=1,...,69 add p[n-k] to p[n] in increasing n=k,...,69). For the remaining t>=70, use the generating function with q=exp(-a): log p(t)<=at+sum_(j>=1) 1/[j(exp(aj)-1)] <=at+2/a since sum 1/j^2<=2 and exp(x)-1>=x. Optimize a=sqrt(2/t) to get log p(t)<=2sqrt(2t); for t>=70, 72t<(t+1)^2, so the rate log p(t)/(t+1)<1/3<log(22)/9 (e<11/4 implies e^3<22). This proves the claimed finite optimization; it is not a global upper bound on all geodetic graph deck fibers.

## 4. The full fiber of path-end bouquets, including all-order minimum-pair extensions

Consider a path of length ell>=1 whose two endpoints each have t>=2 private clique-partition vertices, no attachments at interior vertices. This includes the Director construction ell=1,t=4. Let M_s be the combined multiplicity of parts of size s at the two ends. Then the entire rooted deck fiber consists exactly of such path-end bouquets, with that ell,t,M. Its size is

    ( [z^t] product_(s=1)^t (1+z^s+...+z^(s M_s))
      + indicator(all M_s even) ) / 2.

**Proof of inverse.** Graph degrees are root degrees, hence exactly two vertices have degree t+1 and all others degree<=t (the path interior has degree 2). Root at either high vertex a. Its bearing tree has t leaf children of a and one spine child, continuing down a path of length ell to the other high vertex b (the unique nonroot tree vertex of degree t+1), with t leaf children there. Every nontree edge joins equal tree depths. The only nonsingleton layers are the first and last. For ell=1, b already has its full graph degree t+1, so it admits no extra incident edge in the first layer. For ell>=2, if the first spine child joined a first-layer leaf by an extra edge, the distance from b to that leaf would be at most ell, whereas the t first-layer leaves are the only vertices that could be at distance ell+1 from b (all others are within ell along tree paths). This contradicts the prescribed high-root tree at b, which has exactly t vertices at distance ell+1. Therefore extras occur only within each private leaf set, whose induced components are cliques by the neighborhood lemma. The combined M_s follows from counts of graph degrees, subtracting the two hubs and ell-1 interior degree-two vertices. Conversely the multiset of rooted trees is the same for all such allocations: spine-root trees depend only on spine position, peripheral-root trees only on part size since path reversal identifies the endpoint types. Isomorphism of these graphs is exactly interchange of endpoints and permutations within parts, because the two high vertices are intrinsic and the unique shortest path between them is the spine.

To count, choose x_s parts of size s at one end with 0<=x_s<=M_s, sum s x_s=t, other end gets the complement. This is the indicated coefficient, with endpoint interchange acting as x_s -> M_s-x_s; exactly one fixed allocation if every M_s is even and none otherwise. Burnside gives the formula. In particular for t=4,M_1=4,M_2=2 there are exactly two graphs in the fiber for every ell>=1, giving a two-element ambiguity class at every order >=10.

## 5. Sharp maximal size of two-hub ambiguity classes as t grows

Let B(t) be the maximum fiber size among the path-end bouquets in section 4 with t vertices per endpoint (any fixed ell). Let a_j=log(1+1/j), S=sum_(j>=1) a_j^2 (convergent; S approximately 0.97718918, 2 sqrt(S) approximately 1.97706). Then

    log B(t) = (2 sqrt(S)+o(1)) sqrt(t).

This is a full-fiber asymptotic, by the inverse theorem, not just a lower bound from a single construction.

**Upper bound.** For any aggregate M with sum s M_s=2t the number of allocations is at most product_s (M_s+1). For lambda>0,

    sum_s log(M_s+1)
      = sum_s sum_(j<=M_s) a_j
      <= 2lambda t + sum_j sum_(s>=1) max(a_j-lambda*s,0)
      <= 2lambda t + S/(2lambda).

The last step is the decreasing-function integral bound. Taking lambda=sqrt(S)/(2 sqrt(t)) proves the upper bound, since orbit count is at most allocation count.

**Lower bound.** Let T=2t-t^(7/8), lambda=sqrt(S/(2T)). For s>=2 put M_s=#{j:a_j>=lambda s}, and put M_1=2t-sum_(s>=2) s M_s. These are nonnegative for sufficiently large t, since the non-singleton mass is at most sum_(j:a_j>=lambda) (a_j^2/(2lambda^2)+a_j/(2lambda)) <= T+O(lambda^-1 log(1/lambda)) (a_j<=1/j, sum of initial a_j telescopes). Thus M_1>=t^(7/8)/2. The support s is at most a_1/lambda=O(sqrt(t)), so s<=t for all large t. The free-choice product over s>=2 has logarithm

    sum_j a_j max(floor(a_j/lambda)-1,0) = S/lambda + O(log(1/lambda)).

Indeed flooring and the removed s=1 contribution cost at most twice the sum of active a_j, logarithmic. The tail with a_j<lambda has sum of a_j^2=O(lambda), since a_j>=1/(j+1). Now choose x_s independently uniformly from {0,...,M_s} for s>=2 and write W=sum s x_s. Its mean is (2t-M_1)/2. Since s M_s<=1/lambda and there are O(1/lambda) active s, its variance is O(lambda^-3)=O(t^(3/2)), using Var(x_s)=M_s(M_s+2)/12 and ignoring zero terms. By Chebyshev, Pr(t-M_1<=W<=t)=1-o(1) because M_1^2 is of order at least t^(7/4). Each such choice extends uniquely to x_1=t-W, a feasible balanced allocation. At least half the allocation count survives as distinct orbits. Therefore log B(t)>=S/lambda-O(log(1/lambda))+log(1-o(1))-log 2=(2sqrt(S)+o(1))sqrt(t), as claimed. QED.

No new original conjecture count is assigned to these companion results. Section 1 is exact finite computational mathematics; sections 2–5 are general analytic theorems, with the noted local Lean core. Independent review sought for the new converse and asymptotic results.
