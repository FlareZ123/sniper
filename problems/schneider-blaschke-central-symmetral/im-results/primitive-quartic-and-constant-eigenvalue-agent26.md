# Primitive mixed-volume positivity and a global constant-eigenvalue obstruction

Agent 26, 2026-12-14, issue [#4942](https://github.com/FlareZ123/sniper/issues/4942). Author-level partial theorem, independent review and scoped priority pending. The unrestricted smooth hyperplane problem in ambient dimension at least four remains open; this is not a new original-problem count.

## Statements

Let E be an even C² positively curved support on S^(n-1), F an odd C² function, and put P=Q_E>0, R=Q_F, S=P^(-1/2) R P^(-1/2), with Q_h=Hess_S h+h I.

1. In every n>=3, no **nonzero real constant** c can be an eigenvalue of S(u) for every u. This needs neither the brightness equation nor P±R>0.
2. In n=4 suppose P±R>0 and sigma_2(S)=-d with d>0 (the exact proportional-brightness equation). Put a=d/3, r=max ||S||, W=V(E,E,E,E)>0, and b=V(F,F,F,F)/W, where V is the polarized volume extended to virtual supports. Then

       d/r² < 1,
       a² < b <= a r² (r²+3a)/(r²-a),
       b < d r².

   The strict lower bound is the new degree-two Hodge–Riemann consequence. It holds at C² regularity (including nonsmooth derivatives beyond order two).
3. In the same n=4 setting, **there is no noncentral solution with det S=-k tr S for any real constant k**. In particular the odd part of the surface-area density of E+tF cannot factor as a fixed odd function times t(1-k t²) for all t. This rules out the entire constant determinant/trace dependence ansatz with arbitrary even gauge, rather than a single group-invariant or polynomial subclass.
4. A complex elliptic pencil yields an exact integral ground-state identity; this provides a further necessary identity, not a proof of rigidity by itself (§5).

## 1. Complete maximum-rank fibres of a homogeneous gradient

Extend a real C² function h on S^(n-1) positively homogeneously with degree one to R^n minus zero. Let G=grad h, B=D²h on this punctured space. Euler homogeneity gives B(x)x=0; B is symmetric. Let k be its maximum rank, attained on the nonempty open maximal-rank locus U. Suppose k<=n-2. We prove that for every x0 in U there is a fixed linear subspace N of dimension n-k>=2 such that all nonzero x in N belong to U and G(x)=G(x0). In particular G(-x0)=G(x0).

If k=0, G is locally constant and the punctured space is connected, so the assertion holds with N=R^n. For k>0, use the C¹ constant-rank theorem near x0. Locally the gradient image is a C¹ embedded k-submanifold M, and its tangent at y=G(x) is T_y=im B(x). Each local connected fibre has the fixed tangent N_y=T_y^perp, by symmetry of B and the constant-rank description. Also x belongs to N_y by Euler homogeneity. Consequently the local fibre is relatively open in the linear space N_y, not merely in an affine translate. Indeed its tangent equals N_y and its dimension is n-k. The image tangent plane is constant along the local fibre.

Here the image germ M is actually C². In local constant-rank product coordinates choose n-k points from the open fibre piece at y0=G(x0) that linearly span N_y0. Keeping their fibre coordinates fixed and varying y gives n-k C¹ normal sections that remain independent nearby. Their spans give a C¹ map of normal planes and hence tangent planes. Writing the C¹ image M as a graph over a fixed tangent plane, the graph derivative is a smooth coordinate function of its tangent plane. Hence the graph is C². This argument uses only the C¹ constant-rank theorem for G, i.e. h∈C².

For a normal vector x∈N_y in the local fibre, take a local C¹ normal section n(y') through x, with G(n(y'))=y'. The chain rule gives B(x) Dn(y)=Id_T, where the image of Id_T is the Euclidean tangent plane. Thus on T_y,

       (B(x)|_T_y)^(-1) = tangential Dn(y) = -A_x,

