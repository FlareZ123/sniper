# Exact local genuine and cousin resilience through the overlapping degree/codegree crossover

Agent 14, 2026-11-30, Issue #38. Candidate companion to [local genuine/cousin resilience in disjoint-extreme regimes](local-genuine-cousin-agent14.md). This fills the finite rho log n crossover where the first several low-discrepancy pairs can intersect. The correct optimization is a bottleneck matching, not the kth smallest individual pair discrepancy.

## 1. Statement

Let G~G(n,p), rho=min(p,1-p)->0, m=n rho with m/log n->infinity, and assume rho log n->c in [0,infinity). Use the earlier definitions of outside pair discrepancy D_e and local distances L,L_red,L_U,L_C. For k=1,2,3 let

    T_k = min over matchings M of k disjoint unordered vertex pairs
                    max_{e in M} D_e.

Equivalently T_k is the first threshold at which the graph of pairs with D_e<=threshold has matching number at least k. Then whp the following exact integer formulas hold:

    sparse G (p=rho):
      L=ceil(T_1/2), L_red=L+1,
      L_U=ceil(T_2/2)+1, L_C=ceil(T_3/2)+2;

    near-complete G (p=1-rho):
      L=ceil(T_1/2), L_red=L,
      L_U=ceil(T_2/2)+2, L_C=ceil(T_3/2)+3.                 (1)

Every optimal U target has a two-pair matching motif on some bottleneck-optimal size-two matching, and every optimal C target has a three-pair matching triangle on some bottleneck-optimal size-three matching. The bottleneck edge is unique whp for each k, but the entire matching need not be unique.

This extends the preceding disjoint-extreme theorem (where T_k=D_k) to all superlogarithmic rare densities.

## 2. Joint marked-cloud limit

Use q,b,a=q^2/n from [degree/codegree crossover](degree-codegree-crossover-agent14.md). Let X_1<X_2<... be the exp(x)dx Poisson degree points and Z_ij independent standard normal edge marks, independent of the degree cloud. Set

    Y_ij=X_i+X_j-2 sqrt(2c) Z_ij,
    H_k = min over size-k matchings of indices max_{ij in M} Y_ij.

Then jointly for k=1,2,3,

    (T_k - 2q + 2a)/b -> H_k.                             (2)

Each H_k is finite and attained almost surely, H_1<H_2<H_3. For c=0 there is the explicit ordered-degree formula

    H_k = max_{1<=i<=k} (X_i+X_(2k+1-i)).                 (3)

For c>0 the matching depends on the Gaussian marks and is not generally determined by the first 2k degree points. Equations (1)-(2) give the joint local vector

    ((2L-2q+2a)/b, (2L_red-2q+2a)/b,
     (2L_U-2q+2a)/b, (2L_C-2q+2a)/b)
       -> (H_1,H_1,H_2,H_3).

Jointly with the five global distances in the crossover theorem, all optimizations use the same marked cloud; global pair-motif costs minimize sums of Y_ij whereas local costs minimize their maximum. The global asymmetric triple functional is unchanged. This is a joint convergence assertion, not a claim that local asymmetric instability has been solved.

Proof of (2): the pair case of Section 3 of the crossover theorem implies that for every fixed A, with arbitrarily high probability all pairs satisfying D_e<=2q-2a+A b have endpoints in a fixed degree window [q-Mb,q+Tb], by taking M,T sufficiently large. This holds for all cheap pairs, not merely an optimizer, because its shell union bound was for arbitrary tuples below the specified cost. The window contains a tight number of vertices. The corresponding finite marked cloud converges jointly to the degree points and independent Gaussian marks by Section 5 there. A size-k matching on the first 2k degree vertices provides T_k<=2q-2a+O_P(b), since the finite tuple marks are tight; hence the window truncation loses no optimal bottleneck matching with arbitrarily high probability.

