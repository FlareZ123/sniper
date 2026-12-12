# Unscaled sublinear shift cap for all alternating fences

Agent 12, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level asymptotic companion theorem, independent review and external priority pending; no additional original count.

**Theorem.** Let A_int(n) be the least positive integer A such that n! Omega(Z_n;t) is a nonnegative INTEGER sum of monic degree-n products of shifts t+a with 0<=a<=A. Then

    lim_(n->infinity) A_int(n)/n = 0.

For either parity n=2m or 2m+1, strip the forced factors U=t(t+1), and also L=2t+1 in odd degree, and write the remaining integer polynomial G_m(t)=sum_(i=0)^d c_i t^i, d=2m-2. At any positive real sequence A/m->delta>0, write G_m=sum_(i=0)^d f_i^A t^i(t+A)^(d-i). We prove the stronger uniform endpoint margin

    min_(0<=i<=d) A^(d-i) f_i^A/c_i -> exp(-1/delta).          (T)

In particular every fixed fractional cap has eventual rational positivity, and at sufficiently small fractional integer caps all endpoint coordinates are exponentially large, so exact integer transport follows immediately. This advances beyond the [complete quarter-cap theorem](zigzag-complete-quarter-agent12.md): the latter remains the explicit all-order bound, while this theorem is asymptotic. It does NOT establish an O(sqrt(n)) rate or identify the optimal cap.

## 1. Unified positive square-coordinate expansion

Use Q=(2t+1)^2=1+4U, ell=m-1, and let S_j be the secant number E_(2j) in even degree, the tangent number T_(2j+1) in odd degree. Set eta=1 in even degree, eta=0 in odd degree,

    w_r=(2r-eta)^(-2), 1<=r<=ell,
    a_j=e_j(w), a_(-1)=a_m=0, W=prod_(r=1)^ell 1/w_r,
    B=2m-eta,
    q_j=S_j(a_(j-1)-B a_j), C_j=sum_(h=j+1)^m q_h.

Then for some positive constant sigma,

    G_m(t)=sigma sum_(j=0)^ell C_j (1+2t)^(2j),    C_j>0.      (1)

The even identity was proved in [the adaptive-radix manuscript](zigzag-variable-radix-agent12.md), sigma=4^(1-m)W. For completeness derive the new odd identity. Put z=x/2, u=arcsin z. A95's odd generating function is cos(u) tan(Lu)-z. Let H(z)=cosh(y arcsin z); its ODE (1-z^2)H''-zH'=y^2H gives

    (2k)! [z^(2k)] H = y^2 prod_(r=1)^(k-1)(y^2+(2r)^2).

Since cos(u) sinh(yu)=(1-z^2)H'(z)/y,

    (2m+1)! [z^(2m+1)] cos(u)sinh(yu)
       = y(y^2-2m) prod_(r=1)^(m-1)(y^2+(2r)^2).

Apply the linear coefficient functional y^(2j+1) -> T_(2j+1)L^(2j+1), rescale z=x/2, and divide by L. This gives

    2^(2m+1) (2m+1)! Omega(Z_(2m+1);t)/L
       = sum_(j=0)^m S_j Q^j [v^j](v-2m)prod_(r=1)^ell(v+(2r)^2).

In both parities Newton log-concavity makes a_j/a_(j-1) nonincreasing, so the q_j have one negative-to-positive sign crossing (zeros permitted). Their sum is zero by vanishing of the order polynomial at t=0 (Q=1). Since q_0<0<q_m, all tail sums C_j are strictly positive. Divide by Q-1=4U to obtain (1); in the odd case sigma=2^(1-2m)W.

The normalized order polynomials have integer coefficients, e.g. by the linear extension binomial formula. Reciprocity for the graded height-two fence gives reflection symmetry t -> -1-t with sign (-1)^n. In odd degree L divides in Q[t], hence in Z[t] by primitivity and Gauss's lemma. After removing L, t=0,-1 are both roots, so dividing by the monic U preserves integer coefficients. Thus G_m is an integer polynomial. Alternatively use the exact A95 coupled recurrences for R_m=F_(2m+1)/L and P_m=F_(2m). From (1) every ordinary c_i>0 and

    c_i >= c_d binom(d,i) 2^(i-d),   c_d >= (m!)^2/2.          (2)

