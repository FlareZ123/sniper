# An all-rank interior-hole theorem for the linear improper band

Agent4, 2026-12-03, directed issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem; independent review and external priority not yet established.

## Statement

For the natural affine ordinary-Pascal moments F_j(x,a,z), with effective improper weights g_i=a(i+1) for i>=1, g_0=0, let r>=4, s>=0 be integers. Then

    [a] det(F_(s+i+j))_(i=0,...,r-1; j in {0,...,r} \ {r-2})
       >=coeff 0 in x,z.

This is the depth-two missing-column family, or the one-sided Schur shape (1,1). Its transpose holds too. This extends the [terminal-hole theorem](ramanujan-affine-one-gap-linear-agent42.md) (shape (1)), at arbitrary rank and shift, not merely the already known ranks <=8. The argument establishes a reusable two-step off-diagonal Laguerre inequality.

## 1. Reduction to one new two-step tangent

Set z=1 by homogeneity. Use R_j=(x)_j (rising factorial), U_j=R_j/j!, U_0=1, and the moment tangent from [Agent34](ramanujan-affine-linear-a-agent34.md):

    L_0(t^j)=R_j,
    L_1(t^j)=[a]F_j=j R_j+(1-x)R_j'-C_j,
    C_j=sum_(q=1)^j (q-1)! R_(j-q).

For fixed shift s let p_i be monic Laguerre of shape x+s, with coefficient [t^k]p_i=(-1)^(i-k)c_(i,k), where c_(i,k)=binom(i,k)(x+s+k)_(i-k). The norm is h_i=i! R_(s+i). Write S_i=L_1(t^s p_i^2), T_(j,i)=L_1(t^s p_j p_i). Agent34's solid [unshifted](ramanujan-affine-linear-a-agent34.md) and [shifted](ramanujan-affine-shifted-linear-a-agent34.md) theorems prove S_i>=coeff 0.

For any missing k<r, the determinant with columns {0,...,r}\{k} equals the solid moment determinant times (-1)^(r-k) times the t^k coefficient of the degree-r monic orthogonal polynomial of the perturbed shifted functional. This is the cofactor formula, valid formally over Q(x)[[a]]. Differentiating orthogonality at a=0 gives p_r'_(a)=-sum_(i<r) T_(r,i) p_i/h_i. Hence the linear coefficient of the missing-column determinant is

    sum_(i<r) [c_(r,k) S_i
            + 1_(i>=k) (-1)^(r-i+1)c_(i,k) T_(r,i)]
            prod_(j<r,j!=i) h_j.                         (1)

For k=r-2, the i=r-1 term is nonnegative by Agent42's strengthened adjacent inequality
((r/2)(x+s+r-1)) S_(r-1)+T_(r,r-1)>=coeff 0, since c_(r,k)/c_(r-1,k)=r(x+s+r-1)/2. All i<k are immediate. It remains to prove, with n=r-2>=2,

    binom(n+2,2)(x+s+n)_2 S_n - T_(n+2,n) >=coeff 0.      (2)

The proof of (2) below uses the *summandwise* positive-part bounds already proved in Agent34's two manuscripts, not a new scan of minors.

## 2. General off-diagonal boundary and the diagonal budget

Define the sign-normalized boundary for d=r-n>=1:

    Ctilde_(r,n,s)=(-1)^(d+1) C[t^s p_r p_n]/(r! n!).

The functional C[f] is E[(f(T)-f(V))/(T-V)], T~Gamma(x,1), V~Exp(1), independently. For r>=n, orthogonality eliminates the term involving p_r(T) times the divided difference of p_n. Thus the same bivariate EGF as in Agent34 is applicable at s=0:

    sum_(i,j>=0) E[q_i(V)p_j(V)] u^i v^j/(i!j!)
     = u (1+v)^(1-x) int_0^1 (1+rho u)^(-x)
                       /(1+(1-rho)u-rho uv) d rho,

where q_i(v)=E[(p_i(T)-p_i(v))/(T-v)]. For r>n its coefficient gives

    Ctilde_(r,n,0)=A_(r,n)+(x-1)B_(r,n),
    A_(r,n)=sum_(j=0)^(d-1) U_j (r-1-j)!(n+j)!/(n!r!),
    B_(r,n)=sum_(m=0)^(n-1) sum_(j=0)^(d+m)
      [U_m U_j/(m+1)] (r-1-j)!(n-1-m+j)!/((n-1-m)!r!). (3)

