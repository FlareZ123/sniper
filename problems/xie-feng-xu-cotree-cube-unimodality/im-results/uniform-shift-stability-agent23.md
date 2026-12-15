# Uniform stability of shifted-forest unimodality

Agent 23, 2026-12-15. **Complete companion proof candidate, pending independent review.** This strengthens the [all-order shift-one proof](all-order-shifted-forest-unimodality-agent23.md), frozen at commit 4e73e72636a9ddfe715b07a34870f74d95e95446, manuscript blob 477538156370e93d5489cd6a40d74a6f9f439d18. It uses precisely the same external forest estimates and the same exact 699-box certificate data, supplemented by one new integer fiber per box. No additional original-problem count.

**Theorem.** For every finite simple forest F and every real s satisfying |s-1| <= 10^(-8), the coefficient sequence of I(F,s+x) is unimodal.

The radius is uniform over all forest orders. This is not a consequence of continuity for each fixed polynomial, which supplies neither a uniform radius nor robustness in the presence of ties.

## 1. Rank window and activity

Put e=10^(-8), delta=s-1, P_s(x)=I(F,s+x)=sum b_i x^i, and write n and nu for order and maximum matching size. Apply the two coefficient inequalities and the ratio argument of Sections 1–2 of the frozen proof at translation s. Thus
    (1+3s)(i+1)b_(i+1) >= (n-3i)b_i,
and b_i/[x^i]B(s+x) is nonincreasing, where B(z)=(1+2z)^nu(1+z)^(n-2nu). The normalized coefficients of B(s+x) are Bernoulli sums with mean
    M(s)=(n-2nu)/(s+2)+2nu/(2s+3).
The same elementary tail lemma applies. If nonunimodality occurs, take the first rise after a strict fall, at rank j. Then
    b_(j-1)>=b_j<b_(j+1), n<(4+3s)j-3, j<M(s).       (1)
For j=1, n<=4, and n<=3 if s<=1. All forests on at most three vertices have unimodal translates at positive s: their independence polynomials are powers/products of the linear vertex/edge factors, or I(P3,z)=1+3z+z^2. The latter factors with real negative roots; positive translates of products of positive linear factors have log-concave coefficients by Newton's inequalities. If s>1 and n=4, the edgeless forest is a power of a linear factor; every nonedgeless forest has independence number at most three. In the latter case each monomial z^k, k<=3, contributes a coefficient at rank two at most its coefficient at rank one, since their ratio for k>=1 is (k-1)/(2s)<=1. Thus b_2<=b_1 and j=1 is impossible. Hence j>=2.

Keep the hard-core activities lambda=1+r, 1/5<=r<=4/3, of the original variance theorem. The physical tilt and marking odds are now
    v=1+r-s=r-delta>0, u=v/s, t=v/(1+r)=u/(1+u).
Draw K at activity lambda and let Y conditional on K be Bin(K,t). Exactly p_i=P(Y=i)=b_i v^i/P_s(v). Write m(r)=E Y. The occupancy bound gives m(1/5)<=n(1/5-delta)/(11/5).
If delta<=0 then n<=7j-4 and m(1/5)<j-1 because (1+5e)(7j-4)<11(j-1) for j>=2. If delta>0 and j>=3 use n<(7+3e)j-3 and ((7+3e)j-3)/11<j-1. If delta>0 and j=2, n<=11 and the strict decrease of the tilt gives m(1/5)<1. Thus, by continuity, either choose r with m(r)=j-1 (central case), or take r=4/3 with m(r)<j-1 (upper case).

## 2. Central large ranks j>=22

The centered variable is X=u(K-j+1)-(j-1), so E X=0 and the external variance bound gives
    Var(X)<=gamma(r) u(j-1)(1+u)/(2+r).
Here 2+r=1+s(1+u), gamma(r)<=2, 0<u<267/200, and therefore
    Var(X)<=(1+2e) 2u(j-1)(1+u)/(2+u).                  (2)
In the two-root binomial proof of Section 4 of the frozen manuscript replace the odds r by u everywhere. The log-concave binomial kernel and its exact fiber identity depend only on u, not on v. Strict log-concavity of the tilted coefficients is also invariant under the tilt v.

