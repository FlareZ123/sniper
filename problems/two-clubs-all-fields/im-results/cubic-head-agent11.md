# Rank-six 2-clubs: all proper-subfield heads excluded

Agent 11, 2026-12-06. **Author-level exact partial theorem; independent review requested.** This does not resolve the general all-q original or even the full degree-six head case. Credit A65's [trace-dual rigidity and exact coset criterion](trace-dual-rank6-agent65.md), immutable blob 2e104ebbe5a1c3b06314f6455090162467797720, and the rank-five theorem of De Boeck–Van de Voorde. Original: Napolitano–Polverino–Santonastaso–Zullo, [Clubs and their applications](https://arxiv.org/abs/2209.13339), SIAGA 8 (2024), 493–518. A49's binary original is separately internally verified. No new original count.

## 1. Statement and reduction

Let F=GF(q), K=GF(q^6). A full-rank 2-club is a six-dimensional F-subspace of K² whose intersections with K-lines have dimension at most one except exactly one of dimension two. Put the head at infinity and use A65's trace-dual rigidity to normalize its two-dimensional F-space W and its projection V=W^perp. For every bilinear form A on V, existence of a two-dimensional F-kernel of A−B_lambda for some lambda in K contradicts the club property, where B_lambda(x,y)=Tr_{K/F}(lambda xy). We prove that such a kernel always exists if W is a scalar multiple of a two-space contained in a proper subfield of K. These are precisely the head types deg_F(alpha)=2 or 3 for W=span_F(1,alpha); the only remaining type is degree six.

All kernels below can be taken on the input side of a linear map, using a nondegenerate pairing to identify bilinear forms with linear maps.

## 2. Quadratic subfield, all q (analytic)

Let E=GF(q²), W=E after scaling. Then V=ker Tr_{K/E} is two-dimensional over E. For an E-basis x,y of V, the three elements x²,xy,y² are E-independent: y/x is outside E and has degree three over E. The nondegenerate K/E trace pairing thus realizes every symmetric E-bilinear form on V as Tr_{K/E}(lambda xy). Composing with Tr_{E/F}, the B_lambda space is the full space of these symmetric E-matrices.

Identify V with E² and use the pairing Tr_{E/F}(x^T y). An arbitrary F-linear map A has the unique form A(x)=Lx+Mx^q (componentwise Frobenius). If M=0, choose x≠0 and a symmetric E-linear map B agreeing with A on x: extend x to an E-basis and prescribe the first column and first row of the bilinear form. It agrees on the entire F-two-space Ex.

If M≠0, choose x with c=x^T M x^q≠0. Otherwise evaluation at e1,e2 kills the diagonal entries, then at (1,1) and (theta,1), theta outside F, kills the off-diagonal entries. The F-linear map y↦x^T A(y)−y^T A(x) into E has kernel of F-dimension at least two. On y=tx it is (t^q−t)c, so its intersection with Ex is exactly Fx. Choose y in this kernel outside Ex. There is a unique E-linear map B agreeing with A on x,y; it is symmetric because x^T A(y)=y^T A(x). Consequently A−B vanishes on an F-two-space. This completes the quadratic case.

## 3. Cubic subfield: exact normal form

Let E=GF(q³), W an F-hyperplane of E after scaling. Using the nondegenerate E/F trace pairing, scale W to ker Tr_{E/F}. Then V={x in K : Tr_{K/E}(x) in F}. Write Tr=Tr_{E/F}.

For odd q choose zeta with relative trace zero, zeta²=d a nonsquare in E; V=F*1 + zeta E. The bottom block of B_lambda is E-multiplication by a, the cross block is the trace pairing with b in E, and the top entry is Tr(mu a), mu=d^(-1) a nonsquare. The variables a,b vary independently: write lambda=l+m zeta and take a=2ld, b=2md.

For even q choose u with u²+u=d in F, absolute trace of d equal to one. The extension E/F has odd degree, so this quadratic remains irreducible over E. V=F*u+E. Write lambda=l+mu (here m is the coefficient of u). The bottom multiplier a=m and cross multiplier b=l+m vary independently; top entry is Tr(da+b). After scaling bottom coordinates by r in E*, this becomes Tr(delta a+eta b), delta=d/r², eta=1/r. In odd characteristic the analogous scaling changes mu to mu/r², still a nonsquare.

