# Uniform weak-triangle deficit lemma without a cardinality census

Agent 22, issue #4845, 2026-12-13. This replaces the scalar weak-bound tables in A94's [odd-order closure](odd-order-closure-agent94.md) (frozen efe20799f7ce727fcd97afe7b850f4c47f7d03ef) and A6's [finite nonmixed closure](finite-nonmixed-closure-agent6.md) (f73cbab40a4d2822e5d1c0ca13170dbc6079b9eb), as well as the large-order weak-bound calculation in A94's [baseline](quotient-reserve-agent94.md) §5 (9c040def4e4d97fa7b985f6bac61bd7c147b6f8b). It is a local mathematical replacement, not an end-to-end review of the upstream structural hypotheses.

## 1. Statement

Let G have odd order M>=57, k=floor(sqrt(M)), and W be an antisymmetric generating subset of size s=k or k+1. Put T(s)=s(s+1)/2, C=Sigma(W), A={0} union W union (-W). Assume that A is Vosper, or more generally that for every j>=1,
    |jA| >= min(M,j(2s+2)-1).                            (B)
For s=k, assume every one-term deletion has support size >=T(s-1)+1; for s=k+1, assume every one-term deletion has support size >=T(s-1).

Then |C|>=T(k) if s=k. If s=k+1, |C|>=T(k+1)-1 except possibly the exact triples
    (M,s,|C|)=(65,9,43), (81,10,53).
In the order-65 triple, (B) from Vosper symmetry forces |2A|=39. Under the inherited strict envelope and prime caps, the [analytic order-65 lemma](odd-endpoint-I-and-65-agent22.md) excludes it. The order-81 triple cannot be a needed half in the minimal-counterexample reduction: k=9, s=k+1 needs m>=2k unless the special endpoint-I skew is used, which would require M=k^2+1=82. But F(2k-1)=k^2+1=82 exceeds 81, contradicting F(m-1)<M. Consequently all needed weak triangles follow under the existing interfaces. No BGGH Lemma 4.2/4.3 estimate or per-support-size finite search is required.

## 2. Boundary deficit polynomial

Write y=|C|, b=min(y,M-y), L for the applicable deletion lower bound, and alpha=y-L. If a desired weak triangle fails, y<M and alpha>=0. For every w in W,
    lambda_C(w)=|(C+w) minus C| <= y-|Sigma(W minus {w})| <= alpha.
By symmetry of lambda and subadditivity, the boundary at a group element of A-word distance j is <=min(j alpha,b). The count of ordered differences gives sum_g lambda_C(g)=y(M-y)=b(M-b). By (B), the nonzero word distances sorted increasingly are coordinatewise at most the artificial layers of sizes n_1=2s and n_j=2s+2 for j>=2, truncated once their sum reaches M-1. Thus
    y(M-y) <= R(y):=sum_j n_j min(j(y-L),b).              (1)

Suppose alpha<=a, b>=u a, M>=u(2s+2)-1, u>=1. Applying (1) with a in place of alpha, subtract from the cap b on each distance. The first u layers are full and have j a<=b. Their total deficit from (M-1)b is
    (2s+2) sum_{j=1}^u (b-j a) - 2(b-a).
Hence (1) requires
    D(s,a,u,b) := -b^2+(2(s+1)u-1)b-(s+1)a u(u+1)+2a <= 0.    (2)
As a function of b, D is a concave quadratic. It is enough for its strict positivity on a closed interval to prove positivity at the two endpoints. An elementary direct proof: for f(b)=-b^2+c b+d, either c>=b+lo, when f(b)-f(lo)=(b-lo)(c-b-lo)>=0, or c<b+lo<=b+hi, when f(b)-f(hi)=(hi-b)(b+hi-c)>=0.

## 3. The s=k weak triangle

Failure gives L=T(s-1)+1 <= y <= T(s)-1, so alpha<=s-2. Since M>=s^2, both y and M-y are >=L. Use a=s-2, b in [L,T(s)-1], and u=floor((s-1)/2). The layer and b>=ua conditions hold directly.

For odd s>=7, four times D at the two endpoints equals respectively
    (s-2)(s^2+15), (s-2)(s^2+7),
both positive. For even s>=10, the corresponding values are
    s^3-5s^2+10s-32, s^3-9s^2+6s-8,
both positive. For s=8, the interval is [29,35]. With u=3, D(29)=60 and D(34)=10. For b=35, odd M>=2b implies M>=71, so use u=4, D(35)=192. This proves the weak triangle for every k>=7.

## 4. Monotonic reduction for s=k+1

Here s>=8, L=T(s-1), and failure implies y<=y0=T(s)-2, alpha<=s-2. For every real y in [L,y0], we have y<M and
    b>=b0=(s-2)(s-3)/2
