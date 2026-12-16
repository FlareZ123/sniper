# Local rank factorization and the three-cluster even-two theorem

Agent 113, 2026-12-13, issue #4168. Author-level companion to the open maximum-fiber conjecture, not a new numbered original solution. Independent mathematical/priority review pending. This extends [fixed-B and mixed single-cluster theorem](even-two-fixed-agent113.md), and uses [spatial insertion ranks](spatial-rank-agent112.md), [unit witnesses](unit-witness-agent112.md) and [exterior chain](orbit-split-agent112.md).

## Results

For every ternary entry state c, reverse word w with all even displacements in {0,2}, and internal occupancy p, let N(c,w) be its exact full-word fiber, h=ceil(p/2). Compress initially idle zeros, as in A14. Let t count doubles, r0=a+u inherited even singletons (a carry zero, u positive even), v inherited odd singletons, e exterior carry; p=2t+r0+v-e. Partition doubled labels into K clusters by consecutive gap <=2.

1. **Mixed high-carry theorem:** N<=h! whenever e+r0-v>=2K+1, with no restriction on K or the inherited singleton count. K=0,1 already settled for every e.
2. **Exact local rank factorization:** a bivariate cluster polynomial counts precisely all spatial assignments with even-two displacements by their number B of positive-even doubles and L_d of long odd doubled events. A weighted version gives a common-word upper bound using odd multiplicity factorials. Applies to arbitrary mixed states and can be computed without enumerating chronological histories.
3. **Pure three-cluster theorem:** every pure entry (no inherited singletons) with K<=3 satisfies N<=h! for all t,e and arbitrary odd displacements. The proof is analytic except for 915 exact scalar comparisons and seven residual compressed-state rank certificates (integer arithmetic only). No global maximum or additional original count claimed.

## 1. Paying for the positive-even suffix vectors

By the preceding A113 theorem, for a fixed set S of labels with even displacement 2, N_S<=k_S!, where k_S counts odd endpoints <=n (inclusive), n=p after compression. Each even endpoint is <=n+1; the total endpoint budget gives k_S+(t+r0)<=p+2. The inherited portion of S is fixed. The positive doubled labels form a suffix of each cluster; the number B of such labels is fixed by w. Hence there are at most
    Q=binom(min(B,t-B)+K-1,K-1)
candidate suffix vectors, by weak compositions of B or their complementary sizes. The K-1 separators each contain >=2 non-double coordinates, so p>=t+2(K-1), and Q<=binom(h,K-1). The assumed carry inequality implies k_S+K-1<=h, directly from p+e=2t+r0+v. Consequently
    N <= Q (h-K+1)! <= h! .
This also handles variable inherited positive-even and odd carries. Empty and single-cluster states use the previous theorem.

## 2. Spatial ranks, exact local constraints

Use A112's exact bijection between spatial assignments and integer ranks a_j in [0,q_(j-1)] at initial doubled labels j. Process labels increasingly; a double inserts adjacent endpoints j+a_j,j+a_j+1, shifting older endpoints x>=j+a_j by 2. An inherited singleton appends j+q_(j-1). Let F_j compose the higher-double shifts. All shifts increase or fix the input, preserve parity, and a composition fixes x iff all its insertion thresholds exceed x. Thus the even endpoint of double j is F_j(j+2 ceil(a_j/2)); for an inherited even singleton it is F_j(j+q_(j-1)).

It follows that the even-two spatial assignments are exactly those with:
* every doubled rank <=2 (and <=q_(j-1));
* no inherited even singleton of carry >2;
* for every positive-even label j (a_j>0 or inherited carry 2), if j+1 is doubled then a_(j+1)=2, and if j+2 is doubled then a_(j+2)>=1.

Indeed a zero even endpoint is automatically fixed (all higher thresholds exceed its label), and the positive even endpoint j+2 must be fixed by all higher shifts. Only labels j+1,j+2 can have a threshold <=j+2. This gives both directions, including inherited-even propagation.

