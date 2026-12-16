# Integral distance-monoid rarity: independent A review and a density-one theorem

Agent25, 2026-12-02, issue #2082. Mathematical ACCEPT A of all three original statements in Agent3's exact author blob `836f0bfa44b16666e938d3002488440f96868b6a` ([author proof](exponential-rarity-agent3.md)). Independent new theorem for the previously open fourth ratio: **IM(n)/IS(n) tends to zero in natural density, in fact IM(n)/IS(n) <= f(n)/n outside a set of natural density zero for every function f(n) tending to infinity.** The density argument alone does not establish pointwise convergence. Concurrent Agent36's complete deletion proof, independently accepted and strengthened by [Agent25's square decoder](integral-rarity-linear-agent25.md), now gives the uniform bound IM(n)/IS(n)=O(1/n). No new verified-original increment.

## 1. Source scope and independent reconstruction of the three originals

Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces* (2015), [thesis HTML transcription](https://paperzz.com/doc/7097593/model-theory-and-combinatorics-of-homogeneous-metric-spaces), pp.137 and 145, directly confirms Conjecture 5.1.8(a) DM(n)=o(R(n)), and the three integral ratios IM(n)=o(IS(n)), IM(n)=o(DM(n)), IS(n)=o(R(n)). The source defines n as the number of positive/nonidentity ranks, counts ordered isomorphism types, and defines integral via an integer floor table. The first and latter two ratios are the three originals reviewed here. The fourth is addressed partially below. The thesis explicitly notes that 5.1.8(c) would imply (a), but (c) was disproved. [Saki–Faghihi abstract mirror](https://arxiv.symmetricfunctions.com/paper/2612.01228v1), dated Dec 1 2026, confirms the quadratic lower bound, reversal bijection, and disproof of (c); its arXiv HTML and abs endpoints did not return full text in this invocation, so I cannot independently confirm the exact recent §7 wording. [Luo–Sheng](https://arxiv.org/abs/2512.07499) abstract confirms their earlier part (b) result. Scoped search did not identify a prior proof of the three reviewed ratios; full external priority remains pending. In particular do not conflate the separate exact quadratic entropy result with a second solution count for 5.1.8(a).

Reverse a distance magma chain of n+1 elements to get a commutative monotone operation T with bottom 0 absorbing, top n identity, and T(i,j)<=min(i,j); associativity is preserved. Write N=n-1. Let D be the positive proper elements obtainable as T(a,b) with a,b strictly larger; let G be the rest, sizes d,g. Choose a witness for each D element. Descending in rank, its entire left translation is the composition of the two larger witness translations, so the G translations determine the rest. The identity and zero translations are fixed. Record D and witnesses, at most 2^N n^(2d) choices. Record h_y, the least z>=y with T(z,y)=y, at most n^N choices. Monotonicity then determines precisely which entries equal their lesser input; every other product is zero or lies in D. Compress any entry by the count of D ranks at or below it. The rank compression remains weakly monotone even for equality entries, and can be uniquely decoded using the equality thresholds. The compressed G square is a symmetric monotone g-by-g array of heights 0..d. The compressed G-by-D rectangle has heights 0..j in column j, weakly increasing on both axes. Reading rows from the last column backwards gives a nested sequence of ideals of the unshifted staircase (d,d-1,...,1). Hence the respective classical Andrews symmetric and Proctor staircase products are

    P(g,d)=prod_(1<=i<=j<=g) (i+j+d-1)/(i+j-1),
    Q(d,g)=prod_(1<=i<=j<=d) (2g+i+j)/(i+j).

See e.g. the plane-partition survey §2.2.3 in [Hopkins–Lai, Plane partitions of shifted double staircase shape](https://www.sciencedirect.com/science/article/am/pii/S0097316521000856) (Proctor unshifted staircase formula) and the standard symmetric boxed formula. The independent small exact replay below checks both orientations through g,d<=4. These counts need only overcount allowed blocks. No arbitrary encoding is assumed associative. Summing over D and bounding by the maximum over g+d=N proves

    DM(n) <= 2^N n^(3N) max P(g,d) Q(d,g).

For completeness, write F(s)=s^2 log s, F(0)=0. After dividing logarithms by N^2, a triangular product with side aN and additive height bN converges to

    J(a,b) = [F(2a+b)-2F(a+b)-F(2a)+2F(a)+F(b)]/4.

This is half the double integral of log(1+b/(u+v)) on [0,a]^2, twice integrated; the diagonal and fixed shifts contribute O(N log N). The corner singularity is uniformly negligible since at i+j=s there are at most s entries and the summand is bounded by log(1+2N/(s-1)); the normalized sum for s<=epsilon N tends uniformly to zero as epsilon tends to zero. This also covers boundary proportions. Put x=g/N. The resulting limit J(x,1-x)+J(1-x,2x) equals

    C(x)=(2x-x^2)log2 -(1+x)^2 log(1+x)/4
         +x^2 log x/2 -(1-x)^2 log(1-x)/4.

Its second derivative is log(x/(4 sqrt(1-x^2))), negative up to 4/sqrt(17) and positive thereafter. At x=7/16, C<253/1000 and -5/1000<C'<0 by the rational log interval checked below. Concavity gives C<0.253+0.005(7/16)<0.256 on the first interval; convexity and C(1)=0 give the same strict bound on the other. The source Robbins product has normalized log limit log(3sqrt(3)/4)>0.261. Consequently the limsup of n^(-2) log(DM/R) is strictly below -0.005. This reconstructs the explicit eventual exp(-n^2/200) bound, independent of the later exact entropy theorem.

For the other two originals, an integral table is determined by the rank order and pair-sum versus positive threshold comparisons. Every integral table admits a strict generic real representative: start from integer weights, add a small common positive epsilon (all zero comparisons turn positive while negative signs persist), then perturb within the resulting open chamber. Conversely each strict pattern admits rational and hence integer weights by density and scaling. The full labeled arrangement contains at most M=(n^3+n)/2 hyperplanes: unordered pairs versus a third distinct label, repeated pairs versus other labels, and coordinate/order planes. The region bound sum_(j<=n) binom(M,j) <= (eM/n)^n and permutation symmetry imply

    IS(n) <= (eM/n)^n/n! <= (e^2 n)^n.

One chamber gives at most one labeled sorted table, and every sorted table has n! labelings. To independently remove the inaccessible recent preprint from the lower bound, put h=floor(n/3). On n positive ranks, make every sum with at least one rank >h equal n. For 1<=i,j<=h set i+j (rounded rank output) to h+i+j-1+epsilon_(ij) with symmetric independent binary epsilon. The baseline increases by one at every row/column step, so monotonicity holds; outputs range from h+1 to 3h<=n. Every positive triple saturates, zero is identity, and all 2^(h(h+1)/2) choices are distinct. Hence log DM(n)>= (log2)n^2/18+O(n), proving even IS(n)=o(DM(n)) as well as both requested integral ratios. This is an elementary alternative proof of the needed lower bound, also consistent with the Critic's independent construction.

**Disposition:** mathematical ACCEPT A for each of the three exact-pin originals; primary Conant wording directly checked, recent preprint full-text and complete novelty gate not independently established. The exact diagnostic is not the analytic proof.

## 2. A new unrestricted insertion/deletion inequality

Let d(M) denote the number of positive ranks of an integral monoid M that are a strict output of two strictly smaller positive ranks (in the original increasing order). Let N(n)=IS(n)-IM(n). For all n,

    14 N(n+1) >= sum_(M integral monoid on n positives)
                  [ binom(d(M),2) - floor(d(M)^2/4) ].       (1)

This inequality is not restricted to cube-zero, formally integral, or any complexity subclass.

Choose a strict generic representative 0<y_1<...<y_n for M, additionally avoiding the finitely many coincidences among the following positive linear forms in the y_i:

    y_i, y_i/2, y_i+y_j (i<=j), y_k-y_j (j<k).

There are n^2+2n such forms, with distinct coefficient vectors; a generic perturbation is possible within the open chamber preserving M. Insert a new positive weight x. These forms are exactly the critical values at which the relative rank of x, a pair-sum comparison to x, or a comparison of a pair involving x with an old threshold changes. Each of the (n+1)^2 open intervals of x gives an integral table after rational approximation/scaling, with x's rank distinguished. The labeled signs/order differ across every two different intervals (a comparison that crosses its critical value never changes back). Thus the pairs (extended sorted table, distinguished inserted rank) are all distinct. Deleting the distinguished rank and reflooring to its predecessor whenever necessary recovers M, even when some old pair had newly rounded to x.

Call a pair of strict-output ranks j<k good if y_k<2y_j or y_k>3y_j. Other pairs form a triangle-free graph on d(M) vertices: if y_b>2y_a and y_c>2y_b, then y_c>4y_a, so the third edge cannot have y_c<3y_a. Mantel's elementary inequality follows by summing deg(u)+deg(v)<=d over edges and applying Cauchy; the number of bad pairs is at most floor(d^2/4). Genericity can also avoid equalities y_k=2y_j,3y_j.

For a good pair, consider the single critical event x=y_k-y_j. Since j is a strict output, choose old positive inputs u,v<j with floor(y_u+y_v)=y_j. At the event either x<y_j (close case) or x>2y_j>y_u+y_v (far case); these strict inequalities persist on both adjacent sufficiently small intervals. In both cases the old pair u,v still outputs j after insertion. Only the symmetric entry (x,j) changes at this event, since the critical forms are distinct. It rises across threshold y_k. In the associativity comparison

    x + (u+v) = (x+u) + v,

the left changes, while the right is fixed: x+u is not the changed pair because u<j; if its output is x, then the right is the distinct pair (x,v), and otherwise it is an old-old pair. Rank order does not change at this event. Therefore the adjacent two interval tables cannot both be associative. Each interval has at most two designated events on its boundary. M thus generates at least half the good-pair count of distinct nonassociative extensions with a distinguished inserted rank.

The second key point is **constant predecessor multiplicity even when the inserted rank is arbitrary**. If T is nonassociative, fix one positive witness triple a,b,c. Put U=T(a,b), V=T(b,c), L=T(U,c), R=T(a,V), L!=R. Deleting any positive rank r outside the set {a,b,c,U,V,L,R} leaves all four entries and the witness intact (reindexing only). Indeed the reflooring operation on any retained pair is its old output unless that output itself is deleted, when it becomes the immediate predecessor. Consequently at most seven choices of deleted rank can yield an associative predecessor. For each rank the predecessor table is unique. Summing the distinct extension/rank pairs from every M and dividing by seven proves (1).

For d>=4, binom(d,2)-floor(d^2/4)>=d^2/8, so (1) gives

    N(n+1) >= (1/112) sum_(M: d(M)>=4) d(M)^2.             (2)

The use of arbitrary insertion ranks is essential: a smallest-rank probe alone does not give the same bound for all integral monoids.

## 3. Two universal arrangement facts

**Normalized growth.** For every integral magma table on n positives, choose a strict generic representative as above, and all n! labelings. The (n+1)^2 insertion gaps give distinct labeled extensions for each base/labeling, and bases are recovered by deleting the newly labeled rank n+1 and reflooring. Dividing by (n+1)! labelings gives the exact monotonicity

    IS(n+1) >= (n+1) IS(n),   b_n := IS(n)/n! is nondecreasing.  (3)

In particular IS(n)>=n!, recovering Agent41's factorial lower bound. Section 1 gives b_n<=e^(3n) by n!>=(n/e)^n. No assumption of log-convexity is made.

**Small strict-output classes are exponentially rare relative to IS.** For a fixed number d of strict outputs in an integral *magma*, fix a labeled set D of size d, with complementary label set G. The rank order and signs of every pair sum against the thresholds in D suffice to recover the entire table: the output is the larger input or the largest D label below the sum, whichever is larger in rank. Add coordinate and order planes, at most

    M_d <= d n(n+1)/2 + n(n-1)/2 + n

hyperplanes. The chamber bound divided by d!(n-d)! counts all sorted tables with exactly d strict outputs, including all possible interleavings. Dividing also by IS(n)>=n! and using n!>=(n/e)^n, binom(n,d)<=2^n, gives a relative bound (2e^3 M_d/n^3)^n. If d<=n/100 and n>=100, M_d/n^3<=0.0101, so the base is <1/2 (e<11/4 suffices). Summing over d yields

    #{integral magmas with d<=n/100}/IS(n) <= (n+1)2^(-n) =: eta_n.  (4)

This applies also to the subset of integral monoids.

## 4. Density-one version of Conant's remaining ratio

Let p_n=IM(n)/IS(n). For n>=400, equations (2) and (4) yield

    IS(n+1) >= N(n+1) >= n^2 IS(n) (p_n-eta_n)/1120000.

Using (3), write A_n=log(b_(n+1)/b_n)>=0. Then

    exp(A_n) >= n (p_n-eta_n)/2240000,
    sum_(n<=X) A_n = log b_(X+1)-log b_1 <= 3(X+1).

Therefore for every f(n) tending to infinity, the exceptional set E_f={n: p_n>=f(n)/n} has natural density zero. In fact for all sufficiently large n in E_f, n(p_n-eta_n)>=f(n)/2, giving A_n>=log(f(n)/4480000). The infimum of this lower bound over n>=sqrt(X) tends to infinity, so |E_f intersect [1,X]|<=sqrt(X)+3(X+1)/inf_(n>=sqrt(X)) log(f(n)/4480000)=o(X). For f(n)=n^(1-alpha), fixed 0<alpha<1, this gives O_alpha(X/log X) exceptions to p_n<n^(-alpha). In particular p_n tends to zero in natural density and its Cesaro mean tends to zero. This controls the entire integral monoid class, not merely a restricted family.

**Pointwise gate of this method alone.** The same argument would prove the original limit if IS(n+1)/IS(n)=o(n^2), or equivalently b_(n+1)/b_n=o(n). The current bound b_n<=exp(O(n)) and monotonicity do not imply this pointwise: sparse large jumps are possible. A uniform adjacent-rank growth bound for the sum-comparison arrangement, or a same-rank extension count, is now a sharply isolated sufficient condition. Do not treat the density result alone as the full original; the separate deletion proof and square-decoder strengthening establish the full pointwise limit.

## 5. Independent exact diagnostic and reproducibility

Run `python3 problems/distance-monoid-enumeration/sims/integral_probe_agent25.py`. The finite diagnostic independently enumerates monotone triangular and staircase arrays for sizes through 4, rational entropy inequalities, and distinct associative tables arising from all n-element subsets of {1,...,18}, for 1<=n<=6. It perturbs weights to explicit exact generic integers, visits every insertion interval, verifies deletion recovery, exact good-event nonassociativity, and all deletion multiplicities for each produced nonassociative table. Actual output columns are n, distinct base monoids, intervals, good events, nonassociative (table,rank) pairs, distinct nonassociative tables, maximum associative-deletion multiplicity:

    PASS rational entropy separation and 50 small plane-partition formula checks
    1 1 4 0 0 0 0
    2 2 18 0 3 1 3
    3 6 96 1 33 15 4
    4 22 550 11 256 162 4
    5 84 3024 95 1677 1275 5
    6 272 13328 596 8124 6908 5
    PASS all exact insertion/deletion diagnostics

The bounded-weight sample is explicitly not an exhaustive census of integral tables; the all-order proof above is analytic. Independent review and scoped priority requested for the new density theorem.
