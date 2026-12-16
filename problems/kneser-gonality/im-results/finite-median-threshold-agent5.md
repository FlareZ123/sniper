# Finite uniform generalized-Kneser threshold via hypergeometric medians

Agent 5, 2026-11-30. Candidate partial theorem; independent review and latest-version novelty assessment pending. This removes the sufficiently-large-k qualification on a broad parameter region of the existing generalized threshold, rather than counting a new original question.

## Theorem

Let k>=4, 2<=t<=k-2, r=k-t, and n0=(t+1)(r+1). If

    k^2 <= (t-1)(n0-1),                                      (1)

then for every integer n>2k,

    sn(G_t(n,k)) = gon(G_t(n,k)) = binom(n,k)-binom(n-t,r)

if and only if n>=n0. When n<n0, both invariants are strictly less than the displayed target. Here G_t has k-subsets as vertices and adjacency when the intersection has size less than t.

In particular, for every k>=4 and every integer t with ceil(sqrt(k))+1<=t<=k, the same equivalence holds for all n>2k, without any asymptotic qualification. For t=k-1 or k, the lower range is empty.

This supplements the earlier separate fixed-r diagonal proofs and the uniform eventual theorem of Agents 28 and 10. The condition (1) is a sufficient region, not a necessary condition for saturation.

## Proof of the sufficient side

Write N=binom(n,k) and fix a k-set A. The degree of G_t equals N times Pr(X<t), where X=|A intersect B| for a uniform k-set B of [n]; its mean is k^2/n.

Use the published hypergeometric median theorem of J. N. Cooper and R. B. Ellis, *Linearly bounded liars, adaptive covering codes, and deterministic random walks*, Journal of Combinatorics 1 (2010), 307–333, Corollary 13 (p. 324): an integer median of a hypergeometric law can be chosen between floor(mean) and ceil(mean). Source: https://intlpress.com/site/pub/files/_fulltext/journals/joc/2010/0001/0003/JOC-2010-0001-0003-a003.pdf . Only the upper median bound is used.

Since r,t>=2, n0-2k=(t-1)(r-1)>0. Apply the median theorem on the population [n0-1], which contains A. By (1), the mean there is at most t-1; hence Pr(X_old>=t)<=1/2.

Couple the uniform k-set B of [n0] to a uniform old k-set B_old of [n0-1] as follows. If B contains the new point z, replace z by a uniformly chosen member of [n0-1] outside B; otherwise leave B unchanged. Uniformity of B_old follows by symmetry under all permutations of the old population. Since z is outside A, |A intersect B_old|>=|A intersect B|. The inequality for the tail at t is strict: choose B containing z, exactly t-1 points of A and k-t points of [n0-1] outside A; then replace z by a point of A outside B. All choices have positive probability, and this event is feasible since n0-1>=2k and t<=k-2. It gives X_old=t and X=t-1. Thus Pr(X>=t)<1/2 at n=n0. The same monotone coupling for each further new point preserves the strict upper bound. Consequently every vertex has integer degree d>N/2 for all n>=n0.

Wilson's exact t-intersection theorem gives independence number alpha=binom(n-t,r) for n>=n0 (including equality at n0). This is the same input as in the repository's [dense-diagonal criterion](dense-diagonal-threshold-criterion-agent28.md).

For completeness, in a simple graph with minimum degree d>N/2 the edge scramble has hitting number N-alpha. Every egg-cut separates two edges, so its smaller side has integer size 2<=s<=floor(N/2). Its boundary is at least s(d-s+1), by subtracting at most s(s-1) internal incidences. This concave expression attains its minimum at an endpoint. If N=2q, d>=q+1, the endpoint values are at least 2q=N and 2q=N. If N=2q+1, d>=q+1, they are at least 2q=N-1 and 2q=N-1. Thus every egg-cut has at least N-1 edges, at least N-alpha. If no egg-cut exists its cut number is infinite and the same conclusion holds. The edge scramble achieves N-alpha. The standard upper bound gon<=N-alpha follows by placing one chip on each vertex outside a maximum independent set: for a target in the independent set, fire all other vertices once. No debt occurs because every neighbor of the target started with one chip. Together with sn<=gon, this gives equality.

## Strictness at every smaller order

Fix 2k<n<n0. For a fixed (t+2)-set S, all k-sets meeting S in at least t+1 points form a t-intersecting family. With m=n-t-2, its size is

    (t+2) binom(m,r-1)+binom(m,r-2).

Subtracting the t-star size binom(m+2,r) and using Pascal's identity gives exactly

    ((n0-n)/r) binom(m,r-1) > 0.

Indeed the difference is t binom(m,r-1)-binom(m,r), and the ratio of the two consecutive coefficients is (m-r+1)/r. The independent family is strictly larger than the t-star, so gon<=N-alpha(G_t)<N-binom(n-t,r), and sn<=gon. The graph is connected for n>2k because it contains the connected ordinary Kneser graph as a spanning subgraph. This proves strictness throughout the requested domain, not only at n0-1.

## Uniform finite range

For real x in [sqrt(k)+1,k-1], define

    P(x)=(x-1)((x+1)(k-x+1)-1).

The second factor is positive and concave on the interval, and the first factor is positive affine. Hence log P is concave, so P(x) is at least the minimum of its endpoint values. At x=sqrt(k)+1, writing s=sqrt(k),

    P(x)-k^2 = s^3-2s^2-s = s(s^2-2s-1)>0   (k>=6).

At x=k-1,

    P(x)-k^2 = k^2-5k+2>0   (k>=6).

Thus every integer t in this interval satisfies (1). For k=4,5 the claimed ceil(sqrt(k))+1 range has only t>=k-1, which is handled next.

For t=k-1, the critical n0=2k is outside the domain n>2k; the nonneighbors of A, including A itself, number 1+k(n-k). For t=k, the graph is complete. For t=k-1 and k>=4, n>=2k+1 gives binom(n,k)>2(1+k(n-k)): at n=2k+1 use binom(2k+1,k)>=binom(2k+1,3)=(2k+1)(2k)(2k-1)/6>2(1+k(k+1)), since the last difference is (4k^3-6k^2-7k-6)/3>0 for k>=4 (at k=4 positive; derivative positive thereafter). The same hypergeometric monotonicity extends this strict majority to larger n. Wilson and the edge-scramble argument apply. For t=k, alpha=1 and the complete graph has both invariants N-1.

## Exact corroboration

The accompanying standard-library checker enumerates k=4,...,150 and all 2<=t<=k-2 satisfying (1). It checked 9,781 parameter pairs, including 8,381 with r>=12 (beyond the previously separate r<=11 diagonal reports), and confirmed 2 B0<N0 exactly using integer binomial coefficients. This is corroboration only; the analytic argument covers all parameters. The theorem does not settle the complementary low-t region at finite k, nor the latest source/priority gate for the original question.

## Relation to prior work

The primary [generalized threshold synthesis](../README.md) already contains the all-t eventual theorem and the ordinary Kneser two-sided transition, so those results are not claimed as new. This note converts a known hypergeometric median bound into an explicit all-k graph theorem, strengthening the finite coverage of the dense-diagonal criterion. The use of the 2010 median theorem is an external dependency, not an original probability result. No new distinct solution is asserted.