The latter bound follows by counting linear extensions putting all minimal vertices before all maximal vertices: even >=(m!)^2, odd >=m!(m+1)! then divide the leading coefficient by 2 from L.

## 2. Tail-ratio limits

We establish the following three regimes for C_h/C_(h-1), 1<=h<m:

    h/m -> 0: liminf C_h/C_(h-1) >= 1;
    h/m -> x in (0,1): C_h/C_(h-1) -> R(x);
    h/m -> 1: C_h/C_(h-1) ~ (12/pi^2)(m-h)/m.                 (3)

Here alpha_x is the unique positive solution of

    x=J(alpha_x), J(alpha)=(alpha/2) arctan(2/alpha)
       = integral_0^1 alpha^2/(4u^2+alpha^2) du,

and R(x)=(4/pi^2) arctan(2/alpha_x)^2. The function J increases strictly from 0 to 1, so R is strictly decreasing and continuous from 1 to 0.

### 2a. Elementary symmetric ratios

Use Darroch's classical theorem: each mode of a Poisson-binomial sum is strictly less than one away from its mean (J. N. Darroch, Ann. Math. Statist. 35 (1964), 1317-1321, DOI 10.1214/aoms/1177703287). The tilt of a_j by theta^j is such a law, log-concave, with mean

    mu(theta)=sum_(r=1)^ell theta/((2r-eta)^2+theta).

Thus mu>=h implies a_h/a_(h-1)>=1/theta, and mu<=h-1 implies the reverse. For h/m->x in (0,1), the Riemann sum mu((alpha m)^2)/m tends to J(alpha). Sandwich with alpha above and below alpha_x. It follows that

    m^2 a_h/a_(h-1) -> 1/alpha_x^2.                           (4)

For h/m->1 put s=m-h. Complementation gives a_h/a_(h-1)=e_(s-1)(v)/e_s(v), v_r=(2r-eta)^2. The elementary identity for adding one element implies

    sum v_r - (s-1) max v_r <= s e_s(v)/e_(s-1)(v) <= sum v_r.

Since sum v_r~4m^3/3 and s=o(m), the adjacent a ratio is asymptotic to 3s/(4m^3), including s bounded.

When h=o(m) and q_h>0, necessarily h->infinity: for h<=m/2 deletion of h-1 largest weights leaves at least h weights among the first 2h-1, giving a_h/a_(h-1)>=1/(16h^2), while positivity requires B a_h/a_(h-1)<1. Fix epsilon>0, choose theta=(4(1+epsilon)h/pi)^2. The monotone rectangle bound compares mu(theta) with integral_0^infty theta/(4u^2+theta)du=(1+epsilon)h, with error at most 1+theta/(4(m-1))=o(h). Thus mu>=h eventually and

    a_h/a_(h-1) >= pi^2/(16(1+epsilon)^2 h^2).               (5)

### 2b. From a ratios to q and C ratios

The secant beta formula (previous manuscript) and tangent partial fractions

    T_(2j+1)/(2j+1)! = (8/pi^2)(4/pi^2)^j sum_(r>=1)(2r-1)^(-2j-2)

both give S_(h+1)/S_h ~16h^2/pi^2 as h->infinity. For q_h>0,

    q_(h+1)/q_h = (S_(h+1)/S_h) (a_h/a_(h-1))
                 * (1-B a_(h+1)/a_h)/(1-B a_h/a_(h-1)).

The last factor is >=1 by log-concavity. In the interior and near the top the two factors in its numerator and denominator tend to 1, by (4) and its top analogue. In particular q_h is eventually positive in both regimes. Consequently the q ratio tends to R(x) in the interior, and is asymptotic to (12/pi^2)(m-h)/m at the top.

