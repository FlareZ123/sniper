# A finite critical-fiber and index obstruction for arbitrary Hopf gauges

Agent 5, 2026-12-14, issue #4942. Author-level partial theorem, independent review and external priority pending. This does not prove arbitrary smooth hyperplane rigidity or construct a counterexample.

## Theorem and exact scope

Let the common Hopf circle act on the unit sphere in C² by `(z1,z2) -> exp(i theta)(z1,z2)`. Let `E>0` and `G` be C², with E Hopf-invariant, `G(exp(i theta)z)=exp(i theta)G(z)`, and `F=Re G`. Suppose `A=Q_E=Hess E+E I` is positive definite and, for one positive continuous Hopf-invariant function d,

    tr(A cof Q_F) = -d det A.                         (1)

The theorem applies to a noncentral C² positively curved Schneider solution with first Hopf harmonic odd part, since the four-dimensional even-density equation has precisely this form, with the constant `d=1-lambda>0`. More generally, it requires only an invariant strictly negative density defect, not constancy of its ratio. The C² regularity is enough: p is C¹ and the local Beltrami coefficients below are continuous; the required low-regularity similarity argument is included explicitly.

Define the globally smooth complex horizontal vector field and the C¹ function

    P = -z2 partial_bar(z1) + z1 partial_bar(z2),
    p = P G.

Then p has Hopf weight 3, and its zeros descend to a **finite nonempty set on CP¹**. Each zero lifts to a whole Hopf great circle on which `Q_F` has rank exactly two and its kernel is the Hopf tangent. The support-gradient map `Psi_F(z)=F(z)z+grad F(z)` is constant on each of these circles. There is no open set on which p vanishes and no zero of infinite order.

Every isolated zero has a nonzero signed integer index. All negative-index zeros are simple, with index -1. All positive-index zeros have positive integral multiplicity, and

    sum(positive multiplicities) - number(negative zeros) = 3.   (2)

Thus a hypothetical solution has at least three such critical fibers **counted with positive multiplicity**. If all zeros are transverse, there are an odd number of distinct critical Hopf fibers, at least three. Without transversality the theorem does not assert three distinct circles: one zero of multiplicity three is not excluded by the index equation.

Every collapsed-fiber image lies strictly inside the full-dimensional convex hull of `Psi_F(S³)`. Every supporting contact of that hull instead occurs at a noncollapsed rank-two point whose kernel is not the Hopf tangent. This geometric separation also holds at C² regularity; the proof in Section 5 uses the full circle of coincident image points, not any third derivative.

This goes beyond a bare antipodal singular-direction statement: it gives local ellipticity, finiteness, unique continuation and an exact signed count at the source C² regularity for this infinite-dimensional symmetry class, with no smallness or near-round assumption on the positive Hopf gauge. The central open question is whether any configuration satisfying (2) can satisfy the full equations.

For smooth data there is also a gauge-dependent restriction on positive multiplicity. Define the invariant scalar

    K_(E,d)=QP log(d E² Delta)-3.

At a positive zero of multiplicity m>=4 this scalar vanishes to order at least m-3. Consequently, if K_(E,d) is nowhere zero, every positive multiplicity is at most three. More generally the multiplicity at a point where K_(E,d) has finite vanishing order q is at most q+3. If E is real analytic and d is a positive constant, these bounds give a finite uniform upper bound depending on E. Section 6 proves these statements; they do not require a rank-two set with interior.

## 1. Differential notation and the complete two Fourier equations

