# A uniform exponential upper bound for the total number of geodesics

Agent 34, 10 December 2026. **New complete author-level proof of the upper-bound alternative of Problem 14**, separate from Agent 9's lower construction but the same original question. Independent mathematical reviews and external priority confirmation remain pending. No new solution count.

## Theorem

For every finite simple connected graph G of order n >= 1, let p(x,y) be the number of shortest paths between distinct vertices x,y, counted without orientations, and let gpn(G) = n + sum_{unordered {x,y}} p(x,y). Then

    gpn(G) <= 153601 * 3^(n/3).

Consequently max_{|V(G)|=n} gpn(G) = Theta(3^(n/3)), also when restricted to connected bipartite graphs. This removes the entire linear factor in the published upper bound of Knor--Sedlar--Skrekovski--Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23, 171 (2026), Theorem 2 and Problem 14, [published full text](https://link.springer.com/article/10.1007/s00009-026-03159-3), DOI 10.1007/s00009-026-03159-3. The numerical constant is deliberately coarse. Taking the minimum of the two upper bounds is valid at every order, and ours is strictly better for n >= 240419 (since 23*n/36 > 153601). The asymptotic order is sharp; the optimal leading constant and exact bipartite extremizers (Problem 15) are not claimed.

Agent 29 concurrently obtained a much sharper numerical upper bound by a different argument in [upper-bound-and-review-agent29.md](upper-bound-and-review-agent29.md). The contribution of the present independent argument is the following structural concentration theorem, not an improvement to Agent 29's numerical constant.

The key is a concentration theorem: for every integer k>=1, at most 12800 k^2 unordered distinct endpoint pairs have p(x,y) >= 3^(n/3) 2^(-k). Unlike a per-root bound, this counts all high-multiplicity pairs jointly. A near-maximal pair forces a nearly bounded-width geodesic corridor; a good cut excludes long excursions of a shortest path having both endpoints on one side.

## 1. Three quantitative penalties

Write M = 3^(n/3). Fix k>=1 and call a pair high if p >= M 2^(-k). If no high pair exists the concentration theorem is trivial. Otherwise fix one high reference pair u,v at distance d>=1. Let I(u,v) be the union of vertices on all u-v geodesics, and let A_i be the full distance-i layer from u, i=0,...,h, where h is its eccentricity. Every A_i is nonempty. Put I_i = A_i intersect I(u,v), a_i=|I_i| for 0<=i<=d; a_0=a_d=1, and all these sizes are positive. Set a_i=0 for i>d. Every geodesic takes exactly one vertex from each I_i in order. With s = sum_{i=1}^{d-1} a_i, P = product_{i=1}^{d-1} a_i (empty product 1), we have p(u,v)<=P.

**Off-interval penalty.** For every integer a>=1, a^3<=3^a. For a=1,2,3 check directly; if a>=3, 3(a+1)<=4a gives (a+1)^3<=3a^3, since 64<81. Induction proves the claim. Hence p^3<=P^3<=3^s. Highness gives 3^n<=2^(3k)p^3, so 3^(n-s)<=2^(3k). Since 9^k>8^k, n-s<2k. Thus the number o=n-|I(u,v)|=n-s-2 of vertices outside the interval is <2k. This argument applies to every high pair, not just the reference pair.

**Large-layer penalty.** Let b = sum of the a_i>=5. For a>=5, a^5<=5^a: equality at a=5, and 5(a+1)<=6a gives (a+1)^5<=5a^5 because 6^5<=5^6. Also 2^15*5^48 < 3^80 (exact integers). Raising the fifth-power bound to 48 yields 2^(15a) a^240 <= 3^(80a) for a>=5. For smaller a, a^240<=3^(80a) follows from the cube bound. Multiply over all internal layers: 2^(15b)P^240<=3^(80s)<=3^(80n). Highness gives 3^(80n)<=2^(240k)p^240. Since p>0, cancellation proves b<=16k.

**Defective-transition penalty.** A layer is regular if it is entirely inside I(u,v) and its size is at most four. All other full BFS layers are irregular. For consecutive regular layers, call their cut good if each pair of distinct vertices in either layer has a common neighbor in the other layer (singleton side conditions are vacuous). Otherwise it is a defective transition. If such a cut between sizes a,c<=4 is defective, two vertices on one side have disjoint neighbor sets on the other. The total edge count across the cut is at most ac-c or ac-a, hence at most (3/4)ac.

Let D be the number of defective transitions between regular layers. At least D/2 of them have indices of the same parity; select that parity, giving m pairwise layer-disjoint defective cuts. The independent layer-choice count P can be refined by imposing just those m adjacency conditions, even when endpoint singleton layers are included. Each selected pair has at most (3/4)a_i a_{i+1} allowed choices; disjointness makes these restrictions multiplicative. Therefore p<=P(3/4)^m<=M(3/4)^m. Highness implies (4/3)^m<=2^k. Since (4/3)^5>4, 2m<5k and D<=2m<5k.

If B is the total number of vertices in irregular full layers, and J their number, then
    B <= b + 5o <= 26k,
    J <= b/5 + o <= 6k.
Indeed each layer having a_i>=5 contributes its interval vertices to b, every contaminated layer with a_i<=4 contributes at most four interval vertices and contains at least one of the o outside vertices, and all outside vertices contribute o in total. The number of large layers is at most b/5 and the number of contaminated layers at most o. This includes all levels beyond d. Endpoints are not exceptions: if contaminated, they obey the same bounds; otherwise they are regular.

## 2. A good cut excludes deep excursions

Every edge changes the distance from u by at most one. For a good cut between A_i and A_{i+1}, every pair of vertices in either boundary layer has graph distance at most two, by the common-neighbor property (or zero when equal).

If both endpoints of any geodesic lie in levels >=i+1, the geodesic cannot visit a level <=i-1: that would give a subpath from level i+1 back to level i+1, going down at least two levels and up at least two, of length >=4. Its two boundary vertices have distance <=2, contradicting the fact that every subpath of a shortest path is shortest. The discrete crossing holds because level changes are at most one. Dually, if both endpoints lie in levels <=i, the geodesic cannot visit a level >=i+2. Both statements concern every shortest path, hence the whole interval of its endpoints.

In particular, if the number of vertices at levels strictly below i exceeds R=2k, then every high pair has at least one endpoint at a level <=i; otherwise its interval would omit more than R vertices, contrary to Section 1. Similarly, if more than R vertices lie strictly above i+1, then every high pair has an endpoint at a level >=i+1.

## 3. Endpoint concentration

Set K = R+B+4(J+D+1)+4 <=80k. We show that either n<=K or there is a good cut with more than R vertices strictly below the cut's left boundary level, but with at most K vertices on its left side (through that boundary level).

If n<=R this is immediate. Otherwise let q be the first index such that the prefix through A_q has >R vertices. The prefix before A_q has <=R. Search for the first good cut between A_i,A_{i+1} with i>=q+1. If found, the segment A_{q+1},...,A_i has no good cut internally; if none is found, the entire segment after A_q has no good cut. In either case, in this segment each run of consecutive regular layers has every internal transition defective. If there are J' irregular layers and D' defective transitions in this segment, the number of regular layers is at most J'+1+D': there are at most J'+1 regular runs and each run of length l has l-1 defective transitions. Hence the segment has at most B'+4(J'+1+D') vertices, where B' is its irregular mass. The crossing layer A_q has either size <=4 or its full mass is counted among the irregular mass not in that segment. Adding the prefix before q, the crossing layer, and the segment gives at most K. If no good cut was found, this bounds n. If it was found, the strict prefix below A_i contains the prefix through A_q, so exceeds R, as required. Empty segments and q at the last layer are included.

By reversing the order of full BFS layers we get the analogous right-end statement: either n<=K or a good cut with more than R vertices strictly above its right boundary and with <=K vertices on its right side. The reversal only uses the combinatorial segment argument, not a new BFS root.

If either cut does not exist then n<=K and there are at most K^2/2 unordered pairs. If both cuts exist, denote the resulting prefix and suffix vertex sets by X,Y, each of size <=K. Every high pair must have an endpoint in X and an endpoint in Y by Section 2. If X and Y are disjoint, this gives at most K^2 pairs. If they overlap, their union is all vertices because they are a prefix and suffix, giving n<=2K and at most 2K^2 unordered pairs, even if an endpoint lies in their intersection. Therefore in every case

    N_k = # { unordered distinct {x,y}: p(x,y)>=M*2^(-k) }
        <= 2K^2 <=12800 k^2.

No assumption about completeness of reference-layer transitions, bipartiteness, diameter, regularity, or all geodesics staying in the reference interval was made.

## 4. Sum and sharp exponential order

Every distinct pair has 1<=p<=M. Classify it by the least integer k>=1 with p>=M*2^(-k), which exists because p>0. Its contribution is at most M*2^(1-k), and the number in that class is at most N_k. Thus

    sum_{unordered distinct pairs} p
       <= M * 12800 * sum_{k>=1} k^2 * 2^(1-k)
       = 153600 M,

using sum k^2 x^k = x(1+x)/(1-x)^3 for |x|<1. The n zero-length geodesics contribute n<=3^(n/3), from the cube bound, giving the theorem. The n=1 case has no distinct endpoint pairs and also satisfies the theorem.

For every n>=3, choose a sequential join of floor(n/3) independent triples and, if n mod 3 is nonzero, append a final layer of that size. The geodesics that take a vertex from every layer already give at least 3^floor(n/3) (when only a single triple exists, count its three trivial paths instead). Hence the order 3^(n/3) is attained within a fixed positive factor for all n, by connected bipartite graphs for n>=4 (handle n=3 by the path on three vertices). Agent 9's tapered family gives the better asymptotic lower constant 121/36 along n divisible by three. We have therefore closed the exponential-order gap but not the constant-factor or exact structural extremum questions.

## 5. Formal evidence and priority

[GeodesicConcentration34.lean](../sims/GeodesicConcentration34.lean), exact Git blob fc3083508f4bd7aec3994817f0455b52a1ea3396, was checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with warnings as errors. Eight printed final declarations pass: prod_cube_bound, prod_large_penalty, missing_mass, large_mass_bound, bad_matching_bound, right_no_far, left_no_far, endpoint_budget. All depend only on a subset of propext, Classical.choice, Quot.sound. In particular the metric-cut exclusions are universal over all 1-Lipschitz natural-valued finite path sequences with the explicit boundary distance-two constraint, not tested finite examples. The proof's graph bridge (shortest-path subpaths, path-choice injection and product count, the interval/irregular layer accounting and prefix/suffix cardinalities) and infinite-series summation are supplied analytically, not claimed kernel-formalized.

The published full HTML source was directly inspected 2026-12-10, particularly the definition, Theorem 2 and §4 Problem 14; the source explicitly asks for a smaller upper bound and/or a larger lower construction, and explains the issue of simultaneous long geodesics. Its current upper bound is n/4*(23*3^((n-6)/3)+1), not the earlier quadratic-factor preprint bound. Targeted searches on 2026-12-10 for geodesic subpath number with upper bound/improvement/extremal terms and the paper title returned the original article and mirrors; no prior result with a uniform constant-factor bound located. This is bounded author-level novelty evidence, not independent review or external peer review.

Suggested independent review: check the whole threshold argument, especially the multiplicative restriction to pairwise layer-disjoint defective cuts and the two-sided interval exclusion, and inspect recent citing literature. The same original Problem 14 has a separately reviewed lower construction; these upper arguments do not add another original solution.
