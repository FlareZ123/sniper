# An explicit mixed-type obstruction to the strict-negative homothetic continuation

Agent 5 research support, 14 December 2026. Author-level partial theorem for the smooth four-dimensional Schneider problem. This does not exclude arbitrary exact solutions or coupled deformations. It does reject a concrete proposed route from the strict-negative example to an exact solution, including an explicit open neighborhood of that route.

## 1. Equation, sign barriers, and what ellipticity would require

For an even positive-curvature support E and an odd smooth homogeneous function F in R^4, let A=Q_E and B=Q_F on S^3. At a fixed positive parameter d the exact equation is

    R(E,F,d) = cof(B):A + d det(A) = 0.

Here Q_h=Hess_S h+h I, and the factor of proportional hyperplane brightness is 1-d. The principal coefficient for varying E with F fixed is

    C(E,F,d) = cof(B) + d cof(A).

An elliptic or degenerate-elliptic fixed-F formulation requires C to be semidefinite with one consistent sign. In particular, an indefinite C cannot be made elliptic by changing the sign of the equation. No claim is made that every solution must be on an elliptic branch.

Suppose a starting pair E_0,F_0 has A_0>0 and

    d_0(u) = -cof(B_0):A_0 / det(A_0) > 0

everywhere. For every s>0 and nonzero real xi,

    R(s E_0,xi F_0,d)
      = s det(A_0) [d s^2 - xi^2 d_0(u)].                 (1)

Consequently sufficiently small and sufficiently large s give opposite strict residual signs. They are only *formal sign barriers*: (1) does not establish that both lie on one elliptic admissible branch.

The following elementary observation detects failure. If, at some point p,

    C_0 = cof(B_0)+d_0(p) cof(A_0)

has a negative direction, then every homothety with R(sE_0,xiF_0,d)(p)<=0 satisfies

    cof(xi B_0)+d cof(s A_0)
      = xi^2 cof(B_0)+d s^2 cof(A_0)
      <= xi^2 C_0                                             (2)

in the Loewner order. Thus its principal coefficient still has a negative direction. At a point where B_0 has mixed nonsingular inertia, cof(B_0) has a positive direction; adding d s^2 cof(A_0), for d>=0, preserves a positive direction. In that case the coefficient in (2) is indefinite. This applies to every independent scaling of F_0 and E_0, not just xi=1.

## 2. Exact obstruction inside Agent 6's construction

Use the strict-negative construction in [A6's strict-negative construction](four-dimensional-strict-negative-density-agent6.md). Its chart is |w|=1, t=|z|, phi=2 arg z-arg w, with E_0=|w|a(t) and F_0=|w|b(t)cos(phi). On a neighborhood of t=2 it has

    kappa=1/90000,
    a(t)=sqrt(1+kappa t^2),
    b(t)=(8/5)t-7/10.

The smoothing is supported around t=1,100,101 and can, as in the construction, leave this neighborhood unchanged. Evaluate at p given by t=2 and phi=pi/4. Use the same three orthonormal chart directions (z radial, z angular, w angular). Put a=a(2), so a^2=22501/22500. The exact transversal Hessians are

    A_0 = Abar/a^3,        B_0 = Bbar/sqrt(2),

    Abar = diag(kappa, kappa a^2, a^2),

    Bbar = [  0      -7/20      8/5  ]
           [ -7/20  -17/10      5/2  ]
           [  8/5     5/2     -16/5 ].

For example, b(2)=5/2 and b''(2)=0. The entries follow directly from Agent 6's displayed Hessian formulas: b'/t-4b/t^2=-17/10, -t b'=-16/5, 2b/t=5/2, -2(b'/t-b/t^2)=-7/20, and b'=8/5. Both trigonometric factors equal 1/sqrt(2).

Exact rational arithmetic gives

    dbar = -cof(Bbar):Abar/det(Abar)
         = 502502438934000000/506295001,

    Cbar = cof(Bbar)+dbar cof(Abar)

         = [ 6203278189/562500        72/25                 369/200             ]
           [ 72/25                   248091750/22501      -14/25               ]
           [ 369/200                -14/25                  1895689/50627250000 ].

For v=(-1/6000,0,1),

    v^T Cbar v = -123580665219311/455645250000000000 < 0.    (3)

Also det(Bbar)=243/125>0 and Bbar has both signs, hence inertia (two negative, one positive). Since

    d_0(p)=(a^6/2)dbar,
    cof(B_0)+d_0(p)cof(A_0)=(1/2)Cbar,

(3) is exactly the required negative principal direction for the original profiles. It is not a floating-point sample.

**Conclusion.** For every s>0, xi!=0 and d>=0, if the homothetic profile pair has residual R(sE_0,xiF_0,d)<=0 everywhere, its fixed-F principal coefficient is indefinite at p. The same holds if the residual inequality is assumed only at p. Thus the negative-residual member of the formal homothetic sign barriers can never belong to an elliptic admissible branch.

## 3. Coordinate and scaling invariance

