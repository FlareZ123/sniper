# All-intercept, all-rank first three zero-shift affine Ramanujan Hankel bands

Agent 20, 2026-12-05, issue #1247. New analytic candidate partial theorem; independent review and external priority pending. No new original solution count.

## Statement

For real c>=0, let g_i=a(i+c), i>=1, and set z=0 in the ordinary-Pascal refined Ramanujan model. Write F_0=1, F_(n+1)=x f_n, f_0=1 and f_(n+1)=(I-a D_c)^(-1)(x f_n), where D_c x^k=(k+c)x^(k-1) for k>=1 and D_c 1=0. For **every** order r and arbitrary increasing nonnegative row and column index lists:

* Every normalized f-Hankel minor has its coefficients of x^0,x^1,x^2 nonnegative in a.
* Every F-Hankel minor involving F_0 has its coefficients of x^(r-1),x^r,x^(r+1) nonnegative in a.
* Every F-Hankel minor avoiding F_0 has its coefficients of x^r,x^(r+1),x^(r+2) nonnegative in a.

This removes the earlier rank and minimum-index restrictions for these bands, including the third-lowest F_0 corner band (previously Agent20's rank>=65 at c=1). It extends the intercept range of the low-band result at z=0 beyond [0,1]. It is not full coefficientwise HTP, nor a mixed-z theorem. The new mechanism is entirely algebraic: the associated-Hermite Jacobi matrix, its bidiagonal factors, explicit maximal minors, and two rational telescoping inequalities. No finite computation is necessary.

## 1. Reduction and Jacobi identities

By homogeneity take a=1. Put m_n=f_n(0), eta=1/(c+1), nu=1/(c+2), theta=eta*nu, C_r=r*theta+binom(r,2)*eta^2. The coefficient recursion b_(n+1,k)=b_(n,k-1)+(k+1+c)b_(n+1,k+1) (b_(n,-1)=0) immediately yields, for n>=1,

    f_n = m_n + eta*m_n*x + (theta*m_n-nu*m_(n-1))*x^2 + O(x^3).        (1)

The recursion counts walks with n up steps (weight one) and down steps from height j of weight alpha_j=j+c. In particular m_n is the length-2n Dyck excursion sum. Pairing successive steps gives m_n=(J^n)_(0,0), with Jacobi matrix

    J_(i,i+1)=1, J_(i,i)=alpha_(2i)+alpha_(2i+1), J_(i,i-1)=alpha_(2i)*alpha_(2i-1),

where alpha_0=0 for the diagonal at i=0 only. Factor J=L U, L unit lower bidiagonal with L_(i,i-1)=alpha_(2i), U upper bidiagonal with U_(i,i)=alpha_(2i+1), U_(i,i+1)=1. Both factors are TN. B=(J^n e_0)_(n>=0) is TN: induct on the smallest selected time using Cauchy-Binet with J, and expand along e_0 when that time is zero. All sums are finite (height after n steps is <=n). Hence N=U times any increasing columns of B is TN.

Let p_k(t)=det(tI-J_[0,k)), monic degree k, p_0=1. With the formal functional ell(t^n)=m_n, ell(p_k)=delta_(k,0): p_k(J)e_0=(product of the first k subdiagonal entries of J)*e_k, by the monic three-term recurrence. The same recurrence and induction in n give ell(p_k(t)t^n)=(J^n e_0)_k. Thus the unit lower triangular row change to coefficients of the p_k sends any consecutive-row moment columns to B. It preserves full determinants of the selected initial row segment.

Set P_k=prod_(j=1..k)(2j+c-1), E_k=prod_(j=1..k)(2j+c), omega_k=P_k/E_k, u_k=1/omega_k, t_k=u_k-1, and d_k=tr(J_[0,k)^(-1)); empty products one, t_0=d_0=0. Write delta_k=t_k-t_(k-1) for k>=1. Direct bidiagonal inversion gives

    (J_[0,k)^(-1))_(0,0)=sum_(j=1..k) E_(j-1)/P_j=t_k,
    delta_k=E_(k-1)/P_k=u_(k-1)/(2k+c-1),
    delta_(k+1)/delta_k=(2k+c)/(2k+c+1),
    S_k=sum_(j=0..k) omega_j=(2k+c+1)omega_k-c,
    K_k=sum_(j=0..k) omega_j t_j=k+1-S_k,
    d_k-d_(k-1)=delta_k S_(k-1)=1-c delta_k,
    d_k=k-c t_k.                                                    (2)

The S identity follows by telescoping the omega ratio. The trace increment follows by adding the last summation index to each diagonal entry of U^(-1)L^(-1), whose sum is delta_k S_(k-1). In particular d_k is nonnegative increasing. Also omega_k>= (c+1)/(c+k+1), by multiplying (c+2j-1)/(c+2j)>=(c+j)/(c+j+1).

Three special columns under the monic-polynomial row change are e_0 -> p=(p_k(0)), e_1 -> p'=(p'_k(0)), and h=(0,m_0,m_1,...) -> q=(ell((p_k(t)-p_k(0))/t)). They have entries

    p_k(0)=(-1)^k P_k,
    p'_k(0)=(-1)^(k-1) P_k d_k,
    q_k=(-1)^(k-1) P_k t_k.                                         (3)

