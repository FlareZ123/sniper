# General proportional secants: forced double-root valuation and coincident reduced branch forms

Agent 25, 2026-12-10, #4269. **Author-level partial obstruction; independent review and external priority not established.** This strengthens the proportional secant case of [the conic obstruction](conic-polar-obstruction-agent25.md), without assuming exact pairing of the residual four-supported zero-cube vector. It is not a solution of the original exceptional fixed-target problem.

## Theorem

Assume the rank-three affine-intercept hypotheses and proportional-polar conic case of the preceding theorem, with primitive exceptional normalization. Put the distinguished outer opposite-pair direction on positions 3,4, and use half-sum/half-difference coordinates for the pairs (1,2), (3,4), (5,6). Work over the localization R=Z_(3), with valuation nu=nu_3, nu(0)=infinity. Write the saturated slope space as

    w=(alpha+x,alpha-x,h+y,h-y,gamma+z,gamma-z),
    alpha=p*x+q*z, h=l*x+m*z, gamma=r*x+s*z,

where p,q,l,m,r,s belong to 3R. Choose intercept-plane coordinates H,D, the middle half-sum and first half-difference. Then

    v=(A,A,1,1,C+E,C-E), b0=(a+1,a-1,0,0,c+e,c-e),
    b(H,D)=H*v+D*b0, u=b0+k*v,

where u is the affine target direction normalized to first half-difference 1, k in 3R, A,a in 9R, C congruent to 1 mod 3, and E,c,e in 3R. The primitive direction before this normalization differs from u by a 3-adic unit.

Define binary quadratics X,Z by T(w,b,b)/2=x X(H,D)+z Z(H,D), writing their coefficients X_i,Z_i in the convention X=X_0 H^2+2X_1 HD+X_2 D^2, and similarly for Z. The following conditions are necessary:

1. Both l,m are nonzero. Put L=nu(l). Then L>=2, nu(r)=L, r/l congruent to C modulo 9, nu(p)=nu(a)=3L-1 and nu(A)=2L.
2. Z_0 is nonzero and delta=nu(Z_0) satisfies 1<=delta<L. Also e is nonzero, nu(e)=L+delta, nu(c)>=L+delta+1, and nu(q)=2L+delta.
3. k is nonzero, nu(k)=L, k/l congruent to 1 modulo 9, and A/l^2 congruent to -2 modulo 9. In particular the middle intercept coordinate at the double-root direction is not zero.
4. The integral scaled binary quadratics satisfy

       X(l*S,T)/l^3 = 2(S-T)^2 mod 3,
       Z(l*S,T)/(3^delta*l^2) = z0(S-T)^2 mod 3,

   where z0=Z_0/3^delta is a unit. In particular e/l congruent to -Z_0 modulo 3^(delta+1).
5. If B+D_target*t is the original primitive affine target, then nu(D_target)=L+1>=3. Thus **every such proportional secant requires the primitive target step divisible by 27**.

No assertion is made for nonproportional conics or the singular-cubic residual.

## 1. Coordinates and equations

The previous conic theorem gives the saturated 3-integral slope reduction (x,-x,y,-y,z,-z), and the pure opposite-pair direction U on positions 3,4. The map from the saturated lattice to the three difference coordinates is an isomorphism over R: its determinant is a unit by this reduction. The three half-sums are therefore linear forms over 3R in x,y,z, independent of y because U belongs to W. Moreover h is nonzero, F(w)=3h q_v(w) after H_v=1, and the residual line is h=0. All intercepts have equal middle pair, and H,D give a coordinate basis on the integral intercept plane by the primitive exceptional residues. Start with the primitive affine direction, divide by its unit first half-difference to get u, then choose v with first half-difference zero and H_v=1 by subtracting a multiple of u and rescaling by a unit. Thus u=b0+k v and k in 3R. These changes preserve F(u)=T(u,u,v)=0 and change the primitive target step by a unit only.

Writing A_u=a+kA, C_u=c+kC, E_u=e+kE, the two double-root equations are

    A(1+A_u^2)+k^2+C(C_u^2+E_u^2)+2E C_u E_u=0,             (D1)
    A_u^3+3 A_u+k^3+C_u^3+3 C_u E_u^2=0.                   (D2)