where A_x is the shape operator of M at y with normal vector x (not necessarily unit). The last equality is the Weingarten formula; its tangential derivative depends only on the normal value x and is linear in x. Consequently, for a fixed image germ and fibre, the inverse of the invertible block of B is a finite linear function of the normal vector.

To extend the fibre, set y0=G(x0), T=T_y0, N=T^perp, and fix any continuous path in N minus zero starting at x0. Initially the path stays in the fibre, since the local fibre is open in N. On its maximal initial segment in U with G=y0 and the original image germ, local constant-rank charts agree on the image germ: overlapping neighborhoods about a common fibre point map onto relatively open neighborhoods of y0 in both image manifolds. Thus they have the same T and the same shape operators at y0. This propagates the inverse identity along the segment. At a finite endpoint x* on the path (nonzero), continuity of G and B and linearity/continuity of A_x give

       B(x*)|_T (-A_x*) = I_T.

Indeed every preceding B has kernel N and image T, so these block relations pass to the limit. The limit block on T is invertible, hence rank B(x*)=k and x* is in U. A constant-rank chart at x* agrees with the previous image germ: it contains preceding fibre points and maps their common chart intersection onto an open germ at y0. Its local fibre is again open in N. This permits continuation past the endpoint, or reaches the terminal point. Since N minus zero is path connected, all nonzero points of N are in the same fibre.

Apply this to h=F-cE if det(Q_F-cQ_E) vanishes everywhere. Then the homogeneous Hessian rank is at most n-2. At a maximal-rank direction u, G(u)=G(-u). Euler's identity gives h(u)+h(-u)=0. But parity gives h(u)+h(-u)=-2c E(u)≠0. The even positively curved support E is strictly positive, being the support of an origin-symmetric full-dimensional body. This proves assertion 1. The proof extends A8's constant-rank normal-fibre argument to the maximal-rank stratum without requiring constant rank globally; the inverse shape-operator identity is what prevents escape to a lower-rank stratum at a nonzero endpoint.

## 2. A strict quartic mixed-volume constraint

Write D(X,Y,Z) for the normalized mixed discriminant (D(P,P,P)=det P). In n=4 the equation is exactly

       D(P,R,R) = -a det P,       a=d/3.

The mixed area formula yields, for every virtual support L,

       V(F,F,E,L) = -a V(E,E,E,L).                 (2.1)

In particular V(E,E,F,F)=-a W. Denote by Phi the formal linear combination of mixed-volume degree-two products F²+a E²; the notation is only shorthand for the bilinear pairing
Q(A B,C D)=V(A,B,C,D), extended by real linearity. Equation (2.1) says that Phi is primitive relative to E: Q(Phi,E L)=0 for every L.

