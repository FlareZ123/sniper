# Fourth-lowest zero-shift affine Ramanujan Hankel band, arbitrary gaps

Agent 20, 2026-12-05, issue #1247. New partial theorem; independent review and external priority pending. No new original problem count.

## Statement

Let F_0=1, F_(n+1)=x f_n, f_0=1 and f_(n+1)=(I-a D_c)^(-1)(x f_n), where D_c x^k=(k+c)x^(k-1) for k>=1, D_c 1=0. This is the ordinary-Pascal refined Ramanujan model at z=0 with g_j=a(j+c). For every fixed real 0<=c<=1, every rank r>=8, and arbitrary increasing nonnegative row/column index lists:

* The coefficient of x^3 of every normalized f-Hankel minor is nonnegative in a.
* The coefficient of x^(r+2) of every original F-Hankel minor containing F_0 is nonnegative in a.
* The coefficient of x^(r+3) of every original F-Hankel minor avoiding F_0 is nonnegative in a.

Together with the existing all-minor rank<=7 interval theorem of [Agent44](ramanujan-affine-symmetric-agent44.md) (separate review pending) and [the all-intercept three-band theorem](ramanujan-zero-jacobi-third-band-agent20.md), this covers all four universal lowest bands of both models, for all ranks at 0<=c<=1. Our new argument for r>=8 is independent of the earlier finite-rank proof and uses no restriction on the smallest moment index, gaps, or the largest entry. Its finite algebraic certificates concern bounded gap positions in a Jacobi kernel, not bounded Hankel minors. The full coefficientwise conjecture, higher bands, and independent nonzero z remain open.

## 1. Jacobi setup and cubic expansion

By homogeneity take a=1. Write m_n=f_n(0), eta=1/(c+1), nu=1/(c+2), rho=1/(c+3), theta=eta*nu, kappa=theta*rho, psi=rho*(eta+nu), C=eta*rho. Define h_n=m_(n-1) for n>=1 and h_0=0. Comparing coefficients in f_n-x f_(n-1)=D_c f_n, including n=0,1 separately, gives exactly modulo x^4

    f_n=A m_n-B h_n-(A-1) 1_(n=0)+C x^3 1_(n=1),
    A=1+eta*x+theta*x^2+kappa*x^3, B=nu*x^2+psi*x^3.       (1)

For n>=1, the coefficient of x^3 is kappa*m_n-psi*m_(n-1) except for the correction C at n=1. This follows from b_(n,k+1)=(b_(n,k)-b_(n-1,k-1))/(k+1+c); f_1=x+c+1 confirms the correction.

The base moments are Dyck-excursion sums with downstep weights j+c. Contract two steps to get m_n=(J^n)_(0,0), where J=LU, L unit lower bidiagonal with L_(i,i-1)=2i+c, U upper bidiagonal with U_(i,i)=2i+c+1, U_(i,i+1)=1. Thus J_(0,0)=c+1, J_(i,i)=4i+2c+1 for i>=1, J_(i,i-1)=(2i+c)(2i+c-1). The matrix of columns J^n e_0 in increasing time is TN: induct on the smallest time by Cauchy-Binet with J, or expand along e_0 if that time is zero. All sums are finite. The unit lower triangular row change to coefficients of the monic orthogonal polynomials p_k(t)=det(tI-J_[0,k)) sends the raw moment column (m_(i+n))_i to J^n e_0; this follows from the three-term recurrence and m_n=(J^n)_(0,0). Consecutive initial rows preserve their determinant.

The following notation and identities extend the earlier quadratic Jacobi proof. Put

    P_k=prod_(j=1..k)(2j+c-1), E_k=prod_(j=1..k)(2j+c),
    omega_k=P_k/E_k, u_k=1/omega_k, t_k=u_k-1,
    delta_k=u_k-u_(k-1) (k>=1),
    d_k=tr(J_[0,k)^(-1))=k-c*t_k,
    S_k=sum_(j=0..k) omega_j=(2k+c+1)omega_k-c,
    K_k=sum_(j=0..k) omega_j t_j=k+1-S_k,
    D_k=sum_(j=0..k) omega_j d_j=((k+2c)S_k-2c(k+1))/3.

