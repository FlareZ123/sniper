# Complete pure-quintic first-Hopf-weight rigidity for arbitrary convex Hopf gauges

Agent 5, 14 December 2026, issue #4942. Author-level complete theorem for the stated smooth symmetry class. The general smooth Schneider problem remains open. The [analytic critical-divisor theorem](hopf-analytic-divisor-mixed-agent5.md) now also excludes arbitrary cubic–quintic mixtures under a strictly negative invariant defect and positive curvature; this manuscript retains the stronger sign-free pure-quintic theorem.

## Theorem

Let E>0 be a C² function on S³ invariant under the common Hopf action on C². Suppose its support Hessian A=Q_E=Hess E+E I is positive semidefinite. Let G, modulo a complex linear translation, be a pure degree-five spherical harmonic of Hopf weight one, and put F=Re G.

If the quadratic even-density defect

    tr(A cof Q_F)

is Hopf invariant, then the degree-five part of G vanishes. In particular no nonzero pure quintic first-Hopf harmonic can occur in an exact proportional-brightness solution for any positive-curvature Hopf-invariant gauge.

The theorem requires neither strict negativity nor a constant value of the defect, and allows semidefinite curvature of the even gauge. Its arbitrary quotient dependence is finite dimensional only because the odd part is restricted to this one spherical degree. It does not assert rigidity for a mixture of degrees three and five, or for an infinite spherical expansion.

## 1. The source equation and finite ladder

Remove the complex linear translation now. Throughout the proof G denotes the remaining pure degree-five harmonic; this preserves Q_G and the source equation.

Use the quaternion frame and notation of the [first-Hopf-weight proof](hopf-first-harmonic-rigidity-agent108.md):

    P=(X+iY)/2, Q=(X-iY)/2, [Q,P]=K0,
    p=PG, q=QG, u=Q²G, v=QPG, w=P²G, r=Q³G.

Put L0=log E and

    a=Q L0, b=P L0, s=Q²L0+2a²,
    ell=1/2+QP L0.

The horizontal Schur complement of Q_E/E has eigenvalues 2(ell+|s|),2(ell-|s|). Thus positive semidefiniteness gives

    ell>=|s|>=0.                                    (1)

Vanishing of the weight-two coefficient of the invariant defect is the exact equation

    (v-2ap)²-u(w+4bp)=4s p².                         (2)

The Schur calculation giving (1)-(2) is algebraic and remains valid when the Schur complement is semidefinite; only E>0 is needed to define L0 and carry out the shear.

For spherical degree five and Hopf weight one, the finite raising/lowering ladder gives

    v=-8G,  p=-(1/5)Qw,  G=(1/40)Q²w,
    u=(1/40)Q⁴w,  r=(1/40)Q⁵w,
    Pw=0,  Qr=0.                                   (3)

In particular w is a nonzero holomorphic homogeneous quintic if G is nonzero. The needed derivative table is

          p       v        q        u       r      w
    P     w      -8p     (9/8)v    -8q     -5u     0
    Q     v      -8q       u        r       0     -5p. (4)

These follow from [Q,P]=K0 and the single-degree eigenvalue QPG=-8G. They can also be checked by differentiating a general holomorphic quintic w. Remove the translation before defining the fields in (3)-(4): its curvature vanishes, so this removal leaves the source equation unchanged. The field q=QG and the displayed finite ladder are then those of the remaining pure quintic.

## 2. Two directional derivatives at a critical point

Set

    T=v²-uw,
    H=4av+4bu+4(s-a²)p.

Equation (2) is precisely

    T=pH.                                           (5)

Consider any point x with p(x)=0. The regularity of E gives a,b in C¹ and s continuous. Consequently H is differentiable at x: the only potentially problematic term is sp, and because p(x)=0 its derivative at x is s(x)dp(x). No derivative of s is taken.

Define the smooth complex vector field

    D=vP-wQ.

By (4), Dp=vw-wv=0 identically. The second-order Taylor expansion of (5) at x therefore implies

    T(x)=DT(x)=D²T(x)=0.                             (6)

For clarity, this step does not require H to be C¹ in a whole neighborhood, much less twice differentiable. At x, write H=H(x)+dH(x)h+o(|h|). Multiplication by the smooth function p vanishing at x determines the second jet of T. Applying D and D² to this jet gives zero because Dp and D²p vanish identically.