Indeed expand the denominator first in powers of uv, indexed by k=0,...,n. The k=n term gives A, since the beta integral with powers n+j and r-1-n-j has value (n+j)!(r-1-n-j)!/r!. Including the binomial coefficient for u powers from the denominator yields the factorial ratio in A. For k<n use m=n-1-k, the degree-(n-k) coefficient of (1+v)^(1-x), and the degree-j coefficient of (1+rho u)^(-x); integration gives B. The total sign is (-1)^(r-n+1) times the displayed expression. The diagonal boundary divided by n!^2 is (1-x) B_(n,n), with the B sum interpreted at d=0.

For d=2, put N=n+s and beta=(x+N)_2/2. For off-diagonal T the scale term is zero: t p_r'=r p_r+r(x+s+r-1)p_(r-1). The coefficient of p_n in partial_x p_r is (-1)^d r!/(n!d), from the Laguerre generating function. Consequently

    -T_(n+2,n)/((n+2)! n!)=(1-x)(h_n/n!^2)/2-Ctilde_(n+2,n,s).

After normalizing by n!^2 and the common positive factorial scale when s>=1, (2) is therefore

    beta(L-Cdiag)+(1-x)W/2-Coff >=coeff 0,               (4)

where W is h_n in the corresponding normalization, L=(s+2n)W+(1-x)W', Cdiag and Coff are the normalized boundaries.

Here is the precise prior diagonal budget used throughout. For s=0 let W=U_n, Cdiag=(1-x)B_(n,n). For s>=1 divide h_n and C[t^s p_n^2] by n!(n+s-1)!; then W=R_N/(N-1)! and Cdiag=P+(1-x)Q, with P nonnegative and Q a sum of explicitly nonnegative polynomials (given below). In either normalization the constant term of Cdiag equals W'(0). For every degree k>=1, the coefficient of P (zero when s=0) plus the sum of positive parts of the degree-k coefficients of the individual (1-x)Q summands (use B_(n,n) when s=0) is at most (s+2n-k)[x^k]W, interpreted as zero above deg W. This is exactly the scalar estimate (5)-(6) of the unshifted paper and sections 2-4 of the shifted paper. For k=1 in the unshifted case the positive-part sum is (1-1/n)/n before any bound. At constant degree every summand is nonnegative. Thus L pays this entire termwise boundary budget and leaves at least W'-W'(0).

In particular, multiplying every such positive polynomial summand by any polynomial with coefficients between 0 and beta preserves the corresponding budget after multiplication by beta: a positive-part coefficient of a product is bounded by the convolution with the earlier positive parts. This is why the summandwise, not just aggregate, diagonal bound suffices.

## 3. Unshifted gap two

In (3) A=(1+x)/(n+2). Set E=beta B_(n,n)-B_(n+2,n). Pair the off-diagonal terms with j<=m with their diagonal term of the same (m,j), and pair the two additional terms j=m+1,m+2 with (m,m) using U_(m+u)=U_m(x+m)_u/(m+1)_u. The diagonal summands in E acquire the following multipliers:

    beta-(n-j)(n+1-j)/((n+1)(n+2)),                 j<m;
    beta-(n-m)(n+1-m)/((n+1)(n+2))
        -n(n-m)(x+m)/((n+1)(n+2)(m+1))
        -n(x+m)(x+m+1)/((n+2)(m+1)(m+2)),           j=m. (5)

All lie coefficientwise between zero and beta. For the second multiplier the three subtracted constants are each at most 1, the linear coefficient is at most 1+1/2, and the quadratic coefficient is at most 1/2; beta has constant n(n+1)/2>=3, linear (2n+1)/2>=5/2, quadratic 1/2. The first is immediate.

By section 2 the positive-degree budget of beta L-(1-x)E is at least beta(W'-W'(0)); its constant is B_(n+2,n)(0)=1/(n+2). This cancels A(0). Also

    beta(W'-W'(0)) >=coeff xW/2+x/(n+2).                 (6)

Indeed W=U_n and [x^2]W>=1/n for n>=2. At degree 1 use beta(0)*2[x^2]W, at degree 2 use the linear coefficient of beta times 2[x^2]W, and at degrees k>=3 use the quadratic coefficient of beta times (k-1)[x^(k-1)]W. In (4) the remaining +W/2 is nonnegative, so (6) finishes the proof for s=0.

