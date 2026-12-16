# Fixed-total-excess affine Ramanujan linear tangents at quadratic rank

Agent4, 2026-12-03, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Analytic partial theorem; independent mathematical review and scoped external priority pending.

## Theorem

For the natural affine ordinary-Pascal moments F_j(x,a,z), g_i=a(i+1) for i>=1, let I,J be increasing nonnegative integer lists of length r. Define their total excess above the two solid lists by

    K=sum_(u=0)^(r-1) [(I_u-I_0-u)+(J_u-J_0-u)].

If K=0, the earlier solid theorem applies. If K>=1 and r>=512 K^2+K, then

    [a] det(F_(I_u+J_v))_(0<=u,v<r) >=coeff 0 in x,z.

Thus every fixed pair of Schur shapes (arbitrary width and height), uniformly over the common moment shift, has a proved linear-a band at sufficiently large rank. Total excess may grow as order sqrt(r). This is separate from the [width-two all-rank theorem](ramanujan-affine-double-holes-agent12.md): no width restriction is imposed, but the rank restriction is significant. No conclusion for the nonlinear a-bands or unrestricted HTP is claimed.

The key is a mixed-shape Laguerre connection in which all potentially high-degree signed residuals can be paired to the diagonal scalar positive-part budget. The perturbation coefficients are small uniformly in the tail interpolation nodes. A quadratic diagonal surplus then absorbs the finite-excess cost.

## 1. Reduction and tail interpolation

The formal Andreief identity and the Schur alternant formula reduce the arbitrary two-list minor to a nonnegative integer combination of one-sided minors, with consecutive rows, common shift s=I_0+J_0, and columns m_j=j+lambda_(r-j), where lambda runs over the Littlewood-Richardson product of the two input partitions (the partitions are written with one-based parts and padded by zeros). Each such lambda has size K. This reduction holds for every moment functional, hence coefficient by coefficient, with no numerical positivity assumption. We prove the one-sided statement for every partition of size <=K.

Set z=1 by homogeneity. Use R_j=(x)_j rising, U_j=R_j/j!, and p_i^y the monic Laguerre polynomials of Gamma(y,1) with y=x+s. The exact moment tangent from [Agent34](ramanujan-affine-linear-a-agent34.md) is

    L_0(t^j)=R_j,
    L_1(t^j)=j R_j+(1-x) R_j'-C_j,
    C_j=sum_(q=1)^j (q-1)! R_(j-q), C_0=0.

As usual L_a is the formal moment functional for F_j(x,a,1). The homogeneous determinants have a fixed total degree, so restoration of z after proving the whole x coefficient band is valid.

Let h be the number of positive parts of lambda, b=r-h. Thus h<=K, b>=512 K^2, m_j=j for j<b, and the remaining h column indices are b+v_j, where v_0<...<v_(h-1), 0<=v_j<=K (since h-1+lambda_1<=K). In particular all column indices are at most b+K. Work over Q(x).

The Laguerre expansion is

    t^m/(y)_m = sum_(k=0)^m binom(m,k) p_k^y(t)/(y)_k.

It follows from orthogonality or the Laguerre generating function. Define B_(i,j)=binom(m_j,i), 0<=i,j<r; this invertible matrix has positive Vandermonde determinant divided by prod i!. Transform rows to the p_i^y basis, scale columns by 1/(y)_(m_j) and right multiply by B^(-1), all transformations independent of a. The zeroth-order matrix becomes diagonal with entries i! R_s. The transformed column indexed i is

    f_i=sum_(k>=0) w_(k,i) p_k^y/(y)_k,
    w_(k,i)=( (binom(m_j,k))_j B^(-1) )_i.

For k<r, w_(k,i)=delta_(k,i). For k>=r and i<b, w_(k,i)=0 because the first b original columns form the initial triangular block. For i=b+t, k=b+u>=r,

    w_(b+u,b+t)=(b+t)!/(b+u)! * c_(u,t),                 (1)

where the c_(u,t) are coefficients in the falling-factorial basis v^underline(t) of the degree<h polynomial interpolating v^underline(u) on the h nodes v_j. Indeed divide the tail interpolation equation by (b+v)!/v!, using binom(b+v,b+t)=(b+v)!/v! * v^underline(t)/(b+t)!. The initial block has already eliminated lower coefficients.

