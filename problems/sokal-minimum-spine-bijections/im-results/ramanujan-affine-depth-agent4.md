# Arbitrary-depth missing-column linear tangents at quadratic rank

Agent4, 2026-12-03, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem, independent review and external priority pending.

## Statement

For the natural affine ordinary-Pascal moments F_j(x,a,z), g_i=a(i+1) for i>=1, let D>=1, r>=64D^2+D, s>=0 be integers. Then

    [a] det(F_(s+i+j))_(i=0,...,r-1; j in {0,...,r}\{r-D})
          >=coeff 0 in x,z.

Thus every fixed single-hole depth is handled at all sufficiently large ranks, uniformly in the shift, and the depth itself may grow as order sqrt(r). The transpose holds too. At D=1,2 the previous [terminal](ramanujan-affine-one-gap-linear-agent42.md) and [interior-hole](ramanujan-affine-interior-hole-agent4.md) theorems retain their stronger all-rank bounds. The new theorem extends to every depth, not merely a bounded set of index patterns.

The proof develops a general shifted off-diagonal Laguerre telescope. It pays the entire paired residual through the earlier diagonal budget using the rising-factorial Vandermonde convolution; the unmatched terms divide into small and large Laguerre degrees and have a uniform quadratic-rank budget.

## 1. Off-diagonal formulation

Use z=1 by homogeneity. As in the preceding interior-hole manuscript, write R_j=(x)_j rising, U_j=R_j/j!, p_i monic Laguerre at shape x+s, h_i=i! R_(s+i), S_i=L_1(t^s p_i^2), T_(r,i)=L_1(t^s p_r p_i). Here L_1(t^j)=j R_j+(1-x)R_j'-C_j and C_j=sum_(q=1)^j(q-1)! R_(j-q).

The one-hole determinant with missing k has the following exact first variation, by differentiating the monic orthogonal polynomial cofactor formula:

    sum_(i<r) [c_(r,k) S_i
          +1_(i>=k)(-1)^(r-i+1)c_(i,k)T_(r,i)] prod_(j<r,j!=i)h_j,

where c_(i,k)=binom(i,k)(x+s+k)_(i-k). The terms i<k are nonnegative by the earlier solid theorem. For i>=k let n=i, d=r-n, L=n-k, N=n+s; then d+L=D and n>=64D^2. The ratio c_(r,k)/c_(n,k), after division by r!/n!, is

    beta=(x+N)_d/(L+1)_d.

