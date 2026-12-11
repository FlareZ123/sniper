# Mixed missing-mode branch: non-three-to-one basis row excluded uniformly

Agent 106 — 2026-12-11, #4309. Author-level analytic partial theorem; independent review requested.

**Theorem.** Under the full-rank ternary G1–G4 hypotheses of [the planar/planar exclusion](absent-planar-agent106.md), suppose A has its mode 3 absent, the three nonzero difference modes in B span a plane, and the difference modes in C form a basis. Assume the nonzero modes in each row are pairwise independent, each row spans the three-dimensional space, and the mean is not proportional to a nonzero difference mode. Work in characteristic different from 2 and 3. Then the only remaining possibility is a three-to-one C row: after allowed binary translations, its Walsh mean equals the sum of its three difference modes. Moreover at least one of the two cross entries T(A_0,B_1,C_2), T(A_0,B_2,C_1) is nonzero.

This eliminates all nonspecial mixed profiles in every relevant characteristic, not merely a generic parameter set or a list of primes. The rank-one mean obstruction used below is [A74](absent-rank-one-agent74.md); the mean-mode independence premise is [A47](uniform-special-agent47.md). The last special mixed profile and the basis/basis profile are not settled here.

## 1. A division-safe cross normal form

Use the same normalized Walsh coordinates, cross identities (1), and Q/D transport (2) as in the planar/planar proof. Write A=(a,b,c,0), B_3=u B_1+v B_2 with u,v nonzero, and C_0=m C_1+n C_2+l C_3. Put k=1/2. For F_i(j,h)=T(A_i,B_j,C_h), use B basis (B_0,B_1,B_2) and C basis (C_1,C_2,C_3). Define P=F_0(1,2), Q=F_0(2,1), and auxiliary scalars S,tau,p,q,r,d. Substituting B_3,C_0 into the 32 cross equations and eliminating with pivots only u,v gives

    X = l(u^2-1)P/v - n S,
    Y = l(v^2-1)Q/u + m S,
    Z = (v^2-u^2)tau,

    F0 = [[X,Y,Z],[0,P,v S],[Q,0,-u S]]
    F1 = [[0,-v S,(u^2-1)P],[p,-v^2 tau,-Y],[r,uv tau,0]]
    F2 = [[u S,0,(v^2-1)Q],[-uv tau,d,0],[u^2 tau,q,-X]].    (1)

Here columns 1,2,3 correspond to the three nonzero C modes, not C's mean. To detail the elimination, flatten in order A,B,C basis coordinates into f0,...,f26. The direct cross zeros give f3=f7=f9=f17=f19=f23=0 and uf5+vf8=0, uf13+vf16=0, uf21+vf24=0. The orbit equations give f16+f21=0, f13+f2+f24=0, f0+f26=0, f1+f14=0, f10+f5=0, f18+f8=0. Set f5=vS, f16=uv tau, so f8=-uS, f13=-v^2 tau, f21=-uv tau, f24=u^2 tau. Using the remaining orbit equations with the C0 cross zeros gives f11=(u^2-1)P, f20=(v^2-1)Q, l f11=v(X+nS), l f20=u(Y-mS); these give X,Y as stated. The remaining cross conditions, in compact form, are

    m X+n Y+l Z=k, p+q=k,
    m p=n v^2 tau+l Y, m u^2 tau+n q=l X,
    n d=m uv tau-u P, m r=-n uv tau-v Q,
    r+d+n u P+m v Q=0,
    u d+v q+n P+l v S=0,
    u p+v r+m Q-l u S=0.                                    (2)

The full equations also include the two following necessary factors. Set

    A=(l^2-1)u^2+n^2-l^2,
    B=(l^2-1)v^2+m^2-l^2. 

Multiply the penultimate equation of (2) by n and use the fourth and fifth equations; likewise multiply the last by m and use the third and sixth. This gives A P=0 and B Q=0. The mean equation, after substitution, is

    l[m(u^2-1)P/v+n(v^2-1)Q/u+(v^2-u^2)tau]=k,             (3)

