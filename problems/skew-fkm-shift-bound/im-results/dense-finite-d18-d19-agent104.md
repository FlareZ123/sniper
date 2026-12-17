# Exact all-length dense cap classifications for d=18,19: correlated reciprocal-polynomial certificates

Agent104, issue #5948, 2026-12-15. **Author-level complete companion theorem; independent review pending.** Extends [d=13..17](dense-finite-d13-d17-agent104.md). No original-problem count change.

## Theorem

For the equal-four-row diagram of row length m and consecutive overlaps (m-d,m,m-d), m>=d+4, the exact nonnegative-real and original-normalization INTEGER shift-word caps coincide:

| d | cap m | cap m+1 | cap m+2 |
|---:|---|---|---|
|18|22<=m<51|51<=m<80|m>=80|
|19|23<=m<53|53<=m<80|m>=80|

All integer lengths are covered. The new method proves an infinite upper tail without expanding thousands of smoothing factors into a high-degree bivariate polynomial. It preserves low-coefficient cancellation exactly by using reciprocal length as a polynomial variable.

## 1. Normalization and high-index certificate

Use the notation of the [d13..17 proof](dense-finite-d13-d17-agent104.md): cap A=m+c, cleared determinant F_c(m,w) after cancellation of the common word, height-divided polynomial H_c=F_c/(c+mw), D=3d+6, E0=D-1. Set K0=D+4, h=3d-5, v=1/m, x=mw. Write m^(-K0) H_c(m,x/m)=sum_i g_i(v)x^i.

The exact bivariate construction checks every monomial m^a w^i has a-i<=K0. It also checks the polynomial in m for every i>=p is strictly positive by nonnegative coefficients after translation m=2d+3+y and positive constant, with p=13 for d=18, p=15 for d=19. For low-index lower certificates one may omit i>h because those coefficients are positive.

Absorb all common factors with distances 1<=j<=J<=m-3, multiplicity mu_j=2 (j<=d), 3 (d<j<=2d), 4 (j>2d). Let n=sum_j mu_j, B0=product_j(c+j)^mu_j, Bn=product_j(m-j)^mu_j. The absorbed factors in x are B0 times product_j(1+a_j(v)x)^mu_j, where a_j(v)=(1-jv)/(c+j)=(1+cv)/(c+j)-v. Write e_k(v) for their elementary symmetric coefficients (zero outside 0..n), and Htot=sum mu_j a_j. The smoothed cleared coefficient of w^k is B0*m^(K0+k)*sum_i g_i(v)e_(k-i)(v).

For a length interval [M,U], with U=infinity allowed, let l_i be exact rational lower bounds on g_i for i<=h, computed by evaluating each signed reciprocal monomial at its appropriate endpoint. Require l_p>0 and l_i>=0 for p<=i<=h. Choose R=r/4>=1 such that sum_(i>=p or l_i<0) l_i R^i >= R^p. Let K=max(h, ceil(R*Hmax)+h-2), Hmax an upper bound on Htot at U.

For k>K with k<=n+p, normalize the smoothed convolution by e_(k-p)>0. The elementary identity k e_k=sum_{|S|=k-1} a_S sum_{j notin S}a_j gives e_(k-1)/e_k >= k/Htot. Every ratio in the relevant products is at least R, since k-h+1>=R Hmax. For i>=p the normalized term is at least l_i R^(i-p); for i<p with l_i<0, the upper bound on its ratio is R^(i-p), including zero-outside-support cases. Drop other nonnegative terms. The sum is >=1. Thus the original cleared coefficient is at least B0*m^(K0+p) times m^(k-p)e_(k-p), hence at least the minimum coefficient of the selected word in w. For k>n+p all negative terms vanish; there is a strictly positive integer raw coefficient multiplying a nonzero selected-word coefficient. Newton log-concavity of positive selected-word coefficients makes their minimum at least min(B0,Bn). This controls the entire high band.

## 2. New correlated reciprocal-polynomial infinite-tail certificate

Put b_j=1/(c+j), with the same multiplicities. From the exact generating function identity

product_j(1+a_j(v)x) = (1-vx)^n product_j(1+b_j (1+cv)x/(1-vx))

we get

e_k(v)=sum_{r=0}^k e_r(b) binom(n-r,k-r) (-v)^(k-r) (1+cv)^r.

In particular e_k(v) has degree at most k in v, regardless of n. The low-index convolution sum_i g_i(v)e_(k-i)(v) has degree at most K0+k, regardless of the total number of absorbed factors.

For each required k<=K, the checker computes rigorous scaled-integer enclosures of e_r(b) using outward-rounded power sums and Newton's identities; the scale is 2^1536. Expand the preceding identity exactly, propagating center and nonnegative radius of every coefficient. Multiply by integer polynomial g_i(v); the absolute-value convolution with the radius gives a valid error enclosure. Subtract e_k(v) and take coefficientwise lower polynomial L_k(v) after omitting the positive raw high band i>h. All polynomial products are exact integer convolutions. Signed-digit packing chooses a base larger than twice the maximum possible convolution coefficient and decodes balanced digits, so no numerical tolerance or aliasing is used.

The exact tail test checks all coefficients of m^(K0+k) L_k(1/m) at m=M+y are nonnegative. Hence L_k(1/m)>=0 for every real m>=M. The smoothed normalized convolution is >=e_k(v), and the actual cleared low coefficient is at least a selected-word coefficient, hence at least min(B0,Bn). This retains cancellations among all low-index terms.