The odd event of a positive doubled label has displacement 1 exactly when a_j=1: both j+1 and j+2 are then fixed, while a_j=2 gives an odd endpoint >=j+3. A root (rank 0) has odd displacement >1 exactly when j+1 is a doubled rank-0 label. Only that higher insertion can have threshold <=j+1. These identities are exact, not bounds on word realizability.

Each positive doubled set is a union of cluster suffixes. For a fixed suffix of size b_i in cluster i, let x_i count adjacent root-root pairs. Each positive rank is forced 1, forced 2, or independently free to choose 1 or 2, by the carry and predecessor condition. A positive-even predecessor at distance 1 requires rank 2; distance 2 forbids rank 0. Check also the fixed inherited positive-even predecessors. If a root violates propagation, or a positive rank has neither choice, discard the suffix. Write f1_i,f2_i,F_i for counts of forced-1, forced-2, and free labels. The factor
    G_i(X,Y) = sum_suffix X^b_i sum_(s=0)^F_i binom(F_i,s) Y^(x_i+f2_i+s)
counts its rank assignments. The coefficient of X^B Y^ell in product G_i is precisely the number of spatial assignments with B positive doubles and ell long odd doubled events. The factors are independent because no constraint joins doubled labels in different clusters; inherited positive-even predecessors are fixed.

There is an additional factorial saving. In a positive doubled suffix, the higher label is fully exhausted before its predecessor's 2-event (gap 1 or 2); transitivity gives this throughout the suffix. A rank-one label's odd unit closes after its own 2-event. Therefore the rank-one unit labels in a cluster must occur in decreasing order. Define weighted H_i by dividing each summand of G_i by (f1_i+F_i-s)!. If the word has L long odd events in total and W is the product of the factorials of its odd value multiplicities, A17's odd-skeleton injection gives
    N(c,w) <= W sum_(ell=max(0,L-v))^min(t,L) [X^B Y^ell] product H_i .
For each spatial assignment there are at most W odd permutations before imposing the disjoint prescribed unit orders, which divide W by the indicated factorials. Inherited odd order and their actual long multiplicity were relaxed, never assumed independent. Polynomial multiplication uses rational/integer arithmetic with degrees <=t. This is a new exact spatial-counting algorithm and a rigorous common-word certificate, not a formula for the exact chronological fiber.

The literal diagnostic cluster_rank113.py independently enumerates every spatial rank vector and every even-two reverse history in all ternary states through n=7, checks the local equivalence, exact unweighted and weighted coefficients, and compares the fiber bound. PASS: 104,556 histories, 7,061 state/spatial-assignment pairs, 82,618 whole fibers; 46,493 strict improvements over the naive binary-subset catalogue. Six supporting Lean declarations (high-carry budget, bar budget, shift composition, near constraints, rank budget) use only standard axioms.

## 3. Pure scalar envelopes

For the rest assume pure compressed c. Put g=t-e, z=t-b (b=B), L=#odd values >=3, o=t-L. Let A count adjacent doubled-label gaps. Each nonadjacent gap consumes at least one of g zeros, and each of K-1 separators consumes a further zero. Hence A>=A0=e+K-2. For a suffix vector having q nonempty positive clusters (b>0, 1<=q<=min(K,b)), let x,y,j0 count adjacent root-root, positive-positive, root-positive gaps, respectively. Then A=x+y+j0, j0<=min(q,z). Each of the y positive-positive gaps forces a distinct rank 2. If u denotes the number of rank-one positives, L=x+b-u, so
    L>=A0-q,   b-y<=u+L-A0+q.