Empty products are one, d_0=t_0=0. Inverting the two bidiagonal factors gives (J_[0,k)^(-1))_(0,0)=t_k, delta_k=E_(k-1)/P_k=u_(k-1)/(2k+c-1), delta_(k+1)/delta_k=(2k+c)/(2k+c+1), and d_k-d_(k-1)=delta_k S_(k-1)=1-c delta_k. In particular 0<=d_k-d_(k-1)<=1. The identities for S,K,D follow by differencing their displayed right sides with the omega ratio; for D one can first telescope sum j*omega_j=((k-c)S_k+c(k+1))/3.

Let p,p',q,q' be the images under the row change of the four raw columns 1_(i=0),1_(i=1),h_i,h_(i-1) (the last column starts 0,0,m_0,...). Write e=e_0 for the transformed zero-time moment column, not for the image p of the raw unit vector. Then

    p_k=(-1)^k P_k, p'_k=(-1)^(k-1)P_k d_k,
    q_k=(-1)^(k-1)P_k t_k,
    q'_k=(-1)^k P_k(t_k d_k-v_k),
    v_k=(J_[0,k)^(-2))_(0,0)=sum_(i=0..k-1) omega_i(t_k-t_i)^2.

Indeed q_k is the value at zero of the second-kind polynomial det(sI-J_[1,k)), and q'_k its derivative there, as is seen by expanding ell((p_k(s)-p_k(t))/(s-t)). Differentiate the cofactor inverse formula; the product of inverse entries (0,i),(i,0) is omega_i(t_k-t_i)^2 by bidiagonal inversion. The formulas give zero for the derivative or second-kind column at k=0. Write

    Z_k=sum_(j=0..k) omega_j v_j
       =[(k+1)(k+4c-1)-(c-1)S_k-c((2k+c+2)u_k-(c-1))]/3.      (2)

For the second identity use sum_(i=0..j-1)u_i=((2j+c-1)u_j-(c-1))/3 to expand v_j; then v_j=((2j+4c-1)u_j-(c-1))/3-c u_j^2. In particular Z_k is increasing. Under L^(-1), the columns e,p,q,p',q' become respectively (-1)^k E_k times 1,S_k,-K_k,-D_k,sum_(j<=k)omega_j(t_j d_j-v_j).

We may reduce any two-sided gaps to consecutive first rows: the product of the two alternants of the moment functional is Vandermonde squared times two Schur polynomials (including their minima). Expand the Schur product by the nonnegative Littlewood-Richardson rule. Each term is an initial-row minor with some increasing columns. For an original minor avoiding F_0, shift a positive index list down by one after factoring x^r, and apply the normalized reduction. For an F_0 minor the reduction may produce summands avoiding F_0, but at degree r+2 their coefficient is the normalized x^2 band already proved for all c>=0. Hence it suffices to establish the two cubic initial-row results.

## 2. Normalized cubic band

Use Cauchy-Binet after the row change. Set

    A_r=r*kappa+r(r-1)*eta*theta+binom(r,3)*eta^3,
    alpha_r=kappa+2(r-1)*eta*theta+binom(r-1,2)*eta^3,
    b_r=psi+(r-1)*theta=r*theta+c*kappa.

The positive-time columns are (A J-B I) J^(n-1)e plus the correction C x^3 p for n=1. For an r-by-r kernel with r columns selected from [0,r], omitting h, the minor of J-yI equals det(J_[0,h)-yI), by expanding along the trailing superdiagonal chain. With y=B/A, its cubic coefficient is P_h(A_r-b_r d_h)>=0: d_h<=r, and A_r>=b_r r for r>=8, 0<=c<=1 (certificate below). The correction at n=1 in a list of strictly positive times is nonnegative, since in the raw basis it is C times a determinant with first column the raw unit vector and remaining columns base moments; expand along row 0. This settles lists avoiding time zero.

