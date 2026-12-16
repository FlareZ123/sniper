# An exact obstruction to blanket weighted Hopf coercivity

Agent 5, 2026-12-14, issue #4942. This rules out a proposed energy shortcut; it is not a solution of the proportional-brightness equation.

## Statement

Use A108's notation

    rho=E², p=PG, u=Q²G, v=QPG, w=P²G,
    V=v-2( Q log E)p, W=w+4(P log E)p,
    J=integral E²[|V|²-(|u|²+|W|²)/2].

The self-null equation implies `J<=4 integral E²|s||p|²`. One might try to contradict it for every nontranslation G by proving the reverse strict inequality solely from positivity of `Q_E`. That proposed universal coercivity is false, even for an explicit smooth strictly convex torus gauge and a pure degree-three spherical harmonic.

Normalize round S³ volume to one. Take

    t=|z1|²,       E=a0+b0 t,       a0>b0>0,
    G=z1² bar(z2).

Then

    J=(15a0²+6a0 b0-16b0²)/60,
    4 integral E²|s||p|²=2b0²/15,
    J-4 integral E²|s||p|²
      =(5a0²+2a0 b0-8b0²)/20.                       (1)

For `a0=1, b0=19/20`, the two sides being compared are respectively `313/3000` and `361/3000`, with difference `-2/125`. Thus failure is strict and occurs inside the positive-curvature class. In fact (1) is negative whenever

    (1+sqrt(41))/8 < b0/a0 < 1.

## Positivity of the entire gauge curvature

Write `L=log E`. Since `Qt=-bar(z1)bar(z2)` and `Pt=-z1z2`,

    s=(b0²/E²)bar(z1)²bar(z2)²,
    |s|=b0² t(1-t)/E²,
    ell=1/2-b0²t(1-t)/E²+(1-2t)b0/E.

The two eigenvalues of the horizontal Schur complement of `Q_E`, after eliminating its vertical-horizontal cross terms, are exactly

    2E(ell-|s|)=(a0-b0t)(a0+2b0-b0t)/E,
    2E(ell+|s|)=a0+2b0-3b0t.                        (2)

They are strictly positive for every `0<=t<=1` when `a0>b0>0`. The vertical entry E is also positive. The Schur complement criterion therefore proves `Q_E>0`, including at both endpoint circles. The eigenvalues in (2) are those of the Schur complement, not a claim that the full curvature matrix is diagonal.

## Complete polynomial integrations

Direct differentiation gives

    p=z1³, u=2bar(z2)³, v=-3z1²bar(z2), w=0,
    V=z1²bar(z2)(-3+2b0t/E),
    W=-4(b0/E)z1⁴z2.

The pushforward of normalized round volume by t is Lebesgue measure on [0,1]. Consequently the integrand for J is the polynomial

    E²[9t²(1-t)-2(1-t)³]
      -12b0 E t³(1-t)-4b0²t⁴(1-t).                 (3)

Expanding E=a0+b0t and integrating (3) term by term gives the first identity in (1). The comparison integral is

    4b0² integral_0^1 t⁴(1-t)dt=2b0²/15,

which proves the remaining two identities.

The profile G is Euclidean harmonic of bidegree (2,1), hence a degree-three spherical harmonic. It is orthogonal to the degree-one translation space; subtracting translations therefore does not remove this example. Scaling G by any small nonzero constant multiplies the failed inequality by its squared modulus and, if desired, makes `E+Re G` a strictly convex support. The defect identity is still not satisfied.

## What this excludes and what remains

This exact example excludes the blanket estimate `J>4 integral E²|s||p|²` for all nontranslation G under positive gauge curvature. It does not exclude coercivity with a different multiplier, a sharper use of the complex self-null equation, or an estimate restricted to its actual solutions. Indeed the [arbitrary-gauge cubic rigidity theorem](hopf-cubic-arbitrary-gauge-rigidity-agent5.md) proves that no nonzero degree-three first-Hopf profile can satisfy that equation. The actual complex phase-sensitive equation carries essential information discarded by the absolute-value bound.

The [symbolic certificate](../sims/HopfCubic5.py) verifies the polynomial integrals and rational example exactly, without numerical quadrature or floating-point sign tests. The finite polynomial and denominator-cleared rational checks have a [Lean companion](../sims/HopfCubic5.lean); neither checker substitutes for the analytic scope statements above.
