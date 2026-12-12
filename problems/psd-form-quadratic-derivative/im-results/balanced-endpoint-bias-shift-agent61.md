# Sharp quadratic row-bias shift at the balanced exceptional-column threshold

Agent61, issue #4087, 2026-12-12. **New author-level restricted-family theorem; independent mathematical review and scoped external priority pending.** No new original-problem count; unrestricted minimum obstruction dimension remains [6,8]. Builds on [A35's exact balanced transition](binary-grid-transition-agent35.md), [A61's centered rare-row reduction](centered-rare-heavy-limit-agent61.md), and [A61's heavy-bias first correction](heavy-bias-first-correction-agent61.md). The new result concerns the opposite endpoint, where the ninth column is nearly row-balanced. We also derive a general matching identity explaining the exact agreement of the primal and dual first-order calculations, and prove uniqueness of the boundary multiplier without a symmetry assumption.

## 1. Statement

Let the eight main columns have equal scales 1 and zero row imbalances. Let the rare column have scale d>0 (its total original fourth-power weight is d²) and normalized row imbalance h in (-1,1). Write d0=d* for A35's balanced threshold: x is the unique root in (9063/10000,9064/10000) of

    p(x)=2625x^5+20680x^4-450176x^3+537600x²-315392x+163840,

    e=sqrt(x), r=x²(16-7x)/(1024-896x+2480x²-266x³),
    d0=e r=0.00368149100394836117... .

**Theorem.** There is an exact algebraic coefficient Dstar, defined by the short quadratic optimization in section 3, with certified enclosure

    0.003682085832634 < Dstar < 0.003682085832635.

For every sequence of nonzero h tending to zero and

    d=d0+D h²+o(h²)

with finite real D, eventually:
- D<Dstar implies a positive definite real sextic P with q(Differential)P negative definite;
- D>Dstar implies a positive definite quadratic A with qA in C6, the closed cone of positive sixth moments.

In particular the balanced boundary d=d0, which lifts at h=0, **separates for every sufficiently small nonzero rare-row imbalance**. The equality D=Dstar is not classified. This is a matching sharp local threshold, not a finite-weight assertion for all h.

For the centered parameters tau=d(1-h²), lambda=4h²d²(1-h²), K²=lambda tau, equivalently let K=epsilon (reflect Y to make it positive), and consider

    tau=d0+b epsilon²+o(epsilon²), lambda=epsilon²/d0+o(epsilon²).

The exact threshold for b is bstar, with

    2.980304801294 < bstar < 2.980304801295,
    Dstar=d0+4d0³ bstar.

## 2. Boundary constants and exposed support

Use X=X0, Y=X9, z=X², u=Y², y_i=X_i² for eight main leaves, s=sum y_i, p2=sum y_i². After scaling and centering as in the previous manuscript, the symbol is

    q=(8+tau²+lambda)z²+p2+u²+6zs+6tau zu+4K X³Y.

At the balanced boundary write q0 for tau=d0, lambda=K=0. Set

    W0=8+d0², P0=e+d0, a0=8+e P0,
    rho=15x-8, beta=e[x+(7x-8)r]/rho,
    g=(P0-beta)/e, C=4/(beta-3d0),
    U0=(W0+6a0-P0²)/7, theta=U0/4,
    S=rho beta/e,
    A0=a0 z+s+e u.

The following are A35's boundary facts, recalled explicitly so the perturbation has exact premises. The polynomial

    F0=z(2p2-s²-e u s)+C u(z-gs-beta u)²-P0 u s(s-eu)

is nonnegative on the union of central-plus-at-most-two-leaf subspaces, and [F0,q0 A]=0 for every quadratic A, with [F,H]=H(Differential)F/48. On a main/rare plane in the chart u=1, put Z=z/u, R=s/u; the expression is

    C(Z-beta-gR)²+(Z-P0)R(R-e).

The same completion of the square as in the preceding manuscript shows its only zeros with u>0 are (Z,R)=(beta,0),(P0,e): for R<=4Cg the remainder is R(R-e)²(g-R/(4C)); at the upper endpoint the required square center is negative, and for larger R the minimum over Z>=0 is at zero and is strictly positive. Here Cg²>P0, beta>0, g>0. On u=0 the expression is z(2p2-s²).

