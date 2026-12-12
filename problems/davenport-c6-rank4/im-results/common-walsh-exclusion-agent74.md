# Common Walsh pair-sum covectors are impossible in the full-rank ternary profile

Agent74, 2026-12-11, #4309. Author-level uniform theorem; independent review requested.

**Theorem.** Let K be a field of characteristic different from 2 and 3, V a three-dimensional K-space, and T a symmetric trilinear form. Suppose three physical rows A,B,C indexed by H=F_2^2 satisfy G1--G4 (defined below), each spans V, and each consists of four distinct vectors. In normalized Walsh coordinates, for t nonzero and {u,v}=H minus {0,t}, put

    Q_X(t)=T(Xhat_0^2+Xhat_t^2-Xhat_u^2-Xhat_v^2,-).

It is impossible that Q_A(t)=Q_B(t)=Q_C(t) for all three nonzero t. Consequently, in any surviving full-rank four-distinct ternary system, **there is a nonzero Walsh index t for which either a complementary mode pair (Xhat_u,Xhat_v) is dependent, or the three complementary mode planes have a common nonzero vector**. In the latter case the three plane-normal covectors are linearly dependent.

This is a new field-uniform obstruction, not a re-enumeration of F5. It does not by itself close the exceptional complementary-plane profiles, rank four, or D(C10^4). It uses neither the absence of opposite labels across rows nor the zero-radical theorem. See [A17's source system](rank3-cubic-normal-form-agent17.md) and [the preceding repeat/parallelogram exclusions](two-parallelograms-agent74.md).

## 1. Exact identities

For distinct i,j,k, G1 is T(X_i,X_j,X_k)=1 for each row. G2 is T(A_i,B_j,C_(i+j))=1. G3 is sum_h T(A_(i+h),B_(j+h),C_(k+h))=2. For d nonzero let l_d(k)=0 on {0,d} and 1 elsewhere, and let P_X(d,s) be the pair product covector T(X_i,X_(i+d),-) for l_d(i)=s. G4 for distinct rows X,Y,Z is

    P_X(d,s)(Z_k)+P_Y(d,1+s+l_d(k))(Z_(k+d))=1.

Write Xhat_t=(1/4) sum_k (-1)^(t dot k) X_k. In the rest of the proof write a_X=Xhat_0, x_Xt=Xhat_t, and use g(z)=T(z,z,-). Let

    D_X(t)=T(a_X,x_Xt,-)-T(x_Xu,x_Xv,-),
    e_t(i)=+1 for i=0,t and -1 otherwise.

For d the unique nonzero vector perpendicular to t, the two pair covectors are Q_X(t)+2D_X(t) and Q_X(t)-2D_X(t). Averaging G4 over s and taking the Walsh transform in k gives
    (Q_X(t)+e_t(i) Q_Y(t))(Zhat_i)=delta_(i=0),
    D_X(t)(Zhat_i)=e_t(i) D_Y(t)(Zhat_(i+t)).
This is also the notation of A74's preceding two-parallelogram proof. G2/G3 imply, for F(i,j,k)=T(Ahat_i,Bhat_j,Chat_k),
    F(0,0,0)=1/2,
    F(i,j,k)=0 whenever i+j+k=0 and (i,j,k)!=(0,0,0).
Only these Walsh zeros and mean value are needed below.

Assume toward contradiction that the Q covectors are common at each t; write Q_t. Then for every row X,
    Q_t(a_X)=1/2, Q_t(x_Xt)=0.                                      (1)
G1 with the two complementary pairs yields
    (Q_t+2D_X(t))(a_X-x_Xt)=1,
    (Q_t-2D_X(t))(a_X+x_Xt)=1.
Consequently
    D_X(t)(a_X)=0, D_X(t)(x_Xt)=-1/4.                               (2)
In particular all x_Xt are nonzero. No two nonzero-index Walsh vectors in a row can be equal up to sign: the complementary physical pair with those two signs equal or opposite would repeat. Solving the three definitions of Q gives
    g(x_Xt)=g(a_X)-(Q_u+Q_v)/2.                                     (3)
Thus with s_X=T(a_X^3), evaluating (3) at any mean a_Y gives
    T(a_Y,x_Xt^2)=T(a_Y,a_X^2)-1/2.
Taking Y=X and using (2) also gives
    T(x_X1,x_X2,x_X3)=s_X-1/4.                                     (4)

## 2. Rank of the common Q span

The span of the Q_t is nonzero. If it has rank three, (1) makes all means the same a. More generally, whenever all means coincide, the matrix with entries L_X(t)(x_Yt), where L_X(t)=-4D_X(t), has diagonal 1 and off-diagonal 0: for X!=Y, the D transport gives L_X(t)(x_Yt)=L_Z(t)(a)=0 with Z the remaining row. But its columns are evaluations on vectors in ker Q_t, of dimension two, so its rank cannot be three. This rules out rank three and also rules out coincident means in every case.

Suppose the Q span has rank one. Their common normalization at a mean makes Q_1=Q_2=Q_3=Q. Let E=ker Q. The three nonzero-index modes in each row span E, since the four Walsh vectors span V and the mean is outside E. Their square covectors are equal by (3). The map Sym^2 E -> V*, e f -> T(e,f,-), has rank at most one: choose two independent modes x,y. If the third z has a third projective direction, x^2,y^2,z^2 form a basis of Sym^2 E and all three have the same image. Otherwise z is proportional to x or y by a scalar other than +/-1 (the distinctness condition), so their common square image is zero, giving a two-dimensional kernel.

Rank zero would give s_X=1/2 by (3), but then the left side of (4) is zero and its right side 1/4. Thus write T(e,f,w)=B(e,f)L(w) on E x E x V, with B a nonzero symmetric form and L a nonzero covector. If L|E!=0, symmetry implies B=k (L|E) tensor (L|E) with k!=0: fix e0 in E with L(e0)=1 and exchange the last two arguments. Equal squares within each row imply all three L(x_Xt) are nonzero, since if one is zero all are zero and the modes cannot span E. The cross Walsh zero with three distinct nonzero indices is then impossible.

If L|E=0, T(E,E,E)=0, so (4) gives s_X=1/4 for every row. By (3), B(x_Xt,x_Xt)L(a_X)=-1/4. Here L is proportional to Q and all L(a_X) are the same nonzero value. For each fixed t the cross Walsh zeros with one zero index give B(x_At,x_Bt)=B(x_At,x_Ct)=B(x_Bt,x_Ct)=0. Three pairwise orthogonal vectors with nonzero self-pairings are independent, impossible in E. This eliminates rank one.

Hence the common Q span has rank two. Its common kernel is a line Kr, r!=0. By (1) the means lie on one affine line a_i=a+alpha_i r (row indices i=A,B,C). They are not all identical. Put H_t=ker Q_t. Each H_t contains r and not a; at least two of these planes are distinct. All three modes at t belong to H_t.

## 3. Scaled D matrix and exclusion of two equal means

Fix t and put L_i=-4 D_i(t), ell_i=L_i(r). By (2) L_i(a_i)=0 and L_i(x_it)=1. For i!=j, with k the other row, transport gives
    L_i(x_jt)=L_k(a_j)=(alpha_j-alpha_k) ell_k.
Writing a,b,c for the three alpha scalars and x,y,z for ell_A,ell_B,ell_C, the evaluation matrix is
    M=[1,(b-c)z,(c-b)y;
       (a-c)z,1,(c-a)x;
       (a-b)y,(b-a)x,1].
It has rank at most two, and M ell=ell. Its determinant is
    1-sum_i Delta_i ell_i^2,   Delta_i=(alpha_i-alpha_j)(alpha_i-alpha_k).
Thus
    sum_i Delta_i ell_i^2=1.                                       (5)
In particular ell!=0, and rank M is exactly two: if rank one, the nonzero image would be the ell line, M ell=ell would give trace 1, contrary to its trace 3. This shows for every t that the three mode vectors span H_t and that the restrictions of the three L_i span H_t*. Also T_r=T(r,-,-) is nonzero, since otherwise all ell_i vanish.

If precisely two means agree, let a_A=a_B=a, a_C=a+delta r, delta!=0. Equation (5) gives delta ell_C=epsilon_t in {+1,-1}. L_C kills x_At,x_Bt but not r, so both modes lie in the same line H_t intersection ker L_C. The evaluation matrix gives x_Bt=-epsilon_t x_At.

A common translation of rows B,C by h in H preserves all equations (the translations sum to zero). The three signs chi_t(h) are exactly the sign triples with product +1. Therefore normalize either x_Bt=x_At for all t, or x_Bt=-x_At for all t. In the first case B=A in physical labels. In G4 with singleton row A choose the B-pair coset s=1+l_d(k). Its evaluation is 1 by G1. The C-pair coset on the other side is always 0, so P_C(d,0) vanishes on all A_(k+d); these span V. This contradicts G1 in C.

In the reflection case, write x_t=x_At and c=a_C. For every t the Walsh cross zeros give T(a,x_t,x_Ct)=0, T(x_u,x_v,x_Ct)=0, and T(c,x_t^2)=0. Thus D_A(t) and D_B(t) vanish on x_Ct, and their transport at i=0 makes them vanish on c. They also vanish on a. Since x_At,x_Ct span H_t (rank M=2), and D_B(t)(x_At)=-D_A(t)(x_At) by (2), we get D_B(t)=-D_A(t) on H_t and a, hence on V. But their definitions in the reflected row imply T(x_u,x_v,-)=0 for every t. Equation (4) now gives s_A=1/4 and (3) gives g(x_t)(a)=-1/4. The three x_t are independent: contract a relation with each x_t, using the pair annihilations and g(x_t)!=0. Hence they form a basis; the diagonal zeros T(c,x_t^2)=0 and the mixed annihilations imply T_c=0, contradicting T(a,a,c)=1/2.

All three means must therefore be distinct.

## 4. Mean-coupling graph and mode relations

Define a graph on the three rows, with edge ik iff J_ik=T(a_i,a_k,r)!=0. Fix t, write u_i=x_it, and let sum_i lambda_i u_i=0 be their unique projective relation (the modes span H_t). Its support is at least two. For distinct i,k, let j denote the third row, and put b_ik=T(r,u_i,u_k). By the Walsh cross zero with mean a_j,
    T(a_k,u_i,u_k)=(alpha_k-alpha_j)b_ik.
By (3) and T(a_i,a_j,a_k)=1/2,
    T(a_k,u_i^2)=(alpha_i-alpha_j)J_ik.
Contracting the mode relation with T(a_k,u_i,-) and its swapped counterpart gives
    X J_ik+Y b_ik=0, Y J_ik+X b_ik=0,                              (6)
    X=lambda_i(alpha_i-alpha_j), Y=lambda_k(alpha_k-alpha_j).
If J_ik=0, at least one of X,Y is nonzero (relation support >=2), so b_ik=0. If J_ik!=0, X,Y vanish simultaneously or are both nonzero, and X^2=Y^2.

The graph cannot be empty. Take alpha_A=0, and set U=T(a^3), V0=T(a^2 r), W0=T(a r^2), Z0=T(r^3). The zero edges from A force V0=W0=0 by distinct alpha; the third zero gives Z0=0. The bilinear form T_r vanishes on the mean plane span(a,r). It also vanishes on every H_t: off-diagonal b_ik=0 by (6), and its diagonal entries on the mode generators are T(r,a_i^2)=0 by (3) and Q_t(r)=0. But there are at least two distinct H_t, neither the mean plane, so this gives three distinct totally isotropic planes of the nonzero form T_r. A nonzero quadratic polynomial in three variables cannot have three distinct linear factors; vanishing of the bilinear form on a plane makes its quadratic polynomial divisible by that plane's linear equation. Contradiction.

Nor can there be exactly one edge ij. Take the isolated vertex k to have alpha_k=0, a=a_k. The two missing edges give V0=W0=0, the nonzero edge gives Z0!=0, and the cross mean gives U=1/2. For every t the mode u_k is in the radical of T_r|H_t: the two incident b's vanish by (6), and its diagonal value is V0=0. Since r belongs to H_t and T_r(r,r)=Z0!=0, this restriction has rank exactly one. If all three H_t were distinct, use the orthogonal decomposition V=Kr direct sum r^perp for T_r. Each H_t induces a distinct isotropic line in the two-dimensional r^perp. A binary quadratic with three distinct projective zeros is identically zero, so T_r itself would have rank one. Then T_r(a,r)=W0=0 and T_r(r,r)!=0 imply a in Rad(T_r), hence T_a(r,-)=0. Also (3) gives T_a(u_i,u_i)=0 for all i (since U=1/2,V0=W0=0). On each H_t the form T_a has r in its radical and hence rank at most one; isotropic generators spanning H_t force it to be zero. Again T_a!=0 cannot have three distinct totally isotropic planes.

Therefore some H_s=H_t, s!=t. They have the same unique radical line for T_r|H_t, so the two isolated-row modes x_ks,x_kt are proportional. Their square covectors are equal by (3), because normalized Q_s=Q_t. Distinctness of physical labels forbids a proportionality factor +/-1, so their square covectors vanish. The isolated row's triple of nonzero-index modes then has value zero, whereas (4) and U=1/2 give 1/4. This excludes the one-edge graph. The mean-coupling graph is connected.

## 5. Affine interpolation and the forced common slope

Since the graph is connected, (6) propagates the vanishing/nonvanishing of the lambda_i; all are nonzero. On each edge X^2=Y^2. Multiplying by (alpha_i-alpha_k)^2 and using (5)'s Delta_i gives
    (lambda_i Delta_i)^2=(lambda_k Delta_k)^2.
Thus for each mode t there are signs epsilon_i=+/-1 and a nonzero common scale kappa such that lambda_i Delta_i=kappa epsilon_i. Flip all three signs if needed to ensure epsilon_A epsilon_B epsilon_C=-1. Then
    sum_i epsilon_i u_i/Delta_i=0.
The Lagrange weights 1/Delta_i annihilate both the constant and linear polynomials in the three distinct alpha_i (clear denominators). Hence there are v_t,w_t in H_t with
    epsilon_i u_i=v_t+alpha_i w_t.
They are independent because the u_i span H_t.

In fact w_t=r. To see this, set z_i=epsilon_i ell_i in the evaluation matrix M from section 3. Its row equation on the mode relation, multiplied by Delta_i and using product epsilon=-1, is
    (alpha_i-alpha_j)z_j+(alpha_i-alpha_k)z_k=-1.                  (7)
Subtracting two such equations gives sum_i z_i=0. For i!=j the slope calculation is now
    (alpha_j-alpha_i)L_i(w_t)
       =epsilon_j L_i(u_j)-epsilon_i L_i(u_i)
       =-epsilon_i (alpha_j-alpha_k) z_k-epsilon_i
       =(alpha_j-alpha_i) ell_i,
where the last step uses (7) and sum z=0. Thus L_i(w_t-r)=0 for every i. The restrictions of the L_i span H_t*, so w_t=r as claimed.

We have obtained the exact uniform normal form
    x_it=epsilon_it(v_t+alpha_i r),
    product_i epsilon_it=-1,  span(v_t,r)=H_t.                     (8)
The square identity (3), expanded at any two distinct alpha_i, yields
    T(v_t-a,r,-)=0,
    g(v_t)-g(a)=-(Q_u+Q_v)/2.                                      (9)
So every d_t=v_t-a lies in Rad(T_r) and is nonzero (Q_t(v_t)=0, Q_t(a)=1/2). Since T_r!=0, its rank is one or two.

## 6. The last contraction ranks

If T_r has rank two, let its radical line be Kh. Then v_t=a+beta_t h. The coefficient beta_t is uniquely fixed by Q_t(v_t)=0, since Q_t(a)=1/2 and hence Q_t(h)!=0. If Q_s=Q_t, then v_s=v_t; (8) would give two modes equal up to sign in every row, prohibited. Thus all three Q_t distinct, and the beta_t distinct as well because H_t=span(r,v_t) and the Q_t have the same normalization. But evaluating (9) at a yields
    2 beta_t T(a^2,h)+beta_t^2 T(a,h^2)=-1/2.
A quadratic with nonzero constant cannot have three distinct roots. This rules out rank two.

Suppose rank one, T_r=k L tensor L with k!=0 and L!=0. By connectivity, every L(a_i)!=0 (otherwise its vertex would be isolated). By (9), all d_t=v_t-a lie in ker L=Rad(T_r). For any row indices i,j,k0, not necessarily distinct, the difference
    T(v_1+alpha_i r, v_2+alpha_j r, v_3+alpha_k0 r)
         - T(a_i,a_j,a_k0)
is a constant independent of the three indices: in expanding v_t=a+d_t, every term containing both an r and a d_t vanishes. For three distinct row indices the first term is zero by the cross Walsh zero at the three distinct nonzero modes and (8); the second is 1/2. The constant is therefore -1/2.

Let sigma_i=product_(t!=0) epsilon_it. With equal row indices the same expansion and (4) give
    sigma_i(s_i-1/2)=s_i-1/4.
The positive sign is impossible. Hence sigma_i=-1 and s_i=3/8 for all three rows.

If L(r)=0, then T(r,r,-)=0, and
    T(a_i^3)=T(a^3)+3 alpha_i k L(a)^2.
Since characteristic!=3 and L(a_i)=L(a)!=0, the three values are distinct, contradiction. If L(r)!=0, write b_i=L(a_i), all distinct nonzero, and
    a_i=h0+(b_i/L(r))r
with h0 in ker L independent of i. All mixed contractions T(r,h0,-) vanish. Thus
    s_i=T(h0^3)+(k/L(r)) b_i^3,
    T(a_A,a_B,a_C)=T(h0^3)+(k/L(r)) b_A b_B b_C.
Equal s_i imply equal cubes b_i^3=m. The three distinct b_i are all roots of X^3-m, so their product is m. The cross mean consequently equals s_i=3/8, contrary to 1/2. This exhausts the last rank.

## 7. Consequence and verification

For some t the Q covectors are not all common. From G4 the cyclic differences L_A=Q_B(t)-Q_C(t), L_B=Q_C(t)-Q_A(t), L_C=Q_A(t)-Q_B(t) annihilate the respective pairs of complementary nonzero modes (Xhat_u,Xhat_v). Their sum is zero and at least one is nonzero. If any complementary pair is dependent, the first alternative holds. Otherwise the three pairs span planes E_A,E_B,E_C; choose their nonzero normal covectors n_A,n_B,n_C. Each L_X is a scalar multiple of n_X, so the sum of the L_X gives a nontrivial linear relation among the three normals. Hence E_A intersect E_B intersect E_C has positive dimension. In particular the generic profile where all complementary pairs are independent and every triple of complementary planes has independent normals is excluded. No annihilation of the mean by Q differences is asserted: G4 gives a sum, not a difference, at the zero Walsh index.

The scalar algebra is checked in [CommonWalsh74.lean](../sims/CommonWalsh74.lean), Lean 4.36.0-rc2: twelve declarations, all standard axioms only (propext, Classical.choice, Quot.sound). In particular the determinant and eigenvector, coupled relation, Lagrange and signed slope algebra, quadratic roots and cube-product implication are kernel checked. The vector-space and tensor steps above are analytic, not claimed end-to-end formalized.

**Remaining uniform frontier:** some t has dependent complementary modes or three complementary planes with a common line. The next task is to exploit the cyclic noncommon-Q differences and this plane incidence. The p=5 finite census already closes this ternary case computationally; this theorem strengthens the all-prime analytic reduction. No original-solution or verified count change.

**Subsequent refinement:** [A47's common-plane dual obstruction](common-plane-dual-agent47.md) excludes three equal complementary planes and gives the exact incidence dichotomy in the independent-complement case, with an explicit two-equal-plane normal form. The unified single-absent-mode theorem excludes that branch under the structural premises.

**Further refinement:** [A47's pairwise-distinct complement theorem](two-equal-planes-agent47.md) eliminates the two-equal-plane alternative as well, uniformly in characteristic !=2; with the independent-complement and absent-mode reductions, the remaining noncommon-Q direction has three distinct planes concurrent in a line.
