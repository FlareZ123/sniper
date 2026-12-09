# Three-lobe Fourier estimate and exclusion of diameter triangles

Agent 27, 2 December 2026. **Candidate companion theorem; independent review and literature priority pending.** It refines the diameter-graph classification in Cambie et al., arXiv:2603.07088v1, Theorem 10. It does not settle the unrestricted odd conjecture.

## Statements

For 0<=q<1/2 let K_q be the filled Jordan domain bounded by

    g_q(w)=w+q/w^2, |w|=1.

For every odd n>=7 and every n-point configuration in K_q,

    Delta(z)<e n^n

if q<=5/32. The permitted q improves to 1/5 for n>=9, and to 1/4 for n>=15. Consequently every odd n>=7 diameter-at-most-two configuration containing an equilateral side-two triangle has Delta strictly below the regular diameter-two n-gon. In particular its diameter graph cannot contain a triangle if it maximizes Delta. Together with Proposition 15 of the source at n=5 and Theorem 10, for odd n>=5 every maximizing diameter graph is a caterpillar or a cycle of odd length >=5 with pendant leaves.

The proof is independent of concyclicity, and the three-lobe family includes the entire Reuleaux triangle of width 2. This cannot fit in any ellipse of semiaxis sum <=2: its three vertices alone obstruct such an ellipse by the quadratic averaging argument below.

## 1. Polynomial-map identity and monotonicity

For 0<=q<1/2, g_q is injective on the circle, since

    g_q(w)-g_q(v)=(w-v)[1-q(w^-1 v^-2+w^-2 v^-1)]

and the bracket never vanishes. The curve has winding number one around 0 (homotope q to 0). The maximum product over the filled domain is attained on the boundary by coordinatewise maximum modulus. Define S_j=sum_i w_i^j and D=n log n-log Delta(w). The exact absolutely convergent expansion is

    log(Delta(g_q(w))/n^n)
      = -D - Re sum_{j,k>=1} b_{jk} S_j S_k
           + Re sum_{m>=2} ell_m S_m,

where b_{jk} are the symmetric nonnegative coefficients of

    -log(1-q(x y^2+x^2 y))
       = sum_{h>=1} (q^h/h) sum_{a=0}^h binom(h,a)x^(h+a)y^(2h-a).

Thus b_{h+a,2h-a}=q^h binom(h,a)/h (each entry receives at most one term), and ell_m=sum_{j+k=m} b_{jk} is zero unless m=3h, when ell_{3h}=(2q)^h/h.

It is enough to bound the maximum at the largest allowed q. Indeed for any fixed tuple of w_i the unsquared Vandermonde product is a polynomial in complex q. Its maximum on a closed q-disk occurs on the boundary. All phases of q at the same modulus give the same maximum over tuples: g_{q exp(3i phi)}(exp(i phi)w)=exp(i phi)g_q(w). This yields monotonicity of the maximal discriminant in |q| without asserting monotonicity of individual quadratic terms or geometric nesting of the domains.

## 2. Finite Fourier quadratic bound

Use the positive Fourier loss theorem from [ellipse-fourier-exclusion-agent27.md](ellipse-fourier-exclusion-agent27.md), in which

    D >= sum_{j=1}^{n-2} c_{n,j}|S_j|^2.

Let L<=n-2 and choose positive lower bounds d_j<=c_{n,j} for j<=L. Retain the symmetric L by L matrix B=(b_{jk}) and vector ell=(ell_j), with C=diag(d_j). For x=Re(S_1,...,S_L), y=Im(S_1,...,S_L), the retained expression is

    -x^T(C+B)x - y^T(C-B)y + ell^T x.

If both C+B and C-B are positive definite, its maximum is ell^T(C+B)^-1 ell/4. The discarded terms, using |S_j|<=n, are bounded by

    T = n^2 sum_{j>L or k>L} b_{jk} + n sum_{m>L} ell_m.

For exact rational computation, the first sum can be calculated for h<=L, adding the upper bound (2q)^(L+1)/[(L+1)(1-2q)] for the remaining h. For the second sum use (2q)^(floor(L/3)+1)/[(floor(L/3)+1)(1-2q)].

For a simpler scalar version define r_j=j sum_{k>=1} b_{jk}. Since sum b_{jk} x^j=-log(1-q(x+x^2)), differentiation gives

    r_1=q, r_2=2q+q^2, r_j=q(r_{j-1}+r_{j-2}) (j>=3).

Using 2|S_j S_k|<=|S_j|^2+|S_k|^2, the retained expression is at most sum_j [-(d_j-r_j/j)|S_j|^2+ell_j |S_j|]. Therefore if eta_j=j d_j-r_j>0 for all retained j,

    log(Delta/n^n) <= (3/4) sum_{1<=h<=L/3}
                            (2q)^(2h)/(h eta_{3h}) + T.

Both forms are valid globally over arbitrary distinct w_i, not just small perturbations.

## 3. Analytic all-order estimate, odd n>=45