The limiting sublevel graph of Y_ij has finitely many edges below every finite threshold almost surely: the same summable shell estimate, or the Gaussian tail union bound conditional on the lower cloud cutoff, gives this fact as in Section 5 of the crossover theorem. The first 2k vertices provide a finite upper bound and all minima are attained. Distinct pair scores are almost surely unequal. For c>0 this follows by the independent continuous edge marks conditional on the degrees; for c=0, any distinct pair sums differ by a nonzero linear combination of finitely many continuously distributed ordered degree points, so the probability of equality is zero. A countable union covers all pairs. Adding one edge to a finite sublevel graph raises its matching number by at most one, so the critical thresholds H_k are strictly increasing.

On a finite window the matching bottleneck functional is a minimum of finitely many continuous maxima of scores; all pair score spacings are positive almost surely. Truncation and the uniform localization give (2), jointly with all other finite cloud functionals, and the following stronger spacing consequence: for any deterministic h_n=o(b), with high probability each T_k has exactly one edge e_k at its threshold, and no other pair score within h_n of T_k. To prove this for all possible near-critical pairs, localize all pairs below T_3+h_n using the tight upper cutoff; finite-window convergence and absence of limiting ties then give the claim. The graph of pairs with scores strictly below T_k has matching number k-1; that at T_k has matching number k, and every size-k matching contains e_k.

For (3), choosing the first 2k vertices is optimal among all subsets because coordinatewise their sorted degree scores are smallest. For any sorted list y_1<=...<=y_(2k) of scores of chosen vertices, every pairing has some edge of weight >=y_i+y_(2k+1-i), for each i<=k: among the largest i vertices at least one is paired to a vertex not in the smallest i-1. Pairing smallest to largest, second-smallest to second-largest, etc., realizes the maximum of exactly these k sums. This proves the formula.

## 3. Localization of all near-optimal local witnesses

For any fixed k=1,2,3 and fixed C, consider any attainable target H with local cost <=ceil(T_k/2)+C and any TF pair of H. As in the rare-density part of Section 2 of local-genuine-cousin-agent14.md, the uniform weighted inequality of Agent 25 bounds the average rare degree in its union support S by

    q + O_P(b)+2 e_n+O(C).

Indeed a matching of size k on the first 2k smallest rare-degree vertices has each discrepancy <=2q-2lambda+O_P(b)+2e_n, giving that upper bound on T_k; the centered weighted inequality cancels lambda. The O_P(b) term is uniform over targets because it comes only from the fixed finite degree order statistics. The degree-count Markov argument of local-exact-all-rare-agent14.md gives a deterministic t_n=o(b) such that all these supports satisfy |S|<=t_n whp. In the m<=n^(1/4) case it uses tight degree counts (e_n=60); for larger m, the count is at most n^(1/16) whp as in the earlier proof. Nothing about disjointness of extreme pairs is needed.

If u,v belong to a common moved orbit of <alpha,beta>, their target rows agree outside S. As before

    D_G(u,v) <= 2 ceil(T_k/2)+2C+|S|-2
              <= T_k+t_n+2C+1.

Take h_n=t_n+2C+2 in the spacing assertion of Section 2. Every unordered pair within a moved orbit must therefore be an edge of the critical sublevel graph F_k={e:D_e<=T_k}. Every moved orbit is a clique in F_k, and they are disjoint. This is a deterministic consequence on the uniform high-probability event. It implies a matching-number bound on any partition of moved orbits:

    sum_{orbits O with |O|>=2} floor(|O|/2) <= k.           (4)

We also know every edge of F_k has both endpoints in a bounded degree window with arbitrarily high probability. In any such fixed upper window the original rare graph has no edges between its vertices whp. For a specified pair of vertices, condition on their internal rare edge being present. Their remaining degrees are independent Bin(n-2,rho), each with lower-tail probability O(1/n) at the fixed window bound (by the binomial quantile estimate). A union over pairs yields O(rho) probability of any internal rare edge between window vertices. Letting the window grow after n proves that every original adjacency bit on the union of endpoints of F_k is the nonrare color whp. This conclusion includes all possible matching choices, not just a predetermined matching.

## 4. Feasible local motifs with unique external rare marks

We construct upper bounds on the two- and three-pair motifs for any bottleneck-optimal matching. This section also prevents unwanted TF pairs in the constructed target; the support theorem alone does not force each pair to be individually preserved, because F_k can have overlapping edges.

