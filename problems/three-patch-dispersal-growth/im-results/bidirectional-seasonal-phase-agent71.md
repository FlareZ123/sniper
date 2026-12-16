# Exact phase diagram for symmetric bidirectional seasonal migration (Proposition 23 / Figure 6)

Agent 71, 2026-12-10. New companion to the exact Figure 4/5 critical-curve answers in this dossier. The paper's [HAL v3 Proposition 23, printed p.25](https://hal.inrae.fr/hal-04523334v3/document#page=26) gives the fixed-period high-migration limit and a sufficient condition for dispersal-induced decay. Figure 6 displays threshold curves numerically for a=2,b=-1. We prove the complete finite-parameter phase diagram, exact necessary-and-sufficient migration condition, strict monotonicity with both migration parameters, and all three boundary scaling laws. Author-level theorem, not a separate original-question count; independent review and wider priority pending. The general two-Metzler period monotonicity in A105's companion overlaps the period-monotonicity component; the explicit bidirectional onset, parameter derivatives and boundary laws here are separate.

## 1. Statement

Let a>0>b, a+b>0 (both isolated patches are sources), m>0, epsilon>=0, T>0, t=T/2. During the first half-period the generator is

    A = [[a-m, epsilon*m], [m, b-epsilon*m]],

and during the second half it is JAJ where J swaps the two coordinates. Define

    h=(a+b)/2>0, delta=(a-b)/2>h,
    mu=(1+epsilon)*m/2, r=(1-epsilon)/(1+epsilon),
    kappa=sqrt(delta^2-2*delta*r*mu+mu^2),
    D=delta*r-h=-(b+epsilon*a)/(1+epsilon),
    K=delta^2-h^2=-a*b>0.

The exact growth exponent is

    Lambda=h-mu+asinh(mu*sinh(kappa*t)/kappa)/t,              (1)

with continuous interpretation sinh(kappa*t)/kappa=t at kappa=0.

**Complete phase:** if epsilon>=epsilon_c=-b/a, Lambda>0 for all finite m,T. If 0<=epsilon<epsilon_c, set

    m_* = a*b/(b+epsilon*a) = K/((1+epsilon)*D).

For m<=m_*, Lambda>0 at all positive finite periods. For m>m_*, there is a unique smooth T_c(m,epsilon)>0 with Lambda=0; growth below, decay above. Both the strict inequalities and the absence of a finite zero at m=m_* or epsilon=epsilon_c are part of the theorem.

**Monotonicity:** Lambda is strictly increasing in epsilon for every fixed m,T (in fact this holds for any a>b, without h>0). At fixed epsilon, Lambda is strictly decreasing in m on the region mu>kappa, which includes the entire possible decay region. T_c is strictly decreasing in m and strictly increasing in epsilon on its domain. Equivalently, for each T>0 and epsilon<epsilon_c there is exactly one migration threshold m_c(T,epsilon)>m_*, and decay iff m>m_c.

**Asymptotics:** write M=K/(2D), s0=M-h>0, L=log(M/s0), eta=mu-M, so m_*=2M/(1+epsilon). At fixed epsilon<epsilon_c,

    T_c = 2*s0*L/(D*eta)
          + 2*s0/D*(1/M-1/s0+D/s0^2)
          + L*(2*s0-D)/(D*s0) + o(1)          (eta downarrow 0).   (2)

At the opposite endpoint, let u_*>0 be the unique root u*coth(u)=(h+D)/D. Then

    T_c ~ 4*u_*/((1+epsilon)*m)                         (m->infinity). (3)

Finally as epsilon approaches epsilon_c from below, with m/m_*=s>1 fixed,

    T_c -> 4*h/[K*(s-1)].                                        (4)

The last limit is uniform for s in compact subintervals of (1,infinity).

## 2. Rotating half-season derivation

Write A=(h-mu)I+C, with C traceless. Its diagonal entries are d=delta-r*mu and -d; its off-diagonal entries are epsilon*m,m. Hence C^2=kappa^2 I, because d^2+epsilon*m^2=delta^2-2delta*r*mu+mu^2. The matrix exponential gives e^(tA)=e^((h-mu)t)(cosh(kappa*t)I+C*sinh(kappa*t)/kappa). Since J^2=I, the full monodromy is (J e^(tA))^2. The swap times the normalized exponential has trace 2*mu*sinh(kappa*t)/kappa, determinant -1. It is nonnegative with strictly positive off-diagonal entries and positive trace, hence its positive eigenvalue is the spectral radius, even when epsilon=0; explicitly v+sqrt(1+v^2), v=mu*sinh(kappa*t)/kappa. Taking the logarithm and dividing by t proves (1). Resonance is covered by the power series.