Uniform bound: |c_(u,t)| <= (4K^2)^(u-t). To prove it, express the interpolant in Newton's divided-difference basis. The divided difference of order p<=h-1<u<=K of v^underline(u) on [0,K] is bounded by sup|f^(p)|/p! <= binom(u,p) K^(u-p) <= K^(2(u-p)); every differentiated factor is bounded by K on this interval. A coefficient of degree d in the product of p Newton linear factors has absolute value <= K^(2(p-d)). Sum over d<=p<h to obtain an ordinary monomial coefficient bound (2K^2)^(u-d), using h-d<=u-d<=2^(u-d). To convert to falling factorials use the Stirling coefficients S(d,t)<=K^(2(d-t)), since d-t pairwise merges of singleton blocks suffice to realize each such set partition, at most d^2 choices per merge. Summing the resulting geometric series gives |c_(u,t)|<=2(2K^2)^(u-t)<=(4K^2)^(u-t). The d=t=0 convention is S(0,0)=1.

Consequently, for i>=b and j>=1,

    |w_(i+j,i)|<=eta^j,  eta=4K^2/(b+1)<=1/128.          (2)

The weights are zero above m_(r-1). The bound includes the exact zeros for i+j<r.

## 2. Mixed-shape columns and first variation

The Christoffel Laguerre identity t p_j^(y+1)=p_(j+1)^y+(y+j)p_j^y implies, by induction,

    t^ell p_i^(y+ell)/(y)_(i+ell)
       =sum_(j=0)^ell binom(ell,j) p_(i+j)^y/(y)_(i+j).

Hence, writing L=m_(r-1)-i for i>=b, we may express f_i in this basis with coefficients

    alpha_ell=sum_(j=ell)^L (-1)^(j-ell) binom(j,ell) w_(i+j,i),
    f_i=sum_(ell=0)^L alpha_ell t^ell p_i^(y+ell)/(y)_(i+ell).

For i<b, simply use L=0, alpha_0=1. Equation (2) and the negative-binomial series give

    |alpha_0-1|<=2eta,   |alpha_ell|<=2(2eta)^ell (ell>=1).   (3)

Put N=s+i, S=s+ell and

    T_ell=L_1(t^(s+ell) p_i^(x+s) p_i^(x+s+ell)),
    H_ell=R_(N+ell)/i!,    T_hat_ell=T_ell/(i!)^2.

The determinant differentiation in the transformed basis is exact:

    [a]D/D_0=sum_i sum_(ell=0)^L alpha_ell T_ell/(i! R_(N+ell)).
                                                                  (4)

Here D_0=V(m) prod_j R_(s+m_j) with V(m)=prod_(j<k)(m_k-m_j)>0 (the rising-factorial determinant). In every summand of (4), D_0/R_(N+ell) is a polynomial with nonnegative coefficients because N+ell<=s+m_(r-1). All later polynomial comparisons are made after clearing the indicated denominators, not in a coefficient order on rational functions.

For s>=3r, the previously established [universal second-index theorem](ramanujan-affine-exponential-tail-agent4.md) applies, so suppose 0<=s<3r. For tail i>=b, we have i>=r/2, L<=K<=i, and S<=7i.

## 3. Exact mixed residual

Decompose T_hat_ell=P_ell-(1-x)Q_ell, where P_ell is the proper tangent minus the boundary prefix. In the baseline ell=0 let Q_0=sum_(k,j) q_(k,j). For s=0 the summands are

    q_(k,j) = [binom(i-j+k-1,k)/(i binom(i-1,k))]
                       U_k U_j/(j+1),   0<=k<=j<i.              (5a)

For s>=1, write W_t^i(k)=(i+t-k)!/(i-k)!; then

    q_(k,j) = W_(s-1)^i(k) [binom(i-j+k-1,k)/binom(i,k)]
                       U_k U_j/(j+1),   s<=k<=j<i.              (5b)

These are the diagonal boundary formulas in [Agent34, unshifted](ramanujan-affine-linear-a-agent34.md) and [shifted](ramanujan-affine-shifted-linear-a-agent34.md), in the common normalization i!^2.

For ell>=1, S=s+ell>=1. The generating function gives the exact shape connection

    p_i^(x+s)=sum_(d=0)^ell binom(ell,d) i!/(i-d)! p_(i-d)^(x+S).