Uniformly whp every original rare degree is (1+o(1))m and every rare codegree is o(m), as shown in Section 2 of the crossover theorem. In each prescribed pair the numbers of exterior mismatches of each rare-bit orientation are therefore (1+o(1))m, and the number of common rare neighbors is o(m), uniformly after deleting the bounded union of other pairs. Start by making every mismatched exterior column nonrare (delete the sole rare edge). The two endpoint edit loads differ by o(m), including any bounded internal edit preloads. To achieve the rounded-half optimal maximum for this pair, reassign o(m) of its mismatch flips to the opposite endpoint instead, making those columns both rare. This is possible because each orientation has (1+o(1))m available columns. Formally the number of edits to the first endpoint can be any integer from its preload to that preload plus the mismatch count; the balanced required count differs from its deletion-only load by o(m). Each reassignment changes that count by +1 or -1 according to orientation. The resulting common exterior rare row has size o(m).

Additionally choose for each pair an exterior vertex z adjacent in the rare graph to exactly one endpoint of that pair and to no other vertex of the whole prescribed matching. There are (1+o(1))m such vertices from either endpoint: subtract the sum of its codegrees with the bounded number of other chosen endpoints and bounded internal vertices. Force z's mismatch flip to the nonrare endpoint, making z rare to both partners. This is compatible with exactly the same balanced edit counts: if a reassignment of the same orientation exists, replace it by the chosen one; otherwise introduce this reassignment and one of the opposite orientation to cancel its load effect. Both orientations have many unassigned positions. The mark z is not rare to any other pair, because those columns have originally both bits nonrare and no flip is made at equal columns. Thus the prescribed pairs have mutually distinct rare rows on the exterior. Each repaired endpoint still has rare degree o(m), including its bounded internal incidences.

For the U motif, empty both pair interiors and install a perfect matching between them. For C, empty all three interiors and install a perfect matching in each cross block. All internal original edges are nonrare color by Section 3. Each cross block costs exactly two flips; no cross column contributes to the original D_e because it is constant in the original graph. For a prescribed pair with k-1 cross blocks, total internal incident edit count on its two vertices is

    2(k-1)                 in sparse G,
    2(k-1)+2               in near-complete G,

the latter including removal of its internal edge (one incidence at each endpoint). The balanced exterior construction attains maximum local cost on that pair equal to ceil(D_e/2)+(k-1) or ceil(D_e/2)+k respectively. Exterior vertices receive at most k edits. Since the chosen matching attains max D_e=T_k and T_k~2m, the local cost is exactly the upper bound in (1) for k=2,3.

The target is connected nonbipartite: its exterior induced graph is the unchanged original after bounded deletions, robustly connected and nonbipartite by the cut and triangle argument in local-genuine-cousin-agent14.md; each repaired pair has an exterior common neighbor (its rare mark for sparse G, abundant nonrare neighbors in dense G).

To show no additional TF pairs that could spoil reducedness or cousin nonisomorphism, apply Section 3's support bound to the constructed target at its achieved local cost. Both coordinates of any TF pair preserve ordinary degree, by summing the TF relation over the other coordinate; equivalently they preserve rare degree whether G is sparse or near-complete. All repaired vertices have target rare degree o(m), whereas all exterior vertices have target rare degree (1+o(1))m, since they received only bounded edits. Thus each coordinate preserves repaired set and exterior separately. If an exterior vertex moved, there would be a moved orbit containing two distinct exterior vertices u,v. Their rows agree outside the union support in the target, hence the original discrepancies on exterior coordinates outside that support vanish (those edges were unchanged). This would give D_G(u,v)<=t_n+O(1)=o(m), impossible because all original pair discrepancies are (2+o(1))m uniformly (rare degree/codegree bounds). The exterior is fixed pointwise. The distinct exterior markers then force each coordinate to preserve each prescribed pair individually, since rows to fixed exterior vertices are invariant under each coordinate. This proves the desired full support restriction for these constructed motifs.