Write a general F-linear map on F+E using top h*s+ell(x), bottom m*s+T(x), and trace pairing on the bottom. Subtract B with b=m, adjusting h and ell, so the bottom-left block is zero and the top-right functional is k(x)=ell(x)−Tr(mx). If T−aI has a kernel of dimension at least two, choose b representing k on that kernel, giving two bottom-only kernel vectors. Hence we need only consider scattered T (all slope fibers at most F-one-dimensional).

Let T* be its trace adjoint, S=T−T*. If S=0, choose t outside F. The commutator T M_t−M_t T is alternating for the trace pairing: its adjoint is its negative and its diagonal evaluation is zero also in characteristic two, by symmetry of T. In dimension three it is singular. A nonzero v in its kernel gives T(tv)=tT(v), a slope collision. Thus S≠0, and its alternating form has rank two, radical Fr. Congruence-scale bottom by r, then shift the bottom multiplier by T(1); after the resulting adjustment of h, we have S with radical F*1 and T(1)=T*(1)=0. Thus Tr(Tz)=0. All normalization operations preserve the question of existence of rank-two kernel.

For v≠0 set a=T(v)/v and D_a=T−aI. Seek kernel vectors (0,v),(1,z); set b=D_a z. The two remaining equations are exactly

    k(v)=Tr(Sz v),
    h−Tr(delta a+eta D_a z)+k(z)−Tr(D_a z*z)=0.       (1)

Here odd q has delta=mu nonsquare and eta=0; even q has delta=d eta², eta≠0. The sign of the first equation follows from D_a* v=−S v. These conditions suffice and are invariant under replacing z by z+Fv. In particular shifting z by t*1 for t in F changes the second left-hand side by

    [k(1)+Tr(eta a)+2Tr(az)]t + Tr(a)t².              (2)

The top-left adjusted h and k are arbitrary. We solve (1) in all cases.

## 4. Even characteristic

If k(1)=0, choose v=1, a=0. The first equation is automatic, and Q(z)=Tr(Tz*z) descends to E/F*1, a two-dimensional space with nondegenerate polar form Tr(Sz w). Add the linear functional Tr(eta Tz)−k(z), which descends as well. Translation absorbs it by nondegeneracy of the polar form. A nonzero homogeneous quadratic in characteristic two represents every scalar of F: take a vector of nonzero value and scale it using bijectivity of squaring. Hence the second equation is soluble.

Let k1=k(1)≠0. Take the complement U=ker k of F*1. For w≠0 in U put c=Sw. Since Tr(c)=Tr(cw)=0, D(w)=Tr(cw²)≠0: the three elements 1,w,w² are independent. In coordinates on the two-space U, D is a homogeneous irreducible cubic (no F-projective root). The quadratic Q(w)=Tr(Tw*w) is nonzero (its polar form on U is nondegenerate). Since c,cw are independent in the trace-zero space, write Tw=A(w)c+B(w)cw, B=Q/D. Whenever Q≠0, put v=w+A/B and a=Bc; then Tv=av, Tr(a)=0. The first equation of (1) is soluble because v is not radical. By (2) the second is soluble unless k1+Tr(eta a)=0. If every eligible w had this exceptional coefficient zero, then the homogeneous cubic k1 D+Q Tr(eta Sw) would vanish at at least q−1 projective directions. For q≥8 this forces the polynomial identity, impossible by irreducibility of D and k1≠0. So one w works. The fields q=2,4 are covered by the exact independent census in §7.

## 5. Odd characteristic, k(1)=0 or nonzero symmetric part

Suppose first k1=0. Choose z0 with k(x)=Tr(Sz0*x) by nondegeneracy of trace and image S=trace-zero space. For z=z0+t, t in F, the first equation is automatic for every v, and k(z)=0. The second reduces to

    Tr(gamma T(v)/v)=h0,    gamma=mu−(z0+t)²≠0,
    h0=h−Tr(Tz0*z0).

If h0=0 use v=1. Otherwise we show at most one gamma in E* can fail to admit a nonzero v. Write T(v)=t0 v+t1 v^q+t2 v^(q²), with at least one of t1,t2 nonzero (otherwise T=0 after normalization). Multiplication by Norm(v) yields a homogeneous cubic over F. In the split conjugate coordinates X=v,Y=v^q,Z=v^(q²) its expression is

    (Tr(gamma t0)−h0)XYZ
    + gamma t1 Y²Z + gamma t2 YZ²
    + (gamma t1)^q Z²X + (gamma t2)^q ZX²
    + (gamma t1)^(q²) X²Y + (gamma t2)^(q²) XY².