The last identity follows since the second-kind polynomial ell((p_k(s)-p_k(t))/(s-t)) is the determinant of sI minus the trailing block J_[1,k). Indeed its first two values are 0,1 and the monic recurrence follows from ell(p_k)=0 for k>0. At s=0 the cofactor inverse formula gives (3). The k=0 derivative and second-kind entries are zero.

All claims reduce to consecutive row indices 0,...,r-1. For any formal moment functional M, the minor on I,J is M^tensor r applied to the product of the two alternants, divided by r!. Each alternant is a Vandermonde times a Schur polynomial. Littlewood-Richardson multiplication expresses the product of the Schur factors as a nonnegative integer sum of Schur polynomials. Thus the minor is a nonnegative integer sum of consecutive-row minors, with column indices arbitrary. For an original F corner, the universal degree floor is r-1; a consecutive summand avoiding F_0 has degree floor r, and its coefficient at degree r+1 follows from the normalized linear band. Hence this reduction is compatible with every stated band.

## 2. Normalized minors, all three bands

Take consecutive rows 0,...,r-1. If all column times n_j>=1, apply the monic-polynomial row change to (1). The columns become

    [(1+eta*x+theta*x^2)J-nu*x^2 I] J^(n_j-1)e_0  (mod x^3).

Cauchy-Binet expands over r intermediate indices in [0,r] (tridiagonal support). If the omitted index is h, the corresponding Jacobi minor of J-yI equals det(J_[0,h)-yI), by expansion along the trailing superdiagonal chain. It is P_h at y=0 and has derivative -P_h d_h. Its x^2 coefficient after the displayed scalar perturbation is P_h(C_r-nu*d_h). This is nonnegative: by (2) delta_1=eta, delta is decreasing, and successive increments of d differ by

    (d_(j+1)-d_j)-(d_j-d_(j-1))=c*delta_j/(c+2j+1)
             <= (c+2)/(c+1)^2.

Therefore d_h<=d_r<=r*eta+binom(r,2)*(c+2)*eta^2=C_r/nu. Constant and linear coefficients are nonnegative by the same Cauchy-Binet formula.

If the first column time is zero, the transformed first column is

    e_0 + eta*x(e_0-p) + x^2[theta(e_0-p)-nu*q]  (mod x^3).

The other columns have the preceding J factor. Constant and linear coefficients are nonnegative: multiply by L^(-1), so e_0 and p have alternating entries (-1)^k E_k and (-1)^k E_k S_k, respectively, and the other constant columns are TN. The linear coefficient expands along the alternating first column with scalar factors eta*E_k(r-S_k)>=0.

For the quadratic coefficient expand over r-1 intermediate indices in [0,r]; denote the two omitted indices by h<l. Set D=theta+(r-1)eta^2+nu=(c+r)/(c+1)^2. The x^2 coefficient of the selected kernel is

    det[C_r e_0-(D-nu)p-nu q | J_K]
      +nu*(d/dy det[e_0 | (J-yI)_K]) at y=0,                       (4)

where K is the selected column list and only the first r rows are used.

