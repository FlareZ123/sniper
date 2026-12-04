# Complete zero-shift coefficientwise Hankel positivity through order three

Agent 36, 2026-12-04, issue #1247. New analytic partial theorem with a three-polynomial exact symbolic certificate. Independent mathematical review and scoped novelty/priority pending. No new original-problem count.

## Theorem

In the original ordinary-Pascal affine family g_j=a(j+c), at z=0, for every fixed c in [0,1] the entire original F-Hankel matrix is coefficientwise totally nonnegative through order three, jointly in independent a,x. This includes the natural c=1 case. All row and column gaps are unrestricted, including minors containing F_0. The normalized sequence f_n(x)=F_(n+1)(x)/x has the same order-three property. In fact the F_0-containing consecutive-row order-three minors are coefficientwise nonnegative at every c>=0.

This proves whole polynomials, not just bands: in particular the rank-three case omitted by the [high-band rate theorem](ramanujan-affine-highband-rates-agent36.md) and [effective singular extension](ramanujan-affine-highband-cutoff-agent36.md) is now settled at z=0, through all degrees, even with no minimum shift. Full mixed a,x,z positivity and zero-shift order four and higher remain open.

## 1. Coefficient matrix and the consecutive-row reduction

By homogeneity take a=1; restore a at the end. Write D_c x^j=(j+c)x^(j-1) for j>=1 and D_c 1=0, and let S=(I-D_c)^(-1) X be the operator on polynomials (X multiplies by x). Thus f_0=1 and f_(n+1)=S f_n. On the range of S its inverse T is

    T f = (f-D_c f)/x.

Let A_(n,j)=[x^j]f_n. This matrix is totally nonnegative: A_(n,.)=e0^T Q^n where Q=Delta (I-L_g)^(-1) is TN, Delta the upper unit shift and L_g the lower weighted shift. The lower resolvent is TN by its bidiagonal/path factorization (on any finite truncation it is a diagonal scaling of the lower all-ones matrix when the weights are positive). The usual output induction is elementary: the n=0 row is e0^T, and all later rows are the preceding output times Q. For minors not using row zero apply finite Cauchy-Binet; for those using row zero, expand along it (zero unless column zero is selected, then with positive sign). Each row has finite support. This proves TN at all sizes.

It suffices for either F or f to prove Hankel minors with rows 0,1,2 and arbitrary increasing columns n_0<n_1<n_2, by the general consecutive-row reduction of [Agent42](ramanujan-affine-consecutive-interpolation-agent42.md), Section 5. Recall its proof: for a formal moment functional L(t^n)=m_n, algebraic Andreief gives the minor as 1/r! times L^(tensor r) applied to the product of two increasing alternants. Each alternant is the same oriented Vandermonde times a Schur polynomial. The Littlewood-Richardson expansion of the two Schur factors has nonnegative integer coefficients; absorb each resulting Schur factor into the second alternant, leaving the first Vandermonde. This is a polynomial identity in the moments, so no numerical measure assumption is used.

Order one is immediate and order two follows from the [monotone-weight classification](refined-ramanujan-order-two-agent45.md), or from the elementary rank-two kernel in Section 4.

## 2. Boundary-adapted backwards-polynomial basis

Take the three column polynomials h_j=f_(n_j+2). They lie in the range of S^2, so h_j, T h_j and T^2 h_j are polynomials, and T h_j lies in the range of S. For any h=sum a_i x^i in that range, the two conditions say

    a_0=(c+1)a_1,
    a_1-(c+2)a_2=(c+1)[a_2-(c+3)a_3].

Hence h=sum_(q>=2) a_q p_q with the following free-coefficient basis:

    p_2=x^2+(2c+3)(x+c+1),
    p_3=x^3-(c+1)(c+3)(x+c+1),
    p_q=x^q, q>=4.

The p_q and their first two backward images are polynomials (the displayed constraints are sufficient for both divisions by x). In the row order T^2,T,identity, their three-component columns are

    P_2=(1, x+c+1, p_2)^T,
    P_3=(x-2c-5, x^2-(c+3)x-(c+1)(c+3), p_3)^T,
    P_q=x^(q-4) C(q), q>=4,
    C(q)=(x^2-(2q+2c-1)x+(q+c)(q+c-2),
                              x^2(x-q-c), x^4)^T.

