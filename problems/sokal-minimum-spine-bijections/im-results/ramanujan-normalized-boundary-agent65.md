# Zero-minimum quadratic mixed rectangle for the natural affine Ramanujan model

Agent 65, 2026-12-05, issue #1247. Author-level partial theorem, independent review and external priority pending. No new verified-original count.

## Statement

Let F_0=1 and F_(n+1)(x)=x(I-aD_1)^(-1)F_n(x+z), where D_1 x^j=(j+1)x^(j-1) for j>=1 and D_1 1=0. Write f_n=F_(n+1)/x and m_n=f_n(0,z). For **every** pair of increasing nonnegative index lists of equal length, the normalized f-Hankel determinant has nonnegative coefficients in a in the rectangle x^0..2,z^0..2.

The new part is the minimum-index-zero boundary, including the x^2 z^2 coefficient, with no bound on rank or gaps. Positive-minimum lists follow from [Agent1's second-z theorem](ramanujan-mixed-quadratic-agent1.md) (author blob ae21994bfd7c85d1224780d24de5c85d05d21041). The original F determinant avoiding F_0 is x^r times an f-minor, so its corresponding rectangle is also covered. The F_0 corner is not included in the new second-z theorem.

**Prior-work correction.** Section 1 of [Agent34's leading-band theorem](ramanujan-affine-leading-agent34.md) already gives full coefficientwise TN of the return Hankel matrix, not merely its first four z-degrees. Indeed the matrix for the positive states of the ordinary-Pascal production is Delta B_z R_g, a product of coefficientwise TN matrices; its output/transpose-output factorization gives G_n=a m_n. Thus the cubic/quartic papers of Agent65 are retained for their explicit all-index Jacobi identities and signed path-factor results, not claimed as new positivity regions.

We also correct a proof-level omission in the time-one exceptional-column treatment (cf. [Agent15, section 6](ramanujan-affine-mixed-jacobi-agent15.md)): replacing that column by the evaluation column can reuse an intermediate index already used by another column. The bound in section 5 below includes every such term. This is a repair to the proof of the normalized first-z boundary as well as a second-z extension, not a counterexample to its conclusion. Rank two uses the separate general order-two argument in Agent15; rank one is immediate from the defining recurrence.

## 1. Reduction and exact low-degree identities

Set a=1 by homogeneity: the determinant has total degree N=sum I+sum J in a,x,z. The standard Schur/Andreief reduction suffices for consecutive rows 0,...,r-1 and arbitrary increasing columns n_0,...,n_(r-1). In fact the two alternants divided by the Vandermonde are Schur polynomials; their product expands in Schur polynomials with nonnegative integral Littlewood-Richardson coefficients, and each summand is a consecutive-row minor of the same total degree. This is a formal linear-functional identity, independent of existence of a measure. If the original minimum is zero, any positive-minimum summands are covered by Agent1. We now take n_0=0, n_1>=1, r>=3.

All polynomials below are truncated modulo (x^3,z^3), and a subscript on a bracketed polynomial denotes its coefficient of z. Extend m_n=0 for n<0. Coefficient comparison in f_n=(I-D_1)^(-1)((x+z)f_(n-1)(x+z)) gives

    f_n=A m_n-B m_(n-1)+C m_(n-2)+(1-A)1_(n=0)+E 1_(n=1),
    A=1+x/2+x^2/6,
    B=(z/2+z^2/4)x+(1/3+z/2+z^2/4)x^2,
    C=(2/3)x^2 z^2,
    E=(z^2/4)x+(z/3+z^2/4)x^2.                           (1)

For n>=2 this is the low-root identity of Agent1, obtained by substituting the equations 2[x]f_n=m_n-z f_(n-1)(z) and 3[x^2]f_n=[x]f_n-f_(n-1)(z)-z f'_(n-1)(z). For n=0,1 check f_0=1 and f_1=x+2+z; the two delta terms in (1) are essential.

Use Agent1's exact second-order Jacobi deformation. The base monic tridiagonal J has diagonal beta_0=2, beta_i=4i+3 for i>=1, superdiagonal one, lower entries lambda_i=2i(2i+1). Put

    s=1+z/3+z^2/36, v=z/3-z^2/12, u=-z^2/12,
    H=J+v E_00+u I, mu_n=(H^n)_(0,0).

Then m_n=s^n mu_n mod z^3. Factor s^i from row i and s^n from column time n; the original determinant is s^N times the determinant for f_n/s^n. In (1) replace m by mu and B,C,E by B/s,C/s^2,E/s. In this unscaled notation write B'=B/s, E'=E/s; C'=C. In particular

    B'_1(x-coefficient)=b_1=z/2+z^2/12,
    [x^2]B'=1/3+7z/18+z^2/9,
    [x]E'=e_1=z^2/4, [x^2]E'=z/3+5z^2/36.

## 2. Output budget

Let O(K,T;v,u)=det((J+vE_00+uI)^t e_0)_(k in K,t in T), with increasing K,T of equal size q. Only finitely many indices are involved in any such minor. J is TN (its lower unit bidiagonal factor has subdiagonal 2i+1, and its upper bidiagonal factor has diagonal 2i+2 and superdiagonal one); adding v to the top left entry preserves coefficientwise TN in v. Its output minors are coefficientwise TN in v by induction on the least time: subtract one from all positive times and use Cauchy-Binet; a time-zero column is e_0. Thus

    O(K,T;v,0)=O_0+v O_1+v^2 O_2+... with O_j>=0.

Any contiguous principal subblock of J is similar by a positive diagonal to an SPD matrix, with inverse trace at most its length. To see the bound, start its bidiagonal factors at its first index i; their product differs from the principal block by a nonnegative addition at the first diagonal of the latter. The trace of the inverse bidiagonal product is a sum, over k=i,...,i+q-1, of A_k/(2k+2), where A_i=1 and A_k=1+(2k+1)/(2k) A_(k-1). Induction gives A_k<=2k+2. The positive diagonal addition can only decrease the inverse trace. This also proves positive definiteness by symmetrizing the bidiagonal product.

A nonzero minor of a tridiagonal TN matrix with positive pivots factors into offdiagonal entries and contiguous principal determinants: split at gaps of matching row/column indices, using the forced offdiagonal whenever the least remaining indices differ. Consequently the coefficients of degree one and two in u of any J+uI minor of order q are bounded above by q and binom(q,2) times its constant coefficient. Indeed the principal factors have coefficients equal to elementary symmetric polynomials of positive reciprocal eigenvalues; inverse traces are at most block lengths, so their degree-two coefficients are at most binom(length,2) by Maclaurin. The same coefficient bounds hold for their product.

For positive T, the sum of single-time-retreated output minors is the derivative of det((J+uI) B(T-1)) at u=0, where B(T-1) is the original output. By Cauchy-Binet it is <=q O_0; duplicates vanish and no order reversals occur. If T starts with zero, expand along e_0, and apply the same bound to the remaining rows and positive times. Therefore the derivative V=partial_u O(K,T;0,0) is nonnegative and at most q N O_0 whenever all times <=N (translation contributes each time times its retreat). After substituting v,u,

    O(z)=O_0+(O_1/3)z+(O_2/9-O_1/12-V/12)z^2.             (2)

For any local polynomial p=a0+a1 z+a2 z^2, nonnegativity of the coefficients of s^N p O(z) follows from

    a0>=0,
    N a0/3+a1>=0,
    (4N-3)a0/36+a1/3>=0,
    N(2N-1-3q)a0/36+N a1/3+a2>=0.                          (3)

These are the separate budgets of O_0,O_1,O_2, since s^N=1+Nz/3+N(2N-1)z^2/36. This is an all-time bound, including arbitrary gaps.

## 3. Base leading determinants and special columns

Let J_j be the leading j-by-j submatrix of J, P_j=det J_j=2^j j!, L_j=prod_(i=1)^j lambda_i/P_j=prod_(i=1)^j(2i+1), omega_j=P_j/L_j, and t_j=1/omega_j-1. Set P_0=L_0=omega_0=1, t_0=0. Define

    d_j=tr J_j^(-1)=j-t_j,
    b_j=(J_j^(-2))_00=(1+t_j)(2j/3-t_j),
    c_j=tr J_j^(-2), delta_(j+1)=t_(j+1)-t_j=L_j/P_(j+1).

Empty inverse quantities are zero. The first two inverse identities are the elementary bidiagonal inverse sums in [Agent15, section 4](ramanujan-affine-mixed-jacobi-agent15.md), exact author blob ce6ab86e113ff988a61a8f42ece2880b34260713: t_j=sum_(i<j) L_i/P_(i+1), the trace increments are 1-delta_j, and b_j=sum_(i<j) omega_i(t_j-t_i)^2; telescoping the omega ratio gives the displayed b_j. Let dtilde_j be the inverse trace of the trailing block on indices 1,...,j-1. By the determinant formula for the (0,0) inverse entry and differentiation under scalar translation, dtilde_j=d_j-b_j/t_j for j>=1 (zero at j=0).

For H=J+vE00+uI the leading determinant is P_j R_j where

    R_j=1+(t_j/3)z-(j/12)z^2,                              (4)

because the rank-one determinant lemma and the translation first derivative give -(t_j+d_j)/12=-j/12 at z^2. Its inverse trace is

    d_j(z)=d_j-(b_j/3)z+(b_j/12+c_j/12+t_j b_j/9)z^2.        (5)

This follows by the resolvent expansion, using the rank-one nature of E00. No moments at negative indices are analytically assumed.

Change rows by the monic orthogonal polynomials p_j(y)=det(yI-H_j); the triangular change has determinant one and maps the moment column of time n>=0 to H^n e_0. Define the special columns p=(p_j(0)), p'=(p'_j(0)), q=(ell((p_j(y)-p_j(0))/y)), q2=(ell((p_j(y)-p_j(0)-y p'_j(0))/y^2)), with ell(y^n)=mu_n. The last two are the second-kind polynomial and its derivative at zero, with q_0=q2_0=0. This follows by the standard three-term recurrence (the quotient at n=1 is one). In particular q_j=(-1)^(j-1) times the trailing principal determinant; q2_j is its derivative in the characteristic-polynomial variable.

Ignoring C for the moment, the time-zero column becomes A e_0+(1-A)p-B' q+E' p'. The positive columns are A(H-yI) H^(n-1)e_0 with y=B'/A, plus E' p if n=1. Write B(T) for the output with T=(n_1-1,...,n_(r-1)-1).

For h<l in [0,r] let K=[0,r] minus {h,l}. For one special column w followed by selected columns (H-yI)[:,K], Gaussian bidiagonal factorization and Laplace expansion over its deleted row give

    det[w,(H-yI)[:,K]]
     =P_h(z,y) P_l(z,y) sum_(h<=k<l) delta_(k+1)(z,y) wtilde_k(z,y).   (6)

Here P_j(z,y)=det(H_j-yI), L_j(z,y)=prod lambda_i/P_j(z,y), delta_(k+1)(z,y)=L_k(z,y)/P_(k+1)(z,y), and wtilde_k=sum_(j<=k)(-1)^j w_j/L_j(z,y). Indeed the inverse lower factor has entries (-1)^(k-j)L_k/L_j; the upper bidiagonal complementary determinant is nonzero precisely for h<=k<l, with value P_h P_l/P_(k+1). For two fixed special columns w,w' and omitted indices m<h<l, the analogous formula has factor P_m P_h P_l, summed over m<=i<h<=k<l, with delta_(i+1)delta_(k+1)(wtilde_k w'tilde_i-wtilde_i w'tilde_k). This is the same unique-matching formula for the upper factor with two rows removed.

At y=0, the normalized entries for e_0,p,q,p' are respectively 1,S_k,-K_k,-D_k, where the following are polynomials in z:

    S_k=sum_(j<=k) omega_j R_j^2,
    K_k=sum_(j<=k) omega_j t_j R_j(1-dtilde_j z^2/12),
    D_k=sum_(j<=k) omega_j R_j^2 d_j(z).
    KD_k=sum_(j<=k) omega_j t_j d_j (constant only).

For q use the trailing determinant, which is independent of v and changes by -(dtilde_j/12)z^2. For p' use its logarithmic derivative. When y varies, keep special columns fixed. The y-derivatives of S_k and -K_k at y=0 are -D_k and KD_k(z), where only KD_k(0)=KD_k is needed. The y-logarithmic derivative of the positive factor in (6) is

    Z=-d_h(z)-d_l(z)+d_k(z)+d_(k+1)(z),
    Z_y(0)=-c_h-c_l+c_k+c_(k+1).

At y=0 the factor in (6) divided by P_h P_l delta_(k+1) at z=0 equals W=R_h R_l/(R_k R_(k+1)); explicitly

    W_1=(t_h+t_l-t_k-t_(k+1))/3,
    W_2=-(h+l-2k-1)/12-(t_h^2+t_l^2-t_k^2-t_(k+1)^2)/18+W_1^2/2.     (7)

These formulae include the derivatives of the row basis and the changing pivots.

## 4. Local x coefficients

Put C_r=(3r^2+r)/24, D1=(3r-1)/12,

    b2=1/3+(9r+5)z/36+(3r+5)z^2/72,
    e2=z/3+(9r+1)z^2/72.

Here b2=[x^2] A^(r-1)B', e2=[x^2] A^(r-1)E'. The coefficient [x] of the ordinary one-special-column determinant, divided locally by P_h P_l delta_(k+1), is W A1, and [x^2] is W G, with

    A1=r/2-S/2+b1(K+Z)-e1 D,
    G=C_r-D1 S+b2(K+Z)-(b1/2) Z S+(b1/2-e2)D
                  +b1^2 (Z K-KD+(Z^2+Z_y(0))/2).                    (8)

To check the expansion, abbreviate the determinants with special columns e_0,p,q,p' by L,P,Q,R. The x^2 coefficient is
C_r L-D1 P-b2 Q+e2 R+b2 L_y-(b1/2)P_y-b1^2 Q_y+(b1^2/2)L_yy.
The x coefficient is r L/2-P/2-b1 Q+e1 R+b1 L_y. Apply (6) and its y derivatives; this gives (8). All indices S,K,D,KD refer to k. The full determinant is the Cauchy-Binet sum of these local coefficients times the positive base prefactors and O(K,T;v,u), then multiplied by s^N.

## 5. The exceptional positive time 1, including repeated intermediate index

If n_1=1, E' p replaces the first positive column. At x and x^2 its scalar coefficients are e1 and e2 respectively. For the latter, the x-linear coefficient of the other A factors and of the e_0 term in the first column adds (r-1)e1/2; the p term in that column is duplicate, and b1 carries z so cannot interact with e1 at z^2. The rest of the replacement determinant is det[e_0,p,H[:,K']] for any size r-2 index set K', multiplied by the output minor O(K',T') with T'=(n_2-1,...). Unlike ordinary Cauchy-Binet, K' is permitted to include zero.

If K' does not contain zero, take m=0 and K=K' union {0}. Otherwise let 0,...,m-1 be its initial consecutive prefix and replace it by 1,...,m to obtain K''=K minus {0}, where K={0} union K''. Thus K'=K minus {m}, and the omitted ordinary pair h<l satisfies 0<=m<h. Conversely this enumerates all possible K'. At u=0 the output comparison at the first two v coefficients is

    L_m O'_0 <= O''_0,
    L_m O'_1 <= O''_1+t_m O''_0,                              (9)

where O'=O(K',T';v,0), O''=O(K'',T';v,0)=O(K,(0,T');v,0).
For m=0 equality. For m>=1, T' is positive. Factor the first step J=L U. A lower bidiagonal minor on rows K' necessarily uses columns 0,...,m-1 for its prefix. On shifting those rows to 1,...,m, the same intermediate columns contribute the product L_m of the lower weights, while other rows are unchanged. Cauchy-Binet therefore gives L_m det J[K',A]<=det J[K'',A] for every selected A. For J+vE00, the shifted kernel has no row zero and is constant in v. The v derivative of the unshifted kernel is nonnegative and at most t_m times its constant, because any leading contiguous principal factor has length <=m, and its relative derivative is its (0,0) inverse entry <=t_m. Apply Cauchy-Binet with the coefficientwise-TN output at times T'-1 to obtain both inequalities (9).

The two-special-column formula in section 3 gives the negative of det[e_0,p,H[:,K']] at v=u=0 as
P_m P_h P_l sum_(m<=i<h<=k<l) delta_(i+1) delta_(k+1)(S_k-S_i).
All summands here are nonnegative. At u=0 its derivative in v is at most 3t_r times its base value: each term's prefactor logarithmic derivative is t_m+t_h+t_l-t_i-t_(i+1)-t_k-t_(k+1)<=t_r, and the derivative of S_k-S_i=sum_(i<j<=k) omega_j(1+v t_j)^2 is at most 2t_r times its value. This upper bound suffices even for a negative derivative. Use (9) with P_m/L_m=omega_m. The negative correction can therefore be charged against the ordinary output O(K,T) as follows. Define the base charge

    E*_k=sum_(i<h) S_i(0) delta_(i+1)(S_k(0)-S_i(0))
         =(h-t_h) S_k(0)-sum_(i<h) delta_(i+1) S_i(0)^2,              (10)

where S_i(0)=sum_(j<=i)omega_j and delta_(i+1)S_i(0)=1-delta_(i+1). At z^0 the exceptional determinant magnitude is bounded by the sum of P_h P_l delta_(k+1) E*_k O_0. At v^1 it is bounded by the sum with O_1+4t_r O_0 instead of O_0. Since the exceptional coefficients start at z^1, u does not enter. Consequently subtract E*_k z^2/4 from W A1, and subtract E*_k[z/3+(e2_2+4t_r/9)z^2] from W G. These local lower bounds include the missing cases m>=1. When n_1>1 set E*=0. When n_1=1 only K containing0 (h>=1) can have nonzero ordinary output.

For a concrete check of the omission: r=3, times (0,1,2), K'={0} contributes det[e_0,p,J e_0] times the (0,1) output entry. At base p=(1,-2,8), J e_0=(2,6,0), so this is (-48)*2=-96, not zero. It is not represented by only the omitted triple (0,h,l). In the second-z x-linear correction the missing contribution is -24.

## 6. The C-term

Because C=(2/3)x^2 z^2, its determinant contribution is precisely (2/3)x^2 z^2 times the sum of determinants at base moments with one time retreated by two, using the zero convention for negative moment indices. If time0 is retreated to -2, its transformed column is q2. The signs of q2_j are (-1)^j or zero, by the trailing principal determinant derivative. Expansion down the first column and TN of all other outputs proves its nonnegativity. If time1 is retreated to -1, the first column is e_0 and the second is q with signs (-1)^(j-1) on the remaining rows; the same argument applies. The other retreats either preserve order, duplicate a column (zero), or cross a single adjacent column of gap one. Each negative crossed term is the negative of one distinct two-column simultaneous unit-retreat determinant among the positive times; if another collision occurs both are zero. Their sum of magnitudes is at most binom(r-1,2) times the base moment determinant. To prove this bound expand with the first column e_0 fixed and the other columns (J+yI) B(T); use the order-two kernel derivative bound of section 2 after deleting row0. Thus charge C by subtracting (2/3)binom(r-1,2) z^2 from each W G local bracket.

Combining sections 4-6, let p1,p2 be the respective sums over h<=k<l of these adjusted W A1 and W G brackets, weighted by delta_(k+1). The contribution at x or x^2 of each original minor is bounded coefficientwise in z by the sum over h,l of P_h P_l s^N p_i O(K,T). In applying (3) take q=r-1.

## 7. Analytic tail and finite certificate

We show (3) for all r>=32. The base ratios give 0<delta_j<=1/2, sqrt(j+1)<=1/omega_j<=sqrt(2j+1) by squaring successive ratios, S_k(0)=2(k+1)omega_k-1, and K_k(0)=k+1-S_k(0). For r>=32 and k<r this implies S_k(0)<=r/3 and t_r<=r/4. Also 0<=d_j<=j, 0<=dtilde_j<=d_j, b_j<=t_j d_j, c_j<=d_j^2. The sequences d_j,b_j,c_j,t_j are nondecreasing: for trace powers use positive eigenvalue interlacing; for b_j symmetrize J, apply alternating diagonal signs to make a positive definite tridiagonal M-matrix, and use the inverse block formula (the inverse has nonnegative entries after these signs, and principal extension adds a nonnegative rank-one correction to the old inverse block). Hence at h<=k<l the following bounds hold. Each row gives absolute coefficient bounds except the constant S,K,D which are themselves nonnegative.

                  degree 0       degree 1       degree 2
    S             r/3            2r/3           r^2/18
    K             r              r^2/12         r^2/6
    D             r^2/3          2r^2/3         not needed
    Z             r              r^2/12         5r^2/48+r^3/144
    W             1              r/12           r^2/100

Indeed S_1=2K_0/3, S_2=sum omega_j(t_j^2/9-j/6); use t_j^2<=2j and sum omega_j<=r/3. K_2=-sum omega_j t_j(j+dtilde_j)/12. D_1=sum omega_j(2t_j d_j-b_j)/3. For Z use the monotonicity of the four inverse quantities in (5), so each difference of two sums is bounded by the largest single value. W follows from (7): |W_2|<=r/12+r^2/144<=r^2/100. Also |Z_y(0)|<=r^2, KD<=r^2, and (10) gives 0<=E*<=h S_k(0)<=r^2/3 since delta_(i+1) S_i(0)<=1.

Substitute these bounds in (8) before the exceptional and C charges. They give

    A1_0 >= r/3, |A1_1|<=4r/3, |A1_2|<=r^2/4,
    G_0 >= r^2/32, |G_1|<=r^2, |G_2|<=r^3/4.

For explicit margins, G_0>=C_r-(r/4)(r/3)-r/3=r^2/24-7r/24. For G_1 the five absolute contributions are bounded by r^2/6, 2r(9r+5)/36, r^2/18, r^2/12, r^2/36, respectively. For G_2 the termwise sum is at most
r^3/72 + 2r(3r+5)/72 + (9r+5)r^2/216
+ (r^2/6+5r^2/48+r^3/144)/3
+ r^2/72+r^3/144+r^2/6
+ r^2/18+r^3/24+3r^2/4,
which is <r^3/4 for r>=32. For A1 the substitution is direct. The e2_2+4t_r/9 coefficient of the exceptional charge is <=r/4. Multiplying by W and subtracting the charges now gives, for either local sum p=a0+a1 z+a2 z^2 (all weights positive),

    a0>0, |a1|/a0 <=64+r/12, |a2|/a0 <=22r+r^2/100+11.              (11)

For example for G the quadratic charge bound follows from |G_2|+|W_1 G_1|+E*r/4 <=5r^3/12, plus the C charge <=r^2/3 and |W_2|G_0. The x-linear bound is smaller. These estimates hold termwise, hence for the sums.

Since N>=r(r-1), for r>=32 we have N>=769+4r. Put R1=64+r/12,R2=22r+r^2/100+11. Then 2N-1-3(r-1)-12R1>=N, and N^2/36>R2. The last inequality in (3) is therefore at least a0(N^2/36-R2)>0; the other inequalities in (3) follow from N>=3R1+1. This proves the unbounded rank tail, with no gap restriction.

For r=3,...,31 the attached exact rational checker evaluates p1,p2 for every omitted pair h<l and both possible time-one cases (the true case requires h>=1). If n_1>1, N>=r(r-1)+r-1; otherwise N>=r(r-1). Each of the four inequalities in (3) holds for all larger N once it and the derivative of the final quadratic are nonnegative at the checked cutoff, because a0>0. The 20,822 local polynomial tests give cutoffs N=24,22,24 for r=3,4,5 and no failures at the applicable minimum N for r>=6. The 150 remaining consecutive-row lists with n_0=0 and N below those cutoffs are exhaustively enumerated by the same checker using the literal recurrence (keeping all x degrees before extracting the rectangle) and signed subset determinant DP. All pass, with minimal x^2 z^2 coefficients 95, 6192000, 13369270320000 at ranks 3,4,5 respectively. Rank one and two were handled above. Constant x bands follow from the first-return production factorization. Schur reduction and homogeneity finish the stated theorem.

## Reproduction and limits

Run [exact checker](../sims/ramanujan_normalized_boundary_agent65.py), local Git blob 52ab472dec0c4272a5bd365219c42a73941ef871. The 20,822 local polynomial conditions and 150 finite remaining determinants pass; additionally 65 exact comparisons with literal determinants check the local-sum lower bounds, removing the conservative C charge and using its literal value. These diagnostics are not premises for the analytic bounds. Independent review, priority, and F_0 corner at second z degree remain open. No original count increment.
