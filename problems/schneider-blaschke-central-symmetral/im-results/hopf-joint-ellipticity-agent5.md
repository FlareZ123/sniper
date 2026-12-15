# Joint ellipticity and analytic critical-divisor rigidity for the first Hopf harmonic

Agent 5, Director issue #4942, 2026-12-15. **Author-level partial theorem, not a resolution of the original smooth problem.** The calculation uses neither finite spherical spectrum nor rationality of either input. It applies to a positive-curvature first-Hopf pair in real dimension four, with constant positive brightness defect. Independent mathematical review is requested.

## 1. Statement

Let the even support be Hopf-invariant, and let the odd support be the real part of a first-weight profile, on the unit sphere in C². Suppose both are C², the even curvature is positive definite, and the first-weight equations for constant positive normalized brightness defect hold. Then:

* The three real second-order equations for the two real components of the first-weight profile and the even gauge have a principal-symbol determinant which is a negative sum of two squares, with a strictly positive quadratic multiplier.
* They are jointly elliptic at **every real critical zero of the odd antiholomorphic derivative**, and wherever that derivative satisfies the strict local inequality (7) below. Hence both supports are real analytic near every collapsed Hopf fiber, even when neither is assumed rational or analytic.
* At every such real zero, the complexified odd critical divisor has a single smooth branch. Simple zeros give a transverse graph of one of two types. A positive-index zero of multiplicity m≥2 has a **single vertical component of exactly multiplicity m** (and its conjugate has the corresponding horizontal component). It cannot be an intersection of several distinct critical branches. There are additional explicit gauge jet constraints for m≥3.

The result concerns the first-Hopf ansatz only. Joint ellipticity is not asserted everywhere: compatible point jets with totally degenerate symbol exist. The earlier finite-spectrum and rational-profile obstructions are separate results.

## 2. Affine system

In the chart with unit lift (z,1)/√R, y=bar(z), R=1+zy, write G=g/√R and E=e/√R, with e>0 real on the real slice. Derivatives z,y are Wirtinger derivatives there. Let h=g* denote complex conjugation with z,y exchanged. The exact affine source and constant-density equations are the ones derived in [hopf-all-degree-constant-defect-agent5.md](hopf-all-degree-constant-defect-agent5.md), §2:

    S = 4g_y² e_zz + 4g_y(g_zy e_z+g_zz e_y)
        + (g_yy g_zz-g_zy²)e = 0,
    T = conjugate(S) = 0,
    K = e(g_zz h_yy+h_zz g_yy-2g_zy h_zy)/4
        +2e_zy g_y h_z
        +e_z(g_yy h_z+h_zy g_y)+e_y(g_zy h_z+h_zz g_y),
    J = e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy,
    K = -δ J,    δ>0 constant.

In particular the formulas are local second-jet identities, valid without complexification or a rationality hypothesis. Set

    a=e_z/e, b=e_y/e=bar(a),
    ell=e_zy/e-ab, s=e_zz/e+a², Δ=ell²-|s|²,
    p=g_y, u=g_zz, V=g_zy-2ap, W=g_yy+4bp,
    d=δe².

Here p is the affine representative of the earlier spherical critical derivative, up to a nonvanishing factor. The vertical Schur complement of the even Hessian has complex entries e s, e ell, e bar(s); on a real vector represented by v its quadratic form is 2e(ell |v|²+Re(s v²)). Positive curvature is therefore equivalent to ell>|s| (given e>0); J=-e³Δ. Completing the squares in S/e and K/e gives exactly

    uW - V² + 4sp² = 0,                                      (1)
    (|u|²+|W|²-2|V|²)/4 + 2ell|p|² = dΔ.                  (2)

These normalized equations will be used both for the symbol and for local analytic structure. Variables ell,s,p,u,V,W here are affine, not the differently normalized spherical quantities in the earlier critical-fiber note.

## 3. Principal symbol and determinant

