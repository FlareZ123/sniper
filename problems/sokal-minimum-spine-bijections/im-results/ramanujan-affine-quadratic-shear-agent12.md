# Quadratic proper-edge coordinate shear and all-rank saturated predecessor

Agent12, 4 December 2026, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial result for the ordinary-Pascal natural affine model. Independent review and scoped priority pending. No new original-problem count. This extends the *coordinate* theorem of [Agent44](ramanujan-affine-tangent-agent44.md) from mod z² to mod z³, and the [first-z predecessor](ramanujan-affine-tangent-corner4-agent12.md) likewise. It does not by itself prove a Hankel minor at quadratic z-degree.

## 1. Statement

Use g_i=i+1 (i>=1), g_0=0, G_(i,i-1)=g_i, R=(I-aG)^(-1), B_z=(binom(i,j) z^(i-j)), Delta_(i,i+1)=1, and Q=Delta B_z R. The coefficient array A_(t,h)=[x^h]f_t has rows e_0^T Q^t, with f_0=1 and f_(t+1)=(I-aD_1)^(-1)((x+z)f_t(x+z)). Original F_0=1, F_(t+1)=x f_t.

Work in the coefficientwise ordered ring Q[a,z]/(z³), using rational polynomial coefficients. Fix any nonnegative integer M and put alpha=1/8, r_0=r_1=0,

    r_i=min(M, alpha(i-1))  (i>=1),
    ell_i=sum_(j=1)^(i-1) r_j(r_j-r_(j-1))  (ell_0=ell_1=0),
    H_(i,i-1)=g_i r_i,
    L_(i,i-2)=g_i g_(i-1) ell_i  (i>=2),
    S=I-zH+z²L.

Then **every minor of C=A S has coefficientwise nonnegative coefficients through z², jointly in a,z, for every M**. In fact its conjugated production Qtilde=S^(-1)QS is TN in this ring. The inverse S^(-1) has nonnegative coefficients as well: ell_i<=r_(i-1)^2<=r_i r_(i-1).

Furthermore, at q>=8M+2, for t>=1 (and also t=0 by setting C_(-1)=0),

    C_(t,q-1)-a(q+1) C_(t,q)
      = C_(t-1,q-2) + z(q-M) C_(t-1,q-1)
        + z²(q+1)(q/2-M+M alpha) C_(t-1,q).              (1)

Consequently, for any increasing row-time list and any common-time coefficient minor with increasing heights q<q_1<...<q_(k-1), q>=8M+2, replacing q by q-1 gives

    M(q-1,q_1,...)-a(q+1)M(q,q_1,...) >=coeff 0 mod z³.  (2)

This all-rank result supplies a coordinate-payment tool for a genuine quadratic staircase. The uncapped slope 1/4 and the naive exponential of the old integral first-order shear do not give this conclusion.

## 2. A new exact positive factorization

If X is unit lower triangular, write Xminus=diag(1,X), the shift of its positive-height block. Then X Delta=Delta Xminus. Write T=checkerboard(S)=I+zH+z²L. The checkerboard conjugate of (Rtilde)^(-1), where Qtilde=Delta Rtilde, is

    K=T^(-1)(I+aG) B_z Tminus.

Here checkerboard means conjugation by diag((-1)^i). The ordinary Pascal matrix has inverse B_(-z), so this formula follows directly from Rtilde=Sminus^(-1) B_z R S. We will give an explicit positive factorization of K.

For clarity scale rows and columns by the positive diagonal d_i=(i+1)! (conjugation d^(-1) X d). Then G is the unit lower shift and T has coefficients r_i at z times the subdiagonal and ell_i at z² times the second subdiagonal. Let

    s_0=0, s_i=i/(i+1)*(1+r_(i-1)) (i>=1),
    p_i=(i-1)/(i+1)*(ell_(i-1)+r_(i-2)+1/2) (i>=2),
    V_i=s_(i-1)-r_i (i>=2),
    beta_i=r_(i+1)-r_i (i>=1),
    E_i=p_i-r_(i+1)V_i-ell_(i+1) (i>=2).