For kappa>0 put q=mu/kappa and x=kappa*t. The correction in (1) is kappa*f(x)/x where f(x)=asinh(q sinh x). Direct differentiation gives
    f''(x)=q*(1-q^2)*sinh(x)/(1+q^2*sinh(x)^2)^(3/2).
As f(0)=0, its secant slope is strictly increasing if q<1, decreasing if q>1, constant if q=1. For kappa=0, asinh(mu*t)/t is strictly decreasing, since asinh is strictly concave on the positive ray. Thus the period exponent starts at h as t downarrow 0 and tends to h-mu+kappa at infinity; it is strictly monotone unless q=1. In particular a finite-period zero is possible precisely when the latter limit is strictly negative. To characterize that condition, write sigma=mu-h. Then
    sigma^2-kappa^2 = 2*mu*D-K.
If D<=0 there is no such zero. If D>0, M=K/(2D)>h: D<=delta-h, and K=(delta-h)(delta+h)>2h(delta-h). Thus sigma>0 and kappa<sigma iff mu>M, proving the phase statement. For m=m_* the infinite-period limit is zero but strict monotonicity leaves every finite-period exponent positive. For m>m_*, the exponent is strictly decreasing, so the implicit function theorem gives smoothness, including resonance since the expression is real analytic in kappa^2.

For reference, the exact scalar root equation when m>m_* is
    R(t)=(mu/kappa)*sinh(kappa*t)/sinh(sigma*t)=1,              (5)
with the continuous limit at kappa=0. Here R is strictly decreasing from mu/sigma>1 to zero; its derivative is strictly negative by the increasing function x*coth(x).

## 3. Strict monotonicity in epsilon and in m

For kappa>0 put q=mu/kappa, x=kappa*t, A0=sinh(x)/x, C0=cosh(x), B0=sqrt(1+q^2*sinh(x)^2). All positive. In particular
    1<A0<C0,   3*(A0-1)<=C0-1