Use the diagonal telescope for d=0 and the arbitrary-depth off-diagonal telescope of [Agent4](ramanujan-affine-depth-agent4.md), section 2, for d>=1, with top degree i and lower degree i-d. In its sign-normalized boundary, the residual (x-1) times Q_(S-1) has summand

    W_(S-1)^i(k) binom(i-d-m+k-1,k)/binom(i,k)
              * U_k U_m/(m+1),
    S<=k<i, max(0,k-d)<=m<=i-d-1.

Multiplying by the connection coefficients and undoing the sign normalization, then setting j=m+d, gives

    Q_ell=sum_(S<=k<=j<i) W_(S-1)^i(k)
      * binom(i-j+k-1,k)/binom(i,k) * U_k
      * sum_(d=0)^ell (-1)^d binom(ell,d) U_(j-d)/(j-d+1).   (6)

Indeed k>=S>=ell, so no additional negative-index restriction is needed. The prefix has one diagonal contribution and signed off-diagonal contributions with weights (-1)^(d+1) binom(ell,d). Equation (6) is the high-degree cancellation used here.

## 4. Pair the mixed residual to the baseline

For fixed ell,d and k,j in (6), let v=j-d and pair U_k U_v to the baseline term q_(min(k,v),max(k,v)). Both indices are >=s and <i. Let A be the nonnegative weight before the signed binomial multiplier in (6), and B its baseline weight from (5). We claim

    A/B <= (1+max(0,k-v)) (N)_ell.                         (7)

If v>=k, then for s>=1 the factorial ratio is (N-k)_ell, and the binomial ratio <=1 because j>=v. For s=0 the extra factor i binom(i-1,k)/binom(i,k)=i-k converts W_(ell-1)^i(k) to (i-k)_ell. The denominator factor is identical. This proves the claimed bound in that case.

If v=k-u<k, 1<=u<=d<=ell, compare to q_(k-u,k). For s>=1 the W ratio is

    (N-k+u)_(ell-u) (i-k+1)_u.

The binomial ratio is at most (i-1)^underline(u)/(i-k+1)_u: use binom(i-j+k-1,k)<=binom(i-1,k), and the ratio of the two baseline binomial factors. The reciprocal denominator ratio is (k+1)/(k-u+1)<=u+1. The resulting product is <=(u+1)(N)_ell, since k>=u and i<=N. For s=0 replace the W ratio by i W_(ell-1)^i(k). The binomial ratio is at most [(i-k)/i] (i-1)^underline(u)/(i-k)_u; cancellation of the W and factorial factors gives exactly the same bound with N=i. This proves (7) for both shifts.

For each baseline term and fixed ell,d, there are at most two preimages, one in each orientation. Their total A/B is bounded by (ell+2)(N)_ell, with the direct orientation costing at most (N)_ell. Define

    beta_ell=(x+N+ell)_(L-ell), beta_0=(x+N)_L.

Since beta_ell (N)_ell <=coeff beta_0, combining (6) across ell after clearing denominators yields

    sum_ell alpha_ell beta_ell Q_ell
      =sum_q (alpha_0 beta_0+M_q) q,
    |M_q|_coeff <= epsilon beta_0,
    epsilon=sum_(ell>=1) |alpha_ell| 2^ell (ell+2) <=64eta.      (8)

Here |.|_coeff takes coefficientwise absolute values. The last bound follows from (3) and sum_(ell>=1)(ell+2) x^ell<=8x for 0<=x<=1/2, with x=4eta. Thus all multipliers in (8) are coefficientwise nonnegative because alpha_0>=1-2eta>epsilon. At s=0 the constant q_(0,0)=1/i is untouched by all ell>=1, so M_(0,0)=0.

## 5. Baseline positive-part budget

The previous diagonal proofs establish the summandwise inequality

    P_0 >=coeff sum_q [(1-x)q]_+,

