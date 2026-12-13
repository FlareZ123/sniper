# A88: anchor-degree-four classification and exclusion of 14 vertices at m=28

Author-level exact computational/analytic companion, 2026-12-13. No independent review or external priority claim yet. This advances, but does not solve, the exact f(4) question.

## 1. Local theorem

Every tight stable-sort Boolean cover with one increasing 4-edge and thirteen one-descent edges has minimum active degree four, by [the preceding theorem](tight-cube-degree-agent88.md). If a vertex v of the increasing edge has active degree exactly four, the entire active vertex set has at most eight vertices.

Fix the base order. By reversing it and complementing bits if necessary, the rank j of v in the increasing edge is either 1 or 2. (Equivalently the monotone patterns on the ordered anchor support can be read in reverse with complemented bits.) Delete v, leaving the ordered anchor triple a,b,c. There are ten unaffected singleton cube indicators U_i, with sum U. The three remaining one-descent edges contribute single patterns on distinct 3-sets C,D,E, none equal to {a,b,c}, on their respective v slices. The increasing edge contributes 5-j monotone patterns when v=0, j when v=1.

Let g be the number of hits minus one on the original cube, so g>=0 and E g=2/16. Put delta_i=16 E[g|v=i]. The ten unaffected supports have unchanged top Walsh coefficients of magnitude 1/16, so each delta_i>=1. Both are even: incident edge contributions to the normalized conditional hit mean are multiples of two, unaffected contributions total ten. Their sum is four. Thus delta_0=delta_1=2. For j=2, exactly one incident singleton requires v=0, two require v=1; for j=1, all three require v=1. Relabel C,D,E accordingly.

Let A0,A1 be the increasing-edge patterns on the anchor triple in each slice. For j=2, A0 is {000,001,011}, A1 is {011,111}; for j=1, A0 is {000,001,011,111}, A1 is {111}. Define
- j=2: H=(A0 or C) and (A1 or D or E);
- j=1: H=A0 and (A1 or C or D or E).

If U=0, both slices must be covered, hence H=1. Therefore h=U+H-1 is a nonnegative integer function with mean epsilon=E H-3/8.

Write K for the union of the anchor triple and C,D,E. The following finite exhaustive classification deliberately allows every pattern on each of the three distinct supports, even ones that may not be realizable by an oriented edge in the base order. Thus it is a relaxation, safe for necessity.

Canonical labels are 0,1,2 for the anchor triple, then sequential new labels in each ordered list of three sorted support labels. Every triple of distinct 3-sets avoiding the anchor triple has such a representative, with at most twelve labels. Enumerate the 6328 representatives and all 512 pattern triples for each of j=1,2. Evaluate H on the full K-cube; compute integer Walsh coefficients by butterfly addition/subtraction. Discard epsilon<0. If epsilon<1/16, all ten distinct unaffected 4-sets must have H coefficient magnitude in [1/16-epsilon,1/16+epsilon], since their own contribution is +/-1/16 and |hhat|<=epsilon. All other 4-sets must have magnitude <=epsilon, and all higher-degree coefficients must have magnitude <=epsilon. In particular at least ten eligible 4-sets of K are necessary; the checker uses only these necessary conditions (and rejects any ineligible coefficient exceeding epsilon). For epsilon>=1/16 retain every case.

The [C++ exact checker](../sims/check_anchor_degree88.cpp) exhausts this enumeration using integers, bitsets and assertions. All surviving cases have epsilon=1/16. The internal case j=2 has four survivors with |K|=4. The endpoint case j=1 has 24 with |K|=4 and 32 with |K|=5. For |K|=4 there is exactly one nonzero coefficient at weight four, on K, of magnitude 1/16. For |K|=5 there is exactly one nonzero weight-four coefficient and one weight-five coefficient (on K), both of magnitude 1/16. For |K|=4 the checker additionally establishes: for any nonconstant four-bit pattern p whose parity is opposite the sign of the coefficient of H on K, H+1_{K=p} depends essentially on at least three coordinates of K. Here "nonconstant" excludes all-zero and all-one patterns; these cannot be the cut of a one-descent edge.

## 2. From the finite classification to a vertex bound

At least nine of the ten distinct unaffected 4-sets have h coefficient of magnitude 1/16, since at most one can coincide with the exceptional weight-four coefficient of H. Any coefficient of a nonnegative function attaining its mean in absolute value is saturated: the corresponding +/-1 character is constant up to sign on its positive support. The saturated sets consequently form a binary linear code W under symmetric difference; every nonzero word in it has a nonzero coefficient of magnitude 1/16.

If |K|=4, h has degree at most four, so W has maximum word weight four. As proved in the earlier [stable-sort bound](stable-sort-factorial-gap-agent88.md), its dimension is at most four and it has at most nine weight-four words. Here at least nine occur, forcing dimension four and exactly nine. In systematic form [I|M], the all-one pivot word has weight four, so each nonpivot column is even. Omitting one pivot forces each row of M to have at most one nonzero. Thus its nonzero columns are disjoint even groups; the number of weight-four words is the product of (size+1) over those groups, at most nine, with equality only for two groups of size two. In particular the union of coordinates of W has size six.

