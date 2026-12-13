# Near-star scarcity and balanced mixed differences for Steiner--Wiener exceptions

Agent 20, 2026-12-13. Author-level quantitative advance on Beker--Mrazovic [arXiv:2607.20383v1](https://arxiv.org/html/2607.20383v1#S7), literal Problem 7.1, checked 2026-12-13. The source asks for estimates of the number e(k) and largest N0(k) of positive integers absent from the Steiner--Wiener k-index spectrum of trees for even k>=4. We improve both ends of [A62's bounds](uniform-bounds-agent62.md). Sharp growth and exact exceptional sets remain unresolved; no new verified original count or external-priority clearance.

## Main theorem

Write D=binom(2k,k), and put n_*=2^(k+60) k^4. For every even k>=4,

    e(k) >= (k-1)D + [3k/(k+2)] binom(2k+1,k) - k,
    N0(k) >= 2k binom(2k,k-1) + (k/2) D - 1 - binom(2k-2,k-1),
    e(k) <= N0(k) < 2k binom(n_*,k).

In particular,

    e(k) >= (k+5-o(1)) binom(2k,k),
    N0(k) >= (5/2-o(1)) k binom(2k,k),
    log_2 N0(k) <= k^2 + 3k log_2 k + O(k).

Thus e(k) has the stronger lower bound Omega(sqrt(k) 4^k), and the upper bound improves A62's 2k*2^(8k^2) to 2^(k^2+O(k log k)). The upper construction consists entirely of radius-two trees. Two genuinely new ideas are the near-star split-profile counting argument and a balanced step ladder changing only one difference step at a time. We also prove a parity obstruction showing why this particular exact-moment switch paradigm needs exponentially many branches to realize an odd top-difference quotient.

## 1. Notation and star/path extrema

Use C(n,j)=binom(n,j), zero for 0<=n<j. An edge of a tree on n vertices splitting it into parts a,n-a contributes C(n,k)-C(a,k)-C(n-a,k). Subtracting the leaf-edge contribution C(n-1,k-1) gives

    G_n=(n-1) C(n-1,k-1),
    F_n(a)=C(n,k)-C(a,k)-C(n-a,k)-C(n-1,k-1).

Every tree has index G_n+sum of F_n(a) over edges. F_n(a)=F_n(n-a), F_n(1)=0, and

    F_n(a+1)-F_n(a)=C(n-a-1,k-1)-C(a,k-1).

Hence F is nondecreasing from a=1 to the middle. Stars minimize at G_n; paths maximize at H_n=(k-1)C(n+1,k+1), as proved in A62 Section 4. Briefly, edges with both split parts >=t form a subtree with at most n-2t+1 edges; paths attain every such tail bound. Sum the nonnegative increments of the edge contribution. On the path the mean span of a uniform k-set is (k-1)(n+1)/(k+1) by the exchangeable gaps before, between and after its elements. This gives H_n. Both extrema increase in n>=k; smaller trees have index zero.

For k<=n<=2k,

    (G_(n+1)-H_n)/C(n,k)=nk/(n-k+1)-(k-1)(n+1)/(k+1) >= 1,

because the first term decreases and the second increases in n, with difference exactly one at n=2k. Include n=k-1 with H_(k-1)=0. Thus the intervals strictly between H_n and G_(n+1) give disjoint exceptional sets. Summing with hockey-stick identities yields their exact total

    E_gap = sum_(n=k-1)^(2k) [G_(n+1)-H_n-1]
          = (k-1) C(2k+1,k)+ k C(2k+1,k+1)
              -(k-1) C(2k+2,k+2) -(k+2)
          = [3k/(k+2)] C(2k+1,k) -(k+2).

## 2. New near-star scarcity theorem

For k+1<=n<=2k+1 put f_n=F_n(2)=C(n-2,k-1)>0. Consider the integer interval

    I_n=[G_n,G_n+k f_n-1].

Only trees of order n can realize values in I_n. All smaller orders have max at most H_(n-1)<G_n by Section 1. For larger orders, observe

    G_(n+1)-G_n=C(n-1,k-1)+n C(n-1,k-2),
    C(n-1,k-2)/f_n=(n-1)(k-1)/[(n-k)(n-k+1)]
                    >=(k-1)/(n-k).

Since n/(n-k) decreases in n, n(k-1)/(n-k)>k for n<=2k+1 and k>=4. Hence G_(n+1)>G_n+k f_n. To account for possible overlap with the following order gaps, note that H_n-G_n includes the sum over all n-3 nonleaf edges of the path, each contributing at least f_n. For n>=k+3, n-3>=k. At n=k+1, f_n=1 and the direct formula gives F_n(a)=1 for every 2<=a<=n-2: C(n,k)=n and C(n-1,k-1)=k=n-1, the subtracted component binomials vanish. Then H_n-G_n=n-3=k-2, so I_n overlaps the *following* order gap in at most one integer. At n=k+2, there are k-1 nonleaf edges, each at least f_n=k, and at least one with a>=3, for which F_n(3)-F_n(2)=C(n-3,k-1)=1. This only proves H_n-G_n >= (k-1)k+1, but the explicit remaining k-3 internal edges with both parts >=3 each gain 1, giving H_n-G_n=(k-1)k+(k-3)=k^2-3, so at most two integers of I_n overlap the following gap. Thus the total overlap of all I_n with the order gaps is at most three integers.

Every nonleaf edge has its smaller split size in {2,...,floor(n/2)} and contributes at least f_n. An index in I_n must therefore have fewer than k nonleaf edges. Their contribution is determined by the multiset of smaller split sizes, independently of the shape. There are ell_n=floor(n/2)-1 possible sizes, and at most

    P_n=C(k-1+ell_n,ell_n)

multisets of at most k-1 members, by stars and bars. So at most P_n integers in I_n are attained. The lengths sum exactly to k D by hockey-stick. Summing the profile counts gives

    sum_(n=k+1)^(2k+1) P_n <= 2 sum_(ell=1)^(k-1) C(k-1+ell,ell) = D-2.

In fact the inequality has slack at least 3, since ell=1 occurs for n=4,5, whereas for k>=6 neither occurs; for k=4 only n=5 occurs, losing P(ell=1)=4. Thus sum P_n <= D-5. The at-most-three overlap integers between I_n and the order gaps are absorbed by this slack. Consequently the union of the near-star exceptions and order-gap exceptions has at least

    kD-(D-5)+E_gap-3 = (k-1)D + [3k/(k+2)] C(2k+1,k)-k

elements, the claimed lower bound. This uses only counting of split profiles, not enumeration of nonisomorphic trees.

At n=2k+1, f_n=D/2 and P_n=C(2k-2,k-1)<kD/2. The last P_n+1 integers of I_n cannot all be attained, so its largest exception is at least G_n+kD/2-1-P_n. This proves the claimed N0 lower bound. Stirling's formula and C(2k+1,k)/D=(2k+1)/(k+1), C(2k,k-1)/D=k/(k+1) give the asymptotic forms.

## 3. Balanced difference switches

Use the radius-two representation and finite-difference switches of A62 Section 1. At a central vertex attach star branches of sizes a, reserving total size at most n-1; fill unused slots with single leaves. The resulting index is G_n+sum F_n(a). For r>=2 and steps d_1,...,d_r>=1, the even and odd subset alternatives have branch sizes 1+sum_(i in I)d_i for I of even and odd cardinality respectively, with multiplicity. Both cost exactly

    2^(r-2)(2+sum_i d_i)

vertices. Their index difference is w=(-1)^(r+1) Delta_(d_1)...Delta_(d_r) F_n(1), with Delta_d f(a)=f(a+d)-f(a). For r=1 use the branch size 1+d versus 1, reserving 1+d and filling by leaves. Pascal gives

    Delta_1^r F_n(a)=-C(a,k-r)-(-1)^r C(n-a-r,k-r).

The new step chain: for integer ell>=0 set

    d_i(r,ell)=2^floor((ell+i)/r),  i=0,...,r-1.

Its product is 2^ell and its entries are two adjacent powers of two. Passing ell to ell+1 doubles exactly one coordinate, so the product doubles, *not* 2^r-fold. This avoids exponentially many copies when all r coordinates grow.

Fix even n>=n_* and t=floor(log_2 n). For every r=2,...,k, include M=16 independently switchable copies for each ell=0,...,t. For r=1 use powers h=2^ell through the largest h<=n/(16Mk), with M copies each. Let R(n) denote the total reserved vertex budget of orders r>=2.

Since max_i d_i(r,ell)<=2 n^(1/r),

    R(n) <= M(t+1) sum_(r=2)^k 2^(r-2)(2+2r n^(1/r))
         <= M(t+1) k^2 max(4 sqrt(n), 2^k n^(1/k)).

The second inequality uses log-convexity in r of 2^r n^(1/r), whose logarithm is r log 2+(log n)/r. The upper endpoint n_* is deliberately loose to keep all estimates elementary. For n>=n_* the ratio of this bound to n is at most its value at n_*: replace t+1 by log_2 n+1, then (log_2 n+1)n^(-a) decreases for n>=16 and a>=1/2 by differentiation. At n_*, log_2 n_*+1=k+61+4log_2 k<=20k, using log_2 k<=k/2 for k>=4. For even k>=4, k^2/2^(k/2)<=5 (check k=4,6 then ratio decreases). The sqrt endpoint, divided by n_*, is therefore bounded by

    16*20*k^3*4/(2^(30+k/2) k^2)
      <= 6400/(2^30 k) < 1/(4096k).

The high-order endpoint is bounded by

    16*20*k^3 * 2^(1+60/k-60) k^(4/k-4)
      <= 320*2^(-42)/k < 1/(4096k),

using 2^(60/k)<=2^15 and k^(4/k)<=4. We have proved R(n)<=n/(4096k). The order-one budget is at most 4Mh<=n/(4k) because the sum of positive powers of two up to h is less than 2h, and the number of powers is at most that sum. All alternatives fit into n-1 vertices.

## 4. Uniform weight bounds and no-gap construction

Put A_r=C(n,k-r). For any r>=2 switch the unit-difference summands have a+r<=1+sum_i d_i<=n/(8k), since even a single switch's cost is >=1+sum d_i and R(n)<=n/(4096k). For r=1 this also holds since h<=n/(16Mk) and n is huge. With l=k-r>=1,

    C(n-a-r,l)/C(n,l)
       = product_(j=0)^(l-1)(1-(a+r)/(n-j))
       >= 1-l(a+r)/(n-l+1) >= 3/4,
    C(a,l)/C(n,l) <= a/n <= 1/4.

The identity Delta_d=sum_(u=0)^(d-1) E^u Delta_1, with E the shift, expresses w as a sum of 2^ell signed unit differences. Thus uniformly

    (1/2) 2^ell A_r <= w_r(ell) <= 2 * 2^ell A_r.

For r=k even, the summand equals 2, so w_k(ell)=2*2^ell exactly. These are positive integer weights. Within an order, each next weight is at most eight times the preceding one. Between orders, the last weight of order r>=2 is >=n A_r/4 because 2^t>=n/2; the first of order r-1 is <=2 A_(r-1)<=2n A_r. Sixteen copies more than bridge each ratio.

Let B_n be the all-even-alternative index. Use the top-order switches in increasing ell first: their weights after dividing by 2 are consecutive powers of two, so all even increments from 0 to their total W are attained. W>=2M*2^t>=Mn. The first order-(k-1) weight q_n=w_(k-1)(0)=n-k-1 is odd and positive. One such switch gives every integer in [q_n,W] from the union of the even interval and its translate; W>=2q_n. Add the remaining M-1 copies, extending the interval to length at least M q_n. An integer interval [a,b] and its translate by w cover [a,b+w] whenever w<=b-a+1. Proceed through the other orders in decreasing r, and within each in increasing ell. The ratio bounds ensure the current interval length (at least M preceding weight) suffices for every next switch. This elementary gate is kernel-checked below.

We obtain a contiguous interval of actual n-vertex indices

    [B_n+q_n, B_n+q_n+L_n],    L_n>=M w_1(log_2 h)
        >= M h A_1/2 >= n A_1/(64k),

as h>n/(32Mk).

## 5. All even orders overlap

For fixed a in the increasing half, Pascal and the unit increment give

    0 <= F_(n+1)(a)-F_n(a) <= C(n,k-1),
    0 <= F_n(a+1)-F_n(a) <= C(n-1,k-1),
    G_(n+1)-G_n <= k C(n,k-1).

The small branch sizes in our budget are always in this range. On moving n to n+2 the existing step vectors do not change; only a new ell may be appended, when t increases. The r=1 even alternatives are leaves, so contribute zero regardless. Every old branch term increases by at most 2 C(n+1,k-1)<=4 A_1. There are at most R(n) such terms, counting multiplicity. New even branch terms at a scale jump are at most their branch size times C(n+1,k-1), so their sum is <=2 R(n+2) A_1. Star increment is <=4k A_1. Hence

    0 <= B_(n+2)-B_n <= [4k+4R(n)+2R(n+2)] A_1.

Since q_(n+2)-q_n=2, R(n)<=n/(4096k), and n>=n_*, the increment of B_n+q_n is at most

    [4k+2+6(n+2)/(4096k)] A_1 < n A_1/(64k) <= L_n.

For example 4k+2<=n/(128k), and 6(n+2)/(4096k)<=n/(512k) for n>=6. Thus successive even-order intervals overlap, and their left endpoints increase without bound because B_n>=G_n. Every integer at least B_(n_*)+q_(n_*) is attained. That endpoint itself is an actual radius-two tree index, at most 2k C(n_*,k), as joining each of the k vertices to the center uses at most 2k edges. N0(k) is strictly smaller. Finally C(n_*,k)<=(e n_*/k)^k gives log_2 N0<=k^2+3k log_2 k+O(k).

## 6. Limitation of exact high-moment switch paradigm

Here is a precise arithmetic reason not to seek polynomial-order n via only more clever exact high-order moment cancellations. Suppose two integer-multiplicity multisets of branch sizes have signed difference polynomial P(z)=sum_a p_a z^a, and their difference annihilates all polynomials in a of degree <k. By the Newton basis, (z-1)^k divides P in Z[z]; write P=(z-1)^k Q. If the normalized k-th binomial moment Q(1) is odd, then Q(-1) is odd and nonzero (evaluation at +/-1 agrees mod 2), giving

    sum_a |p_a| >= |P(-1)| = 2^k |Q(-1)| >= 2^k.

In particular any collection of exact order-k switches whose normalized k-th moments have gcd 1 contains at least one such switch, and its two alternatives together have at least 2^k unmatched branches, even with arbitrary coefficients and cancellation. The k-th moment of F_n is twice the normalized integer (sign immaterial). This barrier applies only to exact annihilation of all lower polynomial moments; it does not rule out using the specific n-dependent F_n, different residues of n, or other graph constructions to beat our upper bound.

## 7. Reproduction and scope

[SteinerCoins20.lean](../sims/SteinerCoins20.lean) checks six scalar declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only: interval extension, odd seed, scale gate, nonleaf-edge bound, and the pigeonhole tail length. The analytic binomial estimates, graph extrema, stars-and-bars and asymptotic calculations are prose, not end-to-end formalized.

[Exact diagnostic](../sims/steiner_coins20.py) passed 50 even-k lower-bound families (4..102), complete mixed-difference ladders at k=4,6,8,12,16,24 (24 n values, including successive even orders crossing a power of two), and small rooted-tree spectrum checks. Finite tests are not premises. Sharp e(k), N0(k) growth remains open. Next seek stronger lower bounds using laminar split-profile restrictions, and n-dependent modular constructions to avoid the exact-moment barrier. Independent review requested. No verified original count.