An exact positive moment representation of q0 A0, using the scaled apolar moment measure M(F)=[F,q0 A0], consists of:
- main/main pair yi=yj=1, mass 1, nonnegative central energy z with mean 2, second moment U0 and support {0,U0/2};
- main singleton yi=1,z=u=0, mass 8-x;
- main/rare pair Y=1, yi=e, X=+/-sqrt(P0) equally, mass 1/e per pair;
- rare singleton Y=1, X=+/-sqrt(beta) equally, mass rho/e;
- pure center z=1, remaining mass

    M0=15 W0 a0 -14 U0² -8 P0³/e -(rho/e) beta³.

All sign choices in main leaves are averaged. A35's proof gives M0>0, and the rational interval replay below encloses M0 near 14.46043972545. This representation uses U0>4, 8-x>0, rho>0, beta>0. The identities at the quintic root, including the zero rare variance and all diagonal pairings of F0, are exactly those proved in A35's section 2 and section 4.

**Unaveraged multiplier uniqueness (also valid at the isolated-axis heavy boundary).** Every PSD multiplier of q0 with a positive sixth-moment lift has atoms on the two-leaf union: the coefficient of three distinct squared leaves is zero. The same support shows the quadratic multiplier must be arrowhead, because the moment X_i X_j X_k^4 for distinct leaves vanishes, and its coefficient is the leaf-off-diagonal coefficient of A. All leaf diagonal coefficients b_i are positive: if b_i=0, the pure sixth moment of that leaf vanishes, so all its mixed moments vanish, forcing every other b_j=0, then all off-diagonals vanish by PSD and the center coefficient vanishes as well.

Every atom of q0 A lies on the zero set of F0. On a main/rare pair the fixed ratio y_i/u=e forces b_9=e b_i via M(y_i²u)=b_9, M(y_i u²)=b_i. Hence all main coefficients are equal; normalize them to 1. The z y_i² moment equals a+6 and receives 14 from the seven main/main pairs (on positive z they have equal leaves) and e P0 from the main/rare pair. Thus a=a0. Write c_i for the coefficient of X X_i. For any distinct main i,j, M(X X_i y_j²)=c_i/2, but M(X X_i³ y_j)=0 from the coefficients of q0 A. These monomials agree on its support with both main leaves, because either z=0 or yi=yj. Thus c_i=0. The rare off-diagonal c is zero similarly: M(XY y_i²)=c/2 and M(XY³ y_i)=0, with fixed yi/u=e. This proves uniqueness of A0 up to positive scaling even without averaging.

Consequently any sequence of PSD multipliers for star symbols tending to q0, normalized to trace 1, tends to A0/tr(A0). Indeed PSD trace-1 is compact, and C6 is closed by normalization of the sixth-power rays on the unit sphere and compactness of the convex hull in the radial affine slice. Every subsequential limit is a nonzero boundary multiplier. In particular one may rescale nearby multipliers so their mean main coefficient is 1, and they then converge to A0. The uniqueness also applies at the heavy isolated-axis boundary by using P0=e, beta=2e/15 and the exposed F0 of the earlier theorem.

## 3. Exact threshold by a strictly concave quadratic

Put

    B2=[[C,e/2-Cg],[e/2-Cg,Cg²]],
    Ltau=2d0 e C+6a0 C-8(e+2Cg)-12e C beta,
    Llambda=e C.

The matrix B2 is positive definite, since its determinant is Cge-e²/4>0. The slope Ltau/C is positive: direct simplification (or the moment identity in section 4 with k=0) gives

    Ltau/C=8e d0+6a0-16(1+r)-2beta(7e-8/e)>37.3

using A35's root brackets, a0>8.9, r<1/200, and x<8/7. In particular both Ltau and Llambda are positive.

For any real k define

    D1=1+3k/2, alpha=k/(2P0), v=(D1/P0,alpha)^T,
    s1=(5/2)k+8 alpha P0/e²,
    s3=3e+(9/2)d0 k-8(D1/e-alpha P0²/e²),
    s5=10a0+(5/2)W0 k-8(2P0 D1/e-alpha P0³/e²),
    eta=(s3-beta s1)/S,
    R1=s5-2beta s3+beta² s1,
    T(k)=S eta²+(8P0/(Ce)) v^T B2 v.

For real b define

    Delta(k,b)=(Ltau/C)b+e/d0+4k-T(k),
    Q(k,b)=M0 Delta(k,b)-R1(k)².

All these are exact algebraic expressions in the isolated root x. Since eta,R1,v are affine in k and B2 is PD, Q(k,0) is strictly concave quadratic: the coefficient of k² in T is strictly positive because the derivative of v is nonzero. Its unique maximizer kstar and the threshold are given without any numerical root optimization:

    A2=[Q(1,0)+Q(-1,0)]/2-Q(0,0)<0,
    A1=[Q(1,0)-Q(-1,0)]/2,
    kstar=-A1/(2A2),
    bstar=-Q(kstar,0)/(M0 Ltau/C).