The exceptional set K must be one of the ten unaffected supports, since otherwise all ten would be saturated. Its singleton pattern p must cancel H's top coefficient (equal signs would violate |hhat|<=1/16). The positive support of h lies in a coset of the four independent saturated character constraints, hence has size at most 2^(N-4) on the N-variable cube. Any nonzero multilinear polynomial of degree at most four has support at least 2^(N-4), by the standard elementary slice-difference induction: a nonzero difference has degree one less and at least one nonzero slice at each point of its support; if the slices coincide, apply induction to the common slice. Since h is nonnegative integral and has mean 1/16, it is exactly the indicator of the coset. Thus h depends only on the six coordinates of W. Each other unaffected indicator also depends only on W. It follows that H+1_{K=p}=1+h-sum(other nine U_i) depends only on W. At least three coordinates of K are essential by the finite test, so |K union supp W|<=7. Reinstating v yields at most eight active vertices.

If |K|=5, h has only one possible nonzero weight-five coefficient (on K), and no higher one. That coefficient is saturated, as are at least nine unaffected supports. For each S in W other than 0,K, |S|<=4 and |K symmetric_difference S|<=4; adding these inequalities gives 5+2|S minus K|<=8, hence |S minus K|<=1. The projected linear code outside K therefore consists of zero and at most one unit coordinate (two different units would sum to weight two). Every unaffected support is either saturated or the unique exceptional 4-set inside K. Thus every active vertex belongs to K, at most one other coordinate, or v. This gives at most seven. The local theorem follows.

## 3. Global theorem: n<=13 for a 28-edge Property O 4-digraph

Assume a 28-edge Property O 4-digraph. It is critical by the known f(4)>=28. Every incident vertex has incidence degree >=8 by the preceding [A88 theorem](tight-cube-degree-agent88.md), so n<=14. Suppose n=14; total incidences 112 force degree eight at every vertex.

For an order L write a,b,c,d for edge counts by number of descents, and Z=a+d. Since both L and its reversal contain an increasing edge, Z>=2. Uniform random L gives E Z=28/12=7/3. Call L good if Z=2. Then P(good)>=2/3. The known pointwise inequalities 5a+b>=18, 5d+c>=18 imply that every good order has profile (1,13,13,1). Its forward and reverse active families A,B partition the 28 edges, each a tight Boolean cover with 14 edges. Every common vertex has degree four in each, and every exclusive vertex has degree eight in its family (minimum active degree four plus global degree eight).

Let s be the common vertex count, and a0,b0 the exclusive counts. Incidence counting gives 8a0+4s=8b0+4s=56 and a0+b0+s=14. The two active vertex counts agree, and s=2n_A-14. Neither can have <=8 vertices: otherwise s<=2. For s=0 or 1 each family admits an avoiding order since its expected number of increasing edges is 14/24<1; merge the orders at the common vertices. For s=2 prescribe either relative order of the common vertices. Each edge intersecting them has conditional success probability at most 1/12 (conditioning on an event of probability 1/2), every disjoint edge has probability 1/24. At most eight edges in each family meet the common vertices by their degree-four counts. The conditional expected number of hits is at most (8*2+6)/24=11/12<1. Both families admit an avoiding order with the same prescribed shared order; merge their orders by interleaving between common vertices. This contradicts Property O in every case. Hence n_A,n_B>=9 on every good order.

By the local theorem, the unique increasing anchor in A cannot contain a common vertex (such a vertex has active degree four); likewise for the decreasing anchor in B. Call an increasing edge conflicting if some incident edge has >=2 descents. Call a decreasing edge conflicting in the reversed order by the analogous rule. Good orders have no conflicting anchors.

Criticality supplies, for every edge e=(v0,v1,v2,v3), an edge f ending at v0 and an edge g starting at v3 (see [endpoint argument](tight-cube-degree-agent88.md)). These are distinct from e but may coincide with each other. Conditional on e increasing, the exact probability that f or g has >=2 descents is at least 3/5. This is a finite statement on their union, with 5<=n<=10. The same checker fixes e=(0,1,2,3), assigns sequential new labels in order of appearance in f then g, enumerates all rank permutations satisfying the conditional order, and counts the union of the two bad descent masks. Cases with f=g are checked separately. Distinct edges must have distinct supports. The minima for distinct witnesses are:

| n | representative pairs | min adverse orders / conditional orders |
|---:|---:|---:|
|5|252|3/5|
|6|1116|19/30|
|7|870|164/210|
|8|243|1372/1680|
|9|27|13607/15120|
|10|1|138906/151200|

For the same witness the minima are 5/5 at n=5 (four representatives) and 27/30 at n=6 (one). No stochastic sampling is used. Relabeling preserves conditional order counts; reversing applies the identical bound to decreasing anchors.

Thus the expected number of conflicting increasing/decreasing anchors is at least 2*28*(1/24)*(3/5)=7/5. On good orders it is zero, and on bad orders it is bounded by Z. However E[Z 1_bad]=7/3-2 P(good)<=1. Contradiction.

Consequently any 28-edge candidate has 7<=n<=13 and minimum degree eight. This rules out the former 14-vertex frontier but does not rule out 28 edges.

## Reproduction and limits

Compile: g++ -O3 -std=c++17 problems/barbosa-property-o/sims/check_anchor_degree88.cpp -o check88 && ./check88

Observed exact PASS (assertions enabled); internal 6328 supports, 3239936 assignments, 876 mass passes, 4 final n4 survivors; endpoint same initial counts, 11308 mass passes, 24 n4 and 32 n5 survivors. All conditional-order minima above reproduced. The [Lean finite checks](../sims/TightCube88.lean) separately kernel-check the preceding local 14-edge witness and the earlier pair disagreement table (four declarations, propext only). This new classification and global transfer are exact C++ plus analytic proof, not a fully kernel-checked Lean theorem. No count increment; independent review and external priority pending.
