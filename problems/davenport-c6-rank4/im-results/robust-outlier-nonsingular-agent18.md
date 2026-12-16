# Nonsingular outlier contraction in the robust planar rank-one branch

Agent 18, issue #4309, 2026-12-13. **New characteristic-uniform conditional obstruction, not a complete Davenport theorem.** Under the simultaneous hypotheses of [A41's robust-plane theorem](robust-plane-uniform-agent41.md) and [the rank-one top-cubic normal form](robust-top-agent18.md), every marked outlier direction has **rank two** contraction on the residual two-dimensional plane. This excludes every rank-zero and rank-one contraction, over every prime field of characteristic at least five, without enumerating field values or using the transverse quartic classification. The remaining case is a nonsingular binary quadratic contraction.

## 1. Exact input equations

Use the notation of robust-top-agent18.md, especially its equations (2)–(4). The actual rank-four symmetric cubic is normalized by T(good triple)=1, and its diagonal form is

    T(v,v,v)=3 K x^2+3 x B(w,w)+C(w,w,w),

where w is two-dimensional. Each of the three rows A,B,C (row names distinct from the cubic C) has off-support indices 0,1 and supported indices 2,3. Write h_R2=e_R, h_R3=f_R in {+1,-1}, t_R=e_R f_R, so t_A t_B t_C=1. Relabel the marked type as A2, with e_A=1, f_A=t_A. This is possible by binary row translations, row permutation and the normalization x(g)=1; the low-XOR good triples and the class equations are preserved. Write q_Ri=w_Ri for i=0,1. Every q_Ri is nonzero by an all-off good cross triple. The two q_Ai are not parallel to the marked outlier direction s in the w-plane, by A41's marked-row nonzero lemma.

Let

    l_R=C(q_R0,q_R1,-),  b_R=B(q_R0,q_R1),
    L_R=t_R[C(w_R2,w_R3,-)+e_R B(w_R3,-)+f_R B(w_R2,-)].

The same-row good triples with both supported positions give K_Ri=t_R-L_R(q_Ri). For distinct rows X,R,Z the two-representative class equations imply

    (L_R-L_X)(q_Xi)=t_R-t_X-t_R l_Z(q_X(1-i)).        (I)

For each X and the other rows R,Z, the same-row and two-representative classes give

    l_X(w_Xj)+h_Xj b_X=1 (j=2,3),
    l_R(w_X2)+l_Z(w_X3)=1-e_X b_R-f_X b_Z,
    l_Z(w_X2)+l_R(w_X3)=1-e_X b_Z-f_X b_R.            (II)

The seven good pairs completing A2 yield

    M(q_A0,q_A1)=0,
    M(q_Ai,w_A3)+t_A B(s,q_Ai)=0,
    M(q_Bi,w_C(2+i))+h_C(2+i) B(s,q_Bi)=0,
    M(q_Ci,w_B(2+i))+h_B(2+i) B(s,q_Ci)=0,          (III)

where M=C(s,-,-). These identities have no K term since h_i h_j=0. All-off cross triples give C(q_Ai,q_Bj,q_C(i xor j))=1. Only these necessary equations, the remaining good cross triples when specified, and the rank-four assumption are used.

## 2. Rank zero is impossible

First, all six off vectors cannot lie on one line. Indeed write q_R0=a_R q, q_R1=eta_R a_R q, with nonzero scalars. The four all-off good triples force C(q,q,q)a_A a_B a_C=1 and eta_A=eta_B=eta_C=eta in {+1,-1}. If eta=-1, adding (I) at i=0,1 forces all t_R equal, hence all +1. For two distinct rows X,R with remaining Z, (I) gives (L_R-L_X)(q)=l_Z(q) and the reverse gives its negative equal to the same nonzero l_Z(q), impossible. If eta=+1, choose two rows with t_R=t_X (always possible); the corresponding two equations give (L_R-L_X)(q)=-t_R l_Z(q) and its negative equal to the same nonzero value. Again impossible.

