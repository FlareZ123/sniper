# Shared difference-plane exclusion in the full-rank ternary system

Agent74, 2026-12-11, #4309. Author-level uniform theorem; independent review requested.

**Theorem.** Let K have characteristic different from 2 and 3. In a three-dimensional G1--G4 configuration with all rows spanning V, two rows cannot have three nonzero, pairwise independent nonzero-index Walsh modes whose spans are the same plane E.

In particular, after the [proportional-mode exclusion](parallel-walsh-exclusion-agent74.md), any two rows with all nonzero modes and planar difference spans must have distinct difference planes. This holds even if the remaining row has a missing Walsh vector. It also excludes a rank-one mean contraction T_a in the zero-projected-norm branch, without assuming any missing mode. The full concurrent-complementary-plane branch, rank four and pair realizability are not closed by this theorem.

## 1. Setup and the common restrictions

Use the G1--G4 identities and Walsh conventions in the [common-Q proof](common-walsh-exclusion-agent74.md). Write A_0=a, B_0=m, C_0=n for the means and A_t,B_t,C_t for nonzero-index modes. In this proof all these letters denote Walsh vectors, not physical labels. Suppose the B,C difference spans are the same plane E, and every pair of their three difference vectors is independent. Since B,C span V, both m,n are outside E. Also a is nonzero by T(a,m,n)=1/2.

For t nonzero, {u,v} the complementary nonzero indices, write g(z)=T(z,z,-) and

    Q_X(t)=g(X_0)+g(X_t)-g(X_u)-g(X_v),
    D_X(t)=T(X_0,X_t,-)-T(X_u,X_v,-),
    e_t(i)=+1 if i=0,t and -1 otherwise.

Recall the G4 Walsh identities, for distinct rows X,Y,Z,

    (Q_X(t)+e_t(i)Q_Y(t))(Z_i)=delta_(i=0),
    D_X(t)(Z_i)=e_t(i)D_Y(t)(Z_(i+t)).

Own-row G1 gives

    Q_X(t)(X_0)-2D_X(t)(X_t)=1,
    Q_X(t)(X_t)=2D_X(t)(X_0),
    Q_X(t)(X_u)=2D_X(t)(X_v),
    Q_X(t)(X_v)=2D_X(t)(X_u).

From the Q difference identities at singleton B,C on their two complementary modes,

    Q_A(t)|E=Q_B(t)|E=Q_C(t)|E=q_t.

The Q sum at singleton B,C on index t gives q_t(B_t)=q_t(C_t)=0. Thus D_B(t)(m)=D_C(t)(n)=0 by G1.

We first show q_t is nonzero for every t. Otherwise G1 makes D_B,D_C zero on their two complementary modes and respective means, so D_B=D_C=0. G4 transport on the spanning B frame gives D_A=0 too. Choose nonzero L annihilating E and set p=L(m), q=L(n), both nonzero. Since all three Q vanish on E, write Q_A=sL, Q_B=bL, Q_C=cL. G1 says b p=c q=1. G4 at the B,C means gives (s+c)p=(s+b)q=1, whence s+c=b and s+b=c. Since 2 is nonzero, s=0. Thus Q_A=D_A=0 contradicts G1 for A.

## 2. Corresponding modes and scales

Since q_t is nonzero with B_t,C_t in its one-dimensional kernel in E, write C_t=k_t B_t, k_t nonzero. For complementary u,v, the two G1 equations give

    D_B(t)(B_u)=q_t(B_v)/2,
    D_C(t)(B_u)=(k_v/k_u) q_t(B_v)/2.

G4 D transport at singleton B gives D_A(t)(B_v)=-D_C(t)(B_u). At singleton C it gives k_v D_A(t)(B_v)=-k_u D_B(t)(B_u). Since q_t(B_v) is nonzero (B_v independent from B_t), cancellation shows k_u^2=k_v^2. Varying t gives all three squares equal.

A binary translation of A,C by the same element preserves the identities. Its three nonzero-mode signs range over the sign triples of product +1. Choose the sign of a common scale k so the three ratios k_t/k have product +1, then translate to normalize C_t=k B_t for all t. G1 and transport now imply

    D_B(t)|E=D_C(t)|E=l_t,
    D_A(t)|E=-q_t/2.                                           (1)

The restrictions l_t span E*. To see this, use basis B1,B2 and write B3=-u B1-v B2, u,v nonzero. Scale q1,q2,q3 so their coordinates on this basis are respectively (0,1),(1,0),(v,-u). By G1, after the same corresponding rescaling, the coordinates of 2l_t are

    ((v^2-1)/u, -v),    (-u, (u^2-1)/v),    (-u,v).

Each is nonzero. If all proportional, the two determinants against the third would vanish, giving v^2-u^2=1 and u^2-v^2=1, impossible. Rescaling does not alter their span.

Write R=T|E^3, G_t=R(B_t^2,-), H=T(n^2-m^2,-)|E. The equality Q_C|E=Q_B|E gives

    H+(k^2-1)(G_t-G_u-G_v)=0