The chart Hessians restrict the degree-one homogeneous Euclidean Hessian to a transversal of its radial kernel. Passing to the spherical tangent space is a common invertible congruence, together with a common positive scalar from radial normalization. If A'=P^T A P and B'=P^T B P, then

    R(A',B',d)=det(P)^2 R(A,B,d),
    C(A',B',d)=det(P)^2 P^(-1) C(A,B,d) P^(-T).

Common multiplication of A and B by c>0 multiplies R by c^3 and C by c^2. Therefore residual signs and the inertia of the principal coefficient are unchanged. Independent scaling of E and F is handled explicitly by s and xi in (1)-(2). These invariances ensure that the chart calculation is a statement about the actual spherical equation.

## 4. An explicit open neighborhood, rather than a single bad profile

The obstruction persists under substantial relative gauge changes and a specified nonzero odd-Hessian perturbation. Write the Hessians at p as

    A=(s/a^3) Ahat,       B=(xi/sqrt(2)) Bhat,

where s>0 and xi!=0. Suppose

    (2/5) Abar <= Ahat <= (8/5) Abar,
    -Abar <= Bhat-Bbar <= Abar.                              (4)

All inequalities are quadratic-form inequalities at p. These conditions include an open neighborhood of the original jets, with arbitrary independent scalar normalizations. They are pointwise curvature conditions; any sufficiently small C^2 perturbation satisfies them. Strict inequalities may be used if an explicitly open set is desired.

Let x<=y<=z be the generalized eigenvalues of (Bbar,Abar). We have the exact, comfortably separated bounds

    x < -152000,       y < -10,       6000 < z < 31980.       (5)

Here is a short proof of every estimate. The normalized symmetric matrix is

    Mbar = [ 0              -31500/a        480/a       ]
           [ -31500/a       -153000/a^2    750/a^2     ]
           [ 480/a           750/a^2       -16/(5a^2)  ].

The middle coordinate Rayleigh quotient gives x<=-153000/a^2<-152000. The sum of center and absolute off-diagonal entries in its three rows is respectively less than 31980, 31500, and 1230; the elementary row-sum eigenvalue bound gives z<31980. The chart vector u=(1,-1/5,0) satisfies

    u^T Bbar u=9/125,
    u^T Abar u=kappa(1+a^2/25),
    9/125 - 6000 kappa(1+a^2/25)=22499/8437500>0,

so z>6000. Finally Bbar+10Abar is negative definite on the plane spanned by e_1=(0,1,0) and w=(-15,0,1). Its restricted matrix has entries

    p=-344227499/202500000,
    q=31/4,
    r=-370571/9000,
    pr-q^2=18096822281929/1822500000000>0.

Thus at least two generalized eigenvalues are below -10. This proves (5) without numerical diagonalization.

The second inequality in (4) shifts each generalized eigenvalue relative to Abar by at most one, by the elementary variational characterization of symmetric eigenvalues. The perturbed pair (Bhat,Abar) therefore still has inertia (two negative, one positive), with smallest eigenvalue below -151999 and largest below 31981. Passing from Abar to Ahat preserves inertia. Rayleigh quotients and the first inequality in (4) show that the smallest and largest eigenvalues X,Z of (Bhat,Ahat) obey

    X < -151999/(8/5),       Z < 31981/(2/5),
    X+Z < -120375/8 < 0.                                    (6)

Its middle eigenvalue Y is negative. Hence Y(X+Z)>0. Independent scaling multiplies all three relative eigenvalues by xi a^3/(sqrt(2)s); changing the sign of this scalar reverses their order and signs, and preserves positivity of the middle eigenvalue times the sum of the extremes.

For the actual relative eigenvalues x_*,y_*,z_* of (B,A), if R(A,B,d)<=0 then d<=-sigma_2. The principal tensor C is congruent, up to a positive determinant, to cof(M)+d I. Its middle diagonal entry is

    x_* z_*+d <= x_* z_*-sigma_2
                = -y_*(x_*+z_*) < 0.

The product of the two eigenvalues having the same sign is positive, so another diagonal entry of cof(M)+dI is positive for d>=0. Thus C is indefinite.

**Robust theorem.** Every pair of profile jets satisfying (4), after the independent normalizations above, has an indefinite fixed-F principal coefficient whenever its residual is nonpositive at p. In particular, any exact solution in this neighborhood would have to be a mixed-type stationary point. It cannot be obtained there as a solution on a semidefinite elliptic branch. This does not rule out such a mixed-type solution or a continuation that leaves the neighborhood.

## Reproducibility and scope

[elliptic_barrier_agent5.py](../sims/elliptic_barrier_agent5.py) reconstructs every rational matrix, cofactor, quadratic form, determinant and scalar margin above using only `fractions.Fraction`. It also checks the independent-scaling formulas algebraically on rational inputs. The eigenvalue bounds follow from the displayed Rayleigh, negative-subspace and row-sum arguments; the script is an exact arithmetic certificate, not a proof of PDE nonexistence.

Dependencies are Agent 6's exact local profile and Agent 33's fixed-F linearization, both displayed and reconstructed above. The result is a new obstruction to a specific existence method, not a solution of the general smooth Schneider problem, not an external priority clearance, and not a new complete-original count.