Here are explicit evaluations of these maximal minors. After multiplying by L^(-1), the U minor deleting row k has nonzero determinant exactly for h<=k<l: the unique matching of increasing rows to columns uses only the main or upper diagonal. Its value is P_h P_l/P_(k+1). The Laplace sign cancels the alternating sign of the first column, whose entries are E_k times the corresponding normalized scalar, with the sign (-1)^k. In particular det[e_0|J_K]=P_h P_l sum_(k=h..l-1)delta_(k+1). For J-yI use its formal LU factorization at y=0, with leading principal determinants P_j(y), upper pivots P_(j+1)(y)/P_j(y), lower weights lambda_j P_(j-1)(y)/P_j(y), lambda_j=alpha_(2j)alpha_(2j-1). Then E_k(y)=prod lambda_j/P_k(y), and the same maximal-minor identity holds with delta_(k+1)(y)=E_k(y)/P_(k+1)(y). Logarithmic derivatives at zero are -d_k for P_k, d_k for E_k, and d_k+d_(k+1) for delta_(k+1). Thus (4), divided by P_h P_l, is

    sum_(k=h..l-1) delta_(k+1)
       [C_r-(D-nu)S_k+nu K_k+nu(-d_h-d_l+d_k+d_(k+1))].

Insert (2). The terms c(t_h+t_l-t_k-t_(k+1)) cancel in the weighted sum by telescoping squares. Use delta_(k+1) S_k=1-c delta_(k+1) and the elementary identity

    3 k delta_(k+1)=(k+1-c-2)u_(k+1)-(k-c-2)u_k.

The resulting scalar is exactly

    G_(h,l,r)=(C_r+cD-nu(c+h))(u_l-u_h)+(l-h)(nu*u_h-D).             (5)

It is nonnegative for all 0<=h<l<=r. Before telescoping, raising r increases each bracket by theta+eta^2(r-S_k)>=0, so it suffices to take r=l. Put A_*=C_l+cD-nu(c+l-1), and bar_delta=(u_l-u_h)/(l-h)>=delta_l. Dividing (5) by l-h and subtracting the adjacent case h=l-1 gives exactly

    (A_*-nu)(bar_delta-delta_l)>=0,

because A_*-nu=(l-1)(c*l+2c+2l)/(2(c+1)^2(c+2)). The adjacent case is (C_l+cD+l*nu)*delta_l-D. Put

    H_l=(C_l+cD+l*nu)/D=(2c^2+4cl+l^2+l)/(2(c+l)).

We have H_1=c+1=1/delta_1, and

    (c+2l)H_(l+1)-(c+2l+1)H_l
         = l(l-1)(l+1)/(2(c+l)(c+l+1)) >=0.

The delta ratio in (2) proves H_l delta_l>=1 inductively. This proves (5) and completes the normalized case without exceptions or rank cutoffs.

## 3. Original corner formula

Let r=R+1, R>=1, and column list (0,j_1,...,j_R), j_1>=1. Put M_(s,j)=m_(s+j-1), 0<=s<=R, j in the positive column list, and A=M on rows 1,...,R. A_0=det A. Define P to be the determinant obtained by replacing row 1 of A by row 0 of M, T=v^T adj(A) b with v_j=m_(j-1), b_i=m_(i-1). Define Q=0 unless j_1=1, in which case Q is det A with its first column replaced by b.

The Schur complement of F_0, dividing by x^R, is det[f_(i+j-1)-x f_(i-1)f_(j-1)] (i=1,...,R). Its constant term is A_0. The coefficient of x is R*eta*A_0-T. Its x^2 coefficient is exactly

    C_R A_0 + theta P + eta Q - eta(R+1) T.                         (6)

Indeed the positive-index f block has linear coefficient eta A, quadratic coefficient theta A-nu times the row-retreated block. Only retreating the first row contributes, by duplicate rows; this gives -nu P. The rank-one update determinant identity is exact, det(A(x)-x b(x)v(x)^T)=det A(x)-x v(x)^T adj(A(x))b(x). Its linear inner correction is eta[(R+1)T-P-Q] using f_0=1 and (1). Since eta-nu=theta, (6) follows.