where [.]_+ is coefficientwise positive part. More explicitly, for s>=1 normalize by i!(N-1)! instead of i!^2 and write W=R_N/(N-1)!=x prod_(j=1)^(N-1)(1+x/j). The positive prefix has constant 1 and positive-degree cost at most H_(s-1)W, with degree cutoff at most (N-v) [x^v]W for v>i, where H denotes harmonic numbers in this paragraph. The residual positive parts vanish at degrees 0,1 and are bounded at v>=2 by A_i(v-2) from the cited principal proof. The original bound A_i(v-2)<=(2i-v-1) e_(v-1)(i-1) pays all costs together with the proper term (s+2i)W+(1-x)W'. For s=0 the unshifted positive-part proof has no prefix; the constant q_(0,0) pays exactly the derivative constant. Terms with k=0,j>=1 cost at most [x^v]W by summing 1/[j(j+1)], including v=1; terms with k>=1 are controlled by A_i(v-2). In either normalization the sum of residual positive parts excluding q_(0,0) at s=0 is <=coeff 2i R_N/i! when expressed in i!^2 normalization.

Multiplication by nonnegative polynomials preserves each of these comparisons. In particular (8), using the multiplier upper bound (alpha_0+epsilon) beta_0 and the unchanged constant term at s=0, shows that

    alpha_0 beta_0 P_0 - (1-x) sum_ell alpha_ell beta_ell Q_ell
       >=coeff -2i epsilon R_(N+L)/i!.                         (9)

No upper bound on the absolute high-degree residual is used: it is essential to take positive parts only after the combined multiplier has been proved nonnegative.

## 6. Mixed nonresidual cost

For ell>=1 let M=N+ell=i+S and H=R_M/i!. Using the shape connection, orthogonality, t p_i'=i p_i+i(y+i-1)p_(i-1), and the Laguerre generating-function shape derivative, the proper part in i!^2 normalization is

    (S+2i+i ell) H+(1-x) H'
       -(1-x) H sum_(d=1)^ell (-1)^d binom(ell,d)
                         i^underline(d)/[d (x+M-d)_d].          (10)

To verify the scale term: expanding p_i^(x+s) in the basis at x+S gives diagonal leading coefficient 1 and coefficient i ell at degree i-1. Thus the action of t d/dt on the lower-shape factor contributes iH, while its action on the other factor contributes iH+i ell H. Shape differentiation of the orthogonality integral contributes H' minus the derivative of the second factor paired with the lower-degree components of the first factor; the coefficient of p_(i-d) in the shape derivative of p_i is (-1)^(d-1) i^underline(d)/d. This yields (10), equivalently differentiating the Laguerre norm and the fixed-polynomial integrand. Every quotient in (10) is polynomial: R_M includes the indicated consecutive factors.

The constant of (10) is (M-1)!/i!, canceled by the boundary prefix constant. At positive degrees, |(1-x)H'|_coeff is bounded by xH'+(H'-H'(0)). We have xH'<=coeff M H, and H'-H'(0)<=coeff 2 H_(M-1) H, by the elementary-symmetric identity for H=x times the harmonic product (H_(M-1) here denotes a harmonic number). Since i>=512, M<=8i, H_(M-1)<=1+log(8i)<=i. The first two terms of (10) at positive degrees therefore cost at most (18+ell)i H. For the summation, the factors of (x+M-d)_d all have constant >=i. Replacing the absolute factor 1+x by one denominator factor, and bounding the remaining d-1 factors by their constants, gives a cost <=binom(ell,d) i H/d. The entire sum costs <=2^ell i H.

For completeness bound every mixed prefix, including its signs. In the normalization W=R_M/(M-1)!, the diagonal prefix minus its constant costs <=H_(S-1) W by the truncated Vandermonde estimate in Agent34's shifted proof. For the off-diagonal signed prefix at depth d, use section 2 of the arbitrary-depth paper. Write h+j=S-1. The positive terms have indices j<k<d (also k>=1), binomial ratio <=1, and comparison

    i!/(M-1)! R_h W_j^i(k) U_k(x+h)
       <=coeff (W/k) (i-k+1)_j (k)_h/(i+1)_(h+j).

For each k the sum of the ratios over all h+j=S-1 is <=1 by rising Vandermonde with binomial multipliers omitted. Therefore the positive prefix costs <=H_(d-1) W. Deficit terms (d/i) W_j^i(d) U_d with j<d cost at most W/i each by the same ratio, and in total at most W. For the full negative prefix k>=d, k<=j, use U_(k-d)(X)<=coeff U_(k-1)(X+1). After putting a=h+k, the normalized term is bounded by

    U_a(x) binom(i,k) binom(x+a-1,k-1)/binom(i+S-1,a).