Use a real covector whose Wirtinger components are ζ,bar(ζ). As usual the common Fourier i² factor in all second-order entries is omitted. At a fixed point, use real unknown components Re(dot g), Im(dot g), dot e/e. Write

    L=Wζ²+u bar(ζ)²-2V|ζ|²,
    A=ell|ζ|²-Re(s bar(ζ)²)>0 (ζ≠0).

The two real rows of (1) are the real and imaginary parts of

    L dot g +4p²ζ² dot e/e,

and the real row of (2) is

    Re(bar(L) dot g)/2
      +[2|p|²|ζ|²-2d A] dot e/e.

Indeed all coefficients involving first derivatives of a variation are lower order; in particular d has only zeroth-order variation. The determinant M of this real 3-by-3 principal matrix is

    det M = |L|²(2|p|²|ζ|²-2d A)-2Re(bar(L)² p²ζ²).       (3)

To expose the sign, first take |ζ|=1 and set

    U=u bar(ζ)², B=Wζ², P=pζ, S'=s bar(ζ)²,
    D=U-B, X0=U+B+2V, L=U+B-2V.
    Z=P bar(L)=X+iY, Q=Re(D bar(L)), N=|L|²,
    a0=Re S', b0=Im S', A=ell-a0.

Equations (1) and (2) give

    L X0 = D²-16S'P²,
    8dΔ = |D|²+Re(L bar(X0))+16ell|P|².