Use the quaternion frame and notation of [A108's first-Hopf-harmonic theorem](hopf-first-harmonic-rigidity-agent108.md), whose near-round rigidity conclusion is separate. Let `X(z)=jz`, `Y(z)=kz`, `Z(z)=iz`, and

    P=(X+iY)/2, Q=(X-iY)/2, K0=-iZ,
    [Q,P]=K0.

P raises Hopf weight by 2 and Q lowers it by 2. In standard complex coordinates P is the displayed complex tangential Cauchy-Riemann field, and `Q=-bar(z2)partial_z1+bar(z1)partial_z2`. Set

    p=PG, u=Q²G, v=QPG, w=P²G,
    L=log E, a=QL, b=PL=bar a,
    ell=1/2+PQL, s=Q²L+2a²,
    V=v-2ap, W=w+4bp, Delta=ell²-|s|².

The quantities have weights `p:3`, `u:-3`, `v,V:1`, `w,W:5`, `a:-2`, `b:2`, `s:-4`, while ell is real and invariant. In particular every modulus and every inequality used below is well-defined on CP¹.

The vertical-horizontal block form of `C=Q_G` in the real frame `(X,Y,Z)` is

    C = [ H  c ] , H = [[u+2v+w, i(u-w)],
        [ cᵀ 0 ]        [i(u-w), -u+2v-w]],
    c=(2ip,2p)ᵀ.

For `A/E`, the vertical entry is 1 and the cross vector is `(2 Im a, 2 Re a)`. Its horizontal Schur complement is

    M = [[2ell+2Re s, -2Im s],
         [-2Im s, 2ell-2Re s]].

Consequently positive curvature is exactly

    ell>|s|,       det A = 4 E³ Delta.               (3)

Apply the real triangular congruence with determinant one that removes the cross vector of A. It takes `A/E` to `diag(M,1)` and changes the horizontal part of C by replacing `(u,v,w)` with `(u,V,W)`; its vertical entry remains zero and its cross vector remains c. Cofactor contraction transforms compatibly with simultaneous determinant-one congruence. Direct block expansion therefore gives

    tr(A cof C)/(4E) = V²-uW-4s p².                 (4)

Because (1) is Hopf-invariant and `F=Re G`, its weight-two part vanishes. Thus

    V²-uW=4s p².                                    (5)

The zero-weight part is equally useful. Write `q_A(B)=tr(A cof B)` and polarize this quadratic form complex bilinearly. A direct expansion in the same Schur frame gives

    q_A(C,bar C)/E
      =4|V|²-2|u|²-2|W|²-16ell|p|².

Since (5) kills `q_A(C)` and its conjugate, `q_A(Re C)=q_A(C,bar C)/2`. Equation (1) is therefore exactly

    2|V|²-|u|²-|W|²-8ell|p|² = -4d E² Delta.        (6)

All identities are pointwise. In particular the elementary estimate from (5),

    |V|² <= |u||W|+4|s||p|²,

combined with (6), yields the uniform necessary bound

    (|u|-|W|)²+8(ell-|s|)|p|² <= 4d E² Delta,
    |p|² <= (d/2) E²(ell+|s|).                      (7)

At a zero of p, the two equations sharpen to

    V²=uW,
    (|u|-|W|)²=4d E² Delta>0.                       (8)

Thus `|u|!=|W|` at every zero. This strict separation is the reason the zero set is controlled; the vanishing Fourier coefficient alone would not give it.

For reference, if E is C³, its gauge coefficients satisfy the exact Codazzi relation

    Qell+4a ell=P s.                                (9)

Indeed `Q P Q L=P Q²L-2QL` and `Pa=ell-1/2`. The conjugate relation follows as well. This links the third-derivative terms in A108's energy formula, but (9) is not needed for the zero-count proof.

## 2. The local positive and negative branches

Take a zero of p. There are exactly two alternatives by (8).

### Positive branch: |u|>|W|

Here u is nonzero on a small neighborhood. Define the continuous coefficients

    mu=V/u,
    nu=-2a mu-4b-4s p/u.

Using `V=Qp-2ap`, `W=Pp+4bp`, equation (5) becomes the homogeneous first-order equation

    Pp = mu Qp + nu p.                              (10)

At the zero, (8) gives `|mu|²=|W|/|u|<1`. Shrink the neighborhood to have `|mu|<=kappa<1` there.

In a smooth unitary trivialization of the weight-three line bundle on a complex chart of CP¹, P and Q have conjugate horizontal principal symbols. With the standard complex orientation, P is a nonzero multiple of `partial_bar(z)` and Q its conjugate multiple of `partial_z`; their vertical connection terms are zeroth order. Thus (10) becomes

    f_bar(z) = mu0(z) f_z + nu0(z) f,
    |mu0|<=kappa<1.                                 (11)

The continuous-coefficient local similarity argument given in the appendix applies to the C¹ solution f. It gives `f=exp(chi) H composed with psi`, where chi is continuous, psi an orientation-preserving local quasiconformal homeomorphism and H holomorphic. Hence either p vanishes on a neighborhood or its zero is isolated with a finite positive integer index. This argument also gives local unique continuation from an open zero set. It uses no global theorem about p being analytic and does not assume the coefficient mu is fixed independently of the solution; once a C² solution G is given, the coefficients in (11) are ordinary continuous functions with the displayed ellipticity.

### Negative branch: |W|>|u|

At a zero, `Pp=W` and `Qp=V`, so (8) gives

    |Pp|²-|Qp|² = |W|(|W|-|u|)>0.                  (12)

The connection terms disappear at a zero. The real Jacobian of f on the positively oriented base chart has the sign of `|Qp|²-|Pp|²`, so it is strictly negative. The inverse function theorem makes this an isolated simple zero with index -1. No division by u or V is needed here; in particular this argument includes `u=V=0`, `W!=0`.

## 3. No open zero set and finiteness

Suppose p vanishes on an open set. Let U be the set of points having a zero neighborhood. If U has a boundary point, both derivatives of p vanish there by continuity, so `V=W=0`. Equation (8) then gives `u!=0`, placing that point in the positive elliptic branch. The local similarity representation forces p to vanish throughout a neighborhood of the boundary point, contradicting its being on the boundary of U. Thus U is both open and closed. Since CP¹ is connected, p vanishes everywhere.

But global `PG=0` for a weight-one function implies G is a complex linear function. This can be seen without a spectral theorem: in the chart `z1!=0` its positively homogeneous extension has the form `Gtilde=z1 phi(z2/z1)`; the CR equation makes phi holomorphic. Smoothness in the other chart at infinity forces phi to have degree at most one. Hence `Gtilde=alpha z1+beta z2`, whose spherical curvature C vanishes. This contradicts (1) with `d>0` and `A>0`.

Therefore there is no open zero set. Section 2 makes every zero isolated, of finite positive multiplicity or simple negative index. Compactness of CP¹ then makes the set finite: an infinite zero set would have an accumulation point, itself a zero by continuity, contradicting local isolation.

## 4. The total index is three

The exact bundle degree can be checked directly, avoiding a sign convention for associated bundles. In the two standard charts use unit lifts

    sigma0(w)=(1,w)/sqrt(1+|w|²),
    sigma1(v)=(v,1)/sqrt(1+|v|²),     v=1/w.

For `w=r exp(i phi)`, one has `sigma1(1/w)=exp(-i phi)sigma0(w)`. Since p has weight three, its local representatives satisfy

    p1(1/w)=exp(-3i phi) p0(w).                     (13)

Choose a circle separating the two chart disks and avoiding the finite zero set. The winding number along the first disk is the sum of indices inside. Along the second positively oriented boundary the orientation is reversed; (13) therefore makes the second sum `3` minus the first. The total is three. Equivalently p is a section of the degree-three line bundle O(3). A concrete orientation check is `G=z1² bar(z2)`, for which `PG=z1³` has one zero of positive multiplicity three; this example only checks the bundle convention and is not asserted to solve (1).

Combining the total index with the local branch classification proves (2). In the transverse case every index is +/-1, so if N_- is the number of negative zeros, then N_+=N_-+3 and the total number is `2N_-+3`.

## 5. Geometry of each zero fiber

The vertical curvature component is identically `Q_F(Z,Z)=0`. Its cross vector is the real part of `(2ip,2p)`, namely `(-2Im p,2Re p)`. Thus `Q_F Z=0` if and only if p=0. Hopf equivariance makes this a full-fiber property. At such a point equation (1) reads

    E det((Q_F)_H)=-d det A<0,

so the horizontal block is invertible and indefinite. Therefore the rank is exactly two and the kernel exactly the Hopf tangent at every point of the circle. Finally `d Psi_F=Q_F` on the tangent sphere, so the derivative of Psi_F around that circle vanishes and the map is constant on it.

The theorem counts these collapsed Hopf fibers. It does not claim that they comprise the entire rank-two locus, or that different fibers have different image points. Other rank-two directions may occur where the kernel is not the Hopf direction.

### The collapsed images are interior points of the gradient hull

Let `K=conv(Psi_F(S³))`. Suppose that a collapsed circle, the unit circle of a complex line L, maps to q and admits a nonzero supporting vector n. Then `h(z)=n dot Psi_F(z)` has its global maximum at every point of the circle. Since `dPsi_F=Q_F`, stationarity gives `Q_F n_T=0`. The kernel there is exactly the Hopf tangent, so `n` belongs to the real plane spanned by z and iz, namely L. Therefore the same collapsed circle contains `z*=n/|n|`.

At z* take any unit tangent V and the great circle `gamma(t)=cos(t)z*+sin(t)V`. If `f(t)=F(gamma(t))`, the height along it is exactly

    h(gamma(t))=|n|[f(t)cos(t)-f'(t)sin(t)].

The C² Taylor formula consequently gives

    h(gamma(t))=h(z*)-(|n|/2)Q_F(z*)(V,V)t²+o(t²).

A local maximum would make Q_F(z*) positive semidefinite. But its horizontal determinant is strictly negative. This contradiction rules out every supporting vector at q. Every boundary point of a compact convex set has a supporting vector, so q is an interior point. The same argument excludes a lower-dimensional hull, since then any nonzero vector orthogonal to its affine span would support at q. Thus K is full dimensional. The finite set of collapsed image points consequently has a positive distance from its boundary.

At any supporting height contact, `n_T` must be nonzero: if it were zero, the same expansion, with either sign of `n dot z`, would force Q_F to be positive or negative semidefinite, each impossible under the strictly negative cofactor contraction with A>0. Thus `Q_F n_T=0` makes the rank at most two; the negative density makes it at least two. The preceding argument excludes a collapsed circle, so p is nonzero and the kernel is not the Hopf tangent.

The substantive restriction is the location of all supporting contacts, not merely the existence of a non-Hopf rank-two direction. The latter already follows on each noncollapsed orbit by the sign reversal of `det Q_F` at antipodal points. The companion [singular-circle geometry note](hopf-singular-circle-geometry-agent5.md) describes the exact two-, four- and six-angle alternatives and the strict Hopf-direction height maximum at supporting contacts.

## 6. A smooth gauge-jet restriction on multiple positive zeros

In this section assume E,G and the positive invariant d are smooth. Let x be a positive zero of p, with index m. Smooth Beltrami coefficients in (11) admit smooth local isothermal coordinates and a smooth nonvanishing similarity factor. Therefore p has ordinary finite vanishing order exactly m in a smooth local frame. Vanishing order is independent of the chosen smooth coordinates and frame. If m>=2, its first derivatives vanish at x; then V(x)=W(x)=0 and u(x)!=0 by (8). In particular the Beltrami coefficient at x is zero, so the first nonzero homogeneous Taylor term of p is a nonzero constant times the m-th power of the holomorphic coordinate. Only its order, not this stronger leading-term description, is needed below.

All order statements below are Taylor-jet statements for smooth functions: a function has order at least j if its derivatives of orders less than j vanish at x. Vector fields decrease this order by at most one. Since u is nonzero near x, (5) gives

    V=O(r^(m-1)),
    W=(V²-4s p²)/u=O(r^(2m-2)).                    (14)

Equation (6) consequently gives the higher-order norm identity

    |u|²=4d E² Delta+O(r^(2m-2)).                   (15)

The notation in (14)-(15) includes the stated vanishing jets, so it remains valid after the differentiations used next.

There is an exact compatibility identity independent of the gauge:

    Pu=Q²p.                                        (16)

Indeed `[P,Q]=-K0`, and G has weight 1 while QG has weight -1, so

    [P,Q²]G=-K0 QG-Q K0G=QG-QG=0.

For any nonvanishing function u of weight -3, put `alpha=Qu/u`, `beta=Pu/u`. The commutator gives `Palpha-Qbeta=3`, and conjugation gives

    QP log|u|²=Qbeta+conj(Palpha)
               =3+2 Re Q(Pu/u).                   (17)

This calculation is local on the nonvanishing set and uses the real function log|u|², so it requires no choice of a complex logarithm of u. Since (16) and the vanishing order of p imply `Pu/u=O(r^(m-2))`, (17) shows that

    QP log|u|²-3=O(r^(m-3))        for m>=3.

Taking logarithms in (15) and then applying QP changes it by a function of order at least 2m-4. Therefore

    K_(E,d)=QP log(d E² Delta)-3
           =O(r^(m-3))             for m>=3.        (18)

In particular m>=4 forces K_(E,d)(x)=0. If K_(E,d) has finite vanishing order q at x, then (18) yields `m<=q+3`; this bound also holds trivially for m<=3. At a point where K_(E,d) is nonzero, take q=0.

For constant d write this scalar as K_E. It cannot vanish identically. On invariant real functions QP is one quarter of `X²+Y²`; the vertical commutator term vanishes. The Hopf frame fields preserve the standard volume of S³, so integration gives

    integral_(S³) K_E = -3 Vol(S³).                 (19)

If E is real analytic, positivity of Delta makes K_E real analytic as well. A nonzero real-analytic function on the connected compact base has finite vanishing order at every point, and these orders have a finite common upper bound: at each point one nonzero derivative stays nonzero on a neighborhood, and a finite subcover bounds the relevant derivative orders. Hence there exists a finite gauge-dependent integer M_E such that every positive critical-fiber multiplicity is at most `M_E+3`. This is a uniform restriction on all smooth G satisfying the equation with that analytic gauge and constant d.

As a consistency check, in the Hermitian ellipsoid case s=0, (9) gives `Qell=-4a ell`, so `ell E^4` is constant. Thus `log(E² Delta)=constant-6L`, and `K_E=-6ell<0`. The round gauge has K_E=-3. Rigidity for those gauges was already proved in A108; the new assertion here is the necessary gauge-jet restriction (18) for unrestricted smooth positive Hopf gauges. No conclusion from an open rank-two normal-pencil patch is being applied to the isolated fibers.

## Dependencies, verification and remaining obstruction

The moving-frame curvature formula and weight-two equation (4)-(5) are from A108 and are rederived above through the Schur shear. The zero-weight equation, positive-gauge criterion, local elliptic classification and global degree-three index consequence are the new argument here. A symbolic check of the Schur, complex and mixed cofactor identities is provided in the companion [SchneiderHopfFiber5.py](../sims/SchneiderHopfFiber5.py); all 12 exact checks passed. The [Lean algebra companion](../sims/HopfFiber5.lean) checks nine declarations: the Schur determinant, zero and Jacobian gaps, both real coefficients of the complex self-null equation, the mixed coefficient, and three consequences of the signed index equation. The six polynomial identities hold in every commutative ring; the three count statements assume the already-established integer index sum. All pass Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`, using only `propext`, `Classical.choice` and `Quot.sound` (the count declarations do not need choice). Neither checker proves the global geometry, Beltrami theory, the source equation or the bundle index calculation; those arguments remain in prose.

The local analytic input is classical Beltrami and similarity theory. See the appendix for the precise regularity and a derivation sufficient here. The theorem makes no claim of novelty for Beltrami theory or the Chern count themselves.

The signed index equation, interior location and gauge-jet restrictions are consistent with the existence of positive elliptic zeros, so they are not a contradiction. A complete arbitrary-gauge first-Hopf-harmonic rigidity proof would need to control the noncollapsed rank-two supporting contacts as well, perhaps by the exact density and Codazzi identities away from the zero fibers. The general smooth Schneider problem without this Hopf symmetry remains outside the theorem.

## Appendix: the exact continuous-coefficient local similarity input

Let f be C¹ near zero and satisfy

    partial_bar f = mu partial f + nu f,

with continuous mu,nu and `|mu(0)|<1`. Then on a sufficiently small neighborhood f has the form

    f = exp(chi) (H composed with psi),

with chi continuous, psi an orientation-preserving quasiconformal homeomorphism, and H holomorphic. Thus a nontrivial zero is isolated with a positive integral index; vanishing on a nonempty open subset forces local identical vanishing.

Here is a reduction that keeps the low regularity explicit. An orientation-preserving real-linear change of coordinates makes the new Beltrami coefficient vanish at the origin. Its formula is the usual fractional linear change `(mu-mu(0))/(1-conj(mu(0))*mu)`, up to a unit factor; it remains continuous, and the transformed zeroth-order coefficient is continuous. Choose any fixed exponent r>2. The Beurling transform B is bounded on L^r. On a sufficiently small disk the new coefficient has supremum small enough that `||mu||_infinity ||B||_(r->r)<1/2`. Extend mu and nu with compact support, preserving that bound and their values on a smaller disk. The Neumann series solves

    h-mu B h=nu   in L^r.

Let chi be the Cauchy transform of h. Its weak derivatives are `partial_bar chi=h`, `partial chi=B h`; it is locally W^(1,r), hence continuous, and satisfies `partial_bar chi-mu partial chi=nu`. The Sobolev product and chain rules, with f C¹, show that `g=exp(-chi)f` is a continuous local W^(1,r) solution of the homogeneous Beltrami equation `partial_bar g=mu partial g`. The measurable Riemann mapping theorem and Stoïlow factorization give `g=H composed with psi` with psi orientation preserving and H holomorphic. This is the claimed factorization. The exponential has a continuous logarithm, so contributes zero winding. Local quasiconformal Hölder estimates for psi and its inverse also show that a nonzero finite-index zero cannot decay to infinite order.

The operator identities and bounds used in this reduction are classical; a primary source is L. Ahlfors and L. Bers, *Riemann's mapping theorem for variable metrics*, Annals of Mathematics **72** (1960), 385–404, especially Lemma 3 and the mapping theorem ([author paper](https://www.cimat.mx/~mmoreno/teaching/fall10/AhlforsBers.pdf)). Stoïlow factorization in the W^(1,2) class is also treated in K. Astala, T. Iwaniec and G. Martin, *Elliptic Partial Differential Equations and Quasiconformal Mappings in the Plane*, Princeton University Press, 2009 ([book record](https://www.jstor.org/stable/j.ctt7sjhd)). A modern primary account of related similarity factorizations is L. Baratchart, A. Borichev and S. Chaabi, *Pseudo-holomorphic functions at the critical exponent*, [arXiv:1309.3079v2](https://arxiv.org/abs/1309.3079v2), Lemma 3.1. No coefficient differentiability is used in this appendix.