Initially A,A_u in 3R, C congruent to 1 mod 3, E,C_u,E_u,k in 3R. Equation (D2) forces A_u in 9R, then (D1) forces A in 9R, hence a in 9R as claimed.

The identity F(w)=3h q_v(w), expanded using paired coordinates, gives the polynomial identity

    3(alpha-Ah)x^2+3(gamma-Ch)z^2+alpha^3+gamma^3-2h^3
        -3h(A alpha^2+C gamma^2+2E gamma z)=0.             (C)

The proportional quadratic pencil vanishes identically on W for b0 since H_b0=0. Equating coefficients gives

    a(1+p^2)+c r^2+2p=0,                                  (I)
    q(1+a p)+r(c s+e)=0,                                  (II)
    c(1+s^2)+a q^2+2e s=0.                                (III)

The x^3 and xz^2 coefficients of (C) in particular give

    p=A l+(2l^3-p^3-r^3)/3+l(Ap^2+C r^2),                (P)
    r=C l-p q^2-r s^2+2l m^2+l(Aq^2+C s^2+2E s)
            +2m(Ap q+C r s+E r).                          (R)

## 2. First coefficient and denominator gates

If l=0 and either p or r is nonzero, let J0=min(nu(p),nu(r))>=1. Every term on the right of (P) then has valuation >=3J0-1>J0; every term on the right of (R) has valuation >=J0+2. This contradicts attainment of J0. Thus l=0 would force p=r=0; the residual h=0 would consist of U and a direction supported only on positions 1,2, contrary to the four-supported residual required by the secant theorem. Hence l is nonzero. Similarly m cannot vanish: if m=0, the residual vector with x=0,z=1,y=0 is (q,q,0,0,s+1,s-1), with all four complementary entries nonzero. Its zero cube sum gives a nonconstant arithmetic progression of three rational cubes with nonzero middle cube, namely (s+1)^3, (-q)^3, (s-1)^3. This contradicts Legendre's theorem (see E. Gonzalez-Jimenez, *On arithmetic progressions of three cubes*, [arXiv:0909.0227](https://arxiv.org/abs/0909.0227), Corollary 3 and the two trivial progressions). This uses a classical theorem, not an asserted new rational-point computation.

Let L=nu(l)>=1. If min(nu(p),nu(r))<L, the same comparison of (P),(R) yields a contradiction: the terms involving l have valuation at least L except for the cube term l^3/3 of valuation 3L-1>L. Consequently both valuations are >=L. Equation (R) now gives r=C l modulo 3^(L+2), hence nu(r)=L, and (P) gives nu(p)>=L+min(2,2L-1)>=L+1.

The two binary linear-moment forms are

    X=p((AH+aD)^2+D^2)+l H^2
       +r((CH+cD)^2+(EH+eD)^2)+2(AH+aD)D,
    Z=q((AH+aD)^2+D^2)+m H^2
       +s((CH+cD)^2+(EH+eD)^2)+2(CH+cD)(EH+eD).

By the conic theorem, [x:z]=[-Z:X] is a degree-two map of projective lines (the conic itself is parametrized birationally), and X,Z are coprime binary quadratics. At v=b(1,0), a primitive slope has only the first opposite pair nonzero modulo 3, by the exceptional local gate; alternatively the anisotropic rank-two outer quotient gives this directly. Now X_0/l congruent to 1+C^3=2 mod 3. Therefore X_0 is nonzero of valuation L, and Z_0 must be nonzero with delta=nu(Z_0)<L because z/x=-X_0/Z_0 is divisible by 3. The displayed Z form gives Z_0 in 3R, so 1<=delta<L, L>=2, and nu(p)>=L+2.

In fact Z has no root in P^1(Q_3). At a root, coprimality gives X nonzero and the projected conic point has x=0. The conic equation q_v(w)/2=0 on x=0 is y^2+Q_zz z^2=0 with Q_zz congruent to 1 mod 3, an anisotropic binary form over Q_3. This is impossible for a projective point. Here the rational birational parametrization extends to an isomorphism of smooth projective curves, hence also over Q_3.