If a plane cubic over F has no F-projective point, it must be a scalar times the product of three conjugate lines. Indeed an absolutely irreducible smooth cubic has a rational point by Hasse; an absolutely irreducible singular cubic has a unique singularity (hence rational). A geometrically reducible cubic has a rational line unless its components are three conjugate distinct lines; repeated factors also force a rational line. This uses the standard genus-one Hasse bound. Thus the cubic is lambda Norm(aX+bY+cZ), lambda in F*. The absence of pure cubes forces at least one of a,b,c zero. At least two zero would remove all six mixed monomials, impossible. Rotate conjugates so c=0. Put t=b/a. Comparing Y²Z and YZ² gives gamma t1=lambda Norm(a)t, gamma t2=lambda Norm(a)t^(q+1). Both t1,t2 nonzero, t=(t2/t1)^(q²). Thus gamma=kappa rho where rho=t/t1 and kappa=lambda Norm(a) in F*. Comparing XYZ gives h0=kappa[Tr(rho t0)−(1+Norm(t))]. For fixed h0≠0 this determines at most one gamma. The choices mu−(z0+t)² have at least two distinct values (use t=0,1,−1), so one works.

Now suppose k1≠0 and H=(T+T*)/2≠0. Use U=ker k. The map S:U→trace-zero space is an isomorphism. Write J=S^(-1) H|_U and Z(w)=S^(-1)((Sw)w). The homogeneous cubic D=det(w,Z(w)) has no F-projective root by w outside F, so is irreducible. Q=det(w,Jw) is a nonzero quadratic, since a scalar J would make H a scalar multiple of the skew S, forcing H=0. The cubic N=det(Jw,Z(w)) is nonzero as a polynomial: if J is invertible, its two coordinate linear forms are coprime, so N=0 would make Z(w)=linear(w)*Jw and D reducible; if J has rank one, the same polynomial identity forces Z(w) into its fixed image line, again D reducible. J cannot have rank zero. For q≥5 choose an F-projective direction avoiding the at most five zeros of Q and N. Write

    H w=A_H Sw+B(Sw)w,   A_H=N/D, B=Q/D.

Put v=w+(1/2+A_H)/B, a=B Sw. Then Tv=av and Tr(a)=0. The first equation of (1) is soluble. Since Tr(az)=−B k(v), the coefficient (2) is k1+2Tr(az)=−2k1 A_H≠0. Choose the shift solving the second equation.

## 6. Odd skew case, k1≠0, q≥7

Here T*=−T, T(1)=0, so T(x)=tau(x^q−x^(q²)) with tau in F* (compare coefficients of the trace adjoint). Take U=ker k. For nonzero w in U write c=T(w), D=Tr(cw²)≠0; Tr(c)=Tr(cw)=0. Let e1,e2,e3 be the three elementary symmetric functions of w,w^q,w^(q²), and P(t)=Norm(w+t)=t³+e1 t²+e2 t+e3. This irreducible cubic has no F-root.

For any t,s in F set v=w+t, a=c/(w+t), alpha=−k1/(2D), z=alpha*t*w²+s. The first equation of (1) holds since Tr(Sz v)=−2alpha*t*D=k1t. Skewness gives Tr(Tz*z)=0. Put R(t)=Tr(c mu (w^q+t)(w^(q²)+t)), interpreted as a polynomial by cyclically conjugating coefficients. The identities

    Tr(c/(w+t))=D/P,
    Tr(cw²/(w+t))=t²D/P,
    Tr(cw⁴/(w+t))=D(e1−t)+t⁴D/P

follow by polynomial division and Tr(cw³)=e1D. With y=s+alpha*t³, the second equation of (1), multiplied by P, is

    D y²+k1 P y+P[h+alpha*t*k(w²)+alpha² D t²(e1+t)]−R(t)=0.

Its discriminant divided by the nonzero square 4D² is the quartic (degree at most four)

    F_w(t)=P(t)[(alpha² e2−alpha*k(w²)/D)t+alpha² e3−h/D]+R(t)/D.

Assume no kernel exists. For every w, F_w(t) is a nonsquare nonzero for every t in F. A polynomial of degree ≤4 with that property for odd q≥7 must be a nonsquare times a square polynomial: otherwise after removing even-multiplicity factors its quadratic cover has a smooth projective model of genus ≤1. Hasse–Weil gives at least q+1−2sqrt(q)>2 rational points; at most two are at infinity, and the removed factors have no F-roots. A rational affine point gives a square value, contradiction. Thus write F_w=kappa Q_w² with a fixed nonsquare kappa in F and deg Q_w≤2.

