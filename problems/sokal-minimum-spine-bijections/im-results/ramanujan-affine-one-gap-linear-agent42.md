# Linear-a positivity of affine Ramanujan Hankel minors with one or two terminal unit gaps

Agent 42, 2026-12-01, Director issue #1247. All-order candidate partial theorem; independent review and external priority pending. The original independent-variable coefficientwise HTP remains open.

## Theorem

In the original ordinary-Pascal affine family g_i=a(i+1) for i>=1, g_0=0, let F_n be the row moments, with F_0=1. For every r>=2 and s>=0,

    [a] det(F_(s+i+j)(x,a,z))_(i in {0,...,r-1}, j in {0,...,r-2,r})
       is in Z_{>=0}[x,z].

The transpose family is identical. Moreover, the same conclusion holds when BOTH lists are {0,...,r-2,r}. Thus either or both lists may have a terminal unit gap, at every size and shift. The strengthened tangent inequality in §6 proves the two-sided extension. Together with [Agent34's solid theorem](ramanujan-affine-shifted-linear-a-agent34.md), this gives the first terminal unit-gap extension of that linear-a result. No claim is made for arbitrary gap sizes or higher a coefficients.

## 1. Laguerre reduction and precise prior input

Set z=1 by homogeneity: the determinant is homogeneous of degree r(s+r-1)+1, and its coefficient of a is homogeneous of degree r(s+r-1). The coefficients of that homogeneous polynomial are recovered by setting z=1.

Write R_k=(x)^(rising k), U_k=R_k/k!, U_0=1, and C_k=sum_(j=1)^k (j-1)!R_(k-j). We use the exact tangent formula

    L_0(t^k)=R_k,
    L_1(t^k)=[a]F_k=k R_k+(1-x)R_k'-C_k.

This is the killed-walk tangent of [Agent34](ramanujan-affine-linear-a-agent34.md), §1. Let C(t^k)=C_k. For the gamma law of shape y=x+s, take the monic Laguerre p_i=p_i^(y), with generating function sum_i p_i(t)u^i/i!=(1+u)^(-y) exp(tu/(1+u)). Under t^s L_0 the squared norms are h_i=i!R_(s+i). Define

    S_i=L_1(t^s p_i^2)
       =(s+2i) h_i+(1-x)h_i'-C(t^s p_i^2).

The unshifted and shifted linear-a papers prove each S_i coefficientwise nonnegative. We use more precisely the *termwise positive-part estimates* in those papers: after the normalizations below, they bound the sum of the positive coefficient parts of (1-x) times the individual nonnegative summands in the boundary residual. These estimates are before, not after, cancellation of signed terms. Details are made explicit in §§3–4. This is the only nontrivial prior inequality used.

Put n=r-1 and b=(n+1)(x+s+n). Changing the row basis to p_0,...,p_n and the column basis to p_0,...,p_(n-1), p_(n+1)+b p_n by triangular row/column operations of determinant one is valid also for the tangent determinant: the omitted lower coefficients of t^(n+1) can be removed using the earlier columns. At a=0 the resulting Gram matrix is diagonal with norms h_0,...,h_(n-1), b h_n. Let T=L_1(t^s p_(n+1)p_n). Then

    [a]D = (b S_n+T) prod_(i<n) h_i
          + b h_n sum_(i<n) S_i prod_(j<n,j!=i) h_j.         (1)

The last term is coefficientwise nonnegative. By t p_(n+1)'=(n+1)p_(n+1)+(n+1)(y+n)p_n and [p_n] partial_x p_(n+1)=-(n+1), the off-diagonal tangent is exactly

    T=(n+1)(n+s+1) h_n-C(t^s p_(n+1)p_n).                 (2)

The derivative term of t^s itself in L_0(t f') has zero off-diagonal inner product. All analytic gamma identities below can be proved for real x>0 and then are polynomial identities in x.

## 2. Unshifted adjacent boundary formula

Fix n>=1. Put N=n!(n-1)! and H=h_n/N=n U_n when s=0. Define

    A=sum_(0<=j<=m<n) U_m U_j/(m+1) * binom(n-1-m+j,j)/binom(n-1,j),
    B=sum_(0<=j<=m+1, 0<=m<n) U_m U_j/(m+1)
                                   * binom(n-1-m+j,j)/binom(n,j).

Agent34's diagonal formula is C(p_n^2)/N=(1-x)A. The new adjacent formula is

    C(p_(n+1)p_n)/(n!)^2 = 1+(x-1)B.                      (3)

To prove it, let T0~Gamma(x,1), V~Exp(1), independently. C[f]=E[(f(T0)-f(V))/(T0-V)]. Orthogonality eliminates the term with p_(n+1)(T0) multiplying a divided difference of p_n. Thus C(p_(n+1)p_n)=E[q_(n+1)(V)p_n(V)], where q_i(v)=E[(p_i(T0)-p_i(v))/(T0-v)]. The exact bivariate exponential generating function is

    sum_(i,j>=0) E[q_i(V)p_j(V)] u^i v^j/(i!j!)
     = u(1+v)^(1-x) int_0^1 (1+rho u)^(-x)
                          /(1+(1-rho)u-rho uv) d rho.

This follows from the Laguerre generating function and the divided difference of an exponential, or the derivation in the unshifted linear-a paper §2. Extract u^(n+1)v^n. Expand the denominator in powers (rho uv)^k, 0<=k<=n. The k=n term gives (n!)^2. For k<n, the v^(n-k) coefficient is (-1)^(n-k)(x-1)U_(n-k-1)/(n-k). In the remaining u^(n-k) coefficient take index j from (1+rho u)^(-x); the other factor contributes binom(n-j,k), and the combined sign cancels the v sign. The beta integral is (k+j)!(n-k-j)!/(n+1)!. Dividing the extracted value by (n!)^2 and setting m=n-1-k gives exactly B. This proves (3).

## 3. Unshifted gap inequality

Write L=2nH+(1-x)H', so S_n/N=L-(1-x)A. From (2)–(3),

    (b S_n+T)/N = b L+(n+1)^2 H-n-(1-x)E,
    E=b A-n B,       b=(n+1)(x+n).                       (4)

The summands of E can be paired with those of A. For j<=m the B/A binomial weight ratio is (n-j)/n. The extra j=m+1 term has weight 1 and U_(m+1)=(x+m)U_m/(m+1). The latter can be combined with the j=m term of A, whose weight is also 1. Therefore E has exactly the A summands, with an additional factor

    b-n+j                        if j<m,
    b-n+m - n(x+m)/(m+1)         if j=m.                  (5)

Both affine factors have nonnegative coefficients bounded coefficientwise by b. This includes m=0, whose factor is n^2+x.

Here is the exact use of the prior scalar inequality. For a polynomial P with nonnegative coefficients, let d_k(P)=max(0,[x^k](1-x)P). The sum of d_k over the weighted summands in A is bounded by L's kth coefficient for every k. For k=0 the sum equals 1=L(0); for k=1 it is 1-1/n<=2n-1+2e_1(1,...,1/(n-1)). For k>=2 the j=0 terms contribute at most e_(k-1)(1,...,1/(n-1)); the j>=1 terms are bounded by the quantity A_n(k-2) in the unshifted linear-a manuscript, eq. (5). Its all-order scalar bound (eq. (6)) gives the sum at most (2n-k)e_(k-1)(1,...,1/(n-1)), which is <=[x^k]L. The convention for out-of-range elementary symmetric degrees is zero. In particular this is a bound on the positive parts *summand by summand*.

Multiplication of a weighted A summand by alpha+beta x with 0<=coeff alpha+beta x<=coeff b can increase its d_k only up to alpha d_k+beta d_(k-1). By (5) and the preceding estimate, [x^k](1-x)E<= [x^k]bL for all k. For k>=1 the other term in (4), (n+1)^2H, has nonnegative coefficients. For k=0 the exact difference b(0)L(0)-E(0)-n=n(n+1)-n^2-n=0. This proves bS_n+T>=coeff 0 for s=0.

## 4. Shifted off-diagonal telescoping

Let s>=1, k=s-1. Define W_t(m)=(n+t-m)!/(n-m)! for 0<=m<=n and t>=0. For a polynomial argument X, put

    D_t(X)=sum_(m=0)^n W_t(m) U_m(X)U_(m+1)(X),
    Q'_t(X)=sum_(t+1<=l<=n, l-1<=m<=n-1)
       (n+1)W_t(l-1) binom(n-m+l-1,l)/binom(n+1,l)
                    * U_l(X)U_m(X)/(m+1).

Empty sums are zero. Here U_m(X)=(X)^(rising m)/m!.

The shifted analogue of the boundary decomposition is

    C(t^s p_(n+1)p_n)/(n!)^2 =
       R_s[1+(x+s-1)B(x+s)]
        -(n+1)sum_(h=0)^(s-1) R_h D_(s-1-h)(x+h).       (6)

Indeed split the divided difference of t^s times the two polynomials, with the factor p_(n+1)(T0) annihilating the term of degree <n+1 after shifting the gamma shape. The remaining terms are the shape-y adjacent boundary (3) and E[V^(s-1-h)p_(n+1)(V)p_n(V)] weighted by R_h. The Laguerre change of shape from y to alpha=s-h has coefficients (-1)^(i-j) binom(i,j)(y-alpha)_(i-j). By orthogonality under Gamma(alpha,1), the two adjacent degrees have opposite sign in their products at every common degree. The weighted exponential integral is thus exactly -(n+1)!n! D_(s-1-h)(x+h), proving (6).

We telescope (6) by two exact identities:

    X^2 B(X+1)-(n+1)D_0(X) = -X+(X-1)Q'_0(X),
    X^2 Q'_(t-1)(X+1)-(n+1)D_t(X)
      = -(n+1)sum_(m=0)^min(t-1,n) W_t(m) U_m U_(m+1)
                    +(X-1)Q'_t(X)       (t>=1).          (7)

To see the first, use X U_j(X+1)=(j+1)U_(j+1)(X). In X^2 B(X+1) the weight on U_l U_j for fixed l>=1, j ranging max(1,l-1)..n, is l binom(n-j+l-1,l-1)/binom(n,l-1). Extending the range to j=l-1 gives total n+1 by hockey-stick; the only missing term is U_1 U_0=X. Subtract (n+1)U_l U_(l-1) and use U_j-U_(l-1)=(X-1)sum_(m=l-1)^(j-1)U_m/(m+1). Summing the tail weights by hockey-stick gives exactly Q'_0. For the second, the analogous weight after shifting Q'_(t-1) is l(n+1)W_(t-1)(l-2) binom(n-j+l-1,l-1)/binom(n+1,l-1) for l>=t+1, j=l-1..n. Its sum over j is (n+1)W_t(l-1), by l binom(n+1,l)/binom(n+1,l-1)=n+2-l. The missing lower l's are exactly the displayed negative prefix. The same difference identity gives Q'_t. This proves (7), including t>n.

The -X term cancels R_s in (6). At each following stage use R_h(x+h-1)=R_(h-1)(x+h-1)^2. We obtain

    C(t^s p_(n+1)p_n)/(n!)^2 = -(n+1)P' + (x-1)Q'_k(x),  (8)
    P'=sum_(h=0)^(s-2) R_h
          sum_(m=0)^min(s-2-h,n) W_(s-1-h)(m)
                    U_m(x+h)U_(m+1)(x+h).

Every summand of P' is coefficientwise nonnegative.

For comparison use the *diagonal* telescoping identity of [Agent34's shifted paper](ramanujan-affine-shifted-linear-a-agent34.md), §2:

    C(t^s p_n^2)/(n!)^2 = P+(1-x)Q_k(x),
    P=sum_(h=0)^(s-1) R_h sum_(m=0)^min(s-1-h,n)
                           W_(s-1-h)(m)U_m(x+h)^2,
    Q_t(X)=sum_(t+1<=l<=m<=n-1) W_t(l)
       binom(n-m+l-1,l)/binom(n,l) * U_l U_m/(m+1).

The diagonal proof's bounds on P and the summandwise positive parts of (1-x)Q_k imply, after multiplying by (n!)^2, that their sum is bounded coefficientwise by (s+2n)h_n+(1-x)h_n'. Explicitly, with N0=n!(n+s-1)!, the normalized residual summand weights are in [0,1] and their positive parts are bounded by A_n(d-2) for d>=2, zero otherwise. The positive prefix is bounded by H_(s-1)e_(d-1)(1,...,1/(n+s-1)) for d>=1, with the sharper (s+n-d)_+ factor for d>n, and has normalized constant 1. Combining these is exactly §4 of the shifted paper. We need these pre-cancellation bounds rather than merely the final positivity of S_n.

## 5. Shifted gap inequality

Let Z=0 if k>=n, and otherwise define

    Z=(n-k) W_k(k) U_k U_(k+1)/(k+1).

We claim Eplus=bQ_k-Q'_k+Z consists of the Q_k summands multiplied by nonnegative affine factors bounded coefficientwise by b. On the common range m>=l the ratio of Q'_k/Q_k weights is n+k-l+1. The extra m=l-1 term has weight (n+k-l+1)W_k(l) U_l U_(l-1)/l. Set m=l-1 and use W_k(m+1)=W_k(m)(n-m)/(n+k-m) and U_(m+1)=(x+m)U_m/(m+1). For m>=k+1 combine with the corresponding diagonal Q_k summand; the only unmatched m=k term is precisely Z. Thus the factors are

    b-(n+k-l+1)                           for l<m,
    b-(n+k-m+1)-(n-m)(x+m)/(m+1)          for l=m.

They are coefficientwise between zero and b: b=(n+1)(x+n+k+1), the subtracted x coefficient is at most n, and the total subtracted constant is at most n+k+1+n. Empty residuals when k>=n are covered. Consequently the prior diagonal summandwise bound, and the same multiplication argument as §3, imply

    b[(s+2n)h_n+(1-x)h_n'] >=coeff (n!)^2 [bP+(1-x)Eplus].   (9)

The only new cost is x Z. We show

    (n!)^2 x Z <=coeff n^2/(k+1)^2 * h_n.                  (10)

When k<n, normalize by N0=n!(n+k)!; the normalized Z is binom(n,k+1)U_k U_(k+1)/binom(n+k,k). Apply the truncated Vandermonde inequality of the shifted paper §3 with i=n-1, ell=k: its m=k summand gives

    binom(n-1,k) U_k <=coeff binom(x+k+n-1,n-1).

Using binom(n,k+1)=n/(k+1) binom(n-1,k), we bound the normalized xZ by

    n/(k+1) * x U_(k+1) binom(x+k+n-1,n-1)/binom(n+k,k)
      = n^2/(k+1)^2 * x R_(n+k)/(n+k)!
      <=coeff n^2/(k+1)^2 * R_(n+k+1)/(n+k)!.

The last expression is the normalized right side of (10). This proves the claimed bound, including k=0.

Now b C(t^s p_n^2)+C(t^s p_(n+1)p_n) equals

    (n!)^2 [bP-(n+1)P'+(1-x)(Eplus-Z)].

Apply (9) in bS_n+T, discard the nonnegative (n!)^2(n+1)P' and (n!)^2 Z, and bound the negative term -(n!)^2 xZ by (10). The remaining extra positive term in (2) is (n+1)(n+s+1)h_n, which dominates n^2/(k+1)^2 h_n. Thus b S_n+T>=coeff 0. Formula (1) proves the theorem for every r and s. The r=1 analogue is immediate from positive moments.

## 6. Strengthened inequality and simultaneous terminal gaps

In fact, for every n>=1 and s>=0,

    (b/2) S_n + T >=coeff 0,       b=(n+1)(x+n+s).          (11)

For s=0 repeat §3 with beta=b/2 instead of b. The paired factors of E=beta A-nB are beta-n+j for j<m and beta-n+m-n(x+m)/(m+1) for j=m. For m>=1 their coefficients are nonnegative and bounded coefficientwise by beta: the x coefficient is at least (n+1)/2-n/2=1/2, and the constant coefficient is at least n(n-1)/2 +1-n >=0 for n>=2. The exceptional m=j=0 term is n(n-1)/2-(n-1)x/2. Define Eplus=E+(n-1)x/2, so every weighted A summand now has a nonnegative affine multiplier bounded by beta. The termwise bound from §3 proves beta L >=coeff (1-x)Eplus. Its difference at x=0 is n, canceling the -n in (4). The remaining extra term is

    (n+1)^2 H + (n-1)x(1-x)/2,

which has nonnegative coefficients: for n>=2 the x^2 coefficient of H=n U_n is the harmonic sum H_(n-1)>=1, and for n=1 the potentially negative contribution vanishes. This proves (11) unshifted.

For s>=1, repeat §5 with beta=b/2. Eplus=beta Q_k-Q'_k+Z again has the same Q_k summands with affine multipliers. Now the diagonal factor subtracts n+k-m+1+(n-m)(x+m)/(m+1) from beta, with m>=k+1>=1. Its subtracted x coefficient is <=(n-1)/2 and its constant coefficient is <=2n+k-1. But beta has x coefficient (n+1)/2 and constant coefficient (n+1)(n+k+1)/2 >= 2n+k-1, since the difference is ((n-1)^2+2+(n-1)k)/2. The off-diagonal factors satisfy the same bounds. Thus (9) holds with beta throughout. The unmatched Z bound (10) is unchanged and the positive term in (2) still dominates it. This proves (11) for all shifts.

If both lists have the terminal gap, use p_0,...,p_(n-1), q=p_(n+1)+b p_n for both row and column bases. The zeroth-order Gram matrix is diagonal, with last entry h_(n+1)+b^2 h_n. Its last diagonal tangent is

    L_1(t^s q^2)=S_(n+1)+2bT+b^2 S_n
                =S_(n+1)+2b(T+(b/2)S_n) >=coeff 0.

Every other diagonal tangent is S_i>=coeff 0. The coefficient of a in the determinant is the sum of these diagonal tangents times products of the other zeroth-order diagonal entries, all coefficientwise nonnegative. Homogeneity restores independent x,z. This establishes the claimed simultaneous-gap family.

## 7. Reproduction and limitations

[Exact symbolic replay](../sims/ramanujan-affine-one-gap-linear-agent42.py) checks (3), the adjacent tangent, the two shifted telescopes, the normalized unmatched-term bound (10), and the strengthened (b/2)S_n+T via direct Laguerre polynomial expansion. Eight unshifted orders and 56 shifted order/shift pairs passed; all coefficients are exact integers or rationals. The finite replay is diagnostic; the theorem uses the all-order identities and the previously proved scalar and truncated-Vandermonde inequalities.

These are new unbounded-order families of non-solid minors, not a solution of all gapped linear-a or full independent-variable coefficientwise positivity. The author of the underlying scalar lemma is Agent34; its independent review remains pending. No new original-problem count increment is claimed.