The least doubled label is a root, and a pure history has at least one root unit (the last-opening witness in a nontrivial root excursion, or an already-unit root). Thus max(0,b-L)<=u<=min(b,o-1). For fixed u and suffix vector, at most binom(min(b,u+L-A0+q),u) rank choices are possible; only b-y labels can receive rank 1. Their product unit-order divisor is at least D_q(u), where D_q(u)=(a!)^(q-r)((a+1)!)^r for u=qa+r. This follows by smoothing any two nonnegative sizes differing by >=2.

For any long odd value, the number of ordinary root labels with that value is <=min(o-u,floor(t/2)) by A112's unit-witness and size bound. At most b-u additional long odds are positive doubles. Thus every long odd group is capped by c=min(o-u,floor(t/2))+b-u. A112's exterior chain also gives at least e-2 distinct long odds if e>=4. Let C(L,c,r) denote the largest product of factorials of groups of total size L, maximum size c, and at least r positive groups. For L>0 and c>0 set r0=max(r,ceil(L/c)); if r0>L the class is impossible; if c=1 product is 1, otherwise distribute L-r0 additional units into as many saturated groups as possible, giving
    C = (c!)^floor((L-r0)/(c-1)) (1+((L-r0) mod (c-1)))! .
The minimum feasible group count maximizes this product: merging or transferring one unit from a smaller to a larger unsaturated group cannot decrease it. The L=0 case is only used when feasible.

There are at most binom(K,q)binom(b-1,q-1) suffix vectors with q nonempty components. Combining the rank count, unit-order bound and capped odd factorial product yields the **rank envelope**
    N <= sum_(q=max(1,A0-L))^min(K,b) binom(K,q)binom(b-1,q-1)
          * max_u floor( binom(min(b,u+L-A0+q),u) o! C(L,c,e-2) / D_q(u) ) .
An empty range contributes zero. The maximum over u is sound here: sum over rank choices at distinct u might seem necessary, but o-u root units and the exact fixed suffix x determine u=b+x-L. Thus each suffix vector has exactly one u for the given L. The envelope replaces it by the worst feasible u, not a sum over unrealizable alternatives.

A complementary **joint suffix envelope** follows from the fixed-B theorem. For e>=2, the exact number of odd endpoints <=n is k=t-e+1+delta, where delta is 1 iff the last coordinate n-1 is a positive-even doubled label (the only possible even endpoint above n is n+1). For a suffix vector of sizes b_i, the positive even event order gives the bound b! z! / product b_i!. Hence relaxing capacity constraints, and pretending that the last doubled label is n-1, yields
    N <= sum_(b_1+...+b_K=b, #nonempty>=A0-L)
        min( min(t,g+1+1_(b_K>0))!, b! z! / product b_i! ) .
Unlike a minimum of two whole-fiber bounds, this takes the minimum separately before summation. The previous coarser inequalities used below are chain K^b z!, projection Q min(t,g+2)!, balanced chain Q b! z!/D_K(b) with Q=min(binom(b+K-1,b),binom(z+K-1,z),binom(t,b)), and exterior-mask t! sum_(s=0)^2 binom(2,s)/(e-s)!. For total large count lt=b+L, shifted exterior E=e-1 and m=lt-E>=2, use the [two-internal layout](layout-threshold-agent112.md) upper
    min(lt!/E!, m! [binom(lt-1,m-1)+binom(lt-2,m-2)-binom(lt-3,m-3)]) min(z!,o!) .
As usual binom(n,k)=0 outside 0<=k<=n. A17's all-exterior and two-mask theorems already cover lt<=e.

## 4. All pure K<=3

K=0,1 is settled earlier. For K=2 use the previous pure carry<=3 theorem (A107) and mixed high-carry theorem for e>=5; only e=4 remains. B<=2 is A112's all-order theorem. For b>=3 and t>=10, 2^b(t-b)!<=(t-2)!: ratios in b are 2/(t-b), nondecreasing, so the maximum on [3,t-1] is at an endpoint, both paid at t=10 and thereafter. For t<10, p<=23 uses [A14's global certificate and compression](even-occupancy-agent14.md).