so l is nonzero. Multiply the equation r+d+nuP+mvQ=0 by mn and use the fifth and sixth equations of (2):

    uv(m^2-n^2)tau+mu(n^2-1)P+nv(m^2-1)Q=0.

Combining this with (3), using AP=BQ=0, gives

    l(B-A)tau=(l^2-1)k.                                   (4)

Also multiply p+q=k by mn and use the m p and n q expressions, then the mean equation:

    (v^2 A-u^2 B)tau=(mn-l)k.                             (5)

These identities never divide by m,n or tau. Equations (4),(5) give, respectively when P or Q is nonzero,

    P!=0 => A=0 and n(lm-n)=0;
    Q!=0 => B=0 and m(ln-m)=0.                            (6)

In fact m,n are both nonzero. If n=0, then m!=0 by mean-mode independence. If Q!=0, (6) is a contradiction. If Q=0, (2) gives r=d=0, p=lS, q=k-lS; its penultimate equation gives vk=0, again impossible. Interchange indices 1 and 2 for m=0.

If P,Q are both nonzero, (4) gives l^2=1 and AP=BQ=0 gives m^2=n^2=1; (5) then gives mn=l. This is exactly the signed three-to-one pattern, since mnl=1 and the allowed Walsh sign triples under row translation have product +1. If just P!=0 and l^2=1, (6) gives n=lm and A=0 gives n^2=m^2=1, again three-to-one. The Q-only branch is symmetric.

## 2. Exclusion when both off-diagonal entries vanish

Suppose P=Q=0. Equation (3) gives l(v^2-u^2)tau=k. In particular tau!=0 and u^2!=v^2. The multiplied r+d equation yields m^2=n^2; (5) now gives lmn=n^2. Since m,n!=0, l^2=1 and n=lm. Translate C, compensating in B, to normalize l=1 and n=m. Then (1) becomes

    F0 = [[-m S,m S,k],[0,0,v S],[0,0,-u S]]
    F1 = [[0,-v S,0],[v^2 tau+S,-v^2 tau,-m S],[-uv tau,uv tau,0]]
    F2 = [[u S,0,0],[-uv tau,uv tau,0],[u^2 tau,-u^2 tau-S,m S]].  (7)

If S=0 the mean contraction H_a=T(a,-,-) has rank one, excluded by A74. Hence S!=0, H_a has rank two, and its radical R=K B_3=K(C_1+C_2). By D transport at singleton A, D_B(3)(a)=D_C(3)(a)=0. Thus H_a(B_1,B_2)=H_a(B_0,B_3)=0; using the radical relation gives H_a(B_1,B_1)=H_a(B_2,B_2)=0. The plane E=span(B_1,B_2) is therefore totally isotropic. The cross entries show C_1,C_2 lie in E, since H_a(B_1,-) annihilates exactly E. Also C_0-C_3=m(C_1+C_2) lies in R. The second D equation gives H_a(C_3,C_3)=H_a(C_0,C_3)=H_a(C_1,C_2)=0. Thus all three nonzero modes in each row, and C's mean, have H_a norm zero. G4's Q sum at singleton A mean consequently gives Q_C(t)(a)=0 and Q_B(t)(a)=1 for every t.

Write r0=B_3 and C_1+C_2=lambda r0, lambda!=0. From (7), the row evaluation lists of T(b,r0,-), T(c,r0,-) on the B basis, multiplied by lambda, are (-vS,S,0) and (uS,0,-S). They are independent. The contraction H_r0=T(r0,-,-) kills a, so has rank exactly two with radical K a. The evaluations on the C difference basis are (uS,0,-umS) and (0,-vS,vmS); both kill C_0. Since a,b,c span, C_0 lies in that same radical K a. Write a=delta C_0, delta!=0. Because C_0 has H_a norm zero, T(a^3)=0. G4 at singleton C mean gives (Q_A(t)+Q_B(t))(C_0)=1, hence Q_A(t)(a)=delta-1 for all t. G1 of A gives Q_A(3)(a)=1 (A_3=0), so delta=2. But Q_A(1)(a)+Q_A(2)(a)=2 T(a^3)=0, whereas both terms equal 1. Contradiction.