for each t. If k^2!=1, subtracting two equations forces G1=G2=G3 (the covectors G_t, not the named physical identities). Then q_t=T(m^2,-)|E-G_t is independent of t, yet nonzero and annihilates three distinct lines B_t. Contradiction. Consequently k=+1 or -1.

## 3. The common mean-mixed kernel

The cross Walsh zero T(a,B_t,C_t)=0 implies T(a,B_t^2)=0. The squares of three distinct projective lines in a plane span Sym^2 E: in basis B1,B2 the third square has a nonzero mixed coefficient. Thus T(a,E,E)=0.

Consider Phi:V -> Sym^2 E*, x -> T(x,E,E). Its kernel contains the nonzero a, so its rank is at most two. If rank<=1 and R=0, q_t=T(m^2,-)|E is independent of t, impossible. If rank<=1 and R!=0, the symmetric binary cubic R has contraction image of dimension one. In detail write R(e,f,g)=L_0(e) U(f,g) for nonzero L_0 and nonzero symmetric form U. Exchanging e,f and choosing e with L_0(e)=1 forces U to be a nonzero scalar multiple of L_0 tensor L_0. Thus R is a pure cube, and the image line of Phi is the line of L_0 tensor L_0. From the definition of D_B(t), each l_t is then proportional to L_0, contradicting their spanning E*. Therefore Phi has rank two and kernel Ka.

By (1) and k^2=1, subtracting D_B,D_C on E gives T(m-k n,B_t,E)=0 for all t. As the B modes span E, this yields

    m-k n=gamma a.

If gamma=0, the physical C row equals k times the physical B row. With k=-1 this contradicts G1 (the sign of a cubic triple would flip). With k=1, identical rows are also impossible: in G4 with singleton B and C as one pair row choose the C-pair coset complementary to the singleton index. That term equals 1 by G1, so the pair covector in the remaining row with fixed coset 0 vanishes on all four B labels (permuted by d), hence on V, contradicting its own G1. We will use this identical-row contradiction again.

So gamma is nonzero. Equality of Q restrictions also gives

    T(m^2-n^2,E)=T(m-k n,m+k n,E)=0,
    T(a,m+k n,E)=0.                                            (2)

If m+k n is outside E, (2) and T(a,E,E)=0 imply T(a,E,V)=0. Since the cross mean is nonzero, T_a is rank one, with radical exactly E. Write T_a=lambda L tensor L with lambda nonzero. At singleton A mean the Q sum and the cross mean give lambda(p^2+q^2)=1, lambda p q=1/2, where p=L(m), q=L(n). Hence p=q. Also D_B(t)(a)=0 for all t since the B difference modes lie in E. The l_t span E*, so a cannot lie in E (a nonzero). If k=1 then m-n=gamma a is in E by p=q, contradiction; if k=-1 then m+k n=m-n is in E, contrary to this branch.

## 4. Reflection and the rank-one mean reduction

We must therefore have d=m+k n in E. Since m is outside E and m-k n=2m-d=gamma a, a is outside E. Now

    m=(gamma a+d)/2,
    n=k(d-gamma a)/2.

Set S=T(a^3). Because T(a,E,E)=0, the cross mean and the Q sum at singleton A mean read

    T(a,m,n)=-k gamma^2 S/4=1/2,
    T(a,m^2+n^2)=gamma^2 S/2=1.

Here T(a,B_t^2)=T(a,C_t^2)=0, so no difference terms contribute. Thus k=-1, and m+n=gamma a, d=m-n in E. In particular S nonzero.

Let L_2=T(a,a,-)|E. On the mean a,
    D_B(t)(a)=gamma L_2(B_t)/2,
    D_C(t)(a)=-gamma L_2(B_t)/2.

Their difference is zero on E by (1). Write A_t=alpha_t a+e_t' with e_t' in E (the prime distinguishes this vector from the earlier sign e_t(i)). G4 D transport at singleton A on its t mode swaps the two evaluations on a. Hence

    (alpha_t+1)L_2(B_t)=0.

On the other hand the cross Walsh zeros T(A_t,B_t,n)=T(A_t,m,C_t)=0, with C_t=-B_t, give T(A_t,B_t,m+n)=0. Using m+n=gamma a and T(a,E,E)=0 yields

    alpha_t L_2(B_t)=0.

Subtracting gives L_2(B_t)=0 for every t, hence L_2=0. Consequently T(a,E,V)=0 and T_a is rank one.

The D_B,D_C covectors now agree on E and both vanish at a, so agree on V. Since D_B(t)(m)=D_C(t)(n)=0, all l_t annihilate d=m-n in E. Their span E* forces d=0. Thus m=n=beta a with beta=gamma/2 nonzero, and C_t=-B_t.

We have a split cubic, with no mixed terms between Ka and E. The binary restriction R=T|E^3 has zero radical: a radical vector of R would annihilate all of T because T(a,E,V)=0, contradicting A9's zero-radical theorem. The following last step uses only symmetry and this radical property, not any classification over algebraic closures.

## 5. Binary square and sign rigidity

For brevity rename e_t' to x_t, the projection of A_t onto E along a. The x_t span E since the A frame spans V.