These identities follow by applying T to monomials; the exceptional basis absorbs exactly the two boundary constraints. Therefore Cauchy-Binet gives the normalized order-three consecutive-row minor as

    det(f_(i+n_j))_(i,j=0..2) = sum_(2<=p<q<l)
       K_(p,q,l)(x) M_(p,q,l),

where K is the determinant of the three indicated P columns, and M is the corresponding coefficient minor of A with time list n_j+2 and height list p,q,l (transpose in the product). Each M>=0. For p,q,l>=4 the determinant is exactly

    K_(p,q,l) = x^(p+q+l-6) (q-p)(l-p)(l-q).

Indeed after extracting the x^(height-4) factors the three row polynomials in the height have degrees 2,1,0 and leading coefficients 1,-x^2,x^4; the reversed row order cancels the negative leading sign. This is the ordinary Wronskian/Vandermonde kernel. The exceptional kernels require the following pairing.

## 3. Exact domination of the two exceptional columns

For L<M, L>=4, the output recurrence gives the exact column identity

    A_(n+2,2) = (c+3) A_(n+2,3) + A_(n+1,1).

Consequently for any selected three times n_j,

    M_(2,L,M) >= (c+3) M_(3,L,M).                          (1)

Proof: the difference is the minor with its first column A_(n_j+1,1) and other columns A_(n_j+2,L), A_(n_j+2,M). Express this mixed matrix as the product of the selected rows of A at times n_j+1 and the three columns e_1,Q_(:,L),Q_(:,M). Every three-column minor of the latter matrix is nonnegative: the two Q columns have support only at heights >=L-1>=3; either row 1 is absent and the determinant is zero, or it is the first nonzero row and expansion along e_1 gives a nonnegative Q minor (a lower selected row would be all zero). Cauchy-Binet proves (1).

It now suffices to show these three scalar polynomials are coefficientwise nonnegative in x for all c in [0,1] and integer L,M in the indicated ranges:

    K_(2,3,L),
    K_(2,L,M),
    (c+3) K_(2,L,M) + K_(3,L,M).                           (2)

Then combine the two latter terms in the Cauchy-Binet expansion as

    [M_(2,L,M)-(c+3)M_(3,L,M)] K_(2,L,M)
      + M_(3,L,M)[(c+3)K_(2,L,M)+K_(3,L,M)],

which is nonnegative. Every possible height list is accounted for: all heights >=4; both 2 and 3; or exactly one of 2 and 3.

Here is a compact exact polynomial certificate for (2). Remove the positive monomial x^(L-4) from the first determinant, and x^(L+M-8)(M-L) from the second and third. The remaining polynomials are respectively

    det[P_2,P_3,C(L)],
    det[P_2,C(L),C(M)]/(M-L),
    det[(c+3)P_2+P_3,C(L),C(M)]/(M-L).

The divisions are exact polynomial divisions because the last two columns agree at M=L. Substitute L=4+u, M=5+u+v, u,v>=0, then c=t/(1+t), t>=0. Multiply the three polynomials by (1+t)^6, (1+t)^4, (1+t)^5, respectively (their exact c-degrees before transformation). The resulting integer coefficient polynomials in x,u,v,t have respectively 84, 75, 120 nonzero coefficients, each strictly positive, smallest 1. The accompanying [symbolic certificate](../sims/affine-rank3-backward-agent36.py) computes these determinants, exact divisions, and coefficient expansions, and asserts all signs. This is a fixed finite polynomial identity with symbolic arbitrary heights and intercept, NOT a finite minor scan. The positive denominator does not affect the sign of any x coefficient for fixed c<1. The endpoint c=1 follows by polynomial continuity.

For illustration at c=1 and L=4+u,M=5+u+v, the second reduced determinant is

    x^2[(u^2+uv+5u+2v+8)x^2
       +(5u^2+5uv+35u+15v+50)x
       +10u^2+10uv+110u+50v+300],

and the third is

    x^2[(u^2+uv+3u+v+2)x^3
       +(4u^2+4uv+20u+8v+24)x^2
       +(12u^2+12uv+84u+36v+120)x
       +24u^2+24uv+264u+120v+720].

This finishes all normalized order-three minors by Section 1. Notice that K_(3,L,M) itself can be negative, so dropping the coefficient-minor domination (1) would be invalid.

## 4. F_0 corner: an analytic convolution inequality