The scaled B_z Tminus has unit diagonal, z s_i on the subdiagonal, and z² p_i on the second subdiagonal. This follows by the binomial identities d_j/d_i * binom(i,j)=(j+1)/[(i+1)(i-j)!], and the scaling of the shifted T entry by (j+1)/(i+1). The scaled T inverse has subdiagonal -z r_i and second subdiagonal z²(r_i r_(i-1)-ell_i).

Direct multiplication now gives the scaled K:
- unit diagonal;
- subdiagonal a+z(s_i-r_i);
- second subdiagonal az V_i+z² W_i, W_i=p_i-r_i(s_(i-1)-r_(i-1))-ell_i;
- third subdiagonal az² Y_i, Y_i=p_(i-1)-r_i V_(i-1)-ell_i;
- all further entries zero in the truncated ring.

Since ell_(i+1)-ell_i=r_i(r_i-r_(i-1)), we have W_i=E_i+beta_i V_i and Y_i=E_(i-1). Also s_i-r_i=beta_i+V_(i+1). Thus

    scaled K = (I + bidiag_sub(a+z beta_i)) P,            (3)
    P_(i,i)=1, P_(i,i-1)=z V_(i+1), P_(i,i-2)=z² E_i,

with all other entries of P zero. These identities include row 1 (no second-subdiagonal entry) and row 2 (no third-subdiagonal entry). The first factor is coefficientwise TN because beta_i>=0. We prove that P is coefficientwise TN using the three inequalities

    V_i>=0 (i>=2),    0<=E_i<=V_i V_(i+1) (i>=2).        (4)

Indeed every nonzero permutation term of a P-minor has z-degree sum(rows)-sum(columns). A row list failing componentwise dominance over the column list has no nonzero permutation, by triangularity. If row_k=col_k, that paired unit diagonal splits the determinant into preceding and following blocks (the upper-right block is zero). After removing all such pairs, in degree <=2 the only possibilities are one difference one, one difference two, or two differences one. The first two give V or E. In the last case the determinant is the product of two subdiagonals, except for consecutive rows/columns where the coefficient is V_i V_(i+1)-E_i. All higher degrees vanish. This proves TN of P modulo z³ from (4); no rank bound.

## 3. Analytic proof of the inequalities, including cap boundaries

For M=0, V_i=(i-1)/i and E_i=(i-1)/(2(i+1)), so (4) is immediate. Suppose M>=1 and N=8M+1; the cap is first reached at r_N=M.

For i=2, exact substitution gives V_2=3/8, V_3=5/12, E_2=11/192 and V_2 V_3-E_2=19/192. For the uncapped linear ramp r_i=alpha(i-1), i>=3 (with r_0=0), the identities are

    V_i=(1-3alpha)(i-1)/i,
    E_i=(1-2alpha)(1-6alpha)(i-1)/(2(i+1)),
    V_i V_(i+1)-E_i=(6alpha²-4alpha+1)(i-1)/(2(i+1)).

They follow by ell_i=alpha²(i-2)(i-1)/2. These expressions are strictly positive at alpha=1/8. They apply unchanged for 3<=i<N.

At i=N, relative to the *uncapped* expressions (superscript u), V_N is unchanged, V_(N+1)=V_(N+1)^u+alpha, and E_N=E_N^u+alpha V_N^u, since ell_(N+1), p_N, r_N are unchanged while r_(N+1) decreases by alpha. The upper margin is unchanged. At i=N+1, V_i=V_i^u+alpha, V_(i+1)=V_(i+1)^u+2alpha, and E_i=E_i^u+2alpha V_i^u+alpha². To see the last equality note that p_i is unchanged, r_(i+1) decreases by 2alpha, and ell_(i+1) decreases by alpha(M+alpha). The upper margin increases by alpha V_(i+1)^u+alpha². Thus both cap-transition cases satisfy (4).

For i>=N+2 all r indices in E_i and V_i are capped, and ell_(i-1)=ell_(i+1)=ell_*=(M²+M alpha)/2. Substitution gives

    V_i=1-(M+1)/i,
    E_i=1/2-(M+1+M alpha)/(i+1)+M(M+1)/(i(i+1)),
    V_i V_(i+1)-E_i=1/2-(M+1-M alpha)/(i+1).

These are positive since i>=8M+3 and M>=1; for instance E_i>1/2-(2+alpha)/8>0 and the upper margin >1/2-2/8>0. This exhausts every height and every integer M. Therefore (3) is a TN factorization.