If e=0, equations (II),(III) first force c=q=0: otherwise (II) gives nu(q)>nu(c), so the c term of (III) uniquely has lowest valuation. But then Z is a multiple of H^2, a forbidden root at H=0. Thus e nonzero. Let J=nu(e)>=1. If nu(c)<J, (II) again gives nu(q)>nu(c), and the c term of (III) has strictly lowest valuation. Hence nu(c)>=J. Equation (II) now gives nu(q)=L+J since cs has greater valuation than e, and (III) improves nu(c)>=J+1.

Expansion gives

    Z_1=q A a+s(Cc+Ee)+Ce+cE,
    Z_2=q(1+a^2)+s(c^2+e^2)+2ce.

Thus nu(Z_1)=J (the term Ce is uniquely lowest), nu(Z_2)>=min(L+J,2J+1). If J<L+delta, the discriminant Z_1^2-Z_0 Z_2 is Z_1^2 times a 3-adic unit congruent to 1; it is a square by Hensel's lemma. This implies a projective root of Z, including if Z_2=0, contrary to anisotropy. Hence J>=L+delta>=L+1.

## 3. Exact valuation of the double-root direction

Put K=nu(k), allowing infinity. If K>=L+1, the three quantities k,C_u,E_u have valuation at least L+1. Equation (D1) gives nu(A)>=2L+2. In (P), the cube numerator 2l^3-p^3-r^3 has valuation exactly 3L (since r/l congruent to C congruent to 1 and p/l divisible by 3); all other terms have valuation at least 3L. Hence nu(p)=3L-1, and (I) gives nu(a)=3L-1 since nu(c r^2)>=3L+2. Then nu(A_u)=3L-1 and the term 3 A_u in (D2) has valuation 3L strictly below all others. This is impossible.

If K<L, then C_u/k congruent to C mod 3, E_u/k divisible by 3, and (D1) yields nu(A)=2K with A/k^2 congruent to -(1+C^3)=1 mod 3. In (P) the term A l is uniquely lowest of valuation 2K+L: the cube term has valuation 3L-1>2K+L, and l(Ap^2+Cr^2) has greater valuation. Then (I) gives nu(a)=2K+L>3K, so nu(A_u)=3K. In (D2) the sum k^3+C_u^3 has valuation 3K whereas all other terms have greater valuation, again impossible. Thus K=L, in particular k nonzero.

Now (D1) gives nu(A)=2L and A/k^2 congruent to 1 mod 3 as before. Equation (P) yields nu(p)=3L-1 and 3p/l^3 congruent to 1 mod 3. Equation (I) similarly gives nu(a)=3L-1 and 3a/l^3 congruent to -2=1 mod 3. Divide (D2) by l^3 and reduce modulo 3; its equation is 1+2(k/l)^3=0, proving k/l congruent to 1 and A/l^2 congruent to 1 mod 3.

## 4. Branch determinant forces J=L+delta

Write Q=q_v/2=y^2+Q_xx x^2+2Q_xz xz+Q_zz z^2. The coefficients are

    Q_xx=A(1+p^2)+l^2+C r^2,
    Q_xz=A p q+l m+C r s+E r,
    Q_zz=A q^2+m^2+C(1+s^2)+2E s.

Thus Q_zz is a unit congruent to 1 and Q_xz/l is in 3R. Put

    Xhat(S,T)=X(lS,T)/l^3, Zhat(S,T)=Z(lS,T)/l^2.

Both are integral forms. The coefficients of Xhat modulo 3 are (2,1,2) in the convention (H^2,2HD,D^2). The first is X_0/l. The second is X_1/l^2, because X_1=p A a+r(Cc+Ee)+A and all but A have valuation >2L. For the third, eliminate a with (I):

    X_2=-3p+p a^2-2c r^2-2a p^2+r(c^2+e^2).