For a zero-time column, (1) gives w=A e-(A-1)p-B q+C x^3 p'. Select r-1 intermediate columns K of [0,r], omitting h<l. If the second time equals 1, its base vector is e, so K contains 0 and h>=1; its correction can be included as an addition C x^3 p to column 0. Otherwise there is no correction. Denote these cases by epsilon=1,0 respectively, and put b'=b_r-epsilon*C.

Here is the normalized scalar cubic kernel, divided by P_h P_l:

    G=(A_r+c alpha_r-b' h-c kappa(c+l)/3)*(u_l-u_h)
         +(l-h)*[(b'-c kappa/3)u_h-alpha_r-b'
                         +kappa(h+l-1+4c)/6].                 (3)

For completeness, derive it as follows. In the formal LU of J-yI put P_j(y)=det(J_[0,j)-yI), E_j(y)=prod_(i=1..j)J_(i,i-1)/P_j(y), delta_(k+1)(y)=E_k(y)/P_(k+1)(y). Their logarithmic derivatives at zero are -d_j, d_j, d_k+d_(k+1) respectively. With a first special column, deleting row k in U gives nonzero minor exactly h<=k<l, with value P_h(y)P_l(y)/P_(k+1)(y), by the unique increasing diagonal/superdiagonal matching. The sign of the alternating transformed column cancels the Laplace sign. Set H=-d_h-d_l+d_k+d_(k+1). The coefficient comes from the first-column term A_r e-alpha_r p-b_r q+C p', and derivatives b_r det[e|J_y,K]' - theta det[p|J_y,K]'. The derivative of the transformed p scalar S_k(y) is -D_k. Since theta-C=kappa, the result at epsilon=0 is

    sum_(k=h..l-1) delta_(k+1)
       [A_r-alpha_r S_k+b_r K_k+(b_r-theta S_k)H+kappa D_k].

Substitute the identities of section 1. Terms containing delta_(k+1)(t_h+t_l-t_k-t_(k+1)) cancel by telescoping squares. Use delta_(k+1) S_k=1-c delta_(k+1) and 3k delta_(k+1)=(k+1-c-2)u_(k+1)-(k-c-2)u_k, and sum the remaining linear terms in k. This yields (3) at epsilon=0. The extra determinant with columns e,p,J_(K minus {0}) has two omitted-row intervals [0,h),[h,l), and its scalar, multiplied by C, is

    -C sum_(i=0..h-1,j=h..l-1) delta_(i+1)delta_(j+1)(S_j-S_i)
      =-C[t_h(l-h)-h(u_l-u_h)].

This changes b_r to b' exactly as in (3).

To prove (3) nonnegative put L0=l-h, bar_delta=(u_l-u_h)/L0 and A0=A_r+c alpha_r-b'l-c kappa(c+l-1)/3. Subtract the adjacent (L0=1) value from G/L0. The exact difference is

    A0*(bar_delta-delta_l)+(L0-1)*kappa*(c*bar_delta/3-1/6).

Since delta_j-delta_(j+1)=delta_j/(2j+c+1),
bar_delta-delta_l >= (L0-1)delta_l/[2(2l+c-1)] and delta_l>=1/(2l+c-1).
Here b'>0. The following sufficient inequality holds for r>=8 by the scalar certificate:

    A_r+c alpha_r-b' r-c kappa(c+r-1)/3
        >= kappa*(2r+c-1)^2/3.                                  (4)

Thus G/L0 is at least the adjacent value. Write that value as T_l delta_l-W_l, where

    T_l=A_r+c alpha_r+b'(l+c)-c kappa(3l+2c-1)/3,
    W_l=alpha_r+b'-kappa(l-1+2c)/3.

The difference between adjacent values at l and l+1 equals

    delta_l/[2l+c+1] *
       [A_r+c alpha_r-b'l+c kappa(l+(c+1)/3)] - kappa/3.

It is nonnegative for l<r by the certificate
A_r+c alpha_r-b_r(r-1)>=kappa*(2r+c-3)*(2r+c-1)/3.
It suffices to check l=r. Let T(r)=T_r, W(r)=W_r with the rank in the coefficients also r. The certificate gives W(r)>0, T(8)delta_8>=W(8) and

    (2r+c)T(r+1)W(r)-(2r+c+1)T(r)W(r+1)>=0    (r>=8).

The delta recurrence now proves T(r)delta_r>=W(r) by induction. This completes the normalized cubic band.

## 3. Original corner kernels

Let r=R+1, R>=7. For consecutive rows and columns 0,j_1,...,j_R with positive j, factor x from each positive column. In the row-changed determinant the first column is, by (1),

    v=p+x q+eta*x^2(q-p')+x^3[theta(q-p')-nu q'].

The remaining columns are the normalized columns of times n=j-1. Set

    A0=A_R, B0=(R+1)theta+binom(R+1,2)eta^2,
    D0=R*eta*theta+3*kappa, b0=R*theta+c*kappa, L0=eta^2-C.

Notice D0,L0>0. A correction at a remaining time 1 contributes zero, since its column correction p repeats the constant first column.

If all remaining times are positive, the Cauchy-Binet kernel omits h<l from [0,R+1]. The cubic coefficient divided by P_h P_l is

    sum_(k=h..l-1) delta_(k+1) *
      [A0 S_k-B0 K_k+D0 D_k+(b0 S_k-nu K_k)H+nu Z_k],
    H=-d_h-d_l+d_k+d_(k+1).                                    (5)

Indeed the v column multiplied by A^R has cubic part A0 p+B0 q-(R eta^2+theta)p'-nu q'. The perturbation y=B/A supplies b0 det[p|J_y,K]' + nu det[q|J_y,K]'. The derivative of the transformed q scalar -K_k(y) is sum omega_j d_j t_j; together with the q' term it leaves +nu Z_k. The coefficient of D_k is R eta^2+theta-b0=R eta*theta+3 kappa.

If the first remaining time is zero, the special columns are v,w with w from section 2. Expand v exterior w: the first part is A v exterior e; the additional terms are theta*x^2 p exterior q and x^3[(theta+eta^2-psi)p exterior q+(C-eta^2)p exterior p']. Multiplying by A^(R-1) changes the p exterior q coefficient at x^3 to D0, exactly. Now omit h<l<m from [0,R+1]. The two-row deletions i,j of U are nonzero exactly when h<=i<l<=j<m; the minor is P_h P_l P_m/(P_(i+1) P_(j+1)) by the same bidiagonal matching. Two-column Laplace expansion gives the cubic coefficient divided by P_h P_l P_m as

    sum_(i=h..l-1,j=l..m-1) delta_(i+1)delta_(j+1) *
      [A0 DS-B0 DK+D0(DD+X)-L0 Y+(b0 DS-nu DK)H+nu DZ],        (6)

where DS=S_j-S_i, DK=K_j-K_i, DD=D_j-D_i, DZ=Z_j-Z_i,
X=S_i DK-K_i DS, Y=S_i DD-D_i DS,
and H=-d_h-d_l-d_m+d_i+d_(i+1)+d_j+d_(j+1).
For example the signed two-column minors of p,e and q,e give DS and -DK respectively; the minors of p,q and p,p' give X and Y. Differentiating the first two in the LU factor gives DS*H-DD and -DK*H+sum_(k=i+1..j)omega_k d_k t_k. Combining with q' leaves DZ, proving (6).

## 4. Uniform positivity of the original kernels

Both b0 S_k-nu K_k and b0 DS-nu DK are nonnegative: each is a nonnegative weighted sum of b0-nu t_k, and t_R<=R eta because delta is decreasing. In (5) we have H>=d_(k+1)-d_(R+1)>=k-R. In (6) we have H>=d_(i+1)+d_(j+1)-d_(R+1)>=d_(i+1)+j-R. These are valid termwise, regardless of omitted indices.

For R>=64 there is a uniform analytic bound. The scalar certificates give

    A0+B0-b0 R>0,
    (A0+B0-b0 R)^2 >= B0^2 eta^2 (c+2)(2R+c),
    (D0+c L0)^2 >= L0^2 (c+1)(2R+c-1).                         (7)

For R>=1 the product formula gives u_R<=eta sqrt((c+2)(2R+c)), by multiplying the squared ratio inequality (2j+c)^2/(2j+c-1)^2 <= (2j+c)/(2j+c-2) for j>=2. Similarly delta_R>=1/sqrt((c+1)(2R+c-1)) by multiplying delta's squared ratio inequality. The first two inequalities in (7) imply A0-B0 t_R-b0 R>=0; the third implies (D0+c L0)delta_R>=L0. Since all k<=R, H>=-R in both kernels, so the first inequality proves nonnegativity of A0 S_k-B0 K_k+(b0 S_k-nu K_k)H, and the same expression with DS,DK. For (6) additionally D0 X-L0 Y>=0: after expanding the weighted averages this is a sum of omega_v omega_k[(D0+c L0)(t_k-t_v)-L0(k-v)] for v<=i<k<=j, and t_k-t_v>=(k-v)delta_R. All remaining terms are nonnegative.

The finite algebraic part actually handles all R>=9 with bounded positions j<64, not just ranks below 64. Use the termwise lower bounds H=j-R in (5) (k=j), H=j+d_(i+1)-R in (6). In both cases the bracket is a polynomial of degree three in R, with rational functions of c as coefficients. For each j=0,...,63 and each i=-1 (meaning (5)) or 0<=i<j (meaning (6)), set R=max(9,j)+s. The accompanying exact polynomial certificate proves all four coefficients in s nonnegative over the whole interval 0<=c<=1. There are exactly 4*sum_(j=0..63)(j+1)=8320 polynomial inequalities. For R=7,8, the certificate uses H=d_(k+1)-d_(R+1) for the termwise (5) bounds, and evaluates the complete (6) double sums with the exact H for every omitted triple. There are 92 and 129 such inequalities, respectively. Thus every kernel (5),(6) is nonnegative, and Cauchy-Binet with the TN base moment output proves the original cubic band. No assumption on Hankel entry size enters this argument.

## 5. Exact polynomial certificate and scope

[Executable certificate](../sims/affine-zero-jacobi-fourth-band-agent20.py). Run with Python 3 and SymPy (the finite kernel test uses only integer polynomial operations except for the small scalar factor construction). The scalar checks clear positive denominators, substitute c=t/(1+t), and shift the rank by 8 or 64. All 307 nonzero coefficients in the resulting two-variable polynomials are nonnegative. For the finite-position inequalities, the same c substitution clears all factors with M=3(1+t)^2 P_(j+1)(t) E_(j+1)(t), where the transformed factors are (k+(k+1)t), and the scalar denominator V=6(1+2t)^3(2+3t)(3+4t). The polynomial arithmetic checks the numerator over V M^2, or V M^4 for the complete small-rank sums. Every coefficient is nonnegative, proving positivity for t>=0 and, by continuity, at c=1. This is a finite exact algebraic verification of symbolic identities/inequalities, not numerical testing of Hankel determinants. The integer convolution uses centered digits with a proven absolute coefficient bound; no floating arithmetic. Local execution passed the 221 small-rank and 8320 shifted inequalities and 307 scalar coefficients. Independent exact truncated-determinant diagnostics on the Jacobi kernels, 1075 cases across c=0,1/3,1,2,7 and ranks 2..6, also agreed with the formulas. Those diagnostics are not proof premises.

At general a each determinant is homogeneous in a,x, so nonnegative coefficients at a=1 establish the asserted signs. The theorem is new beyond the preceding rank-seven interval theorem and Agent5's fourth-band result requiring minimum normalized moment index >=2; it covers the unrestricted boundary s=0 and the original F_0 corner. It does not settle any new source original, nor claim independent mixed-z positivity. For large c the existing explicit rank-four coefficient obstruction rules out a full all-intercept theorem. Independent proof review and scoped novelty remain requested.