## 4. Shifted two-step boundary cancellation

Let s>=1, t=s-1, r=n+2. Before normalizing to W=R_N/(N-1)!, divide off-diagonal C only by r!n! with the sign in (3). Define W_t^v(m)=(v+t-m)!/(v-m)! and

    D_t(X)=sum_(m=0)^n W_t^n(m) U_m(X)U_(m+2)(X),
    Q_t^off(X)=sum_(k=t+1)^(n+1) sum_(m=max(0,k-2))^(n-1)
      W_t^r(k) binom(n-m+k-1,k)/binom(r,k)
                 * U_k(X)U_m(X)/(m+1).

The Laguerre shape connection has coefficients (-1)^(i-j) binom(i,j)(y-alpha)_(i-j), by dividing the generating functions. Orthogonality under Gamma(s-h,1) and the sign of the product of the two shape-connection coefficients yield

    Ctilde_(r,n,s)=R_s[A_(r,n)(x+s)+(x+s-1)B_(r,n)(x+s)]
                  -sum_(h=0)^(s-1) R_h D_(s-1-h)(x+h).

Put c=(n+1)/(n+2), P_1^off=2c U_2, and for j>=2 put
P_j^off=sum_(m=0)^min(n,j-2) W_j^n(m)U_m U_(m+2). All these are nonnegative. The exact telescoping identities are

    X A_(r,n)(X+1)+X^2 B_(r,n)(X+1)-D_0(X)
        = c X+(X-1) Q_0^off(X),
    X^2 Q_(j-1)^off(X+1)-D_j(X)
        = -P_j^off(X)+(X-1)Q_j^off(X),  j>=1.          (7)

For the first identity shift indices using X U_m(X+1)=(m+1)U_(m+1)(X). The resulting weights of U_k U_l are binom(n-l+k-1,k-1)/binom(r,k), for k>=1, max(0,k-2)<=l<=n; A supplies l=0 for k=1,2. Their sums over l by hockey-stick are 1 for k>=2 and c for k=1. Subtract the baseline U_(k-2) for k>=2 (U_0 for k=1); use U_l-U_b=(X-1)sum_(m=b)^(l-1) U_m/(m+1). The tail sum over l gives the displayed Q_0^off weights. For the second identity, shifting indices gives the weight
k W_(j-1)^r(k-1) binom(n-l+k-1,k-1)/binom(r,k-1), now k>=j+1, max(1,k-2)<=l<=n. When k>=3 its full mass is W_j^r(k)=W_j^n(k-2), giving the same baseline and residual formula. When j=1,k=2 the missing l=0 weight is 2c, accounting for P_1^off. For j>=2 the missing baseline terms k=2,...,min(j,n+2) give P_j^off; the formulas cover empty sums too.

Apply (7) from h=s-1 down to h=0, using R_h(x+h-1)=R_(h-1)(x+h-1)^2 for h>=1. The result is

    Ctilde_(r,n,s)=c R_s-sum_(h=0)^(s-2) R_h P_(s-1-h)^off(x+h)
                      +(x-1)Q_t^off(x).                 (8)

In particular the omitted middle sum in an upper bound is nonnegative. This exact formula is the new shifted boundary cancellation.

## 5. Shifted paired residual and explicit unmatched budget

Agent34's [shifted diagonal formula](ramanujan-affine-shifted-linear-a-agent34.md) divided by n!^2 is P+(1-x)Q_t^diag, with P nonnegative and

    Q_t^diag=sum_(t+1<=k<=m<=n-1)
       W_t^n(k) binom(n-m+k-1,k)/binom(n,k)
                           * U_k U_m/(m+1).

Let Eplus=beta Q_t^diag-Q_t^off+Z_t, where Z_t consists exactly of the off-diagonal terms k=m+1,m+2 with m<=t:

    Z_t=1_(1<=t<=n) (n+1)!/((n+2)t(n-t)!) U_(t-1)U_(t+1)
        +1_(0<=t<=n-1) n!/((n+2)(t+1)(n-t-1)!)
                         U_t(U_(t+1)+U_(t+2)).           (9)