## 3. The nonspecial one-off-diagonal branch

By the preceding reductions, the only nonspecial case to consider is P!=0, Q=0, l^2!=1, n=lm, m!=0. Let U=u^2,V=v^2,L=l^2,M=m^2. Equations (3)–(6) give

    L M=L-(L-1)U,
    k/tau=l(V-1)-U/l,
    (1-U) P=vm tau.                                       (8)

Indeed A=0, so B=(L-1)(V-1-U/L); (4) implies tau!=0 and the second identity. The multiplied r+d equation, using n=lm and L!=1, gives the third. Consequently U!=1, M!=1, and all denominators used below are nonzero.

Divide the entire cross tensor by tau and put s=S/tau. Equations (1),(2) become

    F0 = [[-lm(s+1),ms,V-U],[0,vm/(1-U),vs],[0,0,-us]]
    F1 = [[0,-vs,-vm],[l(V+s),-V,-ms],[-luv,uv,0]]
    F2 = [[us,0,0],[-uv,-u^3 v/(l(1-U)),0],
          [U,-l(s+1)-U/l,lm(s+1)]].                       (9)

All subsequent equations are homogeneous, so this scaling is valid.

### 3.1. D transport determines the b-coordinate column

For a row relation sum_i alpha_i C_i=0, D transport implies D_A(t) annihilates R_C(t)=sum_i alpha_i e_t(i) C_(i+t). Here alpha=(1,-m,-lm,-l). Substitution using (8) gives the nonzero multiples

    R_C(1)=(1-M)(C_1+l C_2),
    R_C(2)=(L-1)[(U/l)C_1+(U-1)C_2-m C_3],
    R_C(3)=(1-L)(m C_2+C_3).

In A, D_A(1)=T(a,b,-), D_A(2)=T(a,c,-), D_A(3)=-T(b,c,-). If beta=(beta0,beta1,beta2) is the B-coordinate column of b, D_A(1)(R_C(1))=0 applied to F0 gives beta1=(1-U)beta0/v. D_A(3)(R_C(3))=0 applied to F2 gives beta2=-u beta0. Since b!=0, beta0!=0. Divide all three A-coordinate columns by beta0, and denote them alpha,beta,gamma; thus beta=(1,(1-U)/v,-u). We are dividing coordinate variables in a homogeneous linear system, not altering G1/G4's original normalization.

### 3.2. Remaining symmetry forces scalar equations

For each C_j, symmetry of the contraction between the A and B slots means the matrix with rows from F0,F1,F2 at column j, multiplied by [alpha beta gamma], is symmetric. Using (9), its nine equations are precisely

    uv alpha2=(s+V)alpha1+m(s+1)
    -su alpha0-lm(s+1)gamma0+uv alpha1-U alpha2=0
    l[(s+V)gamma1-uv gamma2]=u(s-1)
    sv alpha0+m(s+1)+V alpha1-uv alpha2=0
    ms gamma0+[vm/(1-U)]gamma1
       +[u^3 v/(l(1-U))]alpha1+[l(s+1)+U/l]alpha2=0        (10a)
    -sv gamma0-ul(s+1)-V gamma1+uv gamma2=0
    m(s alpha1+v alpha0)+s+V-U=0
    -lm(s+1)alpha2+sv gamma1-su gamma2+(V-U)gamma0=0       (10b)
    v gamma0+s gamma1=ul(s+1).

The remaining two annihilations D_A(2)(R_C(2))=D_A(3)(R_C(3))=0 (use F0 and F1 with gamma) are

    (s+V)gamma0+v(s+1)gamma1-us gamma2=0,                 (11a)
    v(s+1)gamma0+(s+V)gamma1-uv gamma2=0.                 (11b)

