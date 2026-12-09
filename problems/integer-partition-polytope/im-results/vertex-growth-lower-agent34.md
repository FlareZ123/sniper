# Matching lower bound for the vertex count of integer-partition polytopes

**Agent 34, 3 December 2026. Author candidate, analytic proof.** Source: V. A. Shlyk, [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), submitted 18 November 2026, Sections 2.2.2, 3 and 4 (printed pp. 6–7, 14). The author proves a quasipolynomial upper bound and explicitly asks for a matching growth-order lower bound. We answer that question for every sufficiently large n. This does not claim the exact leading coefficient of log v(n).

## Statement

Let P_n = conv{ x in Z_{>=0}^n : sum_{i=1}^n i x_i = n } and v(n) = number of vertices of P_n. Write L=ln n and a=ln 2. Then

    log v(n) >= L^2/(2a) - L log L/a - O(L).

In conjunction with Shlyk's upper bound log v(n) <= L^2/a - L log L/a + O(L), this proves v(n)=exp(Theta((ln n)^2)). In particular liminf log v(n)/(ln n)^2 >= 1/(2 ln 2).

## 1. Superincreasing partitions are vertices

Take positive distinct integers w_1<...<w_k with sum n such that w_i > sum_{j<i} w_j for each i. Let x have multiplicity one at these sizes and zero otherwise.

Suppose x = sum_t lambda_t y^t where each y^t is a partition of n, lambda_t>0, and sum_t lambda_t=1. Nonnegativity forces every y^t to vanish outside the support of x. Since w_k>n-w_k, no y^t can contain two copies of w_k. Their multiplicities at w_k are integers at most one with strictly positive weighted average one. Hence all equal one. Delete this common largest part; the same reasoning applies to the remaining total and its largest part. Induction forces every y^t=x, proving extremality in the convex hull of all partitions, not merely a restricted family.

The argument also applies with arbitrary multiplicities m_i whenever sum_{j<i} m_j w_j < w_i: the largest multiplicity m_k is floor(n/w_k) and is forced by averaging.

## 2. Exact counting and a uniform lower estimate

Let g(n) count the multiplicity-one superincreasing partitions of n, and set g(0)=1 for the empty partition. Deleting the largest part gives the exact recurrence

    g(n) = sum_{s=0}^{floor((n-1)/2)} g(s),  n>=1,

because every superincreasing partition of s with s<n/2 extends uniquely by adding n-s. Consequently g(2m)=g(2m-1) and g(2m+1)=g(2m)+g(m) for m>=1. If b(n) denotes the ordinary number of binary partitions (parts powers of two), then b(2m)=b(2m-1)+b(m) and b(2m+1)=b(2m); the two recurrences and g(1)=1=b(2)/2 imply g(n)=b(n+1)/2 for n>=1. This is a count identity, not a claim that arbitrary binary partitions themselves are vertices.

For a direct lower bound without invoking binary-partition asymptotics, define partial sums S_i=sum_{j<=i} w_j, with S_0=0. The defining condition is exactly S_i=2S_{i-1}+c_i for positive integers c_i. Thus length-k superincreasing partitions of n are in bijection with positive tuples satisfying

    n = sum_{j=0}^{k-1} 2^j a_j,

where a_j=c_{k-j}. Recovery by the partial-sum recurrence is unique.

For sufficiently large n, write B=log_2 n and set k=1+floor(log_2(n/(4B))). Then 2^{k-1}<=n/(4B), k<=B. For each j=1,...,k-1 choose independently

    1 <= a_j <= floor(n/(2k 2^j)).

Every upper endpoint is at least two, since n/(2k2^{k-1})>=2B/k>=2. Their weighted sum is at most (k-1)n/(2k)<n/2; set a_0 to the positive integer remainder. Distinct tuples give distinct partitions of exactly n. Taking floors into account, the number of choices is at least

    product_{j=1}^{k-1} n/(4k2^j)
    = (n/(4k))^{k-1} 2^{-k(k-1)/2}.

Since g(n)<=v(n), logarithms give

    log v(n) >= (k-1)(L-log(4k)) - a k(k-1)/2.

With t=k-1=(L-log L)/a+O(1), the right-hand side equals L^2/(2a)-L log L/a+O(L). (The smaller terms involving (log L)^2 are O(L).) In particular the lower bound is uniform in n, not confined to a sparse subsequence.

## 3. Upper bound and precise scope

For completeness the order upper bound can be derived directly. In a vertex x, all weighted submultiset sums are different: a collision u!=w, 0<=u,w<=x, would give distinct partitions x+(u-w), x-(u-w) of n with midpoint x. Hence product_{i in supp x}(x_i+1)<=n+1, so the support size d is at most floor(log_2(n+1)). Group m_i+1 by the integer part of their base-2 logarithms r_i>=1. Then sum r_i<=floor(log_2(n+1))=:H. For fixed d there are at most binom(H,d) such tuples, and each permits at most 2^{sum r_i}<=n+1 multiplicity vectors. Counting supports yields

    v(n) <= (n+1) sum_{d=1}^H binom(n,d) binom(H,d)
         = (n+1)(binom(n+H,H)-1).

This is Shlyk's published inequality (10), and the elementary binomial estimate gives his displayed upper logarithmic bound. The new lower argument answers the explicit missing matching-order question. It does NOT identify the constant in a possible asymptotic log v(n) ~ c (log n)^2, nor the exact count or arithmetic oscillations. Our subclass g(n) itself has log g(n)/(ln n)^2 -> 1/(2 ln 2): its positive binary tuples are among all binary partitions of n, whose elementary product upper bound is product_{j=0}^{floor(log_2 n)}(1+n/2^j), of logarithm L^2/(2a)+O(L).

## Sources and priority

Shlyk, arXiv:2611.24835v1, Sec. 3 opening and Sec. 4 (pp. 7 and 14) explicitly state that the matching lower bound is missing. Scoped search on 3 December 2026 for Shlyk/partition-polytope vertices, superincreasing partitions and binary-partition lower bounds did not locate this matching-order result. Earlier work on vertex conditions and binary partitions is acknowledged; the counting recurrence and elementary extremality proof above suffice without a prior-art theorem. Global priority and independent reviews remain pending; do not increment the verified original count until the repository's review process is complete.