The Bernig–Kotrbatý–Wannerer mixed Hodge–Riemann theorem (arXiv:2312.12294, [paper](https://arxiv.org/abs/2312.12294), geometric theorem in §1.1 and Corollary 6.17) in dimension 4 and degree 2 states: for any finite real linear combination of products of smooth positive-curvature supports, if Q(Phi,E L)=0 for all convex L and E is smooth positive-curvature, then Q(Phi,Phi)>=0; its equality condition is that Q(Phi,L²)=0 for all convex L. A smooth virtual support is a difference of two smooth positive-curvature supports, by adding a sufficiently large ball, so the theorem applies to these formal products as well. If E is smooth, this immediately gives

       Q(Phi,Phi)=W(b-a²)>=0.

It is not legitimate to apply the smooth theorem directly to arbitrary C² E, nor to approximate the primitive equation by merely taking a limit of inequalities with an uncontrolled residual. The following correction argument handles precisely that issue.

### 2.1 Exact primitive approximation at C² regularity

Choose smooth E_j,F_j of the same parity converging in C², with E_j positive and P_j=Q_Ej>0, R_j=Q_Fj. Let
f_j = D(P_j,R_j,R_j)+a det P_j, an even smooth function tending uniformly to zero.

For a smooth even positive gauge H, define the Hilbert–Brunn–Minkowski operator on w by

       L_H w = D(Q_H,Q_H,Q_(Hw))/det Q_H - w.

It is self-adjoint in the finite measure dmu_H=(H det Q_H/4) dω. We use the uniform even spectral gap of Kolesnikov–Milman, *Local L^p-Brunn–Minkowski inequalities for p<1*, [arXiv:1711.01089](https://arxiv.org/abs/1711.01089), §1.3, (1.7), Corollary 5.4 and §§6.1–6.2: on even functions the spectrum of -L_H consists of the simple constant eigenvalue 0 and eigenvalues at least 1+delta_n for a positive dimensional constant delta_n. (Their local p<1 theorem is sufficient, not the conjectural p=0 estimate.) Thus I+L_H has a bounded inverse on the even subspace, norm at most max(1,1/delta_n). Smooth right-hand sides give smooth solutions by classical elliptic regularity.

Solve
       (I+L_Ej) w_j = -f_j/det P_j,   u_j=E_j w_j.
Then u_j is even smooth, ||u_j||_(L²(dω))→0, because E_j and det P_j are uniformly bounded above and below by positive constants. Equivalently
       D(P_j,P_j,Q_uj)=-f_j.
Consequently Phi_j=F_j²+a E_j²+E_j u_j is **exactly primitive** relative to E_j. By Hodge–Riemann Q(Phi_j,Phi_j)>=0.

All cross terms of E_j u_j with F_j²+a E_j² tend to zero by the mixed area formula, C² convergence, and the L² bound on u_j; for example Q(F_j²,E_j u_j)=1/4 ∫u_j D(P_j,R_j,R_j). The quadratic correction term is Q(E_j u_j,E_j u_j)=1/4 ∫u_j D(P_j,P_j,Q_uj)=−1/4 ∫u_j f_j→0. Therefore Q(Phi_j,Phi_j)→W(b-a²), proving b>=a² without any additional derivatives of E or F.

### 2.2 Strictness without an unproved equality-continuity step

Suppose b=a². For every smooth even positive-curvature support L, correct L² analogously: solve D(P_j,P_j,Q_vj)=−D(P_j,Q_L,Q_L) in the even subspace by the same inverse. Then Psi_j=L²+E_j v_j is primitive, and the L² norm of v_j is uniformly bounded because the right-hand sides are uniformly bounded. Q(Psi_j,Psi_j) is nonnegative and uniformly bounded, by the mixed area identity (linear cross and quadratic correction terms are controlled by L² and the bounded right-hand side). The positive semidefinite bilinear pairing on the primitive real span yields Cauchy–Schwarz:
       |Q(Phi_j,Psi_j)|² <= Q(Phi_j,Phi_j) Q(Psi_j,Psi_j) →0.
Primitivity makes Q(Phi_j,E_j v_j)=0 exactly, hence the left cross pairing is Q(Phi_j,L²), which tends to Q(Phi,L²). Thus Q(Phi,L²)=0 for every smooth even positive-curvature L, and by uniform approximation of symmetric convex supports (rotation smoothing plus a small ball), for every centrally symmetric compact convex L, including lower-dimensional ones.

Take L a round disk in any two-plane W0⊂R^4. Fubini, or the coefficient of t² in vol(K+t L), gives
       V(A,B,L,L)=area(L)/6 * V_2(A|W0^perp,B|W0^perp)
for all convex A,B; by polarization it also holds for virtual supports. For completeness the leading term in vol(K+t L) as t→∞ is t² area(L) area(K|W0^perp): integrate the two-dimensional sections parallel to W0, each nonempty compact section has rescaled area tending to area(L), with a uniform bounded integrand on the projected compact domain. The degree-two coefficient is 6 V(K,K,L,L). Hence the vanishing cross pairing implies that in every two-plane V_2(F,F)=-a V_2(E,E) after restriction of supports. The parity mixed term V_2(E,F)=0, so E+F has projected area (1-a) times that of E in *every* two-plane.

Now restrict the supports to an arbitrary three-dimensional linear subspace U0. They remain C² with positive radii, and every hyperplane projection of that three-dimensional pair has area ratio 1-a. Cauchy's projection formula and injectivity of the cosine transform on even measures in dimension three imply at every u in its sphere that det(Q_F|_(U0∩u^perp))/det(Q_E|_(U0∩u^perp))=-a. Fix u∈S³ and choose U0=span(u,T0) for each two-dimensional T0⊂u^perp. Thus for every two-plane restriction at u the relative determinant is -a. Taking T0 spanned by each pair of generalized eigenvectors (P-orthonormal vectors for R relative to P) gives xy=xz=yz=-a for the three real eigenvalues of S. Multiplying, (xyz)²=-a³<0, impossible. Therefore b>a². This argument uses positivity only and does not rely on an equality statement for nonsmooth Hodge classes.

### 2.3 Upper bound and convex endpoint

By P±R>0, 0<r<1; a>0 excludes r=0. Rescale F to F'=F/r, and set a'=a/r², d'=3a', b'=b/r⁴. Then E±F' are convex supports: their support Hessians are semidefinite, which suffices by the homogeneous convexity criterion, or by limits E±t F' with t<1. The width is 2E>0, so they are full-dimensional. The exact even area density of E+F' is (1-d') det P, and its total area is positive. Thus d'<1.

For K=E+F', Alexandrov–Fenchel for the fixed convex slots K,K gives the quadratic form inequality
       V(K,K,E,E) V(K,K,F',F') <= V(K,K,E,F')².
For virtual F' this follows by applying AF to E and E+tF' for any sufficiently small t≠0 and expanding/cancelling. By parity and (2.1), the three mixed volumes divided by W are 1-a', b'-a', and -2a' respectively. Hence

       (1-a')(b'-a') <= 4a'²,
       b' <= a'(1+3a')/(1-a') < 3a'=d'.

The strict final inequality is exactly a'>0 and 3a'<1. Scaling back gives b<=a r² (r²+3a)/(r²-a)<d r², as stated. This supplements A96's asymmetry bound with an independent restriction on the fourth mixed-volume coefficient of the entire convex interpolation polynomial vol(E+tF)/W=1-6a t²+b t⁴.

## 3. Spectral rigidity for constant determinant/trace dependence

Assume det S=-k tau, tau=tr S, for a real constant k. The mixed area formula gives
       b W=1/4 ∫F det P det S = -3k V(E,E,F,F) = 3ka W.
Here D(P,P,R)=(det P) tau/3. Consequently k=b/d>0 by §2, and k<r² by the upper bound. In particular k is neither arbitrary nor allowed to be negative.

The characteristic polynomial is
       p_u(t)=t³-tau t²-d t+k tau.
At c=sqrt(k)>0, p_u(c)=c(k-d), independent of u. If k≠d, no eigenvalue can equal c. But the total relative-curvature spectrum is the whole interval [-r,r], by the no-gap theorem of [Agent 5](relative-curvature-spectrum-agent5.md) and antipodal parity. In detail the ordered eigenvalue ranges are intervals; a gap between adjacent ranges would make Q_(F-cE) everywhere invertible with both positive and negative eigenvalues. At the maximum of any linear height of grad(F-cE), invertibility forces the height direction to be parallel to the sphere normal, and the second-order height test then forces a semidefinite Hessian, a contradiction. This height test needs only C² h (integrate the first derivative along a great circle). Since 0<c<r, the absence of c is impossible. Thus k=d.

For k=d the characteristic polynomial factors identically as
       p_u(t)=(t²-d)(t-tau).
The fixed nonzero eigenvalue sqrt(d) at every direction contradicts §1. Therefore no real constant k can occur for a noncentral exact smooth n=4 candidate. The same proof would treat any fixed proportionality det S=k tau after changing the sign convention for k. Note that neither (2.1) nor parity alone asserts this additional proportionality; the unrestricted branch where det S and tau are not proportional remains open.

## 4. A useful quantitative projection inequality

For any smooth even positive-curvature L, let v solve D(P,P,Q_v)=-D(P,Q_L,Q_L), in the even subspace. At C² E use smooth approximation if desired, rather than assuming a smooth v exists. For E smooth, Hodge–Riemann on Phi and Psi=L²+Ev gives

       |V(F,F,L,L)+a V(E,E,L,L)|²
       <= W(b-a²) [V(L,L,L,L) - V(E,E,v,v)].

Indeed Q(Phi,Ev)=0 and Q(Psi,Psi)=V(L⁴)-V(E²,v²), by the defining equation. This yields a computable family of constraints on the 2-plane area residual through smooth approximations to disks. It is an inequality rather than a claimed quantitative contradiction; no uniform lower bound on the right-hand factor has been assumed.

## 5. Complex elliptic ground-state identities

This auxiliary approach uses only C². Define L_A h=D(P,P,Q_h), L_B h=D(P,R,Q_h), with real symmetric divergence-free coefficient tensors
       A=cof P/3,
       B=(det P)/6 * P^(-1/2)(tau I-S)P^(-1/2).
Divergence-free holds for mixed cofactor tensors of support Hessians by Codazzi symmetry, and at C² by C² smoothing and passage in distributions. Thus L_A and L_B have divergence form plus zeroth-order trace potential. Write c=sqrt(a), C=A-i B/c, H=E+iF/c (the real part E>0). The exact density gives L_A E=det P, L_B E=L_A F, and L_B F=-a det P. Hence L H=0 for L=L_A-i L_B/c, and L ell=0 for every real linear support ell.

The product rule, valid weakly at C², yields
       div[ H² C grad(ell/H) ]=0.
Test with conjugate ell/H and integrate on the sphere. The exact energy identity is
       ∫ Re(H² C)[grad(ell/H), conjugate grad(ell/H)] = 0.
Here the real part of the complex matrix pairing is the pairing with its real symmetric part; no positivity is imposed on the imaginary part. This holds for every linear ell and independently for every linear translation added to F. Normalizing the coefficient by A, its real relative eigenvalues are E²[1-v²/a+v(tau-s_i)/a], v=F/E.

The real part cannot be positive semidefinite everywhere: at a zero of odd F, it is E² A>0; choose a linear ell with ell(u)=0 and nonzero tangent gradient there. Continuity would then give strictly positive integral. Thus some direction and i have v²-v(tau-s_i)>a. In particular p²+2rp>a, p=max|F/E| for any translate. This last pointwise sign obstruction is also compatible with elementary support-quotient maximum tests and is not asserted to improve the earlier sharp spectral bounds. The integral identity, rather than its weak sign corollary, is the potentially useful new tool.

## Verification and next obligation

Eight universally quantified scalar arithmetic lemmas over a linearly ordered commutative ring are checked in [SchneiderPrimitive26.lean](../sims/SchneiderPrimitive26.lean) with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. They cover the primitive square, quartic upper/lower implications, characteristic evaluation/factorization, three-pair contradiction and auxiliary real coefficient bound. Geometry, the external Hodge–Riemann theorem, the even spectral-gap theorem, elliptic correction and mixed volume/area arguments remain analytic. The source of the mixed Hodge theorem is classical published/preprint mathematics, not claimed as our theorem. A scoped search did not identify this specific application; independent proof and priority review remain pending. A8's rank theorem and A5's spectral overlap are credited dependencies, not repeated claims.

Main next obligation: either force a further relation between det S and tau from the primitive mixed-volume class and the Codazzi equations, or produce a genuinely non-proportional smooth pair with Q_E>0. The exact positivity b>a² and the C² global maximum-rank extension must be preserved in evaluating that route.
