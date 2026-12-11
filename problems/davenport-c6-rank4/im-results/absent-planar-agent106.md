# Uniform exclusion of a missing Walsh mode with two planar difference rows

Agent 106 — 2026-12-11, issue #4309. Author proof of a new characteristic-uniform obstruction; independent review requested. This is not a solution of the original Davenport question.

## Theorem

Let K be a field of characteristic different from 2, V a three-dimensional K-space, and T a symmetric trilinear form with zero radical. Suppose three physical rows A,B,C indexed by H=F_2^2 satisfy G1–G4 below. Each row spans V. In normalized Walsh coordinates assume one nonzero-index A mode is zero, and every pair of nonzero-index B modes and every pair of nonzero-index C modes is linearly independent. Then B and C cannot both have two-dimensional difference span (the span of their three nonzero-index Walsh modes).

For the rank-three full-rank four-distinct profile in characteristic different from 2 and 3, the pairwise independence premise is supplied by [A74's proportional-mode exclusion](parallel-walsh-exclusion-agent74.md) together with the [at-most-one-absent-mode reduction](two-parallelograms-agent74.md). Thus, in the surviving missing-mode case, at least one of the two other rows has a **basis** of three difference modes. This is independent of the prime-specific searches.

## 1. Identities and coordinates

Use the G1–G4 system of [A17](rank3-cubic-normal-form-agent17.md). In physical coordinates, G1 says T(X_i,X_j,X_k)=1 for all distinct indices in a row; G2 says T(A_i,B_j,C_(i+j))=1; G3 says the sum over simultaneous translations of any cross triple is 2. For d nonzero, let l_d:H->F_2 be the nonzero linear functional with kernel {0,d}. For distinct rows X,Y,Z, G4 says

    P_X(d,s)(Z_k)+P_Y(d,1+s+l_d(k))(Z_(k+d))=1,

where P_X(d,s)=T(X_i,X_(i+d),-) for l_d(i)=s.

From now on all indexed vectors denote normalized Walsh coordinates, X_i=(1/4) sum_h (-1)^(i dot h) X_h^physical. All index arithmetic in H uses XOR. Define F(i,j,k)=T(A_i,B_j,C_k). Transforming G2 and G3 (equivalently averaging against the four Walsh characters) gives

    F(i,j,i+j)=delta_(i=j=0)/2,
    sum_h F(h,h+j,h+k)=delta_(j=k=0).                         (1)

For nonzero t and remaining nonzero indices u,v define

    Q_X(t)=T(X_0^2+X_t^2-X_u^2-X_v^2,-),
    D_X(t)=T(X_0,X_t,-)-T(X_u,X_v,-),
    e_t(i)=1 for i=0,t and -1 otherwise.

The two physical pair covectors with d perpendicular to t are Q_X(t)+2D_X(t) and Q_X(t)-2D_X(t), by direct expansion of the inverse Walsh sum. Averaging and differencing G4, followed by the Walsh transform in its singleton, gives for distinct X,Y,Z

    (Q_X(t)+e_t(i)Q_Y(t))(Z_i)=delta_(i=0),
    D_X(t)(Z_i)=e_t(i)D_Y(t)(Z_(i+t)).                       (2)

G1 applied to the two complementary pairs yields

    Q_X(t)(X_0)-2D_X(t)(X_t)=1,
    Q_X(t)(X_t)=2D_X(t)(X_0).                              (3)

These are the conventions of [A74](common-walsh-exclusion-agent74.md); all factors of 2 and signs in what follows use these normalized coordinates.

A common invertible change of binary index puts A_3=0. Write a=A_0,b=A_1,c=A_2; these form a basis. For a contradiction suppose both other difference spans are planar. In their respective bases (B_0,B_1,B_2) and (C_0,C_1,C_2), write

    B_3=u B_1+v B_2,   C_3=w C_1+z C_2,

with all four coefficients u,v,w,z nonzero (pairwise independence). The means lie outside their respective difference planes. Let f_(9i+3j+k)=F(i,j,k) for i,j,k=0,1,2.

## 2. Cross-tensor normal form with only nonzero scalar divisions

Here is the complete list of nontrivial scalar equations from (1), with the first line combining the direct zeros. It is included so the elimination is independently reproducible; every pivot used below is 2 or one of u,v,w,z.

    f0=1/2, f4=f8=f10=f12=f20=f24=0
    uz f5+vw f7=0
    w f16+z f17=0, u f14+v f17=0
    w f22+z f23=0, u f22+v f25=0
    f13+f26=1/2
    f1+wf25+zf26=0
    wf13+zf14+f2=0
    wf1+f14+zf2+f25=0
    uf23+vf26+f3=0
    uwf22+uzf23+vwf25+vzf26+f9=0
    zf11+uf21+f5=0
    f11+uf22+vf25+zf5=0
    uf13+vf16+f6=0
    vf15+wf19+f7=0
    uwf13+uzf14+vwf16+vzf17+f18=0
    uf14+vf17+f19+wf7=0
    f16+f23+uf3+vf6=0
    f15+wf22+zf23+vf7=0
    wf16+zf17+f21+uf5=0
    f17+f22+uzf5+vwf7=0.

Set e=f17, h=f13, k=f26, so h+k=1/2. Then

    f22=-e, f16=-ez/w, f14=-ev/u, f23=ew/z, f25=eu/v,
    x=f1=-euw/v-kz,   y=f2=-hw+evz/u,
    f3=(v/z)x, f6=(u/w)y.

The equations wf1+f14+zf2+f25=0 and f16+f23+uf3+vf6=0 give respectively

    2e[u^2(1-w^2)-v^2(1-z^2)]=uv wz,
    2e[w^2(1-u^2)-z^2(1-v^2)]=uv wz.                         (4)

Thus e is nonzero and subtracting gives u^2-v^2=w^2-z^2. The odd-index block satisfies

    f11=-zf5, f21=-uf5, (1-z^2-u^2)f5=0,
    f19=-wf7, f15=-vf7, (1-v^2-w^2)f7=0,
    uzf5+vwf7=0.

If either f5 or f7 is nonzero, both are nonzero. Then u^2+z^2=v^2+w^2=1, which makes the first bracket in (4) zero, impossible. Hence all six of these odd-block entries vanish. The remaining equations give f9=vx and f18=uy. In particular the three matrices of F with fixed A index and B,C coordinates as rows, columns are

    F0 = [ 1/2     x       y   ]
         [ vx/z    0       0   ]
         [ uy/w    0       0   ]

    F1 = [ vx      0       0   ]
         [ 0       h      -ev/u]
         [ 0      -ez/w    e   ]

    F2 = [ uy      0       0   ]
         [ 0      -e       ew/z]
         [ 0       eu/v    k   ].                           (5)

Not both x,y vanish: otherwise the equation wf1+f14+zf2+f25=0 gives u^2=v^2, hence w^2=z^2 and the first bracket in (4) is again zero. Thus F0 has rank two over K. No algebraic closure, characteristic-specific enumeration or generic pivot is used.

## 3. The common radical and both nonzero off-block entries

Write E_A=span(b,c), E_B=span(B_1,B_2), E_C=span(C_1,C_2). The symmetric bilinear form H_a=T(a,-,-) has rank two because F0 is its evaluation in two bases. Its radical is a line R, lying in E_B and E_C by (5); also H_a(E_B,E_C)=0. The matrices F1,F2 give

    T(E_A,B_0,E_C)=0, T(E_A,E_B,C_0)=0.                     (6)

For any nonzero r in R, T(r,B_0,-)=T(r,C_0,-)=0: (6) kills the opposite difference plane, and H_a kills r; to see all of V is killed, use the basis (a,b,c) in the remaining slot. More explicitly T(r,B_0,a)=H_a(B_0,r)=0 and T(r,B_0,b)=T(r,B_0,c)=0 since r is in E_C; similarly for C_0. Also T(r,a,-)=0. Since (x,y) is nonzero, some d in E_C has T(a,B_0,d) nonzero. The functional T(B_0,d,-) annihilates E_A by (6) and annihilates r by the preceding observation; its kernel is exactly E_A. Therefore R is contained in E_A.

In fact x and y are individually nonzero. If x=0 then y!=0, and F0 makes B_1,C_1 lie on R. The vectors B_3,C_3 project nontrivially in V/R since v,z are nonzero and B_2,C_2 project nontrivially. Applying (2) to D_B(3),D_C(3) with singleton A at i=0 gives D_B(3)(a)=D_C(3)(a)=0. Thus H_a(B_0,B_3)=H_a(B_1,B_2)=0 and H_a(C_0,C_3)=0. In the nondegenerate two-dimensional quotient of H_a, E_B/R and E_C/R are orthogonal lines, so these orthogonalities imply B_0 in E_C and C_0 in E_B. This contradicts H_a(B_0,C_0)=1/2. The case y=0 is the same argument with B_2,C_2 on R and u,w nonzero. It does not require the two orthogonal lines to be distinct or anisotropic.

Since f9=vx and f18=uy are nonzero, neither b nor c lies on R (T_r kills both means). At t=3, (3) and A_3=0 give H_a(b,c)=0 and Q_A(3)(a)=1. As b,c have nonzero images in the one-dimensional E_A/R, this implies H_a(E_A,E_A)=0 and T(a,a,a)=1.

## 4. A rank-one contraction forces the contradiction

First the three means span at least a two-dimensional space. Otherwise B_0=beta a,C_0=gamma a for nonzero beta,gamma. Since E_A/R is isotropic for H_a and is its own perpendicular in V/R, (6) forces E_B/R=E_C/R=E_A/R. Consequently Q_A(t)(a)=1, Q_B(t)(a)=beta^2 and Q_C(t)(a)=gamma^2 for all t. Applying (2) at the means gives

    beta^2+gamma^2=1, beta(1+gamma^2)=1, gamma(1+beta^2)=1,

while F0 gives beta gamma=1/2. The first and last equations imply (beta-gamma)^2=0, hence beta=gamma with beta^2=1/2. The second equation gives 3 beta=2. Squaring yields 9=8, impossible in every field of characteristic different from 2.

As observed above T_r kills every mean. It is nonzero by the zero-radical hypothesis on T. Thus T_r is a rank-one symmetric bilinear form, of the form lambda L tensor L with lambda nonzero and a nonzero linear functional L annihilating the means. (Take any nonzero row of its matrix and use symmetry; in particular this needs no square root of lambda.)

For every t, the difference of the two Q covectors in (2) annihilates the complementary mode pair of the singleton row (i not in {0,t}). For singleton B or C that pair spans E_B or E_C, containing r. Consequently Q_A(t)(r)=Q_B(t)(r)=Q_C(t)(r). Substitute the rank-one expression for T_r and the zero values of L at all means; after canceling lambda these say that L(X_t)^2-L(X_u)^2-L(X_v)^2 is independent of the row X. Adding the corresponding equations for two distinct t shows that L(X_t)^2 is itself independent of X, because 2 is nonzero. In particular L(B_3)=L(C_3)=0, since A_3=0.

It follows that D_B(1)(r)=D_C(1)(r)=0. In (2) with singleton A and t=1,i=2, both D_B(1) and D_C(1) kill c, because A_3=0. Since c is outside R and R is contained in E_A, both covectors annihilate E_A. Equation (2) with i=0 then makes them annihilate a as well. They are identically zero. Transport (2) with singleton C, whose Walsh vectors span V, forces D_A(1)=0. But A_3=0 gives D_A(1)=H_a(b,-), nonzero because b is outside R. Contradiction.

## Scope and next target

The theorem eliminates the entire planar/planar difference-span branch of the one-absent-Walsh-mode full-rank ternary case, without any restriction on the coefficients besides their stated nonzero values. It neither settles the remaining branches with at least one difference basis, nor the no-absent-mode and rank-four cases. This is a new uniform partial result on #4309, not an additional exact Davenport solution; no verified-result count changes.