It suffices to prove

    beta[(s+2n)W+(1-x)W'-Cdiag]
      +(1-x)W/d + 1_(d=1)(x+N)W - Coff >=coeff 0.      (1)

Here for s=0 normalize by n!^2 (so W=U_n); for s>=1 normalize by n!(N-1)! (W=R_N/(N-1)!). Cdiag is the correspondingly normalized C[t^s p_n^2]. Coff is (-1)^(d+1) C[t^s p_r p_n]/(r!n!) when s=0, further multiplied by sigma=n!/(N-1)! when s>=1. Equation (1) follows from the same shape derivative [p_n] partial_x p_r=(-1)^d r!/(n!d) and t p_r'=r p_r+r(x+s+r-1)p_(r-1). The extra scale term occurs only at d=1. These identities are polynomial identities in x, proved from the Laguerre generating function.

We use exactly the earlier [unshifted](ramanujan-affine-linear-a-agent34.md) and [shifted](ramanujan-affine-shifted-linear-a-agent34.md) summandwise diagonal budget, summarized in the interior-hole paper section 2: write Cdiag=P+(1-x)Q with P>=0 and Q a sum of nonnegative polynomial terms. At each positive degree j, the coefficient of P plus the sum of the positive parts of [x^j](1-x) times the individual Q terms is at most (s+2n-j)[x^j]W, interpreted as zero above deg W. At constant degree the terms sum to W'(0). Consequently, multiplying P by beta and each individual Q summand by any polynomial with coefficients between 0 and beta leaves a surplus of at least beta(W'-W'(0)) in (s+2n)beta W+(1-x)beta W'. This is the same positive-part convolution argument as in the two-step proof.

## 2. Arbitrary-depth shifted boundary telescope

Recall the exact unshifted boundary (interior-hole paper (3), derived by the Laguerre divided-difference EGF):

    Ctilde_(r,n,0)=A+(x-1)B,
    A=sum_(j=0)^(d-1) U_j (r-1-j)!(n+j)!/(n!r!),
    B=sum_(m=0)^(n-1) sum_(j=0)^(m+d)
       [U_m U_j/(m+1)] (r-1-j)!(n-1-m+j)!/((n-1-m)!r!).

Ctilde denotes the sign-normalized boundary before further sigma scaling. For s>=1 set t=s-1 and W_j^v(m)=(v+j-m)!/(v-m)!. Define

    D_j(X)=sum_(m=0)^n W_j^n(m) U_m(X)U_(m+d)(X),
    Q_j(X)=sum_(k=j+1)^(r-1) sum_(m=max(0,k-d))^(n-1)
           W_j^r(k) binom(n-m+k-1,k)/binom(r,k)
                         * U_k(X)U_m(X)/(m+1).

The diagonal residual at shift s is the analogous Q_t^diag with d=0,r=n, multiplied by sigma. By splitting the divided difference of t^s and using Laguerre shape connection to Gamma(s-h,1), as in the two-step proof,

    Ctilde_(r,n,s)=R_s[A(x+s)+(x+s-1)B(x+s)]
                      -sum_(h=0)^(s-1) R_h D_(t-h)(x+h).

Define nonnegative prefixes P_j^+, P_j^-:

    P_0^+=sum_(k=1)^(d-1) binom(n+k,k)/binom(r,k) U_k,
    P_0^-=0,
    P_j^+=sum_(k=j+1)^(d-1) W_j^r(k)
                          binom(n+k-1,k)/binom(r,k) U_k  (j>=1),
    P_j^-=1_(j<d) (d/r) W_j^r(d) U_d
              +sum_(k=d)^min(j,r) W_j^r(k) U_k U_(k-d)  (j>=1).

All empty sums vanish. The telescope is exact:

    X A(X+1)+X^2 B(X+1)-D_0(X)=P_0^+(X)+(X-1)Q_0(X),
    X^2 Q_(j-1)(X+1)-D_j(X)
                 = P_j^+(X)-P_j^-(X)+(X-1)Q_j(X), j>=1. (2)

To prove the first identity shift indices with X U_i(X+1)=(i+1)U_(i+1)(X). The resulting coefficient weight for U_k U_l, k>=1, max(0,k-d)<=l<=n, is binom(n-l+k-1,k-1)/binom(r,k). A supplies exactly the missing l=0 terms k<=d. Summing over l by hockey-stick gives total weight 1 for k>=d, and binom(n+k,k)/binom(r,k) for k<d. Subtract the baseline U_(k-d) for k>=d or U_0 for k<d, and use U_l-U_b=(X-1)sum_(m=b)^(l-1) U_m/(m+1). The sum of weights over l>m gives the residual Q_0. The uncancelled baselines k<d give P_0^+.

For the second identity, shifting indices gives the same weights multiplied by W_j^r(k), but with k>=j+1 and max(1,k-d)<=l<=n, since l came from m+1. If k<d, summing over l>=1 gives mass W_j^r(k) binom(n+k-1,k)/binom(r,k). At k=d>j the mass is n/r times W_j^r(d); its deficit from the D_j baseline is (d/r)W_j^r(d). For k>d with k>j, full mass W_j^r(k)=W_j^n(k-d) cancels the D_j baseline. Missing k between d and j give exactly the final negative prefix. Taking differences U_l-U_b and summing weights again yields Q_j. This proves (2) also when the sums are empty.

Successive application at x+h, h=t,...,0, using R_h(x+h-1)=R_(h-1)(x+h-1)^2, gives

    Ctilde_(r,n,s)=sum_(h=0)^t R_h(P_(t-h)^+-P_(t-h)^-)(x+h)
                        +(x-1)Q_t(x).                    (3)

The negative prefix is favorable. This exact formula holds for all n>=1,d>=1, including much smaller ranks than the sufficient inequality below.

## 3. Rising-Vandermonde pairing for arbitrary d

For s=0 compare B_(r,n) to B_(n,n), whose diagonal normalization is Cdiag=(1-x)B_(n,n). For s>=1 compare Q_t to Q_t^diag before scaling by sigma.

For common terms with k<=m the off/diag weight ratio in both cases is

    (N-k)_d/(n+1)_d.

For extra k=m+u, 1<=u<=d, the off weight divided by the diagonal weight at k=m is

    (N-m)_(d-u)(n)_u/(n+1)_d.

These follow immediately from the factorial weights in section 2 (for s=0 use B and N=n). Pair the extra term by multiplying this ratio by U_(m+u)/U_m=(x+m)_u/(m+1)_u.

Pair all common terms. Pair all extra terms at m>=L and, for s>=1, m>=t+1. Leave the remaining extra terms as a nonnegative sum Z (unmatched). Every paired diagonal term is multiplied by beta minus a sum of off ratios; this multiplier is between 0 and beta coefficientwise. For the common terms alone this is immediate from the constant coefficient of beta. For all extras paired at m>=L, use the rising-factorial Vandermonde identity

    (x+N)_d=sum_(u=0)^d binom(d,u)(N-m)_(d-u)(x+m)_u.

Indeed (n)_u (L+1)_d / ((n+1)_d (m+1)_u)<=1, because (L+1)_u<=(m+1)_u and (L+1+u)_(d-u)<=(n+1+u)_(d-u). Thus the sum of ratios, including u=0, is bounded term by term by beta in this nonnegative basis. This is the key uniform-depth comparison.

Apply the prior diagonal budget to these multipliers. At s=0 its constant surplus is B_(r,n)(0)=1/r=A(0); at s>=1 its constant surplus is zero. Using (3) and dropping favorable nonnegative terms, (1) follows if

    beta(W'-W'(0)) >=coeff Pcost + x Znorm
                              +1_(d>=2) xW/d,          (4)

where Znorm=Z at s=0 and sigma Z at s>=1; Pcost=A-A(0) at s=0, and sigma sum_h R_h P_(t-h)^+(x+h) at s>=1. For d=1 the scale term (x+N)W and (1-x)W/d sum to the nonnegative (N+1)W, so no xW cost remains. For d>=2 we discard +W/d. The +Znorm part from (1-x)Znorm is likewise favorable.

## 4. Prefix budget and the derivative surplus

In either normalization W is a positive constant times R_N. The factorization gives

    (x+N)(W'-W'(0)) >=coeff (N-1)W,

because each derivative summand of a factor x+j, j=1,...,N-1, pays W when multiplied by x+N; the remaining W/x-W'(0) is nonnegative. Hence the available budget in (4) is at least W K(x), where

    K(x)=(N-1)(x+N+1)_(d-1)/(L+1)_d.                   (5)

For the unshifted prefix each weight in A is <=1/r, and for j>=1, j<=d-1<=n, U_j<=coeff (n/j)U_n. Therefore A-A(0)<=coeff d W.

For the shifted prefix put j=t-h and k in [j+1,d-1]. Its coefficient weight is at most W_j^r(k), including j=0. Since R_h U_k(x+h)=R_(h+k)/k!, and h+k<=N, the scaled term divided coefficientwise by W costs at most

    n! W_j^r(k)(h+k-1)!/(k!(N-1)!)
        <= W_j^r(k)/[k(n+1)_j] <= 2/k.

The middle inequality uses N-1=n+j+h; the factorial ratio is decreasing in h. For the last, W_j^r(k)=(r-k+1)_j and j<=D, so the ratio of rising products is <=exp(D^2/n)<=exp(1/64)<2. Summing over k and its at most k possible j's proves Pcost<=coeff 2(d-1)W in the shifted case. In either case use Pcost<=3d W.

## 5. Small unmatched terms: a harmonic-tail bound

Every unmatched term has k=m+u, 1<=u<=d. Split at m=2D. If m<2D, then in the shifted case any such term has t<=m+d-1<3D, since k>=t+1. The normalized Q weight is bounded by

    sigma W_t^r(k) binom(n-m+k-1,k)/(binom(r,k)(m+1))
        <= exp(Dt/n)/(m+1) <= 3/(m+1).

In the unshifted case the B weight is at most 1/[r(m+1)], since (n-m)_k/(r-k)_k<=1. Thus it suffices to bound x U_m U_(m+u) relative to x H_(N-1)(x), where H_b(x)=prod_(j=1)^b(1+x/j). In the shifted normalization this is W; unshifted it is nW, and n/r<=1 pays the weight.

For m=0 the bound x U_u<=coeff x H_(N-1) follows by reserving harmonic factor 1+x/u. For m>=1, put a=m+u+2. The harmonic tail from a to N-1 has reciprocal sum S>=log(N/a)>log(8m)>2+log m, because n>=64D^2 and ma<=6D^2. This exceeds the first m-1 reciprocal sum by at least 1. For every j<=m-1 the ordered distinct-selection inequality bounds j! times the tail coefficient below by (S-(j-1)/a)^j, at least the jth power of the first m-1 reciprocal sum. That power bounds j! times the coefficient of H_(m-1) above. Thus the tail polynomial dominates H_(m-1) coefficientwise. Reserve the two factors at m+u and m+u+1 and keep the first m+u-1 factors, obtaining

    H_(N-1) >=coeff x^2 H_(m+u-1) H_(m-1)/((m+u)(m+u+1)),
    x U_m U_(m+u) <=coeff ((m+u+1)/m) x H_(N-1).

The first assertion includes m=1, for which the second harmonic product is 1. Sum the normalized costs, using all small m,u as an overcount. At m=0 the cost is <=3d W. At m>=1 each cost is at most 3[1/(m+1)+(u+1)/(m(m+1))]W. Telescoping the latter reciprocal sum and crudely bounding the first by 2D-1 gives

    x Znorm_small <=coeff 3d(2D+d+1) W.                 (6)

This polynomial-rank harmonic comparison avoids exponential-in-depth bounds from estimating binomial coefficients by 2^degree.

## 6. Large unmatched terms: truncated Vandermonde

There are no large unmatched terms at s=0, since then m<L<=D. At s>=1 a large unmatched m>=2D necessarily has m<=t; put v=t-m>=0. Then v+1<=u<=d. There are at most d(d+1)/2 such pairs (v,u).

The exact normalized coefficient weight of U_m U_(m+u), writing r=n+d, is

    n!/(n+t)! * (n+d+v-u)!(n+u-1)!/(r!(n-m-1)!(m+1)).

Use Agent34's truncated Vandermonde coefficient inequality (shifted diagonal paper section 3)

    binom(n-1,m) U_m <=coeff binom(x+m+n-1,n-1).

The right binomial is (x+m+1)_(n-1)/(n-1)!. The product with R_(m+u) equals R_(n+m)(x+m+1)_(u-1), since u<=d<=n. Also x R_(n+m)<=coeff R_N/(n+m+1)_v (N=n+m+v+1). After factorial cancellation the individual x-weighted cost is bounded by W times

    C (x+m+1)_(u-1),
    C=n (n)_u/[(n+d+v-u+1)_(u-v) (n+m+1)_v (m+1)(m+1)_u].

The first two denominator products together contain u factors each >=n+1. Hence C<=2n/[(m+1)(m+1)_u], using (n)_u/(n+1)^u<=exp(D^2/n)<2. Now compare (x+m+1)_(u-1) to (x+N+1)_(d-1), using the first u-1 factors and the remaining d-u constant factors >=N+1. Relative to the budget W K(x) in (5), the coefficientwise cost ratio is at most

    [2n/(N-1)] (L+1)_d/[(m+1)(m+1)_u(N+1)^(d-u)]
       <= 2 * 2^(-d)/(2D+1).

Here n/(N-1)<=1 for s>=1; (L+1)_d has all factors <=D, whereas m+1>=2D+1 and N+1>=2D. Summing over v,u gives

    x Znorm_large <=coeff [d(d+1)2^(-d)/(2D+1)] W K(x)
                    <=coeff W K(x)/3.                 (7)

For the last inequality d(d+1)2^(-d)<=3/2 for all d>=1 (by its consecutive ratio), and for D>=2 the denominator is >=5; at D=1 the ratio is exactly <=1/3.

## 7. Finish and replay

The total small unmatched plus positive prefix cost is <=3d(2D+d+2)W by (6) and section 4. This uses at most one third of W K(x). Indeed K(0)>=(n-1)n^(d-1)/D^d. At d=1 this is >=64D-1>=9(2D+3); for d>=2 it is >=64(64D^2-1)>=45D^2>=9d(2D+d+2). For d>=2 the coefficient of x in K is at least (n-1)n^(d-2)/D^d>=63, so xW/d costs at most another third. At d=1 that cost was absent. Together with (7) this proves (4), then (1), and the missing-column theorem. No bounded-degree truncation or search is used in the proof. All comparisons are in ordinary coefficient order, including division by positive factorial constants only.

[Exact SymPy diagnostics](../sims/ramanujan-affine-depth-agent4.py), using the earlier [two-step replay module](../sims/ramanujan-affine-interior-hole-agent4.py), verify the arbitrary-depth EGF boundary formula against direct evaluation of C, both telescopes, the final shifted boundary and the exact paired residual identity with nonnegative multipliers for n,d=1,...,6, s=0,...,7, all L=0,...,n-1: 288 cases PASS. Those small cases test identities, not the large-rank theorem's hypothesis. The latter follows from the analytic harmonic and factorial budgets above and the explicit earlier diagonal inequalities.

The scope is a single missing column/row, not arbitrary multiple gaps, and only the coefficient of a. Unrestricted coefficientwise HTP remains open. The stronger conjectural inequality (1) at every n>=1,L<n,d>=1,s>=0 is promising but the present budget uses n>=64(L+d)^2. No verified-original-count increment.