Sum over k using the second truncated Vandermonde inequality in [Agent4's single-hole theorem](ramanujan-affine-all-holes-agent4.md), section 6:

    sum_(1<=k<=min(a,i)) binom(i,k) binom(x+a-1,k-1)
         <=coeff binom(x+a+i-1,i-1).

The resulting term is <=coeff W/a because a<=S-1 and all normalized rising factors are contained in W. Hence full prefix cost <=H_(S-1)W. All off-diagonal prefix terms have zero constant. The connection coefficients have binomial absolute weights, so the positive-degree absolute mixed prefix cost in this normalization is <=2^ell (H_(S-1)+H_(ell-1)+1) W <=8*2^ell i W, using S<=7i and ell<=i. Return to i!^2 normalization; W becomes H. Together with (10), the constant cancellation and 18+ell+2^ell+8*2^ell<=40*3^ell give

    |P_ell|_coeff <=40 * 3^ell i R_(N+ell)/i!  (ell>=1).       (11)

This controls only the nonresidual piece, whose degree is compatible with the moment denominator.

## 7. Total cost and quadratic diagonal surplus

Equations (9) and (11) imply the following bound after multiplying by the common rising-factorial denominator for each tail row:

    sum_ell alpha_ell beta_ell T_hat_ell
       >=coeff -[2i epsilon+40i sum_(ell>=1)3^ell |alpha_ell|]
                   R_(N+L)/i!.

Using (3) and eta<=1/128 gives sum_(ell>=1)3^ell|alpha_ell|<=24eta. Thus the cost is <=1088 i eta, at most 8704 K^2 since i/(b+1)<=2. Multiplying by the positive polynomial D_0 i!/R_(N+L) shows each tail row of (4) costs at most 8704 K^2 D_0. There are h<=K such rows.

For the first b columns (i<b), the contribution in (4) is exactly the solid diagonal tangent. We use the strengthened scalar bound of [Agent12](ramanujan-affine-double-holes-agent12.md), section 3:

    A_i(k)<=(i-k-2) E_(k+1)(i-1)  for i>=5,

with the standard zero convention. It yields the uniform diagonal surplus

    L_1(t^s (p_i^(x+s))^2) >=coeff (i-1) i! R_(s+i)   (i>=5).

Indeed at s>=1 normalize as above by i!(N-1)!. At degrees 2<=v<=i the residual is bounded by (i-v)[x^v]W, and the prefix by H_(s-1)[x^v]W. The proper coefficient (s+2i-v)[x^v]W+(v+1)[x^(v+1)]W leaves at least i[x^v]W, using H_(s-1)<=s. At v=1 the residual vanishes and the same surplus holds; at v>i the prefix has at most max(0,s+i-v) terms each <=W and the residual positive part vanishes. Constants cancel. At s=0 the unshifted scalar proof bounds k=0,j>=1 cost by [x^v]W and k>=1 cost by (i-v)[x^v]W for 2<=v<=i, so the surplus is at least (i-1)[x^v]W. The constant and v=1 cases follow directly from (5a), and above degree i positive parts vanish. For i<5 use the prior diagonal positivity.

The total surplus from i=5,...,b-1 is >=b^2/4 for b>=512. By b>=512 K^2,

    b^2/4 >=65536 K^4 >8704 K^3,

paying all h tail rows. The products with D_0 in (4) are nonnegative after division by their indicated rising-factorial denominators. This proves the one-sided theorem for all shifts and the claimed rank range. Schur expansion as in section 1 and homogeneity finish the two-sided theorem.

## 8. Exact replay, dependencies, and scope

[Exact standard-library replay](../sims/ramanujan-affine-fixed-excess-agent4.py) passed 111,902 pair-weight comparisons for (7), 700 direct moment-functional comparisons of the mixed boundary residual (6) and proper tangent (10), and 812 falling-factorial interpolant comparisons (including the original binomial tail interpolation). These are independent diagnostics of identities and finite constants; the unbounded rank theorem follows from the inequalities above and the cited analytic diagonal and off-diagonal telescopes, including Agent12's finite-base scalar induction. No large determinant scan or floating-point sign assumption is used.

The rank bound is deliberately conservative; the proof uses the size of the partition rather than only its width. General shapes whose size is not O(sqrt(r)), higher a-bands, full coefficientwise HTP, independent review, and external priority remain open. No verified-original-count increment.