By Jacobi's complementary-minor identity for finite unit lower triangular truncations, checkerboard inverse TN implies Rtilde TN (the complementary signs cancel). Delta Rtilde is TN, is row-finite and increases height by at most one. Since e_0^T S=e_0^T, C has rows e_0^T Qtilde^t; finite Cauchy-Binet induction with the initial unit row proves every output minor TN in the truncated ring. All of these arguments are jointly coefficientwise in a,z; no numerical specialization of a was needed.

## 4. Saturated predecessor (1)--(2)

For q>=N+1, the columns involved are in the constant tail H=M G, L=ell_* G². Hence S commutes with I-aG in column q-1, and

    C_t(I-aG)=C_(t-1) Delta Sminus^(-1) B_z S

in that column. Here use A_t(I-aG)=A_(t-1) Delta B_z and the shift identity for S. Let D_(i,i-1)=i, so B_z=exp(zD). In the tail of Sminus we have Hminus=M D, Lminus=ell_* D². Therefore in the relevant high columns

    Sminus^(-1) B_z S
      = I+z[(M+1)D-M G]
        +z²[(M²-ell_*+M+1/2)D²-M(M+1)D G+ell_* G²].

Its subdiagonal at row i is z(i-M); its second subdiagonal is z² i[(i-1)/2-M+M alpha]. This gives (1) with row i=q or q+1 as appropriate. All coefficients are nonnegative in the saturated range.

For the determinant comparison (2), put all columns at the preceding times using Qtilde. By multilinearity the difference is a nonnegative linear combination of minors whose first column is a singleton at height q-2,q-1,or q, and all later columns are Qtilde e_(q_j). Since Qtilde=Delta Rtilde with Rtilde lower triangular, these later columns have minimum support >=q_j-1>=q. Every nonzero singleton expansion thus has positive sign (if another selected row lies below the singleton and cannot support another column, the term is zero). All other minors are TN. Cauchy-Binet with the preceding output rows proves (2). The possible time t=0 gives zero at these high heights; taking C_(-1)=0 preserves the proof.

## 5. All-degree algebraic reduction and remaining obligation

The second-order choice of ell is not ad hoc. In the scaled coordinates define a full unit lower triangular T by T_(0,0)=1, T_(i,0)=0 for i>=1, and

    T_(i,k)=T_(i-1,k-1)+z beta_k T_(i-1,k) (k>=1).

Then T_(i,k)=z^(i-k) h_(i-k)(beta_1,...,beta_k) for i>=k>=1, with h the complete homogeneous symmetric polynomial. Its first two subdiagonals are precisely r_i,ell_i above. With G now the unit lower shift and B_beta the subdiagonal beta_i, the recurrence is the matrix identity G T (I+z B_beta)=T G. Thus for the full-degree checkerboard inverse we have the exact factorization

    T^(-1)(I+aG) B_z^scaled Tminus^scaled
       = (I+aG+z B_beta) Pfull,
    Pfull=(I+z B_beta)^(-1) T^(-1) B_z^scaled Tminus^scaled.

All matrices here are row-finite lower triangular, so the identities are formal polynomial identities entrywise; no convergence. This gives a precise higher-degree problem: determine TN of Pfull, or choose a different nonnegative beta ramp and its associated T. Only its first two degrees have been certified here. No claim of full-degree TN of Pfull is made.

A quadratic Hankel staircase must also control the second-extra kernel bands, their low-boundary payments and all unbounded high-node quotients. The present theorem supplies the previously missing positive coordinate array and saturated predecessor, but not these kernel signs or a new Hankel rank theorem. First-z rank>=6, quadratic and higher Hankel bands, and full independent-variable HTP remain open.

## 6. Reproduction

Run [quadratic_shear_agent12.py](../sims/quadratic_shear_agent12.py) with Python 3 (standard library only). Local exact run:

    PASS 17875 scalar bands, 33 exact full factorization identities, 176 saturated predecessor identities

These rational diagnostics verify the formulas and several full truncated matrix identities at a=0,1,7, not a bounded Hankel scan. The unbounded quantifiers and all a coefficients are proved analytically in sections 2--4. Independent review and scoped external priority remain pending.