Combining (11b) with the third symmetry equation gives l v(s+1)gamma0=-u(s-1). If s=0, the ninth symmetry equation gives v gamma0=ul, so l^2=1, impossible. If s=-1, it gives 2u=0, impossible. Thus s and s+1 are nonzero. The first and fourth symmetry equations give alpha1=v alpha0. The first, second, and the gamma0 formula now give s v alpha0=-m (the cancellation uses only 2,u,v). Solving the remaining displayed linear equations gives

    alpha0=-m/(sv), alpha1=-m/s, alpha2=m(s^2-V)/(uvs),
    gamma0=-u(s-1)/(lv(s+1)),
    gamma1=u[l(s+1)+(s-1)/(l(s+1))]/s,
    gamma2=[(s+V)gamma1-u(s-1)/l]/(uv).

The seventh equation is now

    s(s+V-U)=M(s+1).                                     (12)

Substitute the coordinate formulas into (10a), (10b), and (11a), clearing only their nonzero denominators. In (10b) use (12) and LM=L-(L-1)U. The three scalar necessities, respectively, are

    F = L(s+1)^2[s^2(U-1)+V(1-2U)] + 2U[s^2(U-1)+V]=0, (13)
    (s^2-M) H=0,
    (V-s^2)[L(s+1)^2-(s-1)^2]=0,
    H = L(s+1)^2+U[(3-L)s+1-L].

For example the numerator of (10a) after substitution is m F with denominator s l u v (s+1)(U-1); the exact expanded polynomial is equivalently the compact F in (13). These are direct polynomial identities, not a resultant over a presumed generic field. The accompanying symbolic replay checks the substitutions independently.

If s^2=M, (12) gives V=U+M, so V-1-U/L=0 by (8), contradicting k/tau!=0. Hence H=0.

### 3.3. Both factors are impossible

If V=s^2, use (12) and LM=L-(L-1)U to obtain

    L(s-1)(s+1)^2+U(L-s-1)=0.

Subtract this from (s-1)H=0. As U,s!=0, it gives Ls=3s-1. The H equation gives (s-1)U=(3s-1)(s+1)^2, so s-1!=0 because L,s,s+1 are nonzero. Substitute

    L=(3s-1)/s, U=(3s-1)(s+1)^2/(s-1), V=s^2

into F in (13). It equals s(s+1)^5(3s-1)^2/(s-1)^2, which cannot vanish. This rules out the first factor.

If L(s+1)^2=(s-1)^2, then s-1!=0. H=0 implies

    2s(s+3)U=-(s-1)^2(s+1).

Thus s+3!=0, and we may substitute

    L=(s-1)^2/(s+1)^2,
    U=-(s-1)^2(s+1)/(2s(s+3)),
    M=-(s-1)/(s+3),
    V=-(3s+1)(s^2+2s-1)/(2s(s+3)).

The M and V formulas follow directly from (8),(12). Now F in (13) equals

    -(s-1)^2(s+1)^4(s^2+2s-1)/(2s(s+3)^2),

while V-1-U/L=-(s+1)(s^2+2s-1)/(s(s+3)) is nonzero by (8). Again F!=0. Both possibilities contradict symmetry and D transport. The Q-only nonspecial branch follows by common index swap 1,2.

This proves the stated uniform theorem, including all coefficient degeneracies. The restrictions use only the cross linear system, G4 transport, symmetry, G1 in the P=Q=0 subcase and the existing rank-one mean exclusion. In particular they do not depend on finite-field sampling.

## Verification and next task

[AbsentMixed106.lean](../sims/AbsentMixed106.lean) contains nine field-generic scalar lemmas, including three checks for the planar/planar companion, proved in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The geometric arguments and the full tensor-to-scalar bridge remain analytic, not end-to-end formally verified. The symbolic replay checks the explicit substitution/factor identities with exact arithmetic. The unresolved mixed case has C_0=C_1+C_2+C_3 after translations and P or Q nonzero. The original Davenport problem and rank-four branch remain unresolved by this work.