The common Q restrictions, with all means along a, yield

    R(x_t^2,-)-R(x_u^2,-)-R(x_v^2,-)
      =R(B_t^2,-)-R(B_u^2,-)-R(B_v^2,-)=q_t.

Adding/subtracting the three equations gives R(x_t^2,-)=R(B_t^2,-) for every t. By (1), D_A(t)|E=-q_t/2, while its definition gives D_A(t)|E=-R(x_u,x_v,-). Thus

    R(x_u,x_v,-)=q_t/2.

Let X=x1+x2+x3. The above square and mixed identities give R(X,2x_t-X,-)=0 for each t. Sum the three to get R(X,X,-)=0, then R(X,x_t,-)=0 individually. Since the x_t span E and R has zero radical, X=0. Hence the x_t are nonzero and pairwise independent.

We also have
    R(x_t,B_u,B_v)=0 (cross Walsh zero),
    R(B_t,x_u,x_v)=q_t(B_t)/2=0,
    R(x_u,x_v,-)!=0.

We claim B_t=+/- x_t for every t. If each B_t is proportional to x_t, write B_t=c_t x_t. If c_t^2!=1, equality of squares forces R(x_t^2,-)=0. The nonzero symmetric bilinear contraction R(x_t,-,-) on E would have rank one and radical K x_t; both x_u,x_v are outside that line, so R(x_t,x_u,x_v)!=0. But R(B_t,x_u,x_v)=0 and c_t nonzero, contradiction.

If some B_t,x_t are independent, their sum and difference form a basis, since 2 is nonzero. Equality of their squares gives R(x_t-B_t,x_t+B_t,-)=0, so in this basis R is diagonal with both pure-cube coefficients nonzero (otherwise its radical would be nonzero). Write x_i=(r_i,s_i) and B_i=(eps_i r_i,eta_i s_i), eps_i,eta_i signs; these follow from equality of square covectors for the diagonal cubic. Let P,Q be the coordinate triple products multiplied by their respective nonzero diagonal coefficients. The cross zeros give

    eps_u eps_v P+eta_u eta_v Q=0

for all t. If one of P,Q vanishes, both vanish. Then one x_i is on the first coordinate axis and another on the second axis, with distinct indices since x_i nonzero. The diagonal mixed contraction of these two is zero, contradicting the nonzero q at the complementary index. Thus P,Q nonzero. Put h_i=eps_i/eta_i. The cross zeros say h_u h_v P+Q=0 for all t, so all h_i equal h and P+Q=0 (h^2=1). The other mixed zeros give h_t P+Q=0, hence h=1. Therefore B_i=eta_i x_i for all i, contrary to the supposed independent pair. This proves the claim without choosing any field extensions.

Translate B,C simultaneously to normalize all three signs to the same sigma, so B_t=sigma x_t and C_t=-sigma x_t; the A frame and means do not change. The cross zero now implies R(x1,x2,x3)=0, and x1+x2+x3=0 as before.

## 6. The final means and contradiction

Recall the exact orbit sums for F(i,j,l)=T(A_i,B_j,C_l):

    sum_i F(i,i+j,i+l)=delta_(j=l=0).

For j=l=t nonzero, the i=0 term is zero by the cross Walsh zero, the i=t term is T(A_t,m,m)=alpha_t beta^2 S, and the other terms are -R(x_u,x_v^2)-R(x_v,x_u^2). Their sum is zero. But

    R(x_u,x_v^2)+R(x_v,x_u^2)
      =R(x_u,x_v,x_u+x_v)=-R(x_u,x_v,x_t)=0.

Since beta^2 S=T(a,m,n)=1/2, it follows alpha_t=0 for every t. Now A_t=x_t.

The G4 Q sum at singleton B mean gives beta S+beta^3 S=1, whereas beta^2 S=1/2. Thus beta^2+1=2 beta, so beta=1. All three means equal a. The A row equals either B or C in physical labels (depending on sigma), contradicting the identical-row argument in section 3. This finishes the theorem.

## 7. Verification and consequences

[SharedPlane74.lean](../sims/SharedPlane74.lean) contains ten Lean 4.36.0-rc2 scalar lemmas, kernel checked with standard axioms only: the zero-restriction branch, mode scales, D-span determinant, equal squares, rank-one projected means, reflection sign, mean-mixed vanishing, annihilation sum, diagonal signs, and final mean normalization. The geometric steps above are analytic, not claimed end-to-end formalized.

For the additional rank-one mean consequence, if T_a=lambda L tensor L then cross zeros and G4 on a imply L(B_t)L(C_t)=0 and L(B_t)^2+L(C_t)^2=(L(m)-L(n))^2 for all nonzero t. In the zero-common-norm branch both projections vanish at every t. If B,C all have nonzero pairwise independent difference modes they therefore span the same plane ker L, which has just been excluded.

This rules out coincident planar difference spans and a further rank-one mean branch uniformly. It does not rule out common lines of three complementary planes without coincident full difference spans; the other nonzero-norm rank-one mean cases and rank-two/three contractions also remain. No original-solution count change.