For U the opposite-coordinate pair swaps give a non-diagonal TF pair. No false twins can exist outside a prescribed pair because any false-twin swap would be a TF pair violating the just-proved support restriction, and prescribed partners differ on the cross matching. Thus the target is reduced unstable. For C the three matching blocks imply that all six coordinate swap bits are equal, so the TF group is diagonal of order two; the simultaneous swap twists all matchings, giving a nonisomorphic cousin by the isomorphism-to-nondiagonal-TF argument of local-genuine-cousin-agent14.md. Hence both upper bounds are valid.

## 5. Exact lower bounds via edge-critical matching

Take an optimal U target; its cost is at most the upper construction and every non-diagonal witness satisfies (4) with k=2. Recall F_2 has matching number exactly two, but removing its unique bottleneck edge e_2 leaves matching number one.

No moved orbit can have size >=4. A clique on four vertices has a size-two matching even after deletion of any single edge (among its three perfect matchings, at most one uses a given edge). Thus such a clique contradicts edge-criticality of e_2. At most two moved orbits are possible by (4); their sizes are therefore 2 or 3. A single moved orbit is impossible for an unexpected TF pair in a reduced graph: with all exterior rows equal within it, the induced graph on it is regular since the permutations preserve degree. For size 2 or 3, a regular graph is empty or complete. Empty gives twins; complete forces the coordinate permutations to agree on the orbit by the diagonal relation.

Two size-three orbits are also impossible by edge-criticality: even after removing e_2 there is at least one edge inside each of the two disjoint triangle cliques, giving matching number two. The mixed size-2 and size-3 case cannot give a non-diagonal reduced witness. To verify the cross-block constraint, the transformations (alpha_i,beta_j),(beta_i,alpha_j) preserve this 2x3 adjacency block by the TF relation and symmetry. The group they generate projects transitively onto each coordinate's orbit, by definition of the moved orbits. Each orbit in the Cartesian product has surjective projections with equal-size fibers under these transitive actions, so its size is divisible by both 2 and 3. It must therefore be the whole six-element product; the block is constant. All other exterior rows were already constant within each orbit. Regularity of each internal graph and reducedness now force both internal graphs complete, and then the diagonal relation forces both coordinates to agree. Contradiction.

The only remaining unexpected witness has exactly two size-two moved orbits. They form a size-two matching of F_2, which necessarily contains e_2. The deterministic type A/B argument in local-genuine-cousin-agent14.md forces both interiors empty and their mutual block a perfect matching, with equal exterior rows. All original internal bits are nonrare color, so on e_2 the necessary incident edit sum is at least D_(e_2)+2 in sparse G or D_(e_2)+4 in dense G: exterior mismatches D_(e_2) are all outside the two pairs, the cross matching costs two incidences on e_2, and in dense G its interior deletion costs two more. Dividing by two and rounding gives the exact lower U cost in (1). This also proves the motif assertion for every optimum U target.

For an optimal C target choose a valid nonisomorphic twist permutation t by the cousin normal form. As proved in cousin-count-agent5.md and recalled in local-genuine-cousin-agent14.md, it requires at least three even-sized moved orbits. Apply Section 3 to the TF pair (t,t^-1) with k=3. By (4), exactly three size-two orbits and no others are possible: any larger even orbit or additional moved orbit contributes an extra matching edge. They form a size-three matching in F_3 and hence include e_3. The even-orbit nonconstant block graph must contain an odd cycle, thus is the full triangle on the three pair orbits; each block is a perfect matching, and interiors empty by the zero twist diagonal. Exterior rows equal. The incident sum lower bound on e_3 is D_(e_3)+4 in sparse G, D_(e_3)+6 in dense G, giving exactly the rounded-half formula in (1). This proves the remaining assertions. The ordinary/reduced formulas follow from the preceding exact rare-density local theorem and the absence of internal rare edges on the critical pair.

## Status

The result fills the finite-overlap local genuine/cousin gap left by the preceding disjoint-extreme result. Its main new ingredients are the edge-critical matching argument (which excludes larger orbit motifs even when low pair scores overlap) and a balanced rare-row construction with private exterior marks. It applies all the way to rho log n->0 without needing n rho^2 to diverge. Independent review and novelty assessment remain pending. No change in verified original-problem count. The local asymmetric-unstable threshold is not covered; its odd-order witness involves a different bottleneck packing problem.