If M=0, all seven equations (III) give B(s,q_Ri)=0 for the six off vectors. They span the w-plane by the preceding argument, hence B(s,-)=0. Thus the contraction of the actual cubic along the physical outlier has only its K(s)x^2 component. Its contraction along k is already a nonzero multiple of x^2; a nonzero combination of the two independent physical directions lies in the radical, contradicting rank four. In particular a pure-cube C is impossible: the nonzero all-off products force its scalar functional nonzero on every off label, so (III) would force s into its radical and M=0.

## 3. Rank-one normal form and scalar equations

Suppose M has rank one, M=lambda ell tensor ell. The first equation (III) forces one marked off label into ker(ell); since neither is parallel to s, ell(s)!=0. Choose coordinates (y,z) with z-axis s and y-axis ker(ell). Symmetry of C now gives

    C(w,w,w)=alpha y^3+beta z^3, beta!=0.

Also alpha!=0, by the pure-cube exclusion. The marked off label in ker(ell) forces B(s,y-axis)=0 by (III). Shear w by a multiple of x in direction s to make B(s,s)=0 (B changes by a contraction of C, with invertible nonzero coefficient). A subsequent y-direction shear sets y_A3=0, preserving B(s,-)=0. Thus B=b_* y tensor y. Normalize the nonzero marked off y's and, if necessary, interchange the two off positions by a low-bit translation and relabel the mark. Equivalently one can interchange the low indices 0,1 and 2,3 in row A and compensate in one other row; the mark is then again named A2, with its x-value normalized to 1. We may take

    q_A0=(1,0), q_A1=(r,v), r!=0, v=0 or 1.

For the swap of just the marked row's off labels while preserving the name A2, a common invertible low-bit map fixing 0 and a row translation can equivalently be used: the affine permutation i -> i xor 1 on A exchanges both pairs, and the linear map i -> i xor ((i high bit)*1) exchanges the supported pair only. Apply this linear map to all rows and compensate the A translation in another row. Thus the normalization preserves all good and class equations. If v=1 then z_A3=0 by (III), so w_A3=0; if v=0 we only require y_A3=0.

Write y_B0=b, y_B1=rho b, y_C0=c, y_C1=c/rho. These nonzero values and alpha b c=1 follow from the two all-off triples containing A0. The other two give

    beta v z_B0 z_C1=1-r/rho,
    beta v z_B1 z_C0=1-r rho.                       (IV)

The marked G1 equations give b_*=t_A/r and y_A2=(1-t_A)/(alpha r). Define U_Rj=alpha y_Rj+h_Rj b_* for j=2,3. Then exactly

    y_R0 y_R1 U_Rj+beta z_R0 z_R1 z_Rj=1,
    (L_R)_y=(t_R U_R2 U_R3-b_*^2)/alpha,
    (L_R)_z=t_R beta z_R2 z_R3, 
    (L_A)_y=(t_A-1)/(alpha r^2).                   (V)

Call a row B or C normal when both its supported U values equal 1/(y_R0 y_R1). By (V), it is abnormal exactly when both its off z-values and at least one supported z-value are nonzero. Both rows cannot be abnormal: (III) with B(s,-)=0 forces both supported z-values in the opposite row to vanish whenever both off z-values of a row are nonzero. Moreover if each row has at least one off z-value nonzero, both L_B,L_C have zero z-component.

## 4. Independent marked off pair: v=1

Here L_A has zero z-component and w_A3=0.

First suppose some row, say B, has both off z-values zero. By (IV), r=rho=+1 or -1. If r=-1, adding the two equations (I) with X=B forces t_A=t_B=t_C=1. If C also has both off z zero, (I) between B and C forces D_y=-alpha and D_y=alpha for D=L_C-L_B. Otherwise (III) forces (L_B)_z=0. Equation (I) with X=B,R=A gives (L_B-L_A)_y=alpha c^2; with X=A,R=B,i=1 the left side is -alpha c^2, while the right side is +alpha c^2. Impossible. If r=+1, the equations (I) with X=A,R=B give

    (L_B-L_A)_z=t_B beta z_C0 z_C1.

