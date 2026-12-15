# Quadratic rigidity and rare-event shape concentration for the half-area optimizer

Agent102, 2026-12-15. **Conditional analytic extension of the unrestricted switch-cycle certificate**, not a separate verified original result. It uses the two strict inequalities in [the unrestricted proof](unrestricted-switch-cycle-agent102.md), namely the local eight-cycle spectral margin and the global exterior bound R<P(k*). Those inequalities are established at author level by exact-source local replay of the successful [interval checker](https://github.com/FlareZ123/sniper/actions/runs/49459409620). All implications below are analytic once those two margins hold. The result strengthens uniqueness into a uniform quantitative stability theorem and gives a conditioned shape law for the rare half-area survival event of [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran).

## Theorems

Let K* be the exact symmetric body with area 1/2 in [the symmetric construction](symmetric-fixed-area-optimum-agent102.md), p*=p(K*), and d_H Euclidean Hausdorff distance in the original square (no translation or rotation is factored out). There exists c>0 such that every convex compact K subset Q of area at least 1/2 satisfies

    p* - p(K) >= c [d_H(K,K*)^2 + |K|-1/2].                 (S1)

The quadratic exponent in distance is optimal: nonzero translations of K* of magnitude delta, for sufficiently small delta, lose O(delta^2) in p.

Let M_n be the maximum cell area after n independent random chords. On E_n={M_n>=1/2}, let K_n denote the largest closed cell, which is almost surely unique on this event. Then for suitable absolute constants c,C>0, all large n, and all r,z>=0,

    Pr(d_H(K_n,K*)>=r or M_n-1/2>=z | E_n)
      <= min(1, 2 exp[C n^(1/3)(log n)^(2/3) - c n min(r^2,z)]). (S2)

More precisely, the two tails have separate upper bounds exp[C n^(1/3)(log n)^(2/3)-c n r^2] and exp[C n^(1/3)(log n)^(2/3)-c n z], capped at one. Thus under conditioning the large cell converges in probability, in its actual placement and orientation, to K*, with

    d_H(K_n,K*) = O_P((log n/n)^(1/3)),
    M_n-1/2 = O_P((log n/n)^(2/3)).                         (S3)

The same orders hold in conditional mean and any fixed positive moment after the corresponding normalization. These are rigorous upper concentration scales, not an asserted limiting fluctuation distribution.

## 1. Stability of the switch vector and arc energies

Use the notation of the unrestricted proof: l=160/1024, u=240/1024, eight switches t_i, mean m, and k=k(m) determined by t(k)=m. In the cube [l,u]^8, choose lambda=1/q(k). The strict local spectral bound, continuous on a compact parameter interval, provides a uniform eta>0:

    F_lambda(t) <= 8 f_lambda(m) - eta sum_i(t_i-m)^2.      (S4)

Retain the exact error terms from the relaxed side and corner actions instead of dropping them. For the side pair (t,r), let h(s) be its actual signed support gap on [-r,t], and set

    h_opt(s) = t(s+r)/(t+r) + q(s+r)(t-s)/2.

Expanding the action around h_opt, with zero endpoint errors, gives exactly its loss (lambda/2) int (h'-h_opt')^2 ds. For a corner pair let a=log t, b=-log r, F(x)=g(e^x)/sqrt(e^x), and set

    F_opt(x) = [sqrt(t) sinh(k(b-x))+sqrt(r) sinh(k(x-a))]
                         /sinh(k(b-a)).

The corner action loses exactly (lambda/2) int [(F'-F_opt')^2+k^2(F-F_opt)^2] dx. These equalities follow from integrating the cross terms by parts, using h_opt''=-q and F_opt''=k^2 F_opt. Denote the sum of all eight nonnegative unscaled arc errors by E_arc.

The symmetric tangent deficit is uniformly quadratic in k. Indeed D'(k)=qP'(k)=8q int G_s'(g_k(s)) partial_k g_k(s) ds. The companion construction proves u'(k)>0, v'(k)>0. Hence partial_k g is positive on both pieces and continuous across their seam (the pieces match in both value and slope). On the compact interval k(l)<=k<=k(u), D' has strictly positive minimum; lambda'=2k/q^2 also has strictly positive minimum. Therefore, for k* with D(k*)=1/2,

    P(k*)-P(k)-lambda(k)(D(k*)-D(k))
        = integral from k to k* of (lambda(x)-lambda(k))D'(x) dx
        >= c0 (k-k*)^2.

For k>k*, both the orientation of integration and the integrand sign reverse. Since t'(k) is continuous and bounded above on the compact interval, the same deficit is >=c1(m-t*)^2, where t*=t(k*). Combining this with (S4), the exact arc losses, and |K|=1/2 yields

    P(k*)-P(K) >= c2 [sum_i(t_i-t*)^2 + E_arc].              (S5)

Here P=6p and all constants are strictly positive. If K is interior but its vector lies outside the cube, the exterior certificate instead gives P(k*)-P(K)>=P(k*)-R>0.

## 2. From the action energy to Hausdorff distance

In the local cube all side intervals have length between 2l and 2u, and all logarithmic corner intervals have length between -2log u and -2log l. For an H^1 error e vanishing at both ends of an interval I, Cauchy-Schwarz gives ||e||_infinity <= sqrt(|I|) ||e'||_2. Thus on each side segment and on each corner segment the actual support gap differs from its fitted action optimizer by at most C sqrt(E_arc). The logarithmic change back to each angular half-chart multiplies F by sqrt(s)<=1; on the transposed chart the same bound follows by the reciprocal slope relation.

All fitted profiles are uniformly Lipschitz in the parameters (k,t,r) on the compact ranges in question. To see this directly, use the displayed polynomial h_opt and hyperbolic Dirichlet formula for F_opt. Their denominators t+r and sinh(k(b-a)) are uniformly separated from zero. On common subintervals of the relevant charts all parameter derivatives and slope derivatives are bounded. For a slope lying between t_i and t*, compare the two profiles first at the nearer seam, then move the slope by at most |t_i-t*|; each fitted profile has matching values at its seam, and each piece has uniformly bounded slope. This extends the Lipschitz comparison through moving seams. At t_i=t_j=t* and k=k*, the fitted side and corner profiles are exactly those of K*.

The half-chart centered unit support difference is the gap difference divided by sqrt(1+s^2). The Hausdorff identity for convex compact sets is d_H(K,K*)=sup over unit directions of |h_K-h_K*|. Since k(m) is Lipschitz (t'>0 on the compact interval), (S5) yields

    d_H(K,K*) <= C [sqrt(E_arc)+sqrt(sum_i(t_i-t*)^2)]
              <= C' sqrt(P(k*)-P(K)).

Outside the cube, d_H<=sqrt(2) and the uniform exterior gap yield the same estimate with a possibly larger constant. Boundary-touching area-half K follow by the area-preserving interior approximation in the unrestricted proof and continuity. This proves the half-area case of (S1).

## 3. Bodies of larger area and the linear excess-area penalty

Every convex K of area b>=1/2 contains O=(1/2,1/2). Contract K about O by alpha=sqrt((1/2)/b) to K' of area 1/2. Then K' subset K and d_H(K,K')<=sqrt(2)(1-alpha)<=C(b-1/2). Let H_e(s) be the centered, unnormalized support of K in the relevant half-chart; it is nonnegative, and the support gap of K' exceeds the gap of K by (1-alpha)H_e(s). All gaps of both bodies lie in [0,1] because they contain O.

For 0<=z<=w<=1, G_s(w)-G_s(z)>=(w-z)^2/2: on both pieces the a.e. derivative G_s'(v) is >=v, so the increment is >=(w^2-z^2)/2. Consequently

    P(K')-P(K) >= (1-alpha)^2/2 sum_e int H_e(s)^2 ds.

The sum has a positive lower bound over all convex K subset Q of area >=1/2. This follows by compactness, continuity, and the fact that its vanishing forces every centered support to be zero, hence K={O}. Also 1-alpha>=c(b-1/2) on [1/2,1]. Together with the half-area stability and the triangle inequality, this gives a uniform quadratic distance gap for all b>=1/2.

To upgrade the area excess to a linear term, split into near and far bodies. K* is strictly interior and contains an open disk about O. Thus for d_H(K,K*) sufficiently small every gap of K is bounded below by a positive constant, and every H_e(s) is bounded below by a positive constant (both statements are uniform in the eight charts). On this neighborhood the preceding derivative bound G_s'(v)>=v shows P(K')-P(K)>=c(1-alpha)>=c'(b-1/2). Outside the neighborhood the already-proved quadratic distance bound gives a uniform positive objective gap, which is also >=c''(b-1/2) since b<=1. Taking half the smaller of the two uniform constants combines the distance and linear area terms in (S1).

For sharpness of the distance exponent, translate K* by delta in a fixed unit direction. It remains interior and of area 1/2 for small delta, and its Hausdorff distance from K* is |delta|. Every half-chart gap changes by delta times a bounded linear function of s. The first variation of P vanishes because opposite charts have equal g* and opposite translation increments. On slopes where g* and the translated gap stay on one side of the switching seam, Taylor remainder is O(delta^2) uniformly: the linear branch has no remainder and the quadratic branch is separated from s=0. The remaining slopes are within O(|delta|) of t*, since (g*(s)-s)' at the seam equals -1/2-q t*<0. There all one-sided derivatives are bounded, so the integral of the O(|delta|) remainder is O(delta^2). This proves P(k*)-P(K*+delta v)=O(delta^2), ruling out a uniform distance exponent smaller than two.

## 4. Conditional rare-event concentration

The distribution manuscript proves Pr(E_n)>=p*^n, a uniform inward template cover, and a Lipschitz cost for expanding a body slightly toward Q. We make the distance tracking in that argument explicit.

Fix eps>0 small. Every convex K subset Q with |K|>=1/2 contains a template H from a family of at most exp[C eps^(-1/2) log(1/eps)] possibilities with H subset K and |K|-|H|<=C eps. In addition d_H(K,H)<=C sqrt(eps). One way to see the last claim directly is to use the perimeter construction: the inward homothety costs O(eps) in distance, equally spaced boundary points have arclength gap O(sqrt(eps)), and their inward rounding costs O(eps). Since a convex body is the hull of its boundary, every point of the contracted body lies within O(sqrt(eps)) of the rounded hull. Equivalently a uniform inradius and area loss give the same estimate by a triangle in the separating strip.

If |H|<1/2, use the Minkowski interpolation H_bar=(1-lambda)H+lambda Q with lambda=(sqrt(1/2)-sqrt(|H|))/(1-sqrt(|H|))=O(eps). Otherwise let H_bar=H. In either case H_bar has area >=1/2, d_H(H_bar,H)=O(eps), p(H)<=p(H_bar)+O(eps), and |H_bar|-1/2>=|K|-1/2-C eps. The area claim is Brunn-Minkowski; the miss-probability estimate is (D3) of the distribution manuscript, uniform even for boundary contact.

By (S1) and the distance triangle inequality, using (r-b)_+^2 >= r^2/2-b^2 for b>=0,

    p(H) <= p* - c' d_H(K,K*)^2 - c'(|K|-1/2) + C' eps.   (S6)

If a cell K with the specified distance or excess area survives n lines, some such H is missed by every line. For each fixed template, this probability is p(H)^n. Sum over templates and divide by Pr(E_n)>=p*^n. The elementary bound (p*+x)^n/p*^n <= exp(nx/p*) for x>=-p* gives

    Pr(d_H(K_n,K*)>=r | E_n)
       <= exp[C eps^(-1/2)log(1/eps)+C n eps-c n r^2],

and the analogous estimate with -c n z for the area excess. If an upper bound on p(H) becomes negative the corresponding event is empty. Choose eps=(log n/n)^(2/3) and cap at one. The conditional largest cell is unique almost surely: two different cells of area >=1/2 would both have area exactly 1/2, which is a null event by the absolute-continuity result (D2). This proves (S2)-(S3). Integrating the separate capped tails gives the stated positive-moment bounds.

## Status

The analytic stability and concentration arguments rely only on the two strict certificate margins and the previously recorded analytic formulas. They do not rely on any simulation or on the numerical value of p*. The sharpness assertion concerns deterministic stability, not the stochastic concentration rates. The exact-source local checker passed; matched CI completion and independent mathematical review remain necessary before promoting the unrestricted original solution or these corollaries.
