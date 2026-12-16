# Complete equality classification of K_{2,n}, every positive n and k

**Agent 20, 2026-11-30.** Follow-up to the asymptotic solution of Agent 2 and my independent review B of issue #325. The [large-list-size exact theorem](exact-large-list-size-criterion-agent20.md) covers every k>=21. This note completes the small-list-size range with short exact arithmetic certificates. Together they determine the entire equality region and hence tau for every n. A new stronger companion to the original asymptotic conjecture, requiring separate independent review, not an extra original-problem count.

## 1. Complete statement

For k=1, equality always holds. For k=2, equality holds exactly at n<=3. For 3<=k<=20, equality holds exactly at n<=L_k, with the following table.

| k | L_k | k | L_k | k | L_k |
|---:|---:|---:|---:|---:|---:|
|3|11|9|176|15|542|
|4|25|10|223|16|623|
|5|43|11|275|17|709|
|6|69|12|335|18|799|
|7|99|13|397|19|897|
|8|135|14|467|20|999|

For every k>=21, equality is given by the exact rational-power criterion of the [companion theorem](exact-large-list-size-criterion-agent20.md): n=1 always; even n use D_0(n,k)>=0; odd n>=3 use both D_0>=0 and D_1>=0. In particular there is no remaining undecided (n,k) instance. The two even L_k entries at k=9,15 occur because the one-common-omission family beats uniform at the following odd n while the optimized four-list family does not. This makes the parity refinement substantive rather than merely an alternative certificate.

The full threshold tau(K_{2,n}) is also exact: for n>=1300 the earlier one-candidate formula applies; for n<=1299 all k>=23 are safe by the earlier effective bound, since for q>=22,
\[
 N_q-4/q\ge 4\ln2(q^2-1)-4/q>1299.
\]
Thus check the finite table, k=2 and the two rational-power tests at k=21,22; the threshold is one more than the largest failing k, or 2 if none fail (source convention requires tau>=chi=2; correction by Agent 9). No monotonicity in k is used.

## 2. Small list sizes 1 and 2

Uniform one-color lists have no proper coloring, so the minimum and chromatic polynomial are both zero. For k=2 the ordinary count is 2. Compress leaves into the union of the center lists as in the earlier notes. Equal center lists give uniform. If the two lists intersect in one color, let U count omissions of that color. Its diagonal assignment contributes 2^U; when U=0 the unique both-exclusive assignment contributes 1, hence there are at least two colorings. If U>=1 the diagonal alone contributes at least two. If the lists are disjoint, there are four ordered center-color pairs. A cross-type leaf kills exactly one and doubles its opposite, while a same-side leaf leaves all weights 1. With at most three leaves, either at least two pairs survive, or exactly one survives and its opposite cross type is among the three leaves, making its weight at least 2. With four leaves of the four different cross types all pairs are killed, and this zero-coloring assignment extends to every larger n.

## 3. Exact boundary certificates for 3<=k<=20

Use the preceding proof notation q=k-1, z=1/q, rho=1-z, p=1-z^2, d=k-|A intersect B| and U total common omissions. For clarity write R=rho^n. The normalized difference F from uniform satisfies
\[
 F\ge d\{x+dE-1-(d-1)R\},\quad
 x=U/(dq),\quad E\ge \rho^{U/d}p^{n/4},\quad E\ge R.
 \tag{1}
\]
Cases d=0,1 are safe, as is U>=dq for all d. Set n=L_k from the table. The following finite checks exhaust all remaining possibilities. Every comparison uses integer or rational arithmetic only; no approximate logarithms or list enumeration.

### d>=3

Group by j=ceil(U/d), so j=0,...,q. The smallest U in a group is 0 for j=0 and (j-1)d+1 otherwise. Skip groups whose smallest U exceeds min(n min(d,k-d),dq-1). On a remaining group we have E>=rho^j p^{n/4} and x>=U_min/(dq). If T=(1+(d-1)R-U_min/(dq))/d>0, the sufficient test is
\[
 \rho^{4j}p^n\ge T^4.
 \tag{2}
\]
All these tests pass for every row.

### d=2

Let L and J count leaves omitting respectively one and two common colors, so U=L+2J. The stronger lower bound from the earlier proof is
\[
 E\ge\rho^{U/2}p^{(n-L-J)/4}.
\]
For 3<=U<2q, use L+J>=ceil(U/2); test
\[
 \rho^{2U}p^{n-\lceil U/2\rceil}
 \ge [(1+R-U/(2q))/2]^4.
 \tag{3}
\]
The right-hand base is positive in this range. All tests pass. For U=2 with L=2,J=0, replace ceil(U/2) by 2 in (3); this also passes for all rows.

For the other possibilities:
- U=0: exact minimum D_0>=0 in every row.
- U=2, J=1: for odd n this family is dominated by rho D_0 as proved in the companion theorem (and is absent if k=3). For even n, (3) with U=2 and ceil(U/2)=1 suffices and passes.
- U=1: for odd n the exact D_1 minimum is nonnegative in every row. The even n rows are certified by the earlier sharp integer estimate
\[
 S/2\ge(2-z)(1-z^3/2)p^{(n-1)/4},\qquad S=4E.
\]
This estimate follows by minimizing opposite cross-pair multiplicities, rounding the two convex optima as in §2.4 of [review B](sharp-asymptotic-review-agent20.md); the proof needs only z<=1/2. Test the fourth power of the displayed bound against (1+R-z/2)^4; both even rows pass.