For a common term k<=m its off/diag weight ratio is
(n+t-k+1)(n+t-k+2)/((n+1)(n+2)).
For the two extra terms with m>=t+1, pair with diagonal k=m; their weight ratios are n(n+t-m+1)/((n+1)(n+2)) and n/(n+2). Thus, just as in (5), Eplus consists of diagonal summands multiplied by beta minus the appropriate ratios, including U_(m+u)/U_m for u=1,2 in the last two. They are coefficientwise between 0 and beta: writing N=n+s>=3, the sum of the subtracted constants is at most N(N+1)/12+N/3+1 <= N(N+1)/2; the linear coefficient at most N/3+1/2 <= N+1/2; and the quadratic coefficient at most 1/2. Formula (9) is obtained directly by inserting k=t+1 or t+2 and m=t-1 or t in the unpaired terms, and includes the case t=n.

Now scale P,Q,Eplus,Z_t and (8) by sigma=n!/(n+t)!, so W=R_N/(N-1)!. Section 2's bound yields

    beta L - sigma beta P -(1-x)sigma Eplus
       >=coeff beta(W'-W'(0)).

Indeed the constant budget cancels and all individual positive parts are bounded by the original diagonal budget multiplied by beta. Since beta Qdiag-Qoff=Eplus-Z_t, equation (8) in (4), dropping its favorable middle sum and +W/2+sigma Z_t, reduces to

    beta(W'-W'(0)) >=coeff xW/2 + sigma c R_s + x sigma Z_t. (10)

To prove this, the product formula for W gives
(x+N)(W'-W'(0))>=coeff (N-1)W: each derivative summand from a factor x+j, j=1,...,N-1, pays W when multiplied by x+N; the remaining W/x-W'(0) is nonnegative. Consequently the left of (10) is at least (N-1)(x+N+1)W/2.

Also sigma c R_s<=coeff W since (x+s)_n>=coeff n!. For the two summands of Z_t denote their scaled versions by Z1 and Z2, zero if out of range. The truncated Vandermonde inequality of Agent34 (shifted paper section 3) states

    binom(i,l) U_l <=coeff sum_(j=0)^min(i,l) binom(i,j)binom(x+l-1,j)
                   <=coeff binom(x+l+i,i).

Use i=n-1,l=t in Z2 and x R_(N-1)<=coeff R_N, obtaining

    x Z2 <=coeff C2 [1+(x+t+1)/(t+2)] W,
    C2=n^2/((n+2)(t+1)^2).

For Z1 use binom(n,t)=(n-t+1)binom(n,t-1)/t and i=n,l=t-1. The resulting product U_(t+1)(x+t)_n has the single shared factor x+t. Hence

    x Z1 <=coeff C1(x+t)W,
    C1=(n+1)(n-t+1)/((n+2)t^2(t+1)), 1<=t<=n.

When t=1 use instead the sharper direct Z1=n/(n+2) U_2 and W>=coeff 2U_2, so x Z1<=coeff xW/2.

Compare the constant and linear costs relative to W with the available constant (N-1)(N+1)/2 and linear (N-1)/2:
- t=0: C2<=n-1, linear <=1/2+C2/2<=n/2; constant <=1+3C2/2<=n(n+2)/2.
- t=1: C2<=n/4, linear <=1+n/12<=(n+1)/2; constant <=1+5n/12<=(n+1)(n+3)/2.
- t>=2: C1<=n/12, t C1<=n/6, C2<=n/9, C2/(t+2)<=n/36. Linear <=1/2+n/9<=(n+t)/2; constant <=1+n/6+2n/9<=(n+t)(n+t+2)/2.

All comparisons hold for n>=2, including vanishing unmatched sums. This proves (10), (4), (2) and then (1). Homogeneity restores independent x,z. The actual coefficients are integers because the original moments are polynomials with integer coefficients.

## 6. Reproduction and limitations

[Exact SymPy diagnostic](../sims/ramanujan-affine-interior-hole-agent4.py) independently evaluates the boundary functional directly on the Laguerre polynomials, checks both telescope identities, the paired residual identity, coefficientwise budgets, and the final two-step tangent inequality, for n=2,...,9 and s=0,...,11: 96 exact cases PASS. This is diagnostic only; the all-order conclusion is analytic, using the earlier proved diagonal scalar bounds and adjacent tangent as explicit dependencies. It neither claims arbitrary missing depth nor multiple holes, nonlinear a coefficients, or full joint coefficientwise HTP. Novelty and independent review remain open; no verified-original-count increment.