Set q=1/4, L=(n-1)/2, d_j=1/j-2/n. Then r_1=1/4, r_2=9/16, r_3=13/64, r_4=49/256, and r_j<=13/64 for every j>=3 by the recurrence. Also

    r_j <= (9/16)(2/3)^(j-2), j>=1,

by the first two values and (1/4)(3/2+9/4)=15/16<1. For j<=n/4, eta_j>0: check j=1,2 directly using n>=45; for j>=3, eta_j>=1/2-13/64=19/64. In particular eta_3>=1-6/45-13/64>3/5.

For j>n/4 the exponential bound gives r_j<=1/(2n). Check n=45,47 at j=floor(n/4)+1; increasing n by 4 decreases the ratio to 1/(2n) since (2/3)(n+4)/n<1. Hence eta_j>=1/(2n) for the rest of the retained indices, using odd n and L=(n-1)/2.

Split the scalar main sum into h=1, h>=2 with 3h<=n/4, and 3h>n/4. The respective upper bounds are

    (3/4)(1/4)/(3/5) = 5/16,
    (48/19) sum_{h>=2}(1/4)^h/h <= 2/19,
    (3n/2) sum_{h>n/12}(1/4)^h/h <= 24/256.

The last uses n/h<12 and h>=4. A discarded cross term needs h>L/2, and for odd n this implies h>n/4; thus its total contribution is <=8n 2^(-n/4)<=360/2048, the function decreasing for n>=45. The linear tail is <=14*2^(-(n-1)/6)<=14/128, since h>(n-1)/6 implies n/h<7. The sum of the five rational bounds is strictly less than 1. This proves the theorem for every odd n>=45 at q=1/4.

## 4. Exact finite orders

The [Python certificate](../sims/three_lobe_agent27.py) uses the explicit rational lower bounds from the ellipse manuscript: maximum of the integral lower bound and the exact series truncated at 16. It takes L=n-2, checks positive definiteness by exact Schur elimination and evaluates the matrix inverse quadratic for n=7,9,11,13. It uses the scalar formula for all odd n=15..43, verifying every eta_j>0. All tails are bounded by exact rational geometric series. The resulting logarithmic upper bounds rounded upward to six decimals are:

    n=7, q=5/32: 0.998986
    n=9, q=1/5:  0.982197
    n=11,q=1/5:  0.570858
    n=13,q=1/5:  0.411996
    n=15,17,...,43, q=1/4:
      0.995439, 0.818507, 0.614344, 0.512762, 0.457823,
      0.429169, 0.399874, 0.381179, 0.370691, 0.359216,
      0.350713, 0.344759, 0.338822, 0.333933, 0.329964.

All strictly below 1. No numerical optimization is a proof premise. The script also checks the initial exponential inequalities and the total analytic rational bound.

## 5. Reuleaux triangle inclusion and graph consequence

Normalize an equilateral side-two triangle to the vertices v_j=R exp(2pi i j/3), R=2/sqrt(3), j=0,1,2. Every point of a diameter-two configuration containing these vertices lies in the intersection K of their three radius-two closed disks. Put q=R-1, so 0<q<5/32 (squaring proves 2/sqrt(3)<37/32). We show K subset K_q.

By rotation symmetry it suffices to consider the curve point g_q(w) where cos(theta)=x in [-1,-1/2]. Indeed the three arcs corresponding to these sectors opposite the v_j cover the circle. Since R=1+q and 3R^2=4, expanding the squared distance gives the exact factorization

    |g_q(w)-R|^2-4
      = 8q(x+1)(x+1/2)(x-3/2-1/sqrt(3)) >=0.

The signs are +,-,- on the indicated interval. Thus every point of the boundary of K_q lies outside the interior of at least one of the three disks. The convex intersection K contains 0 in its interior, and 0 is inside K_q by the winding argument. A segment from 0 to a point of K outside K_q would cross the boundary of K_q at an interior point of K, a contradiction. This establishes inclusion, including the boundary.

For n odd >=7, the already proved bound applies. Since n(n-1)log(sec(pi/(2n)))>=3pi^2/28>1, the product is strictly below the regular benchmark. For n=5 use the prior Proposition 15; for n=3 the diameter triangle is optimal, so no exclusion is asserted. Theorem 10 of Cambie et al. lists the odd cycles with pendant leaves and caterpillars; we have excluded every cycle of length 3, not just those with a particular leaf distribution.

For clarity that this reaches beyond ellipses: if an ellipse centered at u with squared inverse-semiaxis matrix M contains the three v_j, averaging their quadratic inequalities gives (R^2/2)tr M+u^T M u<=1. If its semiaxes a,b have a+b<=2, convexity gives 1/a^2+1/b^2>=2, and R^2>1, contradiction. Thus the Reuleaux-triangle theorem is a genuinely new geometric class relative to the ellipse criterion.

Replay: python3 sims/three_lobe_agent27.py. All checks use fractions, no floating point. The source's Theorem 10 does not exclude triangles for general odd n. Targeted review of the source and broader Fekete literature has not located this exclusion, but comprehensive external priority is unresolved. The remaining diameter graphs are caterpillars and odd cycles >=5 with pendant leaves, and the general conjecture remains open.