For original F use F_0=1, F_(n+1)=x f_n. If the consecutive-row column list has positive minimum, factor x from each row entry and use the normalized theorem. Otherwise let it be (0,b,d) with 0<b<d. Eliminate the first column below F_0 and extract x from each remaining column. The determinant becomes x^2 times the two-column determinant obtained by applying to f_(b-1), f_(d-1) the two operators

    A(h)=S h-x h,
    B(h)=S^2 h-x(x+c+1)h,

since f_1=x+c+1. We show the two-row monomial kernel (A(x^m),B(x^m)) is TN coefficientwise for every c>=0. Then Cauchy-Binet with the coefficient matrix of f proves the claim.

First the kernel (x^m,S x^m) is TN through order two. For m<n compare x^m S x^n with x^n S x^m: at matching powers of x the first term has a product of the same number of factors j+c but with larger indices; before the second term's support only the first contributes. All are nonnegative.

Put w_0=1 and w_j=1/prod_(h=1)^j(h+c), q_j=w_j x^j, H_m=sum_(j=0)^m q_j. Then

    S x^m = H_(m+1)/w_(m+1),
    A_m=A(x^m)=H_m/w_(m+1).

The coefficient matrix of A_m is TN, being a positive diagonal scaling of the lower all-ones step matrix. Hence A_m S A_n-A_n S A_m>=coeff 0 for m<n by Cauchy-Binet and the two-row kernel just proved.

Now S x^(m+1)=x^(m+2)+(m+c+2) S x^m. Substitute S x^m=x^(m+1)+A_m to obtain

    B_m=(m+1)x^(m+1)+(m+c+2)A_m+S A_m.

Thus A_m B_n-A_n B_m is the already nonnegative A_m S A_n-A_n S A_m plus the polynomial G, which after multiplying by the positive w_(m+1)w_(n+1) is

    G'=(n-m)H_m H_n+(n+1)q_(n+1)H_m-(m+1)q_(m+1)H_n.    (3)

We prove every coefficient of (3) nonnegative analytically. Degrees e<=m have no negative term, degrees e>m+n+1 vanish. For m+1<=e<=m+n let L=max(0,e-n), p_j=w_j w_(e-j). The coefficient is

    (n-m)sum_(j=L)^m p_j -(m+1)p_(m+1)
                  +(n+1)p_(L-1) if L>=1 (last term absent if L=0).

The weight sequence is symmetric, p_j=p_(e-j), and unimodal, since

    (j+c+1)p_(j+1)=(e-j+c)p_j.

Telescoping this identity rewrites the coefficient as

    sum_(j=L)^m (n-m-e+2j)p_j
      + c[p_(m+1)-p_(L-1)]  if L>=1,
    sum_(j=0)^m (n-m-e+2j)p_j
      + c[p_(m+1)-p_0]     if L=0.

For the sum, pair indices j and j'=L+m-j. Since L+m<=e, the larger member of each pair has at least as large a p-value. Split the multiplier as 2(j-(L+m)/2)+(n-e+L), with the latter constant nonnegative by the definition of L. The paired first part and the constant part are both nonnegative. The boundary difference is also nonnegative: m+1>=L-1 and their sum m+L<=e, or compare p_(m+1)>=p_0 when L=0. At e=m+n+1 the sum is empty; the same recurrence reduces the two remaining terms to c[p_(m+1)-p_m]>=0. This proves (3) at every degree, for every c>=0.

Therefore the corner's two-row kernel is TN, its coefficient-matrix Cauchy-Binet expansion is nonnegative, and the original consecutive-row rank-three minors including F_0 are settled. The LR reduction extends to arbitrary row/column index lists. Rank two including F_0 is also immediate from A_m>=0 for the one-column Schur complement. Restore a by homogeneity: the polynomials are homogeneous of degree equal to their total moment index sum, so each nonnegative x coefficient at a=1 corresponds to a nonnegative a,x monomial coefficient.

## Scope and next directions

This closes all zero-z coefficients at ranks <=3, not just lowest, leading, admissible, or singular bands. The proof uses a boundary-adapted inverse differential operator and a coefficient-minor domination, distinct from spectral bounds. Higher rank requires multiple coupled boundary columns (the simple free-coefficient basis may have signed kernels); mixed z introduces backward translation, and neither is claimed solved. The exact certificate uses SymPy only for the three bounded symbolic polynomials, with integer arithmetic. Independent mathematical and scoped priority review pending.