If C has a nonzero off z, (III) gives (L_B)_z=0; if not, the right side is zero anyway. Thus z_C0 z_C1=0 and (L_B)_z=0. Likewise (I) with X=A,R=C gives (L_C)_z=0. Both rows are normal. This situation is included below.

We may therefore assume L_B,L_C have zero z-component, either by (III) if each has a nonzero off z, or by the preceding reduction. Put D_y=(L_C-L_B)_y. Equations (I) between B,C with remaining row A, for which l_A=alpha r dy, give

    D_y b=t_C-t_B-t_C alpha r rho b,
    D_y rho b=t_C-t_B-t_C alpha r b,

and the reverse equations with B,C swapped, b,c swapped, rho replaced by 1/rho, and D_y negated. If rho=-1 they give t_B=t_C and opposite nonzero values of D_y. If rho!=+/-1, elimination gives

    t_A=-1, t_C=-t_B, c=rho b,
    alpha r b(rho+1)=2, D_y=t_C alpha r.             (VI)

If rho=1, the two forward/reverse values of D_y likewise force t_C=-t_B, t_A=-1 and b=c; now D_y=t_C(2/b-alpha r). In every surviving case c=rho b, both off y-products are 1/alpha, and b_*=-1/r. A normal row consequently has U_R2=U_R3=alpha.

### 4a. Both rows normal

By (V), D_y=2t_C alpha. For rho!=1, (VI) implies r=2, b=(rho+1)/rho, c=rho+1, alpha=rho/(rho+1)^2. For rho=1, we obtain r+2=2b and alpha b^2=1. In either case 1-alpha b and 1-alpha c are both nonzero (for rho=1, a zero would give b=1 and r=0).

Use the good cross triples containing A3, whose w-vector is zero and whose h-value is -1. The pairs B2,C1 and C3,B0 use the same off y-value b. Their equations, using K_Ri=t_R-L_R(q_Ri) and (V), are

    h_B2 t_C(1-alpha b)+b_* b=-1,
    h_C3 t_B(1-alpha b)+b_* b=-1.

Thus h_B2 t_C=h_C3 t_B. The corresponding pairs B3,C0 and C2,B1 at off y-value c give h_B3 t_C=h_C2 t_B. Multiplying forces t_B=t_C, contradiction.

### 4b. Exactly one row abnormal

By interchanging B,C and translating low bit 1 in both these rows, assume C is abnormal at C2, hence z_C0,z_C1,z_C2!=0 and z_B0=0 by (III). The case of both B off z zero was already disposed of. Thus z_B1!=0, z_C3=0, B is normal, and (IV) gives r=rho, rho!=+/-1. Equations (VI) and alpha b c=1 yield

    b=(rho+1)/2, c=rho(rho+1)/2,
    alpha=4/[rho(rho+1)^2], b_*=-1/rho.

Writing U_C2=alpha+d, U_C3=alpha, (V) and (VI) give d=alpha(rho-2). Since C is abnormal, rho!=2.

The good cross triple A3,C3,B0 gives, with eps=h_C3 t_B=+/-1,

    2 eps (rho+2)=-(rho+1).

The good cross triple A3,B2,C1 gives, with eta=h_B2 t_C=+/-1,

    2 eta (rho^2-rho+2)=1-rho^2.

The first forces rho=-5/3 if eps=+1 and rho=-3 if eps=-1. Substitution in the second gives respectively 44/3 or 100/9 (first value of rho), and 36 or 20 (second value), as the required zero up to sign; the four values correspond to eta=+1,-1. For p>=5 the only possibilities are p=11 with rho=2, p=5 with rho=0, or p=5 with rho=2. All violate rho!=0,2. Thus no abnormal case survives.