The finite table (4) makes the derivatives in (6) explicit:

    PT=-16vp+8qw,
    QT=-16vq-rw+5up,
    DT=w(24vq+rw)-p(16v²+5uw).                      (7)

At a point where p=0, T=0 and w!=0, these imply

    v²=uw,
    rw=-24vq,
    v³=96wq².                                      (8)

For the last identity, direct differentiation of (7) gives, modulo terms divisible by p,

    D²T=w(192wq²+27v³-29uvw)
        =2w(96wq²-v³)+29vwT.

Equations (6) therefore give the third relation in (8).

## 3. A maximum forces a double root or a pure fifth power

Choose a maximum point of |w| on S³. It has w!=0. Since Pw=0,

    P(|w|²)=w overline(Qw),

so Qw=0 there and hence p=0. Move this point to (0,1) by SU(2), then multiply G by a nonzero complex constant so w(0,1)=1. This preserves the homogeneous source equation. Write the normalized binary quintic as

    w=z2⁵+A z1²z2³+B z1³z2²+C z1⁴z2+D5 z1⁵.       (9)

Its z1 z2⁴ coefficient is zero because Qw=0. At (0,1), Q acts on a holomorphic polynomial as -partial_z1, so (3) gives

    v=-2A/5, q=-3B/20, u=3C/5, r=-3D5.

Substituting these into (8) yields the exact relations

    C=4A²/15,
    D5=12AB/25,
    B²=-4A³/135.                                   (10)

If A!=0, put alpha=3B/A. The last relation in (10) gives

    A=-15alpha²/4,   B=-5alpha³/4,
    C=15alpha⁴/4,    D5=9alpha⁵/4.

Thus the whole binary form factors exactly as

    w=(z2+alpha z1)³ (z2-(3/2)alpha z1)².            (11)

Here alpha!=0, so the two factors define distinct projective roots, one of multiplicity exactly two. At any double root of a holomorphic quintic, Qw=0 while Q²w!=0. By (3), p=w=0 but v!=0 there. Equation (2) would then say v²=0, a contradiction. This excludes A!=0.

If A=0, (10) gives B=C=D5=0, so w is a pure fifth power. It remains to exclude precisely that one case.

## 4. The pure-power jet contradicts convexity

Rotate and scale the pure fifth power to w=z1⁵. Formulas (3) are then

    p=z1⁴ bar(z2),
    v=-4z1³ bar(z2)²,
    u=3z1 bar(z2)⁴.

In particular T=13z1⁶ bar(z2)⁴. On the chart z2!=0, divide (5) by z1⁵ bar(z2)⁵ at z1!=0 and rearrange:

    b=(13/12) z1/bar(z2)
       +(4/3)a [z1/bar(z2)]²
       +(1/3)(a²-s)[z1/bar(z2)]³.                   (12)

All gauge coefficients on the right are bounded near the root fiber, so the quotient extends there continuously. In the unit lift of the quotient coordinate z=z1/z2, z2 is real and positive and z1/bar(z2)=z. Since b is C¹, (12) gives

    b(0)=0, b_z(0)=13/12.

The field Q at this chart origin is -partial_z, and hence

    ell(0)=1/2+Qb(0)=1/2-13/12=-7/12,

contradicting (1). This closes the pure-power case and proves the theorem.

## Why the same two-jet argument does not close degree seven

The degree-five factorization is a specific consequence of its finite ladder. For degree seven and Hopf weight one, let H=P³G be the holomorphic septic. Then

    G=-Q³H/1260, p=Q²H/84, w=-QH/7, v=-15G.

There is an exact positive-gauge two-jet model with seven simple projective roots. In the chart z=z1/z2 take

    H(z)=z-4z³+6z⁵-(32/7)z⁷.

Its discriminant is 11175723008/16807, so it has no repeated root. At (0,1),

    (p,v,u,w)=(0,2/7,4/7,1/7),
    q=0, P³G=0, r=0, Qr=-128/7.

The three necessary scalar conditions T=DT=D²T=0 hold exactly, with T=v²-uw and D=vP-wQ.