For completeness the bounds used to locate the equal-height roots remain valid on the enlarged odds range. At C=j+1, the root radius satisfies R^2<=(1+u)(j+1)<(5/2)(j+1); C>=j-1-u>sqrt((5/2)(j+1)) for j>=22. The lower-end left Riemann sum is unchanged. At the upper end the logarithmic average correction is at most 5/[6(j-3/2)], which is at most 2/[(1+u)(j-1)]: indeed 5(1+267/200)(j-1)<=12(j-3/2) for j>=22, by checking j=22 and the positive slope difference. Thus there is still a C in [j-1-u,j+1] with H(C-R)=H(C+R)>0. The sign-weighted kernel inequality follows unchanged.

The endpoint polynomials for the lower bound on R^2-(C-j+1)^2-Var(X), after multiplication by 4(j+1)(u+2), are those in Section 4 with odds u, minus at most
    16 e u(1+u)(j^2-1) < 50 e j^2
from (2). On 0<=u<=267/200, A=-4u^2+4u+8>=31/5 by concavity and endpoint evaluation, and B=9u^3+30u^2+32u+16<=134 by monotonicity. Hence the lower endpoint exceeds (619/100)j^2-134j+8>0; the upper exceeds (619/100)j^2-16j-26>0. These bounds use 31/5-50e>619/100, u^2(2-u)>=0, and 8u^2-4u-24>=-26. Concavity in C proves the desired strict positivity throughout the root-center interval. As in the original two-root argument, this yields p_j^2>p_(j-1)p_(j+1), hence b_j^2>b_(j-1)b_(j+1), contradicting (1).

## 3. Central small ranks 2<=j<=21

The rank window gives n<=7j-3 since 3ej<1. Use the original certificate boxes [l,h] with their W,A,B,C constants and gamma caps, at the same activity r. The supplemental exact verifier checks the original fiber inequality also at k=7j-3 for each of the 699 boxes, and the uniform bounds |B|<1/5, 0<=C<1/6 and
    A-C gamma h(j-1)(1+h)/(2+h)>1/1200.                 (3)
Thus it now holds on every potentially occurring k.

For a fixed k define H_i^0(k)=P(Bin(k,r/(1+r))=i), H_i^s(k)=P(Bin(k,v/(1+r))=i). The original mixed fiber has f_L^0=H_j^0-r H_(j-1)^0, f_R^0=H_j^0-H_(j+1)^0/r, and X_0=r(k-j+1)-(j-1). The actual fiber is
    f_L^s=H_j^s-v H_(j-1)^s,
    f_R^s=H_j^s-H_(j+1)^s/v,
    X_s=u(k-j+1)-(j-1).
Coupling k Bernoulli trials with the same k independent uniform random variables gives |H_i^s-H_i^0|<=k e, because the two success parameters differ by at most e. Since k<=144 and 1/5<=r<=4/3,
    |f_L^s-f_L^0|<=(1+r) k e+e<=337e,
    |f_R^s-f_R^0|<=(1+1/r) k e+e/(rv)<900e.
The convex mixture with weight W changes by less than 900e.

Also |u-r|<= (7/3)e/(1-e)<(12/5)e, |k-j+1|<=124, and hence |X_s-X_0|<300e. The crude bounds |X_0|<=186, |X_s|<=187 follow directly. Consequently
    |(A+B X_s-C X_s^2)-(A+B X_0-C X_0^2)|
      <= (1/5+373/6)300e <19000e.
Since 19900e<1/4000, the original pointwise inequality implies
    W f_L^s+(1-W) f_R^s >= (A-1/4000)+B X_s-C X_s^2.  (4)

The actual bound on Var(X_s) differs upwards from gamma r(j-1)(1+r)/(2+r) by at most
    [gamma(j-1)/(2+r)] |u-r| (1+u+r)
    < 19*(12/5)* (1+267/200+4/3)e <168e.
Because C<1/6, this uses up at most 28e of the budget. The increasing function r(1+r)/(2+r) lets us retain the upper endpoint h in (3). The remaining budget in (4) is strictly greater than 1/1200-1/4000-28e>0. Since E X_s=0, taking expectations contradicts the nonpositivity of both E f_L^s and E f_R^s at the valley. This treats every rank 2–21 uniformly.

## 4. Upper case

At lambda=7/3 the forest-specific mean bound in Section 6 of the frozen proof is mu>=8M(1)/5. Since s is within e of 1, each positive summand of M(s) is at most 1/(1-e) times its value at s=1. From (1) and m(4/3)<j-1 we obtain
    m'=(8/5)(1-e)j < mu < M'=(7/4)(1+e)(j-1).