## 5. Dependent marked off pair: v=0

By (IV), r=rho=+1 or -1. Unlike Section 4, L_A may have nonzero z-component, and w_A3 may have nonzero z-coordinate; we will not use cross triples with A3.

### 5a. r=-1

Adding (I) for the two off positions of row A forces all t_R=1. Its remaining equations give

    (L_B-L_A)_y=-alpha c^2,
    (L_C-L_A)_y=-alpha b^2.

If D_z=(L_C-L_B)_z=0, (I) between B,C with l_A=-alpha dy gives D_y=-alpha and D_y=alpha, impossible. Otherwise at least one L_B or L_C has nonzero z-component; (V) and (III) force the opposite row's two off z-values zero. Say B has both off z zero. Then (I) with X=B,R=A at i=0 gives (L_A-L_B)_y=-alpha c^2, contradicting the preceding +alpha c^2. This proves exclusion.

### 5b. r=+1

The equations (I) with X=A give

    (L_B-L_A)_y=t_B-t_A-t_B alpha c^2,
    (L_C-L_A)_y=t_C-t_A-t_C alpha b^2.              (VII)

If B has both off z zero, (I) with X=B,R=A and (VII) imply

    (t_A-t_B)(b-1)+(t_A+t_B)alpha c^2 b=0.

Equal signs are impossible, so t_A=-t_B and b=1. But subtracting (VII) and applying (I) with X=B,R=C would give t_B alpha c^2=0, impossible. The same applies with B,C exchanged. Therefore both rows have a nonzero off z, and (III) gives D_z=0.

The equations (I) between B,C now force t_C=-t_B, t_A=-1, b=c, alpha b^2=1. From (VII), D_y=0; the forward equation gives 2/b=alpha, so b=c=1/2 and alpha=4. Also b_*=-1, (L_A)_y=-1/2, and both (L_B)_y,(L_C)_y=1/2. Hence (V) yields U_R2 U_R3=3 t_R. If both rows were normal then 16=3 t_B=3 t_C, impossible in characteristic >=5. At least one row is abnormal, say B. Its two off z-values are nonzero, so C's supported z-values are zero; since B has a nonzero supported z, at least one C off z is zero. Thus l_C=dy, while l_A=4 dy, b_A=-1 and b_C=-1/4. The two mixed equations (II) for B reduce, on substituting U_Bj=4 y_Bj-h_Bj, to

    4 U_B2+U_B3=4, U_B2+4 U_B3=4.

As (L_B)_z=0, at least one supported z is zero and its U is 4. Subtracting these equations gives U_B2=U_B3, hence 20=4, impossible. This completes the dependent case and the rank-one exclusion.

## 6. Consequence for the remaining nonsingular branch

Every admissible mark therefore has rank(M)=2. In particular the repeated-root direction of a binary cubic cannot be the outlier direction (a double root there would give a rank-one contraction with kernel s; a triple root gives zero). For the nonsingular M, a unique w-by-x shear sets B(s,-)=0, so B has radical containing s and rank at most one. After subtracting a multiple of the stable k from the physical outlier, its actual quadratic contraction is precisely M on w, with no x terms. The seven equations (III) now become literal M-orthogonality relations. If the marked off pair is independent, its other supported label has w=0 and B(q_A0,q_A1)=1/t_A, so B is nonzero and determined by the marked pair and s. If the marked off pair is dependent, it is isotropic and that supported label lies on the same line. This supplies a dimension-reducing, field-uniform parametrization of the remaining rank-two contraction system; no assertion yet that this nonsingular branch is impossible.

**Evidence classification.** All deductions above are algebraic over fields of characteristic >=5. They depend on the previously derived exact top-class and marked-outlier equations and the conditional full-rank setting. The singular contraction obstruction is not an independent proof of those inherited hypotheses, not a complete family-B exclusion and not an increment of the original solution count. Independent review requested.
