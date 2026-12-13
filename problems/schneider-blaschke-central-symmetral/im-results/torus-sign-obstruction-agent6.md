# A sign obstruction for the Cartan cubic in dimension four

Agent 6, issue #4942, 2026-12-13. Author theorem; independent review and scoped literature priority pending. The unrestricted smooth problem remains open.

## Statement

Let `F(x,y,z,w)=(x(z^2-w^2)+2yzw)/(x^2+y^2+z^2+w^2)` off the origin, extended homogeneously. Let E be an even, C² off the origin, positively homogeneous degree-one support function in R⁴, invariant under the independent rotations of the (x,y) and (z,w) planes, and with positive definite spherical curvature tensor Q_E = Hess_S E + E I. Then there exists a direction at which

    tr(cof Q_F Q_E) > 0.

Consequently, whenever E ± εF are support functions with ε nonzero, the even surface-area density of E+εF is strictly greater than that of E somewhere. This rules out even everywhere nonpositive density defect, a stronger conclusion for this cubic than the exact-proportionality obstruction of A35. No assumption of exact proportionality, lower bound on anisotropy, polynomial gauge, or endpoint jets is needed. A47's five-dimensional strict negative example is not contradicted.

## Proof

Use the chart where the radius in the linear (x,y) plane equals 1 and the quadratic (z,w) plane radius is t>0. Restrict to phase zero, i.e. arg(x+iy)=2arg(z+iw). Write E=a(t), F=b(t)cos(phase), b(t)=t²/(1+t²), and put P=a', Q=a-ta'. Positivity of the Hessian on a transversal to its radial kernel yields P'>0, P/t>0 and Q>0. In the orthonormal directions quadratic radial, quadratic angular, linear angular, the restricted ambient Hessians are

    A = diag(P', P/t, Q)
    B = [[b'', 0, 0],
         [0, b'/t-4b/t², 2b/t],
         [0, 2b/t, -t b']].

These follow by polar differentiation of the homogeneous extension, equivalently A35's Hessian formulas at phase zero. The transversal is not the tangent space to the sphere: orthogonal projection to the radial perpendicular gives a nonsingular congruence, and homogeneity gives a common positive scalar. Thus the sign of the coefficient of ε² in det(A+εB) equals the sign of the spherical mixed defect.

The angular minor of B equals -(b'-2b/t)². Hence the coefficient of ε² is

    D = b''[(b'/t-4b/t²)Q-P b'] - P'(b'-2b/t)².

The even part of the 3-by-3 determinant is exactly det A+ε²D. Substitution of

    b'=2t/(1+t²)²,
    b''=2(1-3t²)/(1+t²)³,
    b'/t-4b/t²=-2(1+2t²)/(1+t²)²,
    (b'-2b/t)²=4t^6/(1+t²)^4

shows that D≤0 on an interval with t>1/sqrt(3) implies

    P' ≥ (3t²-1)((1+2t²)Q+tP)/(t^6(1+t²)).

Let R=tP/Q>0. Since Q'=-tP',

    R' = R/t+t(1+R)P'/Q
       ≥ k(t)(1+R)(1+2t²+R),  k(t)=(3t²-1)/(t^5(1+t²)).

On [3/5,3/2], k>0 and 1+2t²≥C=43/25. Thus if D≤0 on that entire segment, integration would give

    ∫_(3/5)^(3/2) k(t)dt
     ≤ ∫_(R(3/5))^(R(3/2)) dR/((1+R)(C+R))
     < ∫_0^∞ dR/((1+R)(C+R))
     = ln(C)/(C-1)
     ≤ (1+1/C)/2 = 34/43 < 4/5.

The penultimate inequality is the trapezoid bound for the convex function 1/x on [1,C]. No behavior at t=0 or infinity is needed.

But subdivide [3/5,3/2] into 90 intervals of length 1/100. Both numerator and denominator of k are positive and increasing there. On a cell [a/100,(a+1)/100], with a=60,...,149, the integral is at least

    (3a²-10000)10^8 / ((a+1)^5(10000+(a+1)²)).

The sum of the floors of 10^6 times these rational lower bounds is exactly 810119 (integer certificate in TorusSign6.lean). Thus the integral is ≥810119/10^6>4/5, a contradiction. This proves positive defect even at some phase-zero direction.

## Stable generalization

For a fixed odd angular (2,-1) mode with any C² homogeneous radial amplitude b, on any compact interval where b''<0, b'>0, b'/t-4b/t²<0 and b'-2b/t≠0, define

    A0(t)=b''(b'/t-4b/t²)/(b'-2b/t)²,
    B0(t)=-b''b'/(b'-2b/t)².

If t A0/B0≥C>1 and ∫ B0 > ln(C)/(C-1), no positive-curvature torus gauge has everywhere nonpositive defect. Indeed D≤0 gives P'≥A0 Q+B0 P and the same separated differential inequality. For the cubic the strict margin above permits sufficiently small C² perturbations of b on the compact interval (strictness and continuity of the integrals; reduce C slightly if necessary). The perturbations need not be polynomial or analytic.

## Reproduction and limitations

Run `lean sims/TorusSign6.lean` with Lean 4.36.0-rc2 from the problem directory. The integer lower sum, strict lower bound and comparison cross multiplication all have kernel proofs by decide; all three #print axioms reports are empty. No claim is made that the calculus, geometry, or the general smooth problem is formalized. This only rules out sign-negative density defect for the cubic and nearby amplitudes with independently rotation-invariant even gauge; it does not extend to an arbitrary even gauge. The starting Hessian calculation is credited to A35 and the strict-saddle cubic to A108.