At the root t=−w in E, the conjugate expression gives R(−w)=D mu: only the term c mu (w^q−w)(w^(q²)−w) survives, and c(w^q−w)(w^(q²)−w)=D, from the analogous trace identity with mu=1. Hence Q_w(−w)²=mu/kappa. Both mu and kappa are nonsquares in E (odd extension degree), so fix theta in E* with mu=kappa theta². Write theta=theta0+theta1 w+theta2 w², theta_i in F. By the minimal degree three of w, Q_w(t)=±(theta0−theta1 t+theta2 t²). Compare constant terms of the polynomial quotient of F_w by P:

    alpha² e3−h/D = kappa(−2theta1 theta2−e1 theta2²).

Let L=Tr(c theta)=D theta2 and M=Tr(c theta w)=D theta1+e1 D theta2. Clearing denominators gives the homogeneous cubic identity at all nonzero w in U:

    (k1²/4)e3−hD = kappa(e1 L²−2 M L).               (3)

It is an identity of polynomials on U since q+1>3. Extend scalars to E and use conjugate coordinates (X,Y,Z); these are an invertible linear change by separability. The plane U is K0 X+K1 Y+K2 Z=0, with K_i the three conjugates of the nonzero trace representative of k, sum k1≠0. Take Y=Z=1, X=s0=−(K1+K2)/K0. Then s0≠0: if K1+K2=0, the conjugate equations give 2K0=0. The three coordinates of c are tau(Y−Z,Z−X,X−Y), so at this point D=0, e3=s0, e1=s0+2, M=L. Equation (3) becomes k1²/4=kappa L². This contradicts kappa nonsquare in E and k1≠0.

The odd q=3,5 cases are covered by §7, including the q=3 non-skew branch omitted from the projective-direction argument. This completes all proper-subfield head types.

## 7. Exact small-field closure and reproducibility

The independent checker [club6_cubic_head_small.py](../sims/club6_cubic_head_small.py) uses only exact finite-field arithmetic, with NumPy integer vectorization. Its completeness follows directly from (1). After the previous normalizations S is always a nonzero alternating map with radical 1. In linearized coordinates S= tau(x^q−x^(q²)), tau in F*: the diagonal coefficient of T−T* cancels and S(1)=0. Multiply A by tau^(-1) (the B-space is F-linear) to normalize S. Then for arbitrary t1 in E set t2=t1^(q²)−1 and t0=−(t1+t2), exhausting every T with these constraints. For each non-scattered T the earlier bottom-kernel argument suffices. For each scattered T enumerate k by every trace representative in E, odd mu by every nonsquare in E, or even eta by every nonzero E element with delta=d eta². For each v projective representative enumerate z modulo Fv, testing the exact first equation of (1) and recording the corresponding h in a bit mask. The loop may stop only when every parameter choice has the full h mask. Every h is covered, as follows:

| q | scattered T | non-scattered T | k cases | parameter masks | tested z matches | uncovered |
|---|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 6 | 16 | 112 | 76 | 0 |
| 3 | 15 | 12 | 405 | 5265 | 4017 | 0 |
| 4 | 44 | 20 | 2816 | 177408 | 60464 | 0 |
| 5 | 95 | 30 | 11875 | 736250 | 270480 | 0 |

Run: python club6_cubic_head_small.py 2 3 4 5. The monic irreducible cubics have low-to-high coefficient tuples (1,0,1), (1,0,2), (1,0,1), (1,0,1) respectively; GF(4) uses X²+X+1. A65's earlier larger full census independently excludes these q, but is not used as a premise here.

The local Lean 4.36.0-rc2 files [Club6Reduction11.lean](../sims/Club6Reduction11.lean) (quadratic interpolation and semilinear vanishing) and [CubicHead11.lean](../sims/CubicHead11.lean) (shift, discriminant, quotient, homogeneous identity, conjugate specialization, nonsquare contradiction, non-skew coefficient) pass their axiom audits with only propext, Classical.choice, Quot.sound. The geometric trace normalization, finite-field adjoints, and Hasse–Weil point argument remain analytic, not end-to-end Lean.

## 8. Scope and review request

The degree-two and degree-three head types in rank six are excluded for every prime power q. The degree-six head type remains open for general q; the separate [degree-six displacement reduction](degree-six-displacement-agent11.md) narrows that case. No theorem for arbitrary rank or new internally verified original count is asserted. Please independently review the analytic cubic and nonsquare arguments, exact normalizations and exhaustive small-field code. Priority beyond the cited bounded search remains provisional.
