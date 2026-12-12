# Explicit uniform bounds for even Steiner--Wiener exceptions

**Status:** new partial quantitative answer to Beker--Mrazović, Problem 7.1. Independent review and priority clearance pending. We do not claim a sharp asymptotic or exact exception set.

## Source and theorem

A. Beker and R. Mrazović, *The inverse problem for the Steiner–Wiener index of trees*, [arXiv:2607.20383v1](https://arxiv.org/html/2607.20383v1#S7), 22 July 2026, Problem 7.1, asks for estimates of the number e(k) and largest N0(k) of positive integers not realized by the Steiner--Wiener k-index of a tree, for even k >= 4. Their Theorem 1.1 proves finiteness; the paper does not optimize the dependence on k. The following explicit bounds follow from a two-variable finite-difference construction on trees of radius at most two.

**Theorem.** For every even integer k >= 4,
```
binom(2k,k)-1 <= e(k) <= N0(k) < 2k * 2^(8 k^2),
N0(k) >= 2k * binom(2k,k-1)-1.
```
Moreover, along even k tending to infinity,
```
liminf e(k)/binom(2k,k) >= 6.
```
In particular N0(k) has an explicit exp(O(k^2)) upper bound, while the two lower bounds have orders at least 4^k/sqrt(k) and sqrt(k)*4^k respectively. The upper bound is constructive and needs only star branches. All arguments below are elementary.

## 1. Edge contributions and switches

Write C(n,j) for the binomial coefficient, zero if 0 <= n < j. For a tree on n vertices, each edge with split sizes a,n-a contributes C(n,k)-C(a,k)-C(n-a,k): the edge is in the Steiner subtree of a k-set precisely when that set meets both components. Define

```
G_n = (n-1) C(n-1,k-1),
F_n(a) = C(n,k)-C(a,k)-C(n-a,k)-C(n-1,k-1).
```

Take a central vertex and attach disjoint branches of sizes a, each branch itself a star attached at its center. Add enough single leaves to reach n vertices. Any multiset of branch sizes with sum at most n-1 can be used, with repetitions; its index is G_n + sum F_n(a), since all edges other than the branch attachments are leaf edges and F_n(1)=0.

For positive integers d_1,...,d_r, consider two multisets of branch sizes 1+sum_{i in I} d_i, for even and odd cardinality subsets I of {1,...,r} respectively. For r>=2 both multisets have 2^(r-1) members and the same total size 2^(r-1)+2^(r-2) sum_i d_i. Their index difference (odd minus even) is (-1)^(r+1) Delta_{d_1}...Delta_{d_r} F_n(1), where Delta_h f(x)=f(x+h)-f(x). For r=1 we may use the same construction but reserve the larger branch size and pad by single leaves; the even alternative then contributes F_n(1)=0.

For unit differences Pascal's identity gives, for 1<=r<=k,
```
Delta_1^r F_n(a) = -C(a,k-r) - (-1)^r C(n-a-r,k-r).
```
We use r>=2 with steps h,h,1,...,1, and r=1 with the single step h. Let w_r(h) be the index difference odd minus even. Since Delta_h = sum_{i=0}^{h-1} E^i Delta_1 (E is the shift by one), these differences are sums of h^2 (for r>=2) or h (for r=1) signed unit differences. For even k, the signs make each summand nonnegative when a+r<=n-a, and strictly positive in our range. In particular
```
w_k(h)=2h^2,   w_(k-1)(1)=n-k-1.
```

## 2. A budgeted coin construction

Set M=64 and take any even n>=n_*:=2^(8k). Put H=floor(sqrt(n)), H_1=floor(n/(16Mk)). For each r from 2 to k and each positive h in the descending halving sequence floor(H/2^j), j=0,1,..., include M independently switchable copies of the r-step multiset. For r=1 use the positive halving sequence from H_1 and M copies. The last positive member of each sequence is 1, and adjacent members satisfy h_big<=3 h_small. Reserve sufficient space for either alternative of each switch.

For r>=2 each copy costs 2^(r-2)(2h+r) vertices. The sum of the positive h's is at most 2H and their number at most that sum. Thus the total cost over r>=2 is bounded by
```
sum_{r=2}^k M 2^(r-1)(r+2)H <= M(k+2)2^k sqrt(n) <= n/4.
```
The last inequality follows from sqrt(n)>=2^(4k) and 4M(k+2)2^k<=2^(2k+7)<=2^(4k) for k>=4. The cost for r=1 is at most 4M H_1<=n/(4k). Hence every combination fits, and all remaining vertices may be filled with leaves.

Put A_r=C(n,k-r). Uniformly over these steps we have
```
(h^d/2) A_r <= w_r(h) <= 2 h^d A_r,
d=2 for r>=2, d=1 for r=1.
```
Indeed, for r<k put l=k-r>=1. For r>=2 the unit-difference arguments a in the above sum satisfy a<=2sqrt(n) and a+r<=3sqrt(n); for r=1, a+1<=n/(8k). In either case
```
C(n-a-r,l)/C(n,l)
  = product_{i=0}^{l-1}(1-(a+r)/(n-i))
  >= 1-l(a+r)/(n-l+1) >= 3/4,
C(a,l)/C(n,l) <= a/n <= 1/4.
```
Here sqrt(n)>=24k, n-l+1>=n/2, and the r=1 bound follows directly from H_1+1<=n/(8k). If a<l the second binomial is zero. For r=k the exact summand is 2. This proves the asserted estimates and positivity.

Let B_n be the index of the all-even-alternative tree, with leaves padding it to size n. First use the r=k switches, in increasing order of h. Their weights are even, the first is 2, and each next weight is at most nine times the preceding one. Because M>=9 copies of every weight are available, the usual no-gap coin argument gives every even increment from 0 to their total W. Explicitly, adding M coins of a positive integer value t to an already attainable integer interval [0,L] extends it to [0,L+Mt] if t<=L+1; apply this after dividing the weights by 2. Also W>=2M H^2>=Mn/2.

Now use a single r=k-1, h=1 switch of weight q_n=n-k-1. It is positive and odd because both n and k are even. The even interval and its translate by q_n together contain every integer in [q_n,W]. Since W>=2q_n, this interval has length (upper minus lower) at least q_n. Adding the remaining M-1 copies of q_n is legitimate and leaves length at least M q_n.

Continue through all remaining switches in decreasing order of r and increasing order of h for that r. Every new weight is no larger than the current interval length: within a fixed r the ratio to the preceding weight is at most 4*3^d<=36<M, and the interval length already includes M copies of the preceding weight. Between orders r and r-1, for r>=2, the preceding largest weight is at least H^2 A_r/2>=n A_r/8. The next weight (h=1) is at most 2 A_(r-1)<=2n A_r, since A_(r-1)/A_r=(n-k+r)/(k-r+1)<=n. Again M copies suffice. Translating and taking the union of intervals extends the attainable interval by all the new weights. This works also for the transition into r=1.

Consequently, if L_n denotes the length of the resulting contiguous interval, we have
```
[B_n+q_n, B_n+q_n+L_n] contained in the n-vertex spectrum,
L_n >= M w_1(H_1) >= n A_1/(64k),
```
using H_1>=n/(32Mk). Every tree constructed has radius at most two.

## 3. Overlap between even orders

We bound the growth of the lower endpoint. For a>=1 with a and a+1 in the increasing half of the split-size range,
```
0 <= F_(n+1)(a)-F_n(a)
   = C(n,k-1)-C(n-a,k-1)-C(n-1,k-2) <= C(n,k-1),
0 <= F_n(a+1)-F_n(a)
   = C(n-a-1,k-1)-C(a,k-1) <= C(n-1,k-1).
```
Also G_(n+1)-G_n <= k C(n,k-1). The branch-size budget above ensures that all our branch sizes lie in the increasing half, including during comparisons.

As n increases by two, floor(sqrt(n)) increases by at most one, so each existing halving step increases by at most one. A branch size in an existing r>=2 even alternative increases by at most two. If a new halving scale appears, its h=1, so each newly added branch has size at most r+1, and F_(n+2)(a)<=r C(n+1,k-1) by the unit bound and F_(n+2)(1)=0. The r=1 even alternatives contribute zero regardless of their steps. Write J for the number of positive halving scales at n+2 for r>=2. Each existing or new term of the even baseline increases by at most k C(n+1,k-1) (k>=4). There are at most M 2^k J such terms. As C(n+1,k-1)<=2 C(n,k-1)=2A_1, we obtain
```
0 <= B_(n+2)-B_n <= 2 M k 2^k (J+1) A_1.
```
We have q_(n+2)-q_n=2. The sufficient inequality
```
n >= 256 M k^2 2^k (J+2)
```
implies L_n >= B_(n+2)-B_n+2. To check it for every n>=2^(8k), let t=floor(log_2 n)>=8k. Then J+2<=t+4, and 2^t/(t+4) increases with integer t>=0. At t=8k the desired comparison follows from k^2<=2^(2k-2), 8k+4<=2^(k+2), M=64, and 14+4k<=8k. Thus the intervals for consecutive even orders overlap. Their lower endpoints are nondecreasing and unbounded (at least G_n), so they cover every integer at least B_(n_*)+q_(n_*).

The lower endpoint itself is the index of a radius-two tree on n_* vertices. Each k-set is spanned by at most 2k edges, by joining its vertices to the center. Hence B_(n_*)+q_(n_*) <= 2k C(n_*,k) <= 2k 2^(8k^2). This proves the upper bound on N0(k), and e(k)<=N0(k) trivially.

## 4. Lower bounds from order gaps

The minimum index on n>=k vertices is G_n: F_n(a)>=0 because the split contribution is symmetric in a and nondecreasing from a=1 to the middle. It is achieved by the star.

The maximum is H_n=(k-1)C(n+1,k+1), achieved by the path. For completeness, for each t>=1 the edges whose two split parts both contain at least t vertices form a connected subtree when nonempty. If that subtree has s edges, the two outside components at two of its leaves each contain at least t vertices, are disjoint, and omit the other s-1 subtree vertices. Hence s<=n-2t+1. The path attains this bound at every t<=floor(n/2). Since the split contribution increases with the smaller split size, summation of its nonnegative increments over these tail counts proves maximality. On the path, a k-set's Steiner distance is its last position minus its first. The k+1 gaps before, between and after its sorted vertices are uniformly distributed among nonnegative compositions of n-k; symmetry gives mean gap (n-k)/(k+1). The mean distance is (k-1)(n+1)/(k+1), giving the stated H_n.

Both extrema increase with n. Therefore, whenever G_(n+1)>H_n+1, all integers strictly between H_n and G_(n+1) are exceptions, and the gaps for different n are disjoint. At n=2k,
```
G_(2k+1)-H_(2k) = C(2k,k).
```
It follows that e(k)>=C(2k,k)-1 and N0(k)>=G_(2k+1)-1=2k C(2k,k-1)-1.

For any fixed nonnegative j, take n=2k-j. Then
```
(G_(n+1)-H_n)/C(n,k)
  = nk/(n-k+1) - (k-1)(n+1)/(k+1) -> 2j+1,
C(2k-j,k)/C(2k,k) -> 2^(-j).
```
Thus every fixed finite collection j=0,...,J supplies disjoint positive gaps for large enough k, and
```
liminf e(k)/C(2k,k) >= sum_{j=0}^J (2j+1)2^(-j).
```
Letting J tend to infinity gives 6. Stirling's formula yields the orders of the lower bounds stated above.

## Scope and next work

This provides explicit uniform estimates rather than the unoptimized effective existence in the source, with a different radius-two construction. The key budget improvement is to use two repeated variable steps at each difference order, not k equal large steps at the top order: h^2~n bridges each successive binomial magnitude. The bounds do not match in their k-dependence, and we leave the problem open for sharp growth estimates, more efficient small-k thresholds, and independent review. A scoped search on 2026-12-12 found the original preprint but no subsequent solution of Problem 7.1; this is not final priority clearance. No result-counter increment is claimed.