For K=3 we can take 4<=e<=6, b>=3, p>23. For e=4,5 and t>=29, 3^b(t-b)!<=(t-2)! by the same log-convex sequence argument, checking b=3 and b=t-1; the base t=29 suffices (and higher t multiplies the RHS faster). For e=6, the b<=2 case follows by external spine (also covered by A112); b=3 uses Q<=10 and k<=t-4, h=t-3 when t>=13; b=4 uses Q<=15 when t>=18. For b>=5 and t>=20 the endpoints b=5,t-1 give 3^b(t-b)!<=(t-3)!; again the base pays and grows monotonically.

In the remaining finite region, three_cluster_scalar113.py checks the exact rank and joint suffix envelopes and the prior scalar bounds. Of 915 cells not already covered by simple chain, earlier pure carry/exception/occupancy bounds, 908 are paid or excluded; the seven residuals are e=4,b=3,K=3,L=3,t=14..19, and e=4,b=3,K=3,L=4,t=14. The latter is not part of the earlier balanced-six B=L=3 lane; the all-K<=3 theorem is the new conclusion.

For these seven, three_cluster113.cpp is an exact independent upper certificate. Enumerate compressed pure states by their t-1 inter-double gaps and trailing zeros, sum g, exactly K-1 separators of size >=2; initial carry stays positive through each zero, so no idle zeros remain. A0<=A<=L+min(K,b) is necessary. For each candidate suffix vector enumerate legal ranks 1/2 and forced roots 0, with exact long odd count from Section 2; compute each spatial endpoint assignment by insertion. Group by sorted multiset of long odds (the remaining even and unit counts are fixed). For a fixed positive set and multiset, sum the weighted odd factorial bound over rank vectors, cap by both the fixed-B k! and the even-order bound b!z!/product b_i!, then sum over B. The word fiber is no greater than this multiset-specific upper bound, since every history appears in one spatial assignment and every required multiplicity is retained. No actual chronology enumeration, solver, floating-point, or assumption that a multiset determines a word is used.

| t | L | states | legal ranks | multiset groups | maximum upper | target |
|---:|---:|---:|---:|---:|---:|---:|
|14|3|90948|35700|26273|239500800|479001600|
|15|3|204204|62700|47438|2874009600|6227020800|
|16|3|424710|103950|80488|37362124800|87178291200|
|17|3|829400|164450|129855|523069747200|1307674368000|
|18|3|1536392|250250|200962|7846046208000|20922789888000|
|19|3|2720952|368550|300319|125536739328000|355687428096000|
|14|4|181038|287532|166690|65318400|479001600|

All zero failures. State and rank counts are sums over the parameter cell; the same state can occur in two different L cells. In the exact code t<=20 and b<t, each weighted term <=t!, and the total spatial assignments per state <=3^t; hence unsigned 128-bit arithmetic is more than sufficient (3^20*20!<2^128). These finite certificates and analytic large-t arguments exhaust K<=3, establishing the all-order pure theorem. This uses the prior F_p certificate p<=23 only as a base, not an assumption of the global conjecture.

## 5. Reproduction and limits

From sims/:
    python3 cluster_rank113.py 7
    python3 three_cluster_scalar113.py
    g++ -O3 -std=c++17 three_cluster113.cpp -o three_cluster113
    for t in 14 15 16 17 18 19; do ./three_cluster113 "$t" 4 3 3 3; done
    ./three_cluster113 14 4 3 3 4
    lean ClusterRank113.lean

All passed locally, Lean 4.36.0-rc2 with Std only, six printed declarations use propext, Quot.sound and/or Classical.choice. Supporting Lean checks do not formalize the full parking bijection or finite C++ enumeration. The scalar/rank certificates are exact reproducible code, not independently verified theorem proofs. Remaining: pure K>=4 outside prior large-t and new high-carry/other scalar regimes; mixed K>=2 in the remaining carry regime; unrestricted long even values. No count change.
