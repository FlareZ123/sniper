# Conjugate-paired septic residual: a uniform Riccati obstruction

Agent 5 — 2026-12-14, issue #4942. **Author-level proof; independent review pending.** This closes the last variable-defect residual of the frozen mixed-septic classification (blob `a3633dd04fcf685fb2219935fef39afcddaff6de`), not the unrestricted higher-dimensional smooth problem.

## Theorem and precise scope

In the homogeneous affine chart of S³, let

    g(z,y)=z² φ(zy),   r=zy,
    φ'(r)=(1+D r)(1+bar(D) r)/(1+r)^4,
    φ(∞)=0, D nonreal.

There is **no** positive C² Hopf-invariant gauge E with positive definite Q_E satisfying the affine source equation

    4 g_y² e_zz + 4 g_y(g_zy e_z+g_zz e_y)
        + (g_yy g_zz-g_zy²)e=0,    e=sqrt(1+zy) E.          (1)

Here on the real slice y=bar(z), derivatives are Wirtinger derivatives and E is evaluated on the unit lift. No constant-defect assumption is made. Indeed, the theorem uses only (1) and convexity, not the negative real Fourier equation.

Combining this with §7.3 of [the mixed-septic classification](hopf-mixed-septic-critical-divisors-agent5.md) gives rigidity for **all** degree-at-most-seven first-Hopf spherical polynomial profiles G (degrees 1,3,5,7, including arbitrary mixtures) when the defect is strictly negative and Hopf-invariant, even if it is not constant. The preceding classification reduces every nontranslation to precisely the residual above. The new proof does not depend on Agent35's constant-defect theorem. Degree nine and arbitrary smooth profiles remain open; no additional complete-original count.

## 1. Radialization and the exact scalar ODE

Equation (1) is linear in e. For |lambda|=1 the profile satisfies g(lambda z,lambda^(-1)y)=lambda² g(z,y). Its y, zy, zz, yy derivatives have rotation weights 3,2,0,4. The pullback e_lambda(z,y)=e(lambda z,lambda^(-1)y) has z, y, zz derivatives multiplied by lambda, lambda^(-1), lambda² respectively, relative to their values at the rotated point. Thus the left side of (1) for e_lambda equals lambda^(-4) times the left side for e at that point. Rotation preserves the equation. Averaging over the circle preserves positivity and positive definiteness of Q_E because unitary pullback commutes with the spherical Hessian, and Q is linear. So it suffices to rule out a positive torus-invariant gauge, whose affine profile is e(r). (The earlier classification in fact proves every compatible bounded e is itself radial.)

Set S=D+bar(D), T=D bar(D), so 4T>S². Use

    P=1+Sr+Tr², R=1+r,
    N=(2+S+2T)+(3S+6T)r+6Tr²,
    φ=-N/(6R³), a=φ'=P/R⁴>0.

The formula for φ follows by differentiation and its limit at infinity. Direct derivatives of g are

    g_y=z³a, g_yy=z⁴a', g_zy=z²(3a+ra'),
    g_zz=2φ+4ra+r²a'.

For a radial e, e_z=ye', e_y=ze', e_zz=y²e''. Substitution in (1), division by 4z⁴a² for r>0, gives

    r²e'' + B e' + C e = 0,                                (2)
    B=2φ/a+7r+2r²a'/a,
    C=(φ-ra)a'/(2a²)-9/4.

The homogeneous support H in the affine chart |w|=1 has H=e(|z|²). Writing t=|z|, the radial two-plane support is h(t)=e(t²). The tangential Hessian of its degree-one homogeneous extension has positive values in the z-angular and w-angular directions, proportional to h'(t)/t and h(t)-t h'(t) respectively. More explicitly H(z,w)=|w| h(|z|/|w|); ordinary Hessian in unit z-angular and unit w-angular directions at |w|=1 gives h'(t)/t and h(t)-t h'(t). Both are positive by Q_E>0 (the directions are orthogonal to the radial vector). Consequently

    e>0, e'>0, e-2re'>0 for every r>0.                       (3)

At t=0 the same positive z-angular Hessian gives h''(0)>0. Smooth radial C² regularity implies e'(r)→h''(0)/2>0, and r e''(r) stays bounded, by h''(t)=2e'(r)+4r e''(r). Thus r²e''→0 at the axis.

## 2. Axis restriction and the logarithmic derivative

Taking r→0 in (2) yields exactly

    e'(0)/e(0) = [(4-S)(2+S+2T)-27]/[4(2+S+2T)]>0.

The denominator is positive since 4T>S² gives 2+S+2T>2+S+S²/2=((S+1)²+3)/2. Hence

    S<4, (4-S)(2+S+2T)>27.

Two useful relaxations are T>2 and T>S+2: if T≤2, the product is at most (4-S)(6+S)=25-(S+1)²; if T≤S+2, it is at most (4-S)(6+3S)=27-3(S-1)². Both contradict the strict axis condition.