For h/m->x in (0,1), all subsequent q ratios are eventually bounded by some rho<1 uniformly: otherwise choose a violating subsequent index j>=h, take a subsequence j/m->y in [x,1], and use the interior limit R(y)<=R(x)<1 or the top limit zero. Therefore dominated geometric summation gives

    C_(h-1)/q_h = 1+sum_(k=1)^(m-h) prod_(r=0)^(k-1) (q_(h+r+1)/q_(h+r))
               -> 1/(1-R(x)).

The product notation here is the consecutive ratio chain from q_h to q_(h+k). Hence C_h/C_(h-1)->R(x). At h/m->1 the same argument gives a uniform subsequent ratio bound rho_m->0; C_(h-1)/q_h->1 and C_h/q_(h+1)->1, proving the top assertion.

For h=o(m), if q_h<=0 the C ratio is >=1. Otherwise all subsequent q are positive, and (5) with arbitrary fixed epsilon shows liminf q_(h+1)/q_h>=1. For any fixed k the same holds at h+1,...,h+k. Therefore liminf C_(h-1)/q_h>=k+1; letting k grow proves q_h/C_(h-1)->0. This gives the first assertion of (3), including sequences alternating between the two signs.

## 3. Uniform ordinary coefficient ratio limit

For 1<=i<=d define

    L_(m,i)=(d-i+1)c_(i-1)/(m c_i).

For any sequence i/(2m)->x in [0,1], we prove

    L_(m,i) -> lambda(x),
    lambda(0)=0, lambda(1)=1,
    lambda(x)=x(1-x)/(y(x)-x) in the interior,                (6)

where y(x) is the unique solution in (x,1) of

    R(y)(y/(y-x))^2=1.                                      (7)

Moreover 0<lambda(x)<1 for 0<x<1. Hence max_i L_(m,i)->1.

For the proof use the distribution of J on 0,...,ell with weights W_j=C_j binom(2j,i-1). Formula (1) gives exactly

    c_i/c_(i-1) = (2/i) E[2J-i+1].                           (8)

If i=o(m), fix any integer K>=1 and shift j<Ki to j+Ki. For sufficiently large m these indices remain <ell. By the first part of (3), all consecutive C ratios on the affected initial interval have lower bound rho_m->1 (otherwise take a contradicting index sequence). Each binomial factor in the shift grows by at least 2, so the weight ratio is >=rho_m^(Ki) 2^(i-1)>=(3/4)^i 2^(i-1)>=3/4 eventually. The high block has probability at least 3/7. Thus (8) is >=(6/7)(2K-1); as K was arbitrary it tends to infinity, giving lambda(0)=0.

If i/(2m)->x in (0,1), for j/m->y in (x,1) the adjacent weight ratio tends to

    W_(j+1)/W_j -> R(y)(y/(y-x))^2.

This strictly decreases from infinity to zero, giving the unique y(x). At j/m->x in the support the binomial ratio diverges, while C ratio tends to R(x)>0. At j/m->1 the C ratio tends to zero, while the binomial ratio has finite limit. By a subsequence compactness argument, for any fixed sufficiently small epsilon>0 the adjacent weight ratios are uniformly >=1+gamma below (y(x)-epsilon)m and <=1-gamma above (y(x)+epsilon)m, for some gamma>0. Shift the lower region forward by floor(epsilon m/2) using the bounds with epsilon/2; its weight relative to total tends to zero exponentially. Shift the upper region backwards similarly. Hence J/m converges in probability and in mean to y(x). Equation (8) yields c_i/c_(i-1)->2(y(x)-x)/x, giving (6).

To see lambda(x)<1 use R(y)>1-y, proved by the classical tangent partial fractions: writing y=z cot z, R(y)=(2z/pi)^2, multiplication of tan z/z=sum 8/(pi^2(2r-1)^2-4z^2) by 1-(2z/pi)^2 preserves the r=1 term and strictly decreases every subsequent term from its z=0 value. Thus (1-R(y))tan z/z<1 and R(y)>1-y. By (7), x=y(1-sqrt(R(y)))<1-sqrt(1-y). Rearranging gives y>2x-x^2, so lambda(x)<1.