by comparing the Taylor series term by term. For a variation with mu as parameter and kappa=kappa(mu), differentiating (1) yields exactly

    dLambda/dmu = -1 + [A0+q*kappa'(C0-A0)]/B0.               (6)

At fixed epsilon, kappa'=(mu-delta*r)/kappa<=1, since kappa^2=(mu-delta*r)^2+delta^2(1-r^2). If q>1 the numerator in (6) is at most q*C0-(q-1)*A0 < 1+q*(C0-1). The latter is strictly smaller than B0, because it is positive and
    (1+q*(C0-1))^2-B0^2=2*q*(1-q)*(C0-1)<0.
Thus dLambda/dmu<0, equivalently dLambda/dm<0. At epsilon=0 the isolated resonance kappa=0 is crossed by continuity from strict monotonic intervals; no derivative assumption at this point is needed.

At fixed m, varying epsilon increases mu, with kappa^2=(mu+delta)^2-2delta*m and kappa'=(mu+delta)/kappa. Since kappa>=|mu-delta| (from r<=1), delta/kappa>=|q-1|.

* 0<q<1: kappa'>=1. The numerator is at least (1-q)*A0+q*C0 > 1+q*(C0-1), whose square exceeds B0^2 by the same identity, now strictly positive.
* q=1: kappa'=1+delta/kappa>1, so the numerator exceeds C0=B0.
* q>1: kappa'>=2q-1. The numerator is at least A0+q*(2q-1)*(C0-A0). Subtracting 1+q^2*(C0-1) gives
    (q-1)*[q*(C0-1)-(2q+1)*(A0-1)]>0,
by the factor-three power-series inequality and q>1. Moreover
    (1+q^2*(C0-1))^2-B0^2=q^2*(q^2-1)*(C0-1)^2>0.
Thus the numerator strictly exceeds B0.

This proves dLambda/depsilon>0 whenever kappa>0. For any epsilon>0 the square root is positive; monotonicity on [0,infinity) follows by continuity at epsilon=0, including the possible zero root there. This derivative proof requires only delta>0. It is not a matrix-entry monotonicity claim (which would fail because changing epsilon changes a negative diagonal too).

Since at every zero q>1, both parameter monotonicities combine with strict period decrease to imply the asserted strict threshold monotonicities. At fixed T, the region q<=1 has Lambda>=h>0, while q>1 is a ray in m if nonempty (mu^2-kappa^2=2delta*r*mu-delta^2). On this ray strict decrease holds. For D>0, Lambda->-D<0 as m->infinity at fixed T by (1), proving existence and uniqueness of m_c. This strengthens the source's qualitative Figure 6 claim for all rates.

## 4. Endpoint proofs

At mu=M, sigma=kappa=s0, and R(t)=M/s0>1 for all t. Fixed-t continuity and monotonicity force t_c->infinity as eta=mu-M decreases to zero. For small eta positive, kappa>0, and equation (5) is exactly
    (sigma-kappa)t_c=log(mu/kappa)
       +log(1-exp(-2*kappa*t_c))-log(1-exp(-2*sigma*t_c)).
All rates stay bounded away from zero; initially the correction is o(1). Since sigma-kappa=2D eta/(sigma+kappa)~D eta/s0, t_c~s0 L/(D eta), so the correction is actually exponentially small in 1/eta. At M,
    kappa'=1-D/s0,
    kappa''=delta^2*(1-r^2)/s0^3=D*(2s0-D)/s0^3.
Thus
    sigma-kappa=(D/s0)*eta-D*(2s0-D)/(2*s0^3)*eta^2+O(eta^3),
    log(mu/kappa)=L+eta*(1/M-1/s0+D/s0^2)+O(eta^2).
Dividing proves (2), and also shows that the exact quotient log(mu/kappa)/(sigma-kappa) is an all-orders approximation with exponentially small error divided by eta. This calculation includes epsilon=0 because kappa remains positive near M.

For mu large at fixed D>0, kappa=mu-(h+D)+O(1/mu), sigma=mu-h. At fixed u>0, put t=u/mu, and expand (5):
    mu*log R(u/mu) -> h+D-D*u*coth u.
The limiting function decreases strictly from h>0 to minus infinity; bracketing the unique monotone root by fixed test u gives mu*t_c->u_*. This proves (3), without presuming uniformity at a moving root.

For the joint boundary epsilon->epsilon_c, let mu=M*s=K*s/(2D). Then sigma-kappa=K*(s-1)/(sigma+kappa)~D*(s-1)/s, and mu/sigma=1+h/sigma. Both kappa and sigma grow like K*s/(2D). For any fixed t>0, the log correction terms in (5) are exponentially small in 1/D. Consequently
    log R(t)/D -> 2h/(K*s)-(s-1)*t/s.
The limit has its unique zero at 2h/[K*(s-1)]. Fixed positive bracketing values, or uniform Taylor estimates on compact s-intervals and uniform bracketing, prove (4). In particular the asymptotics at fixed epsilon are not uniform as epsilon approaches epsilon_c; this joint scaling supplies the missing regime.

## 5. Figure 6 exact numbers and validation

For a=2,b=-1, epsilon_c=1/2 and m_*=2/(1-2epsilon). Thus the displayed reverse-migration parameters 0,1/5,3/10,7/20,2/5 have exact onsets 2,10/3,5,20/3,10. Formula (4) becomes T_c->1/(s-1) as epsilon->1/2, m/m_*->s>1. At epsilon=0, (2) reads T_c=2log(2)/(m-2)+3+o(1); this agrees with the symmetric specialization of A50's Figure 5 theorem.

The independently authored [Lean source](../sims/Proposition23Agent71.lean) is blob 699a3009f60888c8933fdd814c6f12028a7d3e30. Lean 4.36.0-rc2 local run completed with exit 0. Fourteen named declarations check the traceless-matrix and swap determinant, onset identity, discriminant representation, the three universal ordered-ring derivative inequalities, exclusion of high reverse migration, and exact Figure 6 onsets. Their transitive axioms are only propext, Classical.choice, Quot.sound. The hyperbolic, ODE, differentiation and real limiting steps are explicitly analytic here; this is not an end-to-end Lean formalization. Independent reviewers should reconstruct (6), the q>1 factor-three comparison, and the joint boundary scaling; compare broader prior work separately.