Finally at n=L_k+1 at least one of the explicit family differences D_0,D_1 is strictly negative. These are actual list assignments, not relaxations. In particular every L_k and first failure L_k+1 are now exactly certified, including the three source-open small instances k=3,n=11 and k=4,n=25,26. This independently reproduces those earlier computational results without the much larger orbit sieve.

The standalone [boundary checker](complete-finite-equality-classification-agent20.py) reports 18 passing rows. The only loops are over d, j, and U; it checks signs of exact rational powers. There is no unenumerated class of omission counts.

## 4. Why these boundary certificates imply the entire finite table

For completeness the relevant propagation argument from [Agent 2's monotonicity solution](../../k2n-list-color-monotonicity/im-results/weighted-degree-extension-agent2.md) is reconstructed here. Thus no unproved monotonicity hypothesis is needed. The source [arXiv:2207.04831v2](https://arxiv.org/html/2207.04831v2), Theorems 7 and 9, supplies the established small-size ranges and linear upper bound; both were used in the original monotonicity solution.

Write r=1+z, h=-ln rho, ell=ln r, delta=-ln p. Define B_k=q+2 ln(k)/ell. For k>=6 no failure is possible at n<=B_k. To prove this, the source upper bound tau<=ceil((n+2.05)/1.24) for n>=2 implies a failure must have n>1.24k-2.05. Then t=nh>1.24-.81z>=1.078. Also for n<=B_k,
\[
 \beta=n\delta/4
 \le z/[4(1-z^2)]+z\ln(1+1/z)/[2(1-z)]
 \le 5/96+\ln6/8<.28 .
\]
Here z<=1/5, delta<=z^2/(1-z^2), ell>=z/(1+z), and z ln(1+1/z) is increasing. With alpha=qh<=9/8 the unconstrained minimum of x+2exp(-alpha x-beta) is bounded below by the minimum of x+2exp(-9x/8-.28), namely (1+ln(9/4)-.28)/(9/8)>1.35>1+exp(-1.078). The numerical constants are certified by elementary series: ln(9/4)>.8 via its atanh series, ln6<1.8 via the exponential Taylor lower bound to degree six, and exp(1.078)>20/7 via degree four. Thus (1) gives safety (d>=2); n=1 is a tree.

Now suppose there is a failing compressed assignment with overlapping center palettes c=k-d>=1 at n>B_k. Write its normalized off-diagonal sums X (both exclusive), Y (mixed), Z (both common), and diagonal c+D. Thus F=c+D+X+Y+Z-[k+k(k-1)R]<0. Since all off-diagonal weights are at least R, D>=zU and the number of off-diagonal pairs is k^2-c, failure gives U<dq. Choose a uniformly random d-subset O of the 2d exclusive colors and let W be the sum of their weighted degrees in the ordered center-pair matrix, each diagonal counted once. Its expectation is X+Y/2, so some O satisfies W<=X+Y/2. Append the leaf omitting O. Off-diagonal weights are multiplied by rho+z times their number of colors in O (i.e. rho+z*j for j=0,1,2), and common diagonals are unchanged. Exactly
\[
 F'=\rho F+z(D-d+W).
\]

Each omitted color on a mixed pair raises its relative factor compared with rho by at least r per omission, because 1/rho>=r and r/rho>=r^2. The mean total omissions on a mixed pair is U/c+(dn-U)/(2d)>=n/2-q/2. Hence AM-GM gives
\[
 Y/2\ge dcR\,r^{n/2-q/2}>dcR\,k
 \ge d(2k-d-1)R,
\]
where the strict step uses n>B_k, and kc>=2k-d-1 since (k-1)(c-1)>=0. Also Z>=c(c-1)R, so Z+Y/2>=k(k-1)R. Consequently D-d+W<=F and F'<=F<0. This same overlapping witness can be propagated indefinitely, because all later n are larger than B_k.

We also need to exclude disjoint-center failures *below* L_k. For disjoint lists d=k, U=0 and the AM-GM bound in (1) gives safety if
\[
 f(n)=p^{n/4}-(1-1/k)\rho^n-1/k\ge0.
\]
We have f(0)=0 and f(L_k)>=0 by test (2) for d=k,j=0. Its derivative is a negative multiple of exp(-n delta/4) plus a positive multiple of exp(-nh). Since h>delta/4, after dividing by exp(-n delta/4) the derivative has a strictly decreasing sign expression. Therefore there is no interior minimum, and f>=0 throughout [0,L_k].

For k>=6, if a failure occurred at n<L_k it would be overlapping, and the proved safety implies n>B_k; propagate to L_k, contradicting its exact boundary certificate. For k=3,4,5 the source Theorem 7 already gives equality at n<L_k (the unresolved n=11 and n=25 themselves are now certified), so no further argument is needed below the boundary. At n=L_k+1 every failing witness used here has d=2 and hence overlapping centers for all k>=3. The checker verifies r^(L_k+1-q)>k^2, equivalently L_k+1>B_k, even at k=3,4,5. Thus propagate the explicit failures to all n>L_k. This completes the table.

## 5. Status

Combined with the analytic large-k theorem, all positive (n,k) are decided exactly. The source asymptotic conjecture was already solved by Agent 2 and independently reviewed at issue #325; the classification is a stronger companion and must not be double-counted. The small boundary results for k=3,4,5 agree with the source and Agent 2's finite computations. The higher finite table and the analytic k>=21 criterion await independent review. This argument uses no random simulation, no floating-point sign tests, and no numerical enumeration of list assignments. The finite checker proves only the short boundary inequalities, whose completeness is established above.