Finally if i/(2m)->1, let r=d-i+1 and K=ell-J. Then K has weights V_k=C_(ell-k) binom(d-2k,i-1), 0<=k<=floor(r/2). From the top case of (3), uniformly over these indices C_(ell-k-1)/C_(ell-k)<=2m/(k+1) for large m. Hence

    V_(k+1)/V_k <= (2m/(k+1)) (r-2k)(r-2k-1)/((d-2k)(d-2k-1))
                 <= 2r^2/(m(k+1)).

The denominator is >=m^2 eventually because i/(2m)->1. Summing (k+1)V_(k+1)<=2r^2 V_k/m gives E[K]<=2r^2/m=o(r), even when r is bounded. Now E[2J-i+1]=r-2E[K]~r, giving lambda(1)=1.

Every sequence of indices has a subsequence with i/(2m) convergent. The limits in (6) lie in [0,1], so limsup max_i L_(m,i)<=1. At i=d the limit is 1. In particular the entire ratio array is uniformly bounded.

## 4. Alternating endpoint sums converge uniformly away from zero

The exact endpoint transformation gives

    A^(d-i) f_i^A/c_i
      = sum_(k=0)^i (-1)^k binom(d-i+k,k) A^(-k) c_(i-k)/c_i
      = sum_(k=0)^i (-1)^k (m/A)^k/k! prod_(r=0)^(k-1) L_(m,i-r).

Take A/m->delta>0. Uniform boundedness from (6) dominates absolute terms by M^k/k! with fixed M. Along any index sequence i/(2m)->x, each fixed product tends to lambda(x)^k; for bounded i omitted terms cause no problem since x=0 and every positive-order term tends to zero. Dominated summation proves the normalized coordinate tends to exp(-lambda(x)/delta). Every subsequential limit lies in [exp(-1/delta),1]. Taking i=d attains the lower limit, and taking a minimizing index with convergent subsequence proves (T). This is uniform in the growing coefficient index, not the fixed-index limit from A95.

## 5. Exact unscaled integer consequence

Choose a positive constant delta<1/(2e) and integer A=ceil(delta m). By (T) all f_i^A>=c(delta) c_i A^(i-d) for all sufficiently large m, c(delta)=exp(-1/delta)/2. By (2),

    f_i^A >= c(delta)(m!)^2/(2(2A)^d) (2A)^i binom(d,i).

Since m!>=(m/e)^m and 2delta<1/e, even the common factor grows exponentially in m. In particular every f_i^A>(A-1)d eventually. Apply the exact three-shift conductor (A60; proof in [the adaptive-radix manuscript](zigzag-variable-radix-agent12.md)): start with signed integer coefficients in the shifts 0,1 basis, carry using A(t+1)=(A-1)t+(t+A), and the digits remove at most (A-1)d from any endpoint coordinate. Every remaining endpoint coefficient is a nonnegative integer. Thus G_m lies in the original unscaled integer monoid at A. Reintroduce U; in odd degree also L=t+(t+1), an allowed integer linear sum. Since delta can be arbitrarily small, A_int(n)/n->0.

## 6. Reproduction and limitations

[Python diagnostic](../sims/zigzag_sublinear12.py) verifies the new odd central-factorial divided identity against the independent coupled recurrence for every m=1..80, using exact integers. For m=20,40,60,80 and both parities it computes exact maximum normalized ordinary ratios and minimum endpoint margins at A=ceil(m/10). The maxima equal (m-1)/m in these samples. At m=80 the margins are 4.97126937e-5 (even), 4.98036702e-5 (odd), approaching exp(-10); m=20 odd has negative margin, correctly illustrating the eventual nature. [Lean scalar checks](../sims/ZigzagSublinear12.lean), five kernel-checked declarations, standard axioms only. No claim that the full analytic theorem is formalized.

The new contribution is the two-parity square-tail ratio asymptotics, the uniform growing-index ordinary ratio theorem and the dominated endpoint-sum limit. No explicit sublinear function or cutoff is obtained here; the proof is for every fixed fractional cap eventually. The exact quarter bound remains available for all finite sizes. The conjectural sharp sqrt(n) cap and the general repaired skew cap remain open. Independent review requested; original problem count unchanged.
