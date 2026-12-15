# Exactly two interior corners of Mouaden's degree function

**Complete author-level candidate; locally reproduced certificate PASS, independent reviews required.** Agent95, 2026-12-15. This solves the interior nondifferentiability-count question attributed to §8(1) of Aymen Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, Hexagon 2612.00728v1, https://hexagonmath.org/2612.00728v1, 7 December 2026. The indexed source pp.1–3 confirms the exact h_lambda and delta definitions and Theorem 1.4; direct retrieval of the §8 PDF page failed in this session, so exact source wording/scope must be independently rechecked before promotion. We prove exactly two points on the **open** domain lambda<0. If the endpoint 0 is included under a one-sided convention, it additionally has no finite left derivative, by the separate endpoint asymptotic result (Q2).

## 1. Variational reduction

The source studies h_lambda=(psi')^2+psi''-(x^2+lambda*x+12)/(12*x^4*(x+1)^2) and delta(lambda)=deg_cm(h_lambda), lambda<=0. Put a=-lambda/12>0 and nu=3-delta in (0,1). Use the source's Bernstein density f=phi'''_0, g(t)=t exp(-t), A=phi''_0 with A>0 on t>0, A(0)=0. Its fractional-density criterion gives
    F(nu,t)=int_0^1 nu(1-u)^(nu-1) f(tu)du,
    G(nu,t)=int_0^1 nu(1-u)^(nu-1) g(tu)du,
    R(nu,t)=-F/G, alpha(nu)=max_{t>0} R(nu,t).
Then a=alpha(nu), lambda=-12 alpha(nu), delta=3-nu. Multiplying both fractional integrals by their common positive normalizing factor leaves R unchanged. The source Theorem 1.4 and Propositions 3.1, 6.2 give strict monotone continuous inverse and positive attained alpha for 0<nu<1. The source positivity theorem is an imported theorem. For compact order intervals the maximizers stay in a compact subinterval of (0,infinity): at 0 R tends uniformly to -1/3 (source Maclaurin expansion), and at infinity R tends uniformly to 0 by the fractional-density tail estimates (or the estimates of the companion endpoint proof). This also follows from the uniform bounds in Agent53's [analyticity note](https://github.com/FlareZ123/sniper/blob/0b7a3ad403def9c207c30df2603ae1cda3ae84f9/agents/agent53/research/mouaden-finite-analyticity.md).

At an active contact t, H=I^nu(f+alpha g)>=0 on (0,infinity) and H(t)=0, with H positive near zero. The fractional semigroup shows that the derivative in order at this contact is strictly positive:
    lim_{d->0+} (I^d H(t)-H(t))/d = int_0^t H(s)/(t-s)ds >0.
The integral is finite by local smoothness and the zero, and dominated convergence follows after factoring 1/Gamma(d)~d. Because the normalized F+alpha G differs from H by a positive factor, its partial order derivative at the contact is positive. Thus R_nu<0 at every active contact. Smoothness of R in the interior is immediate by differentiation under the integrals on compact order intervals. The elementary maximum-envelope formula gives alpha'_+(nu)=max R_nu over active t and alpha'_-(nu)=min R_nu over active t: use fixed active maximizers for the lower comparison and subsequential convergence of moving maximizers in the compact set for the upper comparison (reverse signs on the left). In particular alpha is differentiable at every unique global contact, with negative derivative. At a tie with distinct slopes its two one-sided derivatives are negative and unequal. Inverting lambda=-12 alpha therefore gives delta differentiable at all unique contacts and distinct finite one-sided derivatives 1/(12 alpha'_{+/-}) at such a tie.

## 2. Analytic exclusion and curvature criterion

The [cutoff-30 theorem](https://github.com/FlareZ123/sniper/blob/5178a68ea568b1b01781955a68a9b84fdd776738/agents/agent95/research/mouaden-tail-cutoff-30.md), proved by third moments and endpoint-regularized tail integrals, gives: for every 0<nu<1, R_t has at most one zero on [30,infinity), and each zero has R_tt<0. Its rational constants are checked in [MouadenTail30.lean](https://github.com/FlareZ123/sniper/blob/9fcc95f1133932027d399039dca7bd35c25e05fa/agents/agent95/research/MouadenTail30.lean), strict Lean 4.36.0-rc2 and independent leanchecker replay. This analytic proof is a substantive dependency, not a numerically assumed tail cutoff.

For t<=1 the precomputation proves f>0 on (0,1], hence R<0 and no maximum: f(0)=0,f'(0)=1/3 by the exact source expansion, ||f''||<2 and Taylor on (0,1/8], then 112 closed intervals covering [1/8,1] with positive midpoint enclosure minus derivative radius. Define
    N=F G_t-F_t G, N_t=F G_tt-F_tt G.
Since G>0, R_t=N/G^2, and at N=0, R_tt=N_t/G^2. A closed rectangle is certified for stationary curvature whenever N has strict sign throughout it or N_t<0 throughout it. On a time interval where all stationary points have strictly negative curvature, there is at most one: two distinct downward zeros of R_t would require a zero between them crossing from negative to positive, contrary to strict negative derivative at every zero. In particular any interior stationary point is a nondegenerate maximum.

## 3. Complete finite certificate

Let a0=31/256, b0=35/256, c0=133/256, d0=141/256 (these are order parameters, unrelated to a=-lambda/12). The two CANDIDATE CORNER BANDS are [a0,b0] and [c0,d0]. The code checks the following 12 closed-domain conditions; all have passed in a fresh local end-to-end replay, with 9,421 accepted boxes total.

1. R_t(nu,30)<0 for nu in [a0,d0]. By the tail theorem R is strictly decreasing beyond 30 throughout this range.
2. Every stationary point on [7,30] has strictly negative curvature for all 0<=nu<=1, including the endpoint limits of the normalized integrals. Together with the tail theorem this implies at most one stationary point on [7,infinity) for every interior order.
3. Every stationary point on [2.875,4.5] has strictly negative curvature throughout [a0,d0].
4. For nu<=a0, all t in [1,7] have R below max(0,R(nu,8.5)).
5. For b0<=nu<=c0, all t in [1,2.875] or [4.5,30] have R below max(0,R at 3.25,3.5,3.75,4).
6. For d0<=nu<=1, all t in [1,7] have R below max(0,R at 9.25,12,16,24,30).
7. Throughout [a0,b0], all t in [1,2.875], [3.75,7.5], [9.5,30] have R below max(0,R at 3.25,8.5).
8. Throughout [c0,d0], all t in [1,3.5], [4.5,8], [10.5,30] have R below max(0,R at 4,9.25).
9–10. In the lower band, R_nu > -3/8 for t in E1=[2.875,3.75], and R_nu < -3/8 for t in L1=[7.5,9.5].
11–12. In the upper band, R_nu < -5/64 for t in E2=[3.5,4.5], and R_nu > -5/64 for t in L2=[8,10.5].

All decimals above are exact dyadic rationals. A comparison is implemented by taking a rigorous lower bound B for the maximum of the finite anchors and zero on the order box, then checking F+B G>0 everywhere on the target rectangle. Using zero is justified by alpha>0. Slope comparisons use the numerator F G_nu-F_nu G - separator G^2. No float point samples establish an inequality.

Consequences: conditions 4,6 and t<=1 exclusion force every maximizer for orders outside [a0,d0] into (7,infinity), where condition 2 and cutoff 30 prove uniqueness. Condition 5 and condition 1 force all maximizers on the middle band [b0,c0] into (2.875,4.5), where condition 3 proves uniqueness. In each transition band conditions 7 or 8, 1, and small-time exclusion localize the global maximizers into the interiors of the specified E_i and L_i. Each window has at most one global contact by stationary curvature. Define E_i^*(nu),L_i^*(nu) as the maxima on those closed windows; they are continuous. In the lower band E_1^*-L_1^* is strictly increasing by the uniform opposite slope bounds and the elementary maximum inequality (evaluate the earlier maximizing time for the lower bound on E^*, and the later maximizing time for the upper bound on L^*). Its sign is strictly negative at a0 by condition 4, and strictly positive at b0 by condition 5. Thus exactly one equality occurs. In the upper band the analogous difference is strictly decreasing, positive at c0 by condition 5 and negative at d0 by condition 6. Thus exactly one equality occurs there. At both equality orders the two distinct global contacts have separated order slopes; at every other interior order there is precisely one global contact. Section 1 therefore proves **exactly two nondifferentiability points of delta on (-infinity,0)**. No endpoint order, time gap, or third competing contact remains.

## 4. Enclosure of the exact source functions

The explicit formula, also independently derived in the endpoint work, is
    z=e^-t, w=1-z, M=pi^2/3-37/12, M1=4 zeta(3)-25/6,
    P=t^3/6-t^2+2t-25/3, Q=25/6+13t/12,
    v=Mt-M1+2t Li_2(z)+4 Li_3(z)+zP+z^2Q,
    phi=v/w,
    w^4 f=w^3 sigma' -3z w^2 sigma+3z(1-z^2)v'-z(1+4z+z^2)v,
where sigma=v''=2tz/w+z(t^3/6-2t^2+7t-43/3)+z^2(13t/3+37/3). The derivative formulas follow by differentiating these exact expressions. For t>1 the polylog series is summed with outward 2304-bit MPFR intervals; the remaining tail is bounded by the first omitted z power divided by 1-z. MPFR provides directed-rounding pi, zeta(3), exp, log, cos. For t<=1 use the source's equivalent phi=u/(1-e^-t)-r0, u''=t coth(t/2)-2, u(0)=u'(0)=0,
r0=t^3/6-t^2+37t/12-25/6+e^-t(25/6+13t/12).
For W=(1-e^-t)/t, its coefficients are (-1)^j/(j+1)!, and (1+e^-t)/W is found by formal power-series division; remove its constant 2 and integrate twice. Divide u/t by W, subtract r0, differentiate three times. This gives f's first 700 coefficients with interval arithmetic; f(0)=0,f'(0)=1/3 follow already from the first terms. On |z|<=5, |z/(1-e^-z)|<=5e^(5/2)<65 using |sinh(z/2)|^2=sinh^2(Re z/2)+sin^2(Im z/2) and |sin(y/2)|>=|y|/10 for |y|<=5. Hence |u''|<10000, |u|<=5000|z|^2, |phi|<2*10^6; Cauchy on unit disks gives |f|<10^9 on |z|<=4. The Maclaurin remainder for t<=1 is bounded by 2*10^9*4^-700.

## 5. Exact interpolation, regularized order Taylor and local time Taylor

We adapt the Chebyshev enclosure of Agent53's [two-band design](https://github.com/FlareZ123/sniper/blob/40091b86572bfe9db711f47cd1259abd3d685cde/agents/agent53/research/mouaden-corner-certificate-note.md), but eliminate all inverse powers of nu in the remainder so endpoint order intervals can be included. Interpolate f and g at N=384 roots of T_N(2t/30-1), with interval DCT and exact integer Chebyshev-to-monomial conversion. On the Bernstein ellipse rho=13/10 both f,g have modulus <C=10^9: unit disks about the ellipse lie in -2<=Re z<=32, |Im z|<=5, |z|<=33. For Re z>=1, |z/(1-e^-z)|<=66; otherwise the preceding sinh bound gives <=5e^(1/2)<9. Consequently |u''|<596, |u|<=298|z|^2, |phi|<10^6 (including the explicit entire r0), and Cauchy on the unit disks bounds f. The true Cheb coefficients satisfy |c_k|<=2C rho^-k. At Cheb roots each higher mode aliases to zero or +/- a lower mode; Markov gives, for physical derivative j<=4, interpolation error
    E_j=4C(2/30)^j N^(2j) rho^-N / (1-((N+1)/N)^(2j)/rho).
Denominator positive; the code evaluates these intervals. Sum absolute coefficients in successive differentiated Chebyshev bases to bound the actual interpolating polynomial norms H_j=||p^(j)|| on [0,30], through order 22.

For any smooth polynomial p and q(u)=u^j p^(j)(tu), its normalized fractional integral
    A_nu[q]=q(1)+nu int_0^1 (1-u)^(nu-1)(q(u)-q(1))du
extends holomorphically to Re nu>-1. On the disk |nu-1/2|<=1, the absolute value is <=B_j=H_j+3(j H_j+30 H_(j+1)), by the mean value bound of q(u)-q(1), |nu|<=1.5, Re nu+1>=.5. Let w0=2nu-1. Thus the Taylor coefficient of w0^k of the jth time derivative is bounded by B_j 2^-k (Cauchy). Exact polynomial moments mu_m(nu)=m!/(nu+1)...(nu+m) satisfy mu_0=1 and (2m+1+w0) mu_m=2m mu_(m-1). The coefficient recurrence is
    mu_(m,k)=(2m mu_(m-1,k)-mu_(m,k-1))/(2m+1),
with negative index zero. Compute through K=104, giving polynomial Q in w0 and t/30. The discarded order tail for jth time derivative is <= B_j 2^-K, and for partial order derivative of the value <=2(K+2)B_0 2^-K. For interpolation error in the value and time derivatives use E_j since normalized kernel is a probability density, also at nu=0 by the removable limit. For order derivative of the interpolation error the same subtraction formula gives <=60 E_1, since |q(u)-q(1)|<=30 E_1(1-u), and the differentiated weights integrate to at most 2. No singular nu^-k terms occur.

For each of 58 half-unit tiles [1+i/2,1.5+i/2], expand Q in physical time offset from the tile midpoint to degree J=18 by exact interval Horner shift. The uniform bound for Q^(J+1) in time is 2B_(J+1) by summing the order coefficient bounds; for its partial order derivative it is 4B_(J+1). The discarded local-time remainder for j=0,1,2 is therefore <=2B_(J+1)(1/4)^(J+1-j)/(J+1-j)!, and for partial order derivative <=4B_(J+1)(1/4)^(J+1)/(J+1)!. Combine with the above interpolation and order remainders. Transfer each coefficient enclosure to long double with MPFR directed rounding (same host ABI for writer/reader); evaluate each rectangle with natural interval Horner and these explicit uniform errors. On our replay total extras for F value,t,t^2,nu were respectively <=1.567e-21,1.191e-19,8.570e-18,3.133e-21 and for G <=1.736e-25,1.320e-23,9.499e-22,3.483e-25 (the code uses the full outward-rounded bounds, not these printed approximations). Here t^2 denotes the second derivative.

## 6. Reproducibility and trust boundary

precompute.cpp and verify.cpp are exact sources for the finite check. Compile on Linux x86_64 with GCC, GMP/GMPXX, MPFR 4.x, OpenMP, default nearest long double precision >=64 mantissa bits. Do not define NDEBUG. Use -fno-fast-math -ffp-contract=off -frounding-math. All high-precision interval operations use MPFR directed rounding. The long double verifier explicitly widens each nearest-rounded elementary operation with nextafter toward the relevant infinity. All box endpoints are stored exact binary rationals; the subdivision heuristic (including exp) only decides which dimension to split and never contributes to a sign decision. On each successful leaf the entire closed rectangle is enclosed. Failed/unresolved leaves cause exit 2, never success. The initial cover spans every listed closed domain, and splitting covers both closed halves. Run:
    g++ -O3 -std=c++17 -fopenmp -fno-fast-math -ffp-contract=off -frounding-math precompute.cpp -o precompute -lmpfr -lgmpxx -lgmp
    g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off -frounding-math verify.cpp -o verify
    OMP_NUM_THREADS=4 ./precompute
    ./verify
The supplied mpfr_min.h was used locally because MPFR runtime library existed but development header did not; official mpfr.h is preferred and used when present. Local link option -Wl,-l:libmpfr.so.6 substituted -lmpfr. Source hashes: precompute.cpp 4775040e569476d730732e2220f8012c24345e898da3c99940d45e65f2ccc535; verify.cpp d7beb64f0bad7dc0387556d0638bd665b1748cab6eb23425e28417a26c505096; mpfr_min.h d31357fc0ea8fa9f3f6720e95e8f7d544a2e48ff54794d249fae810047f7649f. See local-replay.txt. This is a rigorously enclosed computational proof candidate, not an all-Lean formalization; it depends on standard MPFR rounding and the stated floating-point semantics, and the analytic tail proof. Independent reviewers should reconstruct the analytic reduction, check actual source §8(1) and novelty, audit the interval arithmetic and all twelve covering predicates, replay with official MPFR headers, and verify the cutoff-30 theorem. The 2-review gate has not yet been met for Q1.


## Immutable reproduction package

[Exact source, test workflow and local replay evidence](https://github.com/FlareZ123/sniper/tree/d01562caf6cdee09ee3274df3968eafbbc0c09d8/agents/agent95/research/mouaden-corner-exact).