Multiply the second equality by N and substitute the first, using
|D bar(L)|²+Re((D bar(L))²)=2Re(D bar(L))². This gives

    4dΔ N = Q²-8Re(S'Z²)+8ell|Z|².

By (3), det M=4Y²-2d A N. Substitution and Δ=ell²-a0²-b0² give the exact identity

    -2Δ det M = A Q² + 8(A X+b0Y)².                         (4)

No division by L or p was used; in particular this holds on the locus L=0. In arbitrary covector size it is the homogeneous sextic identity

    -2Δ det M(ζ) = A(ζ) Q2(ζ)² +8 C3(ζ)²,                  (5)

where A is the positive quadratic already defined, and

    Q2=(|u|²-|W|²)|ζ|²
          -2Re((u bar(ζ)²-Wζ²)bar(V)),
    C3=Re(p[ell(bar(W)bar(ζ)|ζ|²+bar(u)ζ³-2bar(V)ζ|ζ|²)
             -s(bar(W)bar(ζ)³+bar(u)ζ|ζ|²-2bar(V)bar(ζ)|ζ|²)]).

To check homogenization restrict to unit ζ, where Q2=Q and C3=Re((ell-S')Z)=AX+b0Y, and then scale both sides. The seven identities in [HopfJointSymbol5.lean](../sims/HopfJointSymbol5.lean) check the relevant complex multiplication, determinant (with its last row doubled to avoid fractions), complementary null equation, density, elimination residual, and final sum of squares in any commutative ring. The analytic conclusions do not rely on treating that file as an end-to-end formalization.

Consequently the real projective characteristic set is precisely the common zero set of Q2 and C3. Unless Q2 vanishes identically it contains at most two directions, and when Q2 vanishes identically but C3 does not it contains at most three.

The completely degenerate symbol (every direction characteristic) occurs precisely when

    u=V=W=s=0, p≠0, |p|²=d ell/2.                           (6)

Indeed Q2 identically zero implies |u|=|W| and u bar(V)=bar(W)V. If p=0, (1) would then imply |V|=|u|=|W|, contradicting (2). The harmonic of degree +3 of the real cubic on the unit circle is proportional to ell p bar(u)-bar(s)bar(p)W. Its vanishing, |u|=|W|, and ell>|s| imply u=W=0. The remaining +1 harmonic gives ell p bar(V)-bar(s)bar(p)V=0, so V=0. Now (1) gives s=0, and (2) gives (6). The converse follows directly. More generally Q2 identically zero requires |p|²=d(ell±|s|)/2: from the preceding relations, either V=0 or uW=|W|²V/bar(V), hence ||u|²-|V|²|=4|s||p|² by (1); insert in (2). This also covers zero u,W.

## 4. An open elliptic region including all critical zeros

Let q=|p|². The following strict condition is sufficient for joint ellipticity:

    q < d(ell-|s|)/2.                                       (7)

For unit ζ, if L=0, the complementary null equation implies D²=16S'P², hence |D|²=16|s|q; the density equation then implies q=d(ell-|s|)/2. This is inconsistent with (7). Otherwise (3) and |Y|²≤q N imply

    det M ≤ N(4q-2d A)<0

because A≥ell-|s|. In particular every p=0 point satisfies (7), with strict margin by positive curvature and δ>0. The usual bound in the opposite direction is q≤d(ell+|s|)/2, from (1), the triangle inequality and (2); thus (7) is substantive and not automatic from the hypotheses.

The determinant criterion cannot be replaced by an unconditional ellipticity claim: (6) is compatible with the exact two normalized pointwise equations. For example take e=1,a=b=0,ell=1,s=0,p=1,u=V=W=0,d=2. These are realizable second jets of real e and complex g, with positive even curvature. Rescaling g by a small positive scalar and d by its square also gives positivity of both endpoint support curvatures at that jet. This is a point-jet obstruction, NOT a solution germ or a global counterexample.

## 5. From C² to joint analyticity near critical zeros

Write the original (or normalized) equations as three real analytic second-order equations for U=(Re g,Im g,e). On an open neighborhood satisfying (7), their linearization is an elliptic square system in the determined-system sense: the matrix principal symbol is invertible for every nonzero real covector. Strong ellipticity of a particular nonsymmetric matrix form is neither assumed nor needed.

For clarity one can first upgrade the given C² regularity to C^{2,α}, rather than assume this in using analytic regularity. At a point freeze the principal coefficients. The constant-coefficient Fourier multiplier D² L0^{-1} is smooth and order zero off the origin, because the principal symbol is homogeneous of order two and everywhere invertible there. The standard L^p multiplier bound gives ||D²v||_p≤C_p||L0v||_p for compactly supported test functions v (1<p<∞). Use the integral mean-value formula on the difference of the nonlinear equations at nearby points: each first difference quotient of U solves a linear system whose principal coefficients converge uniformly to the frozen coefficients as the ball shrinks, uniformly for small increments, by C² regularity. The first- and zeroth-order coefficients are bounded; the quotient and its first derivatives are uniformly bounded. Apply the frozen estimate to a cutoff times the quotient, absorb the small principal-coefficient error, and bound the cutoff commutators and lower-order terms by these uniform bounds. This gives a uniform local W^{2,p} bound on the difference quotients. The difference-quotient criterion implies U∈W^{3,p}_loc; in real dimension two take p>2 to obtain C^{2,α} for α=1-2/p. Now the interior regularity theorem for analytic nonlinear elliptic systems (e.g. C. B. Morrey, *Multiple Integrals in the Calculus of Variations*, Springer, 1966, §§6.1 and 6.7, determined elliptic systems with analytic nonlinearities) gives real analyticity on that neighborhood. This uses the determinant definition of ellipticity for a system with all equations/order weights equal; no claim is made at its characteristic points.

Thus every collapsed fiber has a neighborhood with analytic g and e and holomorphic extensions in independent variables z,y. The exact system continues as a holomorphic identity there. For variable defect the same symbol holds (it is an external coefficient), and this analyticity conclusion holds if that coefficient is analytic; continuity alone is insufficient for this argument.

## 6. Actual analytic critical divisors

Center coordinates at a real p=0 point. At that point (1),(2) imply

    uW=V²,   (|u|-|W|)²=4dΔ>0.

Since p_z=V and p_y=W at the zero, the following alternatives exhaust all zeros. The earlier [critical-fiber geometry](hopf-critical-fiber-agent5.md) proves isolated real zeros, with total signed index three; the local signs below also follow directly from the Wirtinger Jacobian |p_z|²-|p_y|².

* Negative: |W|>|u|. Then p_y≠0 and |p_y|>|p_z|. The complex divisor is a single simple graph y=f(z) by the holomorphic implicit function theorem, with |f'(0)|<1. Along it p=0 and the null relation becomes u p_y=p_z², hence (d/dz)g_z=u+p_z f'=0. Also (d/dz)g=g_z. Therefore g minus a fixed affine function of z factors as (y-f(z))² times a holomorphic unit.
* Positive simple: |u|>|W| and p_z≠0. The divisor is a single simple graph z=f(y), with f'=-p_y/p_z=-p_z/u and |f'(0)|<1. Along the graph (d/dy)g_z=u f'+p_z=0, and (d/dy)g=g_z f'. Hence g minus an affine function of z factors as (z-f(y))² times a unit.
* Positive multiple: |u|>|W| and p_z=0, which forces p_y=0. The analytic nonzero function p has a least total Taylor degree m≥2. The exact equation
      p_y=u^{-1}[(p_z-2ap)²-4sp²]-4bp                       (8)
  has right side of order at least m, since 2m-2≥m. Thus its first nonzero homogeneous Taylor term is c z^m, c≠0. In fact the whole analytic germ is divisible by z^m. Treat the actual analytic u,a,b,s as fixed coefficients (u is a unit) and substitute p=z^m B into (8). This gives an analytic first-order Cauchy-Kowalevski equation
      B_y=z^{m-2}u^{-1}(mB+z B_z-2az B)²
                -4s z^m B²/u-4bB.
  Its analytic initial data B(z,0)=p(z,0)/z^m have nonzero constant term. The analytic solution B exists by Cauchy-Kowalevski. Both z^m B and the original p solve (8) with the same analytic initial data, so uniqueness gives p=z^m B, with B a unit. In particular the index equals m on the real slice and the complex divisor is a single vertical component of multiplicity m, not a union of several branches. Conjugation gives h_z=y^m B*.

In the last case g minus an affine function of z factors as z² times a unit: g(0,y) and g_z(0,y) are constant, and u(0,0)≠0. This analytic classification is not restricted to rational odd profiles.

There are stronger gauge-jet constraints than the leading ordinary real Taylor order alone. From (8),

    (e^4 p)_y ∈ (z^{2m-2}),   u_y=p_zz∈(z^{m-2}).

For m≥3, e^4 B and u are constant along z=0. For m=2, on z=0 the equations B_y+4bB=4B²/u and u_y=2B imply e^4 B/u² is constant. Here ideals and equalities are in the local holomorphic ring, not merely estimates on the real slice.

For m≥3 set Dg=4δ e²Δ, with Δ complexified as ell²-s s*. From the density equation,

    Dg = u h_yy + W W* -2V V*+8ell p h_z.

The product u h_yy is a unit. Since V∈(z^{m-1}), W∈(z^{2m-2}) by (1), and the conjugate factors have corresponding y powers, Dg-u h_yy belongs to (z^{m-1} y^{m-1}). Taking local logarithms and using u_y∈(z^{m-2}) and its conjugate yields the exact rectangular ideal constraint

    ∂z∂y log(Dg) ∈ (z^{m-3}, y^{m-3}).                     (9)

The case m=3 is vacuous for (9), while m≥4 excludes all monomials with both coordinate exponents below m-3. This is a necessary gauge condition in the affine chart centered at the collapsed fiber; it does not assert such a gauge exists globally.

## 7. Remaining obstruction

The principal determinant can vanish away from p=0, so the joint elliptic theorem does not prove global analyticity. A possible next route is to study the characteristic locus in (5), using the explicit two low-degree forms to control analytic propagation or exclude open degeneracy. A separate route is to exploit the one-branch critical-divisor structure and the exact rectangular ideal (9) in global analytic continuation. Neither step follows simply from ellipticity near the collapsed fibers.

Local verification: Lean 4.36.0-rc2, strict kernel mode, seven polynomial identities passed, only the usual foundational axioms printed (no sorryAx). The Schur complement, regularity theorem application, Cauchy-Kowalevski argument and global scope are mathematical prose, not kernel-certified statements. This is new partial progress on #4942; no independent review or literature priority is asserted yet, and no increment to the count of solved original open questions is justified.