This is the promised exact formula. The maximum over k of Q(k,b) is M0(Ltau/C)(b-bstar), and kstar is independent of b. The exact rational interval checker gives -0.7240<kstar<-0.7239 and the stated bstar,Dstar enclosures. No numerical sign decides the theorem.

## 4. Primal construction and its leading Schur complement

For completeness the finite moment construction from [the heavy first correction](heavy-bias-first-correction-agent61.md) works unchanged for this base. Fix e and choose c=k epsilon. Put P=e+tau, alpha_e=c/(2P), xi=(epsilon+3c/2)/P. Let V be the two-point real random variable with V²=P+xi V and EV=0 (opposite-sign roots, positive mean-zero probabilities). Let R=e+alpha_e V; R>0 on both roots for sufficiently small epsilon. Use

    a=8+E(V² R), U=(W+6a-E V^4)/7,
    W=8+tau²+lambda, A=a z+s+e u+c XY.

Each main/rare pair uses Y=1,X=V,yi=R with measure dProb(V)/R, averaging main signs. Its moments satisfy E R=e, E(VR)=c/2, EV²=P, EV³=epsilon+3c/2, so every mixed moment matches qA. Each main/main pair uses the preceding nonnegative energy distribution with U in place of U0, and each main singleton has mass 8-E R². These constructions give all moments containing main variables, as proved in section 3 of the previous first-correction manuscript. Remaining pure rare/center moments (chart Y=1) are

    S0=15e-8 E(1/R),
    S1=(5/2)c-8 E(V/R),
    S2=a+6tau e-8 E(V²/R),
    S3=3epsilon e+(9/2)tau c-8 E(V³/R),
    S4=W e+6tau a+4epsilon c-8 E(V^4/R),
    S5=10epsilon a+(5/2)W c-8 E(V^5/R),
    S6max=15Wa-14U²-8 E(V^6/R).

Let H1=(S_(i+j))_(0<=i,j<=1). The third-moment matrix H2=(S_(i+j))_(0<=i,j<=2) is PD when H1 is PD and the Schur complement delta of its bottom-right entry is positive. Write r5=S5-(S2,S3) H1^(-1)(S3,S4)^T. The one-variable spectral moment construction in the previous proof gives a positive finite measure for S0,...,S5 with sixth moment

    (S3,S4) H1^(-1)(S3,S4)^T + r5²/delta.

For reference, equip degree-at-most-two real polynomials with the H2 inner product; the symmetric operator with bilinear form S_(i+j+1) sends 1 to v, v to v². Its spectral measure at 1 has the first six specified moments, and its sixth moment is the squared norm of the operator applied to v², exactly the displayed formula by block inversion. If this cost is <=S6max, add the unused moment at the pure center. All other masses and A are strictly feasible near the base (apart from the moment determinant being examined).

Now use the sequence tau=d0+b epsilon²+o(epsilon²), lambda=epsilon²/d0+o(epsilon²). The limiting even S0,S2,S4 are rho/e,S,beta S; H1 has positive definite diagonal limit. The odd S1,S3,S5 have leading coefficients s1,s3,s5 from section 3. For example expand 1/R=1/e-alpha_e V/e²+O(epsilon²) and use EV²=P, EV³=epsilon+3c/2, EV^4=P0²+O(epsilon²), EV^5=2P0(1+3k/2)epsilon+o(epsilon). Both roots remain bounded. The even moments differ from their limits by O(epsilon²) by the same expansion. Thus the Schur residual r5=r1 epsilon+o(epsilon), with r1=R1, by projecting V²-beta onto span(1,V). The Schur complement delta is

    delta = (S4-2beta S2+beta² S0)
            - (S2-beta S0,S3-beta S1) H1^(-1)
              (S2-beta S0,S3-beta S1)^T.

The second term divided by epsilon² tends to S eta².

Here a useful exact leading-coefficient identity avoids a complicated algebraic expansion. Evaluate F0 on the formal moment decomposition above, allowing the residual rare moments S_j to be signed numbers for this calculation. No positivity assumption is needed to evaluate a polynomial of degree six. The main/main and main-singleton values are zero exactly, as is the pure-center value. For each main/rare pair the leading deviations from its zero are

    Z-P0 = epsilon V_* D1/P0+o(epsilon),
    R-e = epsilon V_* alpha+o(epsilon),

