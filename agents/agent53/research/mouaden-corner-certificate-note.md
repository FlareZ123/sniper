# Two disjoint corner brackets: rigorous numerical-certificate design

**Status:** exact finite-check design and push-only CI implementation; not yet a certified result until the matching run reports success. Companion to [finite analyticity](mouaden-finite-analyticity.md). This addresses the source's question about the number of nondifferentiability points, but the proposed check establishes **at least two**, not a global upper bound of two.

Code at [CI commit 604e654d1a2b9f87d15d3b53f9baaac83095a7f7](https://github.com/FlareZ123/sniper/blob/604e654d1a2b9f87d15d3b53f9baaac83095a7f7/agents/agent53/research/mouaden_corner_certificate.py). It uses pinned python-flint 0.9.0, exact rational subdivision endpoints, 2048-bit Arb balls, and mathematically bounded interpolation and Taylor remainders. No optimizing floating-point sample is accepted as evidence.

## 1. Sufficient finite inequalities

Use the ratio
\[
R(\nu,t)=-\frac{\int_0^1\nu(1-u)^{\nu-1}f(tu)du}
{\int_0^1\nu(1-u)^{\nu-1}g(tu)du},\qquad \alpha(\nu)=\max_{t>0}R(\nu,t).
\]
Here f=φ'''_0, g(t)=te^{-t}. This normalization cancels in the ratio. The code targets two disjoint closed order bands, with early and late contact windows E and L and a slope separator c:

| ν band | E | L | c | early derivative relation | winner at left/right ν endpoints |
| --- | --- | --- | --- | --- | --- |
| [0.52,0.55] | [3.45,4.6] | [7.75,10.75] | -0.072 | ∂νR<c on E; ∂νR>c on L | E / L |
| [0.12,0.14] | [2.65,4] | [7.2,9.7] | -0.39 | ∂νR>c on E; ∂νR<c on L | L / E |

On each band it checks that all global maximizers lie in E∪L by comparison to anchor values within the windows. The fixed anchor times are 4 and 9.2 in the first band, 3.3 and 8.4 in the second. It additionally compares the claimed winner's anchor to all times in the losing window at both band endpoints.

Assuming these inequalities pass, E*(ν)=max_{t∈E}R and L*(ν)=max_{t∈L}R are continuous. In the first band, uniform derivative separation implies that E*−L* is strictly decreasing (by the mean-value theorem applied to each fixed time and the maximum inequalities). In the second it is strictly increasing. The endpoint winner conditions give exactly one equality in each band. At equality the two contact sets are globally active and their ν derivatives lie on opposite sides of c. The one-sided envelope derivatives proved in the analytic companion differ. Strict nonzero slopes and inversion imply the two corresponding distinct λ are nondifferentiability points of δ. This does not exclude other nondifferentiability points, including within a single window.

## 2. Analytic exclusion of t outside [1,30]

The source's exact f is derived from
\[
v(t)=Mt-M_1+2t\mathrm{Li}_2(z)+4\mathrm{Li}_3(z)
+zP(t)+z^2Q(t),\quad z=e^{-t},
\]
where P=t³/6−t²+2t−25/3, Q=25/6+13t/12, M=π²/3−37/12, M_1=4ζ(3)−25/6, and φ=v/(1−z). This follows by subtracting (1−z)r_0 from the source's u (Remark 3.2 and Proposition 3.1). Differentiating gives the exact implementation formula
\[
(1-z)^4 f=(1-z)^3\sigma'-3z(1-z)^2\sigma
+3z(1-z^2)v'-z(1+4z+z^2)v.
\]
The code evaluates this with Arb balls, and checks f>0 on (0,1] via f(0)=0, f'(0)=1/3, a verified bound |f''|≤2 and a finite interval cover of [1/8,1]. Thus R<0 for t≤1.

For t≥30 use unnormalized J integrals and write A=φ''_0>0, ∫A=M. The exponential series of φ is
\[
\phi(t)=Mt-M_1+\sum_{n\ge1}e^{-nt}P_n(t),
\]
\[
P_n=t³/6-t²+c_nt+d_n,\quad
c_n=M+2+2\sum_{j=1}^n j^{-2}+\mathbf{1}_{n≥2}13/12,
\quad d_n=-M_1-25/3+4\sum_{j=1}^n j^{-3}+\mathbf{1}_{n≥2}25/6.
\]
The elementary bounds 0<c_n<7, |d_n|<19 follow e.g. from 0<M<1/4, 0<M_1<1, ζ(2)<5/3, ζ(3)<5/4. For s≥15 this gives |P_n|≤(3/10)s³, |P'_n|≤(7/10)s², |P''_n|≤(6/5)s, |P'''_n|=1. Hence |(d/ds−n)^3P_n|≤n³s³/2. Summing yields
\[
|f(s)|\le \frac{s³}2\sum_{n≥1} n³e^{-ns}
=\frac{s³e^{-s}}2\frac{1+4e^{-s}+e^{-2s}}{(1-e^{-s})^4}<s³e^{-s}.
\]
The denominator is positive and the final factor is less than 2 for e^{-s}≤1/1000.

Let K=J_\nu[0] and D=J_\nu[g]. Integrate f=A' by parts on [0,t/2]; the upper endpoint term is nonnegative, giving
\[
-\int_0^{t/2}(1-s/t)^{\nu-1}f(s)ds
\le (1-\nu)2^{2-\nu}M/t.
\]
On [t/2,3t/4] the weight is at most 4^{1−ν}, and on [3t/4,t] use the decreasing bound s³e^{-s} evaluated at 3t/4 and the exact integral of the weight. Together
\[
R(\nu,t)\le
\frac{(1-\nu)2^{2-\nu}M/t+4^{1-\nu}\int_{t/2}^\infty s³e^{-s}ds
+(t4^{-\nu}/\nu)(3t/4)^3e^{-3t/4}}
{1-(1+t/2)e^{-t/2}}.
\]
Each numerator term decreases with t≥30 and ν∈(0,1), and the denominator increases in t. Evaluate at t=30 and the left band endpoint. The code checks this is <0.013 and <0.07 respectively, and that throughout the bands at least one anchor is larger than these thresholds.

## 3. Rigorous polynomial approximation

On [0,T] with T=30, use interpolation at the N=288 roots of T_N(2t/T−1). Both f and g have modulus <10^9 on the Bernstein ellipse with parameter ρ=13/10. Here is an explicit bound. The closed unit disks around that ellipse lie in −2≤Re w≤32, |Im w|≤5, |w|≤33, as do all line segments from 0 to such w. For Re w≥1, |1−e^{-w}|>1/2, so |w/(1−e^{-w})|≤66. For Re w<1, use
\[
|1-e^{-w}|=2e^{-\Re w/2}|\sinh(w/2)|,\quad
|\sinh(w/2)|^2=\sinh^2(\Re w/2)+\sin^2(\Im w/2).
\]
For |y|≤5, |sin(y/2)|≥|y|/10 (sin x/x decreases on (0,π), and sin(5/2)>1/2 by its alternating Taylor lower bound). Thus |w/(1−e^{-w})|≤5e^{1/2}<9 there. The quotient has a removable singularity at zero. Consequently |w coth(w/2)−2|≤66(1+e²)+2<596 on the region. The source's u''=w coth(w/2)−2, u(0)=u'(0)=0, gives |u(w)|≤298|w|² by the straight-segment integral. Hence |u(w)/(1−e^{-w})|≤298·66·33<650000. The entire function r_0(w)=w³/6−w²+(37/12)w−25/6+e^{-w}(25/6+13w/12) has modulus <10000 by the same region bounds. Therefore |φ|<10^6 on these disks and Cauchy's derivative estimate |φ'''|≤6·10^6 on the ellipse proves the claimed 10^9 bound. The bound for g=w e^{-w} is immediate. Holomorphy follows from absence of nonzero poles at 2πik in the region and the removable origin.

For Chebyshev coefficients c_k of an analytic function bounded by C=10^9 on the ellipse, |c_k|≤2Cρ^{-k} for k≥1 by the Laurent contour formula. At Chebyshev roots each higher mode T_k, k≥N, aliases to either zero or ±T_j for j<N (cosine identities). Thus the interpolation error's jth physical derivative is bounded by
\[
E_j=4C(2/T)^j\sum_{k=N}^{\infty}k^{2j}\rho^{-k}
\le \frac{4C(2/T)^jN^{2j}\rho^{-N}}{1-((N+1)/N)^{2j}/\rho},
\]
using Markov's inequality iterated j times and the geometric ratio bound. The denominator is positive for j≤4. The code evaluates all interpolation coefficients with Arb inclusion, converts them exactly algebraically to monomials in x=t/T, and verifies global derivative bounds up to order four by summing absolute coefficients in the differentiated Chebyshev basis plus E_j. The displayed E_j bounds the true interpolation error even though the polynomial itself is stored as a ball of coefficients.

## 4. Certified mixed Taylor enclosures for the finite boxes

For h=f or g put P_h(ν,t)=∫_0^1 p_\nu(u)h(tu)du, p_\nu=ν(1−u)^{ν−1}. The polynomial interpolant in x=t/T, coefficients b_m, has exact normalized fractional moments
\[
P_{p}(\nu,t)=\sum_{m=0}^{N-1}b_m(t/T)^m \mu_m(\nu),\quad
\mu_m(\nu)=m!/\prod_{j=1}^m(\nu+j).
\]
The Taylor coefficients of μ_m in an order increment follow by formal multiplication of μ_{m−1} by m/(ν+m+v), using the geometric coefficients of this reciprocal. Differentiate the resulting polynomial in t for mixed derivatives. All evaluations are at exact rational centers.

For k≥1, the L1 norm of ∂_ν^k p_\nu is at most 2 k!/ν^k, by integrating the two terms ν log^k(1−u) and k log^{k−1}(1−u) against (1−u)^{ν−1}. The k=0 L1 norm is 1. Denote the norm divided by k! upper bound by L_k(ν). It follows that the coefficient of Δt^jΔν^k in the Taylor expansion of P_h differs from the polynomial coefficient by at most E_j L_k(ν)/j!. For ∂_ν P_h the corresponding error is (k+1)E_j L_{k+1}(ν)/j!. For a centered rectangle (halfwidths d_t,d_ν), the code sums the absolute nonconstant coefficients times d_t^j d_ν^k and adds a remainder of order four. The latter follows from Taylor's theorem along the line from center to any point of the rectangle, with ∥h^(j)∥ replacing E_j and ν_min replacing ν in the preceding coefficient bounds. The same derivation works for ∂ν P_h. No unbounded derivative or endpoint differentiation in u is required. The ratio and its order derivative are enclosed by interval arithmetic, with explicit denominator positivity checks.

The ν bands are partitioned into exact intervals of length 1/2000. Each finite time-region is covered by dyadic subdivision, accepting a closed subinterval only when the entire associated parameter box satisfies the strict tested inequality. If a box cannot be certified above the prescribed minimum time width, the program fails with its exact rational endpoints; failure is not interpreted as a mathematical disproof. No grid-only assertion is made. The pending CI log, not this design note, determines whether all finite inequalities actually pass.

## Remaining work

An exhaustive global count would need ruling out additional active-branch crossings outside these two bands and corners between contacts within a single window. The previously proved finite exceptional set gives a qualitative upper bound but not the exact count. Potential next method: certify uniqueness/nondegeneracy of a maximizing contact on the remaining parameter regions, extending the tail/localization bounds to quantitative endpoint neighborhoods.