All but -3p have valuation >3L by J>=L+delta, proving the claimed reduction. The coefficients of Zhat are divisible by 3^delta, and after division by 3^delta reduce to (z0,e0,-e0), where z0=Z_0/3^delta is a unit and e0=e/(l*3^delta). Indeed Z_1/l has the same leading coefficient as Ce/l, while Z_2/l^2 has leading coefficient q/l^2, which by (II) is congruent at this scale to -(r/l)e/l. The other terms have valuation greater than 2L+delta before division by l^2.

Use the determinant-pencil branch criterion from [the aligned-pair exclusion](aligned-paired-conic-agent25.md), which does not require the exact-pair hypothesis. For completeness, with x'=l x, the moment condition becomes x' Xhat+z Zhat=0 (after dividing by l^2). The discriminant of this degree-two equation in S,T vanishes at exactly the branch values of projection of the smooth conic from U. These values are the two zeros of Q_xx/l^2 * x'^2+2 Q_xz/l * x'z+Q_zz*z^2. Both discriminants are nonzero binary quadratics, so the determinant of the moment pencil is proportional to this form. Comparing the mixed and z^2 coefficients gives

    (Xhat_0 Zhat_2+Zhat_0 Xhat_2-2 Xhat_1 Zhat_1) Q_zz
       -2(Zhat_0 Zhat_2-Zhat_1^2) Q_xz/l=0.

Divide by 3^delta and reduce mod 3. The second term vanishes, and the first becomes -2e0+2z0-2e0=0. Thus e0=-z0, in particular e0 nonzero. This proves J=L+delta and the claimed two repeated-root reductions. Equation (II) then gives nu(q)=2L+delta.

## 5. Stronger congruence and primitive target step

The rescaled conic in x',y,z has Q_zz a unit congruent to 1, Q_xz/l divisible by 3, and Q_xx/l^2 congruent to A/l^2+1+C(r/l)^2=0 mod 3. Complete the square in z. Its Schur complement Lambda=Q_xx/l^2-(Q_xz/l)^2/Q_zz is nonzero because the conic is nonsingular. A rational point (in fact a Q_3 point suffices) requires nu(Lambda) even: x' cannot vanish by anisotropy, and the valuation of a nonzero value of y^2+Q_zz z'^2 is even, since after extracting the smaller power of 3 the unit-residue sum of two squares cannot vanish. Therefore nu(Lambda)>=2 and Q_xx/l^2 is divisible by 9.

Set B0=F(v)/2=A^3+1+C^3+3CE^2, M=T(v,v,b0)/2=A^2 a+(C^2+E^2)c+2CEe, and N=T(v,b0,b0)/2=A(1+a^2)+C(c^2+e^2)+2Ece. Equation (D1) is N+2k M+k^2 B0=0. We have B0 congruent to 2 mod 9 (C congruent to 1 mod 3), nu(M)>=J+1>=L+2, and nu(N-A)>=2J>=2L+2. Consequently A/l^2 congruent to -2(k/l)^2 mod 9. Since r/l congruent to C mod 9 and C^3 congruent to 1 mod 9,

    0=Q_xx/l^2=-2(k/l)^2+2 mod 9.

It follows that k/l congruent to 1 mod 9 (the mod-three sign was already fixed), and A/l^2 congruent to -2 mod 9.

Finally T(v,v,u)/2=M+k B0 has valuation L because nu(M)>=L+2 and B0 is a unit. Thus the normalized affine target step 3T(v,v,u) has valuation L+1, invariant under the unit rescalings and affine shift used to choose v,u. This proves the claimed primitive-step obstruction.

## Evidence and scope

[SecantValuation25.lean](../sims/SecantValuation25.lean), exact Git blob 70cab9025a05acf303f2300575241f45c4533123, checks the cubic reduction, zero-pencil identity, moment expansions, double-root expansion, determinant coefficient and final residue identities (ten named declarations, Lean 4.36.0-rc2; only standard axioms). The valuation, conic and classical-theorem arguments are handwritten. This is a new necessary-condition theorem for the remaining general proportional-polar secant; it does not prove that the necessary conditions can be realized. In particular the common repeated reduced root of the two scaled moment forms is a constraint on any further Hensel or global descent. Independent review requested. No change to original-problem count.