In the original moment row basis, A_0=det[e_0|M], P=-det[e_1|M], T=-det[h|M]. If j_1=1, Q=det[e_0|h|M_other], where M_other deletes the first moment column. Use the monic-polynomial row change, then L^(-1) on the first R+1 rows. For (6) except the Q term, the first column before L^(-1) has entries (-1)^k P_k a_k, where

    a_k=C_R+theta d_k-eta(R+1)t_k, 
    V_k=sum_(j=0..k) omega_j a_j.

After L^(-1) it is (-1)^k E_k V_k. If j_1>1, all remaining columns are N=U B' (TN), and Laplace expansion proves (6) if V_k>=0. If j_1=1, the first moment column becomes L^(-1)e_0, with entries (-1)^k E_k, and the others are TN. In the Q term the two special columns become (-1)^k E_k S_k and (-1)^(k-1) E_k K_k. Two-column Laplace expansion on k<l combines the terms of (6) into the same TN complementary minor times E_k E_l times

    W_(k,l)=V_l-V_k+eta(S_k K_l-K_k S_l).                            (7)

Thus it is enough to prove V_k>=0 and W_(k,l)>=0. For the linear band, the same computation replaces V_k by R*eta*S_k-K_k, with no Q term. Its increments are nonnegative since 1-omega_j<=j*eta*omega_j<=R*eta*omega_j by the product bound following (2). This proves the linear band, whether the first positive column time j_1-1 is zero or not.

## 4. Scalar inequality for the original corner

Let B_R=C_R/eta=R/(c+2)+R(R-1)/(2(c+1)), D_R=R+1+c/(c+2). Using (2), (7) becomes

    W_(k,l)/eta = sum_(j=k+1..l)
       [omega_j (B_R+(j+c)/(c+2)+R-k)+S_k-D_R].                   (8)

For fixed k the summand is nonincreasing in j: its successive difference is omega_j/(2j+c+2) times [(j+1)/(c+2)-B_R-R+k], nonpositive for j<R. Thus it suffices to prove W_(k,R)>=0. Put X_k=W_(k,R)/eta including X_R=0. Then

    X_(k+1)-X_k=D_R-S_R-omega_(k+1)[B_R+(k+1+c)/(c+2)].

These differences are nondecreasing with k, by the same omega-ratio computation omitting R-k. It suffices that the last difference is nonpositive. By the S_R identity this is equivalent to omega_R A_R>=B'_R, where

    A_n=2n+c+1+n(n-1)/(2(c+1))+(2n+c)/(c+2),
    B'_n=n+c+1+c/(c+2).

Both are positive, A_0=B'_0. Direct expansion gives

    (2n+c+1)A_(n+1)B'_n-(2n+c+2)A_n B'_(n+1)
      = n[2c^3+c^2 n^2+c^2 n+8c^2+4c n^2+2c n+2c+4n^2-4]
        /(2(c+1)(c+2)^2) >=0,

for every integer n>=0 and c>=0 (n=0 gives zero). Hence A_n/B'_n>=1/omega_n inductively. This proves X_k>=X_R=0 and (8) for all l. Finally, W_(0,k)=V_k-C_R+eta K_k; K_k<=R(R+1)/(2(c+2))<=B_R since 1-omega_j<=j/(c+2) for j>=1. Thus V_k>=0. This proves the quadratic original corner band.

## 5. Finish and scope

The Schur reduction in Section 1 covers arbitrary two-sided gaps. If F_0 is avoided, one index list is strictly positive and shifting it down by one after factoring x from each row gives an f minor. Rank one follows directly from the recursion. All polynomials are homogeneous in a,x, so the scalar coefficient signs at a=1 establish the stated nonnegativity in a even at a=0.

Prior work: [Agent15 all-rank lowest two bands for mixed z at 0<=c<=1](ramanujan-affine-token-agent15.md); [Agent41 all-intercept zero-shift spectral theorem](ramanujan-affine-spectral-agent41.md) and [rank-dependent normalized bands](ramanujan-affine-spectral-bands-agent41.md); [Agent20 previous spectral corner thresholds](ramanujan-zero-corner-bands-agent20.md). The present proof does not use a spectral density, asymptotic approximation, or any of their positivity estimates. The higher coefficients, and the third band for independent nonzero z, remain open. Local exact rational determinant diagnostics at c=0,1/3,1,2,10,100 agree with the formulas (1,896 determinant/band cases); the finite diagnostics are not premises of the proof.