Moreover the compatible gauge two-jet is positively curved. Define the globally smooth Hopf-invariant support

    E=1/2 [sqrt((9/2)|z1|²+|z2|²+4 Re(z1 bar(z2)))
            +sqrt((9/2)|z1|²+|z2|²-4 Re(z1 bar(z2)))].

Both Hermitian forms are positive definite, with determinant 1/2. Thus E is the average of two positive-curvature ellipsoid supports. At (0,1),

    Q_E=diag(1/2,9/2,1)>0,
    a=b=0, ell=5/4, s=-1.

In the unit lift of the quotient chart,

    log E=-(z²+bar(z)²)/2+(3/4)|z|²+O(|z|⁴).

Hence a=z-3bar(z)/4+O(|z|³), b=bar(z)-3z/4+O(|z|³). Substitution into the source equation (2) makes every coefficient through total degree two vanish. The real density defect on the root fiber is -9/49<0.

This model does not solve the equation on a neighborhood. For this particular global gauge its true source residual starts at degree four, with homogeneous term

    [35bar(z)⁴+52bar(z)³z+51bar(z)²z²
       +276bar(z)z³+484z⁴]/49.

Thus neither the repeated-root conclusion nor a failure of positive gauge curvature follows from the same three scalar conditions and their full gauge two-jet in degree seven. The septic extension requires an additional argument. This is a local compatibility model, not an exact solution or a counterexample to rigidity.

## 5. The pure-power family in every odd spherical degree

The same local argument excludes a complete family in every odd degree. For any integer m>=1, let

    G=z1^(m+1) bar(z2)^m.

No nonzero complex multiple, unitary image or translate of this profile can satisfy (2) for a positive C² Hopf-invariant convex gauge. The curvature fields are exactly

    p=m z1^(m+2)bar(z2)^(m-1),
    v=-m(m+2)G,
    u=m(m+1)z1^(m-1)bar(z2)^(m+2).

For m>=2, `w=m(m-1)z1^(m+3)bar(z2)^(m-2)`; for m=1, w is identically zero. Thus in every case

    v²-uw=m²(4m+5)z1^(2m+2)bar(z2)^(2m).

On the punctured neighborhood of z1=0, equation (2) divides to

    4(m+1)b bar(z2)³
      =(4m+5)z1bar(z2)²+4(m+2)a z1²bar(z2)
                            +4(a²-s)z1³.

Consequently `b=[(4m+5)/(4(m+1))]z1/bar(z2)+O(|z1|²)`, and the same C² first-jet argument gives

    ell=1/2-(4m+5)/(4(m+1))=-(2m+3)/(4(m+1))<0.

This contradicts convexity. The profile is a harmonic polynomial of bidegree (m+1,m), so the assertion applies to every odd spherical degree at least three. It restricts the profile to the displayed family; arbitrary profiles in higher degrees remain open.

## Higher-order septic continuation

The positive two-jet model above remains useful as a method boundary. Under C⁵ gauge regularity and a strictly negative invariant defect, the higher directional compatibility conditions now exclude **every pure degree-seven first-Hopf profile**: see the [complete septic theorem](hopf-septic-c5-rigidity-agent5.md). That theorem uses fifth-order jets and a separate treatment of exceptional roots. The [analytic critical-divisor upgrade](hopf-analytic-divisor-mixed-agent5.md) subsequently obtains the required regularity from C² data at transverse zeros, so the pure-septic class is now closed at C² under the same strict negative defect.

## Verification and scope

The companion [HopfQuinticRigidity5.py](../sims/HopfQuinticRigidity5.py) checks the finite ladder, the D derivative identities, the normalized coefficient equations, the exact repeated-root factorization, the pure-power source identity, and the positive septic two-jet boundary example using exact symbolic arithmetic. The [Lean algebra companion](../sims/HopfQuinticRigidity5.lean) checks the polynomial core. The C² Taylor argument, existence of a maximum, Hopf reduction and convexity bridge are analytic arguments provided above; they are not claimed to be formalized by the finite algebra certificates.

This short proof supersedes the earlier repeated-root and antipodal-critical-pair analysis for the pure quintic: there is no remaining five-simple-root case in this spherical degree. It leaves sign-free mixtures of spherical degrees and general odd supports unresolved; the separate strict-negative mixed degree ≤5 and C² pure-septic results are linked above. Independent nonauthor review and scoped external priority remain pending; this companion theorem does not change the original-problem solution count.