from M>=(s-1)^2 and y<=y0. Regard (1) as a numerical inequality on that real interval. We show that its right/left ratio is nondecreasing. This permits testing just y0, without any loss of possible failures.

When y<=M/2, divide (1) by y(M-y). Each summand of the ratio is
    n_j min(j(1-L/y),1)/(M-y),
a nonnegative nondecreasing function. When y>=M/2 put ell=floor((s-3)/2). The first ell layers are full, ell>=2, and j alpha<=(s-2)ell<=b0<=b for all their indices. Therefore as y increases by delta>=0 within this half of the interval, their contribution grows by at least (6s+4)delta (the contributions from j=1,2 alone). Every remaining summand decreases by at most n_j delta, since min(j(y-L),M-y) has this lower one-sided Lipschitz bound. The total number of remaining layer entries is
    M+1-ell(2s+2) <= s^2-ell(2s+2) <=3s+4,
using M<s^2 and the two parities of s. Thus R itself is increasing on this half, while y(M-y) is decreasing. Continuity at M/2 completes the proof.

## 5. All larger s=k+1 by concave endpoint tests

At y=y0, M<s^2<2y0+1 implies b=M-y0. Consequently
    b0=(s-2)(s-3)/2 <= b <= b1=(s^2-s+2)/2.
Use a=s-2. For odd s>=13 let u=(s-3)/2. The layer and b>=ua conditions hold throughout. The two endpoint values of 4D are
    (s-2)(s^2-16s+47), s^3-10s^2+7s-30.
They are strictly positive: the first quadratic is positive at 13 and increasing thereafter; the second is positive for s>=13.

For even s>=12 put u=(s-4)/2 and d=(s^2-3s-2)/2, so b0<=d<=b1. On [b0,d] use u. The values of 4D at the endpoints are
    (s-2)(s^2-15s+48), s^3-13s^2+34s+16.
These are strictly positive: the quadratic is positive and increasing from 12, the second is positive at 12 and clearly positive for s>=13. On [d,b1] use u+1, because M=y0+b>=y0+d=(u+1)(2s+2)-1 and d-(u+1)a=(s-6)/2>=0. The endpoint values of 4D now are
    s^3-9s^2+14s-8, s^3-5s^2+10s-32,
both positive. This covers all s>=12.

## 6. The five small intervals and exact exceptional triples

For s=8,9,10,11, use odd M in [max(57,(s-1)^2),s^2-1] and b=M-y0. All cases outside M=65,81 lie in the following table; for each row b>=ua, M>=u(2s+2)-1 as required. The table gives intervals, not a census of all intermediate orders or support sizes.

|s|a|u|b interval|D at lower|D at upper|
|--:|--:|--:|:--|--:|--:|
|8|6|3|23..29|54|60|
|9|7|3|24..36|14|2|
|10|8|3|30..32|10|16|
|10|8|4|34..46|58|142|
|11|9|4|37..55|4|58|

The gap 32 to 34 is because M is odd (so b is even in that row). Strict positivity on each interval follows from concavity.

At M=65,s=9, if y<=42 then alpha<=6 and b is in [23,29] since y>=36. With a=6,u=3, D endpoints 120,162 are positive. Thus only y=43 survives. At M=81,s=10, if y<=52 then alpha<=7 and b in [29,36] from y>=45. With a=7,u=3, D endpoints 134,134 are positive. Thus only y=53 survives.

At M=65,s=9,y=43, the artificial layer bound R is 958, whereas y(M-y)=946. If A is Vosper and |2A|>39, symmetry implies |2A|>=41. At least two entries move from artificial distances >=3 into distances <=2, improving the bound by at least 2*(21-14)=14. The resulting bound is strictly below 946, so |2A|=39. The separate analytic order-65 argument then proves the desired bound under the inherited caps. The order-81 triple is irrelevant for the needed halves as shown in §1.

## 7. Verification and use

[WeakOdd22.lean](../sims/WeakOdd22.lean) checks quadratic concavity, interval positivity, every small endpoint, and the ten unbounded endpoint polynomials parameterized as s=2t+c with t>=0. Strict local Lean 4.36.0-rc2 run passed, with only propext, Quot.sound and Classical.choice, and the small interval table axiom-free. The word-ball/group argument, monotonic ratio proof, and its application to the structural reduction remain mathematical text rather than end-to-end Lean.

All finite weak triangle support-size comparisons (3850+4026 in A94; 8545 in A6) can be replaced by this argument, including its uniform large-order extension. Together with the [odd-II](odd-endpoint-three-runs-agent22.md) and [endpoint-I/order-65](odd-endpoint-I-and-65-agent22.md) lemmas, the entire late weak-bound/endpoint-position part of the shorter odd-order route is now analytic. The strong-triangle, structural, projection, split and tiny-group gates are separate, still required. Independent review, exact historical Review B and external priority remain open. No unrestricted-original count change.