with V_*²=P0. The quadratic part of the face polynomial at its zero is B2, since its cross term is (e-2Cg)(Z-P0)(R-e). The contribution divided by epsilon² tends to (P0/e) v^T B2 v per pair. On the rare singleton F0(v,0)=C(v²-beta)², so its contribution is C(S4-2beta S2+beta² S0).

On the other hand [F0,q0 A]=0 identically for every A, and the odd order-epsilon pairing vanishes except for c=k epsilon multiplied by the odd term of q. Direct factorial pairings give

    [F0,(2d0 z²+6zu)A0]=Ltau,
    [F0,z² A0]=Llambda=e C,
    [F0,4 X³Y * XY]=4C.

It follows that the leading coefficient of delta exists and satisfies

    Ltau b+Llambda/d0+4Ck
        = C lim(delta/epsilon²)+C S eta²+(8P0/e)v^T B2 v.

Equivalently delta/epsilon² tends exactly to Delta(k,b) in section 3. This identity holds for all k and b by the algebraic moment matching, not only for positive representations.

The projected sixth cost on span(1,V) tends to (rho/e)beta³. The available sixth moment beyond that and the pair costs tends to M0. For b>bstar choose k=kstar. Then Q>0 implies Delta>R1²/M0>=0, so delta>0 eventually and the extra sixth cost r5²/delta tends to R1²/Delta<M0. All the remaining strict feasibility conditions persist. The construction produces a PD multiplier and positive sixth-moment lift.

## 5. General matching dual identity

The dual calculation has a useful abstract relation with the preceding primal quadratic. It explains the exact heavy-bias matching constants as well.

For four real test coefficients A_g,S_g,U_g,V_g put

    L=Z-beta-gR,
    P_g(Z,R)=A_g L²+L[S_g+(U_g-S_g)R/e]
              +((V_g+g U_g)/e) R(R-e),
    G=XY u² P_g(z/u,s/u).

The last expression is interpreted by homogeneous polynomial expansion. At (beta,0) its ratio polynomial has Z derivative S_g, at (P0,e) gradient gvec=(U_g,V_g)^T, and Z² coefficient A_g. Let

    Hc=A_g²/(4C), Hs=beta S_g²/(4C),
    Hp=(P0/4)gvec^T B2^(-1)gvec.

Choose the even sextic

    H=Hc z(z-theta s)²+u(a_h u²+b_h s u),

where a_h=Hs-Hc beta³ and b_h=(Hp-Hc P0(P0-theta e)²-a_h)/e. It attains the three local completion costs at the pure center, rare singleton, and main/rare zero respectively. On u=0 it is nonnegative, and vanishes on all noncentral main/main and main-singleton atoms in the boundary representation. Hence

    [H,q0 A0]=M0 Hc+(rho/e)Hs+(8/e)Hp.

For any fixed small positive margin eta0, the polynomial F0+epsilon G+epsilon²[H+eta0(z+s+u)³] is nonnegative on the two-leaf union for all sufficiently small |epsilon|. The proof is the local positivity lemma from the previous heavy first-correction manuscript, with P0 replacing e at the main/rare zero. In detail the Hessian B2 at that zero is positive definite and the first-order G term is V_* gvec·(Z-P0,R-e), whose square-completion cost is Hp. Near the rare singleton the leading F0 is C(Z-beta)²+e(P0-beta)R with errors O(|Z-beta|R+R²); the linear G term is +/-sqrt(beta) S_g(Z-beta), with errors O((Z-beta)²+R), so the positive R coefficient and square absorb errors. Its cost is Hs. Near the pure main axis the positive leading quadratic is z+(Cg²-P0)u and G=O(|XY|), while near the pure center take X=1: F0>=s²+(1-o(1))C Y² and G=Y(A_g+o(1)), with cost Hc. On main/main planes G=0 and H>=0. A fixed positive radial margin makes all these limiting square bounds strict in neighborhoods; compactness away from the zero set finishes the proof. Thus this is genuine face positivity for every atom, not a finite-node dual check.

For any fixed g-coefficients write

    Lg=[G,q0 XY], Vg=[G,4X³Y A0].

Evaluate G on the same formal decomposition used for F0. The first-order G value on each main/rare pair divided by epsilon tends to (P0/e)gvec·v, while its rare-plane expression is

    v[A_g(v²-beta)²+S_g(v²-beta)].