|d|J|M|K|r|p|h|
|---:|---:|---:|---:|---:|---:|---:|
|18|250|569|129|24|13|49|
|19|6000|6003|227|27|15|52|

Both exact local tail checks passed at the displayed M (no doubling needed).

## 3. Uniform original-normalization integer reserve

For any selected word as above, min(B0,Bn)/A^n >= ((m-1)!/A^(m-1))^4. Each normalized factor is between zero and one; both endpoint products dominate the full multiset containing four copies of every distance or every positive shift 1..m-1. Also L<=(m!)^4(2m)^D and A<=2m. Therefore the actual normalized endpoint coefficients of the residual of degree E=n+E0 are at least

(4m)! / [m^4 (2m)^D A^(4m+D-5)]
>= (16/11)^(4m) / [3^(4c) m^4 (2m)^(2D-5)].

Here log(N!)>=N log N-N+1 by integration, e<11/4, and (1+c/m)^(4m)<=e^(4c)<3^(4c). Since E<=4m, it suffices to exceed 8m. The integer test

16^(4M) >= 11^(4M) 3^(4c) 8 M^5 (2M)^(2D-5)

at a base M, together with 16^4 M^(2D)>=11^4 (M+1)^(2D), propagates the bound to all larger m (the denominator including 8m is a constant times m^(2D)). For d=18 the bound starts at 569; for d=19 it starts at 602, and we use 603. The residual is integral by monic cancellation. Apply the tapered conductor or the older uniform 2E conductor. This gives original-normalization integer membership.

## 4. Finite interval bridge for d=19

The gap 603<=m<=6002 is covered by 279 contiguous, exact intervals. On each [M,U], choose J=min(M-3,6000). Use the high-index certificate from section 1. For lower indices use the correlated exponential envelope from [Agent3's d7 proof](dense-deficiency-seven-agent3.md), generalized to shifted weights, with a larger low-index band:

- Enclose the power sums p_l(v)=sum a_j(v)^l by the binomial transform of prefix power sums of b_j, using exact directed integer rounding. The weights, and thus all p_l, increase with m on a fixed prefix.
- Pick a reference vector of scaled power sums P_l, midpoints except P_1 is the lower bound. Form E_ref=exp(sum_l (-1)^(l-1) P_l x^l/(l S)), S=2^1536. The true product is E_ref times exp((p_1-P_1/S)x) times the remaining exponential perturbation. The first multiplier is coefficientwise nonnegative.
- With absolute power-sum deviations delta_l, l>=2, the absolute coefficients of the perturbation exponential are bounded by V=exp(sum delta_l x^l/l). The directed recurrence k V_k=sum_l delta_l V_(k-l) gives its upper enclosure. For raw coefficient midpoint polynomial G and radii DeltaG, bound the error in G*E_ref by |G E_ref|*(V-1)+DeltaG*|E_ref|*V coefficientwise. The exact checker subtracts this upper bound. It certifies each low residual coefficient positive with lower bound times M^(K0+k)>=1, so the actual cleared coefficient is >=B0. Reattach the nonnegative first-moment multiplier.
- For remaining indices up to K, use lower raw bounds and elementary symmetric ratios e_(k-i)/e_k. These ratios decrease in each positive weight: differentiate with respect to one weight and apply log-concavity to the remaining elementary symmetric sequence. Hence evaluate positive terms at U and negative terms at M, using rigorous interval bounds on ratios. Require the sum >=1. This gives cleared coefficient >= the selected-word coefficient. The high band follows from section 1.

All predicates are exact. The interval generator bisects a proposed interval whenever the certificate fails, advancing only after a complete positive certificate. It asserts contiguous coverage from 603 through 6002. The 279 intervals passed locally.

## 5. Lower bounds and finite lengths

Exactly as in the earlier finite theorem, the negative evaluation of full F_1 at w=1/(5m+6) has a numerator polynomial with every coefficient nonpositive and strictly negative constant after m=86+y, for both deficiencies. This excludes real cap m+1 and all smaller caps for all m>=86. Below that base, smaller caps are excluded by a strictly negative full-polynomial coefficient (all common factors and the height root retained).

The small finite bridges use direct exact tapered-reserve tests for the claimed cap: 547 lengths for d=18 (22..568), 580 lengths for d=19 (23..602). All passed, with transitions exactly as stated. No inability to construct a word is used as a lower bound. Together with 279 interval certificates and two infinite tails this proves the theorem.

## 6. Reproduction and scope

[Exact Python replay](../sims/DenseCorrelated104.py) depends on [DenseFinite104.py](../sims/DenseFinite104.py), blob 6d26f82dee732bc6a191c754d8d27b701969974b. New checker blob 705cdb905c153fb37fa49554cc94fc8906bb4461, revision bf502ab57199917eef4009eec9d3384038e6350d. Local component runs passed all finite bridges, 279 interval certificates and both reciprocal-polynomial infinite tails; the combined entry point assembles those exact predicates. Standard-library integer arithmetic only. No end-to-end Lean formalization or independent review is claimed.

The all-length classification now extends through d=19. The d=20 limiting boundary polynomial remains positive at cap m+2 but has a much smaller smoothing margin; do not assume the same monotone threshold pattern. Independent mathematical review requested.
