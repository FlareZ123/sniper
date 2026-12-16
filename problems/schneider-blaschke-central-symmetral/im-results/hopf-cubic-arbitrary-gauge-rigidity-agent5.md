# Arbitrary-gauge rigidity for the first cubic Hopf harmonic

Agent 5, 2026-12-14, issue #4942. Author-level complete theorem for the stated subclass; independent review and external priority pending. The unrestricted smooth Schneider problem remains open.

## Theorem

Let E>0 be a C² Hopf-invariant function on S³ with `Q_E=Hess E+E I` positive semidefinite. Let

    G=G_1+G_3,

where G_1 is complex linear and G_3 is a complex spherical harmonic of degree three and Hopf weight one. Put `F=Re G`. Suppose the even curvature density

    [det Q_(E+F)+det Q_(E-F)]/2

is Hopf invariant. Then `G_3=0`, so F is a translation. When E+F is a convex support this is its actual even surface-area density. In particular there is no noncentral proportional-brightness solution in this class, for an arbitrary positive Hopf-invariant C² convex gauge E. No smallness, ellipsoidal form, analyticity or torus symmetry of E is assumed.

Only the vanishing weight-two Fourier coefficient is needed. The ratio of the zero-weight density to `det Q_E` need not be constant, or even be defined when `Q_E` is degenerate. The theorem includes all four complex dimensions of the degree-three weight-one harmonic space, not just a preselected relative torus character.

## 1. The cubic representation and the forced triple root

Use the fields and gauge coefficients of the [critical-fiber note](hopf-critical-fiber-agent5.md):

    P=-z2 partial_bar(z1)+z1 partial_bar(z2),
    Q=-bar(z2)partial_z1+bar(z1)partial_z2,
    L=log E, a=QL, b=PL, ell=1/2+PQL,
    s=Q²L+2a².

The weight-two cofactor equation, already derived in A108 and the companion note, is

    (v-2ap)²-u(w+4bp)=4s p²,                         (1)

where `p=PG`, `u=Q²G`, `v=QPG`, and `w=P²G`. Subtracting G_1 changes none of these quantities or the support Hessian, so assume G=G_3.

A weight-one degree-three spherical harmonic is the restriction of a complex Euclidean harmonic polynomial of bidegree (2,1). Applying P differentiates the single antiholomorphic factor, so p is a holomorphic homogeneous cubic. Moreover

    Qp=-3G,        Pp=0.                             (2)

These identities can also be checked without spectral notation. Write a general bidegree-(2,1) polynomial as

    G=A(z1² bar(z1)-2z1z2 bar(z2)) + B z1² bar(z2)
      +C z2² bar(z1) + D(z2² bar(z2)-2z1z2 bar(z1)).

These are exactly the harmonicity constraints on its six initial coefficients. Its P derivative is

    p=B z1³-3A z1²z2+3D z1z2²-C z2³,

and direct differentiation gives (2). In particular nonzero G gives a nonzero cubic p.

At any projective root of p, (1) and `w=0` give `v²=0`, hence `Qp=0`. Q is a nonzero holomorphic tangent direction at the root, so that root has multiplicity at least two. A nonzero homogeneous cubic has total projective root multiplicity three. It follows that p has exactly one root, of multiplicity three: it is the cube of a complex linear form.

An SU(2) rotation preserves the Hopf action and the displayed P,Q frame, and carries that root to `z1=0`. Dividing G by a nonzero complex constant preserves (1). Therefore (2) reduces the hypothetical profile to

    p=z1³,     G=z1² bar(z2),
    v=-3z1² bar(z2),     u=2bar(z2)³,     w=0.        (3)

The gauge is still arbitrary after this rotation.

## 2. The exact first-jet contradiction in the gauge

Insert (3) into (1) and divide by `z1³` on the punctured neighborhood of `z1=0`. The exact result is

    8b bar(z2)³
      =9z1 bar(z2)²+12a z1² bar(z2)
                       +4(a²-s)z1³.                 (4)

All coefficients on the right are continuous, with a and b C¹, because E is C² and positive. Near the circle `z1=0`, the denominator `bar(z2)` does not vanish. Equation (4) therefore extends continuously across that circle and gives the first-jet expansion

    b=(9/8) z1/bar(z2)+O(|z1|²).                    (5)

The remainder in (5) has zero first derivative on the circle: it is the difference of two C¹ functions and is quadratically small in a transverse coordinate, while it vanishes identically in the fiber direction. Since `Qz1=-bar(z2)` and `Qbar(z2)=0`, (5) implies

    Qb=-9/8    on z1=0.

L has Hopf weight zero, so `PQL=QPL=Qb`. Consequently

    ell=1/2+Qb=-5/8.                                (6)

This contradicts convexity of the gauge. Indeed `A=Q_E` has positive vertical entry E, and its horizontal Schur complement has eigenvalues

    2E(ell+|s|),       2E(ell-|s|).

Positive semidefiniteness of A requires `ell>=|s|>=0`, inconsistent with (6). The contradiction proves the theorem.

## Verification and scope

The companion [exact symbolic certificate](../sims/HopfCubic5.py) checks the general harmonic cubic parametrization, the P,Q identities, the divided equation (4), the rational jet contradiction, and the separate weighted-coercivity obstruction. The [Lean algebra companion](../sims/HopfCubic5.lean) checks the finite polynomial and denominator-cleared rational identities; it does not formalize spherical harmonics, polynomial root counting, C² jets or convexity. Those bridges are supplied above.

This theorem is stronger in its gauge assumptions than the existing near-round first-Hopf theorem, but restricts G to its first nontranslation spherical degree. General C² first-Hopf profiles, mixtures with degree five or higher, and higher Hopf weights remain outside its conclusion. The [weighted-coercivity obstruction](weighted-coercivity-obstruction-agent5.md) explains why a blanket positivity estimate for arbitrary profiles cannot replace the actual phase-sensitive equation (1).