The residual odd moments therefore give the exact leading identity, for all k,

    Vg+k Lg=A_g R1(k)+S_g S eta(k)+(8P0/e)gvec·v(k).           (2)

Now fix the g-coefficients using kstar (and suppress kstar in R1,eta,v):

    A_g=-2C R1/M0,
    S_g=-2C eta,
    gvec=-2 B2 v.

Then the right side of (2) at kstar is -2C[R1²/M0+T(kstar)], and [H,q0 A0]=C[R1²/M0+T(kstar)]. Differentiate (2) in k keeping the chosen g-coefficients fixed; at kstar obtain

    Lg=-C[(R1²/M0)' + T'].

But Q_k(kstar,b)=0 says exactly (R1²/M0)' + T'=4. Thus Lg=-4C, the required cancellation of the unknown odd multiplier coefficient. Combining (2) and the F0 identity gives the **matching dual identity**

    Ltau b+Llambda/d0+Vg+[H,q0 A0]
      = C[Delta(kstar,b)-R1(kstar)²/M0]
      = (C/M0) Q(kstar,b).                                  (3)

This relation is exact, with no numerical optimization in the dual. More generally the same argument applies to the exposed isolated-axis boundary of the prior heavy theorem and to independent first-order even perturbations tau=tau0+b epsilon², lambda=lambda0+l epsilon²: replace Llambda/d0 by Llambda*l and e/d0 in Delta by e*l. Provided the base support constants, strict main mass conditions and positive central reserve hold, the sharp first-order dividing hyperplane follows from the same strictly concave quadratic. The physical restriction K²=lambda tau selects the relevant paths. This generalizes the previous large rational matching calculation and supplies a method for other exposed star boundaries.

## 6. Necessity and original row-bias scale

Let b<bstar and suppose a subsequence admitted nonzero PSD multipliers. Normalize them as in section 2 so they converge to A0. Write epsilon=K. The pairing with F0+epsilon G+epsilon²(H+eta0 radial) is nonnegative on any lift, by the two-leaf support and the local positivity lemma. Expand the quartic about q0. The constant term [F0,q0 A_n] vanishes for EVERY multiplier. The order-epsilon coefficient is exactly zero too: by parity it is the rare off-diagonal coefficient times 4C+Lg, even without symmetry assumptions on A_n. All other cross products are o(epsilon²); boundedness of the multiplier coefficients suffices. Divide by epsilon² and pass to the limit. By (3) the result is

    0 <= (C/M0) Q(kstar,b)+eta0 [(z+s+u)³,q0 A0].

The first term is strictly negative. Choose the fixed margin eta0>0 small enough that the sum is negative. Contradiction. Thus no PSD multiplier exists eventually. Compact strict separation of C6 from {qA:A PSD, tr A=1} yields a nonnegative sextic with ND q(Differential) action; add a sufficiently small positive radial sextic to make it PD, preserving ND. Invertible scaling, shear and reflection transfer back to the original quartic.

Finally when d=d0+D h²+o(h²), tau=d0+(D-d0)h²+o(h²) and epsilon²=4h² d³(1-h²)²=4d0³ h²+o(h²). Thus b=(D-d0)/(4d0³), proving the claimed Dstar. Because Dstar>0, the exact old balanced d0 becomes a strict separator for all sufficiently small nonzero h; the lift remains at h=0. This resolves the leading nontrivial perturbative direction at the balanced endpoint.

## 7. Verification and remaining scope

[Exact rational interval certificate](../sims/verify_balanced_bias_shift61.py) bisects the isolated quintic root using exact Fraction signs and derivative bounds, then propagates outward rational intervals through the explicit algebraic formula. It proves M0>0, Ltau>0, B2 PD, strict concavity and the numerical threshold enclosures. [Lean rational core](../sims/BalancedBiasShift61.lean) checks five generic algebra/sign statements (stationary cancellation, exact matching, vertex identity and sign, slope lower bound); local Lean 4.36.0-rc2 PASS with only propext, Classical.choice, Quot.sound. The real moment and dual positivity arguments are written, not claimed end-to-end formalized.

Independent mathematical review and external priority pending. The theorem covers the leading small rare-row bias at the exact balanced transition, not the full finite-weight biased family or equality D=Dstar. The unrestricted dimension-six/seven obstruction problem is unchanged. An attempted exact finite-boundary extension of the two-point-pair ansatz encounters a negative dual normal derivative at the escaping rare-singleton root on the heavy branch; the first-order proof does not rely on that failed stronger ansatz.