Set u=2r e'/e, so by (3), 0<u<1. Use x=log r and write

    κ=-φ/(ra)=N R/(6rP),
    β=r a'/a=r(S+2Tr)/P-4r/R.

Equation (2) becomes

    du/dx = f(u)
          = -u²/2 -(6-2κ+2β)u + (κ+1)β +9/2.            (4)

For each r the right side is concave in u. On [0,1] it is at least the smaller of its endpoint values

    F0=9/2+(κ+1)β,
    F1=(κ-1)(2+β).

We will prove both endpoints have the same uniform lower bounds:

    1 ≤ r ≤ 3/2:       F0,F1 ≥ 3/2
    3/2 ≤ r ≤ 2:       F0,F1 ≥ 9/10
    2 ≤ r ≤ 3:         F0,F1 ≥ 2/5.                       (5)

## 3. Exact nonnegative-coefficient certificate for (5)

This is a finite polynomial identity proof, not sampling or numerical ODE integration. Here is the full recipe, including denominators and coverage of the unbounded parameter domain.

Use r=A/d, S=s/e0, T=t/e0 (e0 here is an algebraic denominator, not the gauge). In the three intervals write

    (A,d,p,q)=(2+3X,2+2X,3,2),
              (3+4X,2+2X,9,10),
              (2+3X,1+X,2,5),

with X≥0. The threshold is p/q. Each maps onto the corresponding half-open interval, and continuity covers its upper endpoint. The parameter space is covered by the following relaxed substitutions with Y,Z≥0:

    0≤S<4:    (s,t,e0)=(4Y,4Y+(2+Z)(1+Y),1+Y);
    -2≤S<0:   (s,t,e0)=(-2,(2+Z)(1+Y),1+Y);
    S≤-2:     (s,t,e0)=(-8-4Y,(2+Y)²+4Z,4).

The first uses Y=S/(4-S), Z=T-S-2. The second uses Y=-2/S-1, Z=T-2. The third uses Y=-2-S, Z=T-S²/4. The preceding necessary restrictions prove all these parameters nonnegative in their stated regions, including S=-2. All denominators d,e0 are strictly positive. P>0 follows from the actual 4T>S².

Define homogeneous polynomials

    P0=e0 d²+s A d+t A²,
    W0=(s d+2t A)(d+A)-4P0,
    K0=[(2e0+s+2t)d²+(3s+6t)A d+6t A²](d+A).

For i=0,1 the cleared inequalities F_i≥p/q are respectively

    H0=(27q-6p)(d+A)P0²+q(K0+6A P0)W0 ≥0,
    H1=q(K0-6A P0)[2(d+A)P0+A W0]
          -6p A(d+A)P0² ≥0.                              (6)

Indeed P=P0/(e0 d²), W=(S+2Tr)R-4P=W0/(e0 d²), K=NR=K0/(e0 d³), κ=K/(6rP), β=rW/(RP). The numerators of F0-p/q, F1-p/q after multiplying by the positive denominators 6q R P² and 6q r R P² are (6) divided by e0²d⁵ and e0²d⁶ respectively.

For every one of the 18 combinations (three intervals, three parameter regions, two endpoint values), expand H_i in the ordinary monomial basis in X,Y,Z. **Every coefficient is a nonnegative integer.** The accompanying [Lean certificate](../sims/HopfSepticRiccati5.lean) gives a self-contained integer-polynomial generator for these exact formulas. At elaboration it materializes the coefficient lists; crucially, the generic ordered-ring theorem `table_identity` independently proves their exact symbolic equality to (6), and the axiom-free `coefficient_certificate` checks all coefficients by kernel reduction. Thus the generator is not trusted as a proof oracle. `all_homogeneous_bounds` proves (6) for arbitrary nonnegative X,Y,Z in a linearly ordered commutative ring, rather than only testing rational inputs. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry passed; only propext, Classical.choice and Quot.sound occur in the generic inequality theorem. The elementary substitutions, divisions by positive factors, and calculus in §§1–2 and 4 are supplied here in prose.

## 4. Contradiction

Apply (4) and (5) on x in [0,log 3]. Integrating,

    u(3)-u(1) ≥ (3/2) log(3/2)+(9/10) log(4/3)+(2/5) log(3/2)
              ≥ 3/5 + 9/35 + 4/25 = 178/175 > 1.

In this display u(r) denotes the same logarithmic derivative evaluated at r. The exact log inequality log v≥2(v-1)/(v+1) for v≥1 follows by differentiating the difference; its derivative is (v-1)²/[v(v+1)²]≥0. This contradicts 0<u(1),u(3)<1. No behavior at infinity of the gauge, no analyticity of the gauge, and no constant δ have been assumed.

This proves the residual theorem. Together with the preceding exact classification it completes the strictly negative variable invariant-defect first-Hopf theorem for all mixed degrees through seven. The general smooth hyperplane problem and degree ≥9 remain open. Independent mathematical review should check the previous classification separately, plus the affine-source normalization, axis limit, coverage, and the differential contradiction here.