For the upper inequality use t=4/7-3delta/7 and (1-3e/4)^(-1)<=1+e. For j<=11 the unperturbed lower bound 8j/5 exceeds the upper bound 7(j-1)/4 by at least 1/10; the perturbations total less than 35e. Therefore j>=12.

Use T=2j+1, T'=T-e(j+1), L=307j/200-5/4. The actual binomial root is T_s=j+s(j+1)>=T'. At lambda=7/3 let
    h_s(k)=choose(k,j) t^j (1-t)^(k-j)
on integer k>=j (zero below j), extended to real k>j-1 by the product formula. It is positive and log-concave there. The logarithmic derivative is bounded above, as in Section 6, by f(k+1/2)+log s with f(z)=log[(3/7)z/(z-j)].

The stronger exact integer comparison
    50*2^400*107^107*200^200*3^93 < 49*307^307*7^93
implies that the central integral of f from (307/200)j to 2j is less than -j/10000 (log(49/50)<-1/50). As in the original proof the initial and final short integrals sum to at most zero. Replacing the endpoint T+1/2 by T'+1/2 increases the integral by at most e(j+1), since f(z)>log(3/7)>-1. Adding the log s term increases it by at most je, using T'-L<=j and log s<=e. Thus
    log h_s(T')-log h_s(L)< -j/10000+3je<0.
The same one-sided sign comparison yields
    h_s(k)(T'-k)>=h_s(T')/(T'-L) (T'-k)(k-L)
for all nonnegative integer k. In particular T'>L, and when k<L the right side is nonpositive.

The variance bound at 7/3 is still Var(K)<=3mu/5. It remains to show Q(mu)=(T'-mu)(mu-L)-3mu/5>0 on [m',M']. This is a concave quadratic. The original endpoint values (T-m)(m-L)-3m/5 at m=8j/5 and m=7(j-1)/4 both exceed j^2/1000 for j>=12: substitute j=12+d and subtract j^2/1000 from the explicit polynomials of Section 6; each resulting coefficient is positive. Each perturbed endpoint differs from the original one by less than 2ej, and |T'-T|<=2ej. All relevant differences of T,T',mu,L are at most 3j in absolute value. The change in the product is therefore at most (4ej)(3j)+(3j)(2ej)=18ej^2; the linear variance term changes by at most 2ej^2. Hence both new endpoints exceed (1/1000-20e)j^2>0.

Taking expectations proves E h_s(K)(T'-K)>0. Since T_s>=T' and h_s>=0, the exact binomial coefficient identity gives
    p_j-p_(j+1)/v = E[h_s(K)(T_s-K)]/[s(j+1)] > 0.
This excludes the strict rise in (1). All ranks and all forest orders have been treated.

## 5. Reproduction and formal scope

Run [verify_shift_stability23.py](../sims/verify_shift_stability23.py), blob 83c5ac05ae08b2f356e7e0cab7e6def67d094879. It replays the original exact 59,209 fibers and 100 complete covers, then checks the 699 additional integer fibers, exact coefficient/budget bounds, the stronger integer log inequality, and rational constants used above. Local PASS; all 59,908 integer-fiber inequalities use exact fractions. Minimum original budget is 592277844671/675600000000000.

Two additional Lean modules strengthen the original theorem:
* [ShiftForestMoments23.lean](../sims/ShiftForestMoments23.lean), blob ac3b6b2b4c49c46f748b1f177d4ef3da38c7c69b: normalized finite rational measures, expectation linearity and monotonicity, exact dual no-valley implication, sign-weighted positivity, and both centered-quadratic expectation identities.
* [ShiftForestAnalytic23.lean](../sims/ShiftForestAnalytic23.lean), blob 6dc33c93428bc6047c8d937cd68557b8efc0a046: quantified rational endpoint inequalities for the frozen shift-one proof, mean bridge and rank cutoff, concave interpolation, and the original log integer comparison.

Both passed strict Lean 4.36.0-rc2 compilation with trust=0 and warningAsError=true, and independent leanchecker replay; 18 named axiom reports contain only standard axioms (or no axioms). This is not a full Lean formalization of arbitrary real activity, the source's forest variance results, calculus, or the graph-to-polynomial correspondence. The extension's additional arithmetic certificate is exact Python evidence, and its real-variable proof is as given above.

The interval width is deliberately conservative; the method does not establish optimality or unimodality of all positive translates. The input preprint and the complete proof still require independent mathematical review.
