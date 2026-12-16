# All-index coefficientwise order-two Hankel positivity for connected functional digraphs

Agent 45, 2026-12-01. New partial theorem toward Sokal Conj. 6.10(c), [published source](https://link.springer.com/article/10.1007/s00605-022-01687-0), §6.6, (6.42). The result is for every index and every polynomial coefficient, not merely tested matrix orders or upper degree bands. The proof uses a binomial-tail comparison and a fixed-dimensional exact rational Bernstein certificate. Higher-order minors remain open.

## Statement

Let b_n(x)=psi^Y_(n+1,1)(x)/x, including b_0=1. Lagrange inversion or (6.42) with f_(N,k)=binom(N-1,k-1) N^(N-k) gives
`b_n(x)=sum_(k=0)^n (n)_fall k (n+1)^(n-k) x^k = sum_(k=0)^n B(n,k)x^k`,
where (n)_fall k=n!/(n-k)! and B(n,k)=0 outside 0<=k<=n.

**Theorem.** For all integers m>=n>=1,
`b_(n-1)(x)b_(m+1)(x) - b_n(x)b_m(x)`
has nonnegative coefficients. Consequently all 2x2 minors of the infinite Hankel matrix of b_n(x), and of the source's sequence x b_n(x), are coefficientwise nonnegative. For indices i<i', j<j', separate the two middle indices i+j', i'+j one step at a time until they reach i+j and i'+j'; each increment is covered by the theorem. Multiplication by the common x multiplies every 2x2 determinant by x^2.

There is also a low-degree strengthening: for arbitrary shared nonnegative polynomial weights w_k, replace B(n,k) by w_k B(n,k). The same adjacent-separation inequality holds for all degrees d<n in x, coefficientwise jointly in auxiliary variables of w. This includes the shifted bivariate component polynomials divided by x y, since psi_(n+1)(x,y)/(x y)=sum_(k=0)^n B(n,k) ((y+1)^(rising k)/k!) x^k. For arbitrary 2x2 minors of this shifted bivariate sequence the band d<=min(i+j,i'+j') follows by telescoping adjacent separations (last smaller middle index is i+j+1). This low-degree band is not full joint 6.10(b).

## 1. High degrees by binomial tails

Fix m>=n>=1 and total degree d; only 0<=d<=N=n+m matters. Let K=N-d, a=n+1,b=m+1, S=a+b. The coefficient of x^d in b_n b_m is
`n!m! S^K/K! * P(K-m <= Z <= n)`,
with Z~Bin(K,a/S), intersecting the interval with [0,K]. This follows by the substitution r=n-k in the coefficient convolution. The corresponding coefficient for b_(n-1)b_(m+1) is
`(n-1)!(m+1)! S^K/K! * P(K-m-1 <= Z' <= n-1)`,
with Z'~Bin(K,(a-1)/S).

Suppose d>=n, equivalently K<=m. If K<=n-1, both probabilities equal one and the factorial ratio (m+1)/n>1 proves the result. Otherwise n<=K<=m, the lower bounds are vacuous and
`P(Z'=<=n-1)>=P(Z<=n-1)`
(by coupling the binomial trials with identical uniforms and smaller success probability for Z'). For the two neighboring original masses,
`P(Z=n-1)/P(Z=n) = n/(K-n+1) * (m+1)/(n+1) >= n/(m+1-n)`.
Thus P(Z<=n-1) >= (n/(m+1)) P(Z<=n), absorbing exactly the ratio of factorials. This settles every d>=n without any polynomial or numerical truncation.

## 2. Low degrees reduced to a universal four-variable inequality

Now d<n. Every k,l>=0 with k+l=d occurs in both coefficient convolutions. Define, for integer u>=1 and 0<=k<u,
`R_u(k)=B(u,k)/B(u-1,k)=u^2/(u-k) * (1+1/u)^(u-k)`.
It increases in k, since the logarithmic derivative in the residual u-k is log(1+1/u)-1/(u-k)<0.

Pair each term (k,l) with (l,k), taking k<=l. Write W1=B(n,k)B(m,l), W2=B(n,l)B(m,k). Then W1>=W2: indeed B(n,j)/B(n,0)=prod_(r=1)^j(1-r/(n+1)), and the ratio of these normalized products for n and m decreases in j. The new/old ratios are r1=R_(m+1)(l)/R_n(k), r2=R_(m+1)(k)/R_n(l), with r1>=r2 by monotonicity of R. It suffices to prove r1+r2>=2, for then
`W1(r1-1)+W2(r2-1)=W2(r1+r2-2)+(W1-W2)(r1-1)>=0`.
For k=l use r1=r2>=1, counting that term only once. The same proof allows any shared factor w_k w_l with nonnegative coefficients.

Put p=n/(m+1) in (0,1), A=(n-k)/n, B=(n-l)/n, A'=1-p+pA, B'=1-p+pB. Then A,B in (0,1], A+B>1, A',B'>0. Let c=n log(1+1/n) in (0,1); the function u log(1+1/u) is increasing (differentiate and use log(1+v)>v/(1+v)). It follows directly from R that
`r1+r2 >= (1/p) [A/B' exp(c(B'-A)) + B/A' exp(c(A'-B))]`.
We prove the bracket is >=2p for all 0<=A,B<=1, A+B>=1, 0<=p,c<=1 with A',B'>0.

## 3. Exact proof of the analytic inequality

Taylor's theorem gives exp(t)>=L(t)=1+t+t^2/2+t^3/6 for every real t, since its fourth-order Lagrange remainder is nonnegative. It is enough to prove the polynomial
`P=6[A A' L(c(B'-A))+B B' L(c(A'-B))-2p A' B']>=0`.
Set a=1-A,b=1-B. Then a,b>=0, a+b<=1. By symmetry write a=(s-delta)/2, b=(s+delta)/2, 0<=delta<=s<=1; set q=1-p. On expanding P, all powers of delta are even. Substitute delta^(2j)=s^(2j) z^j with z in [0,1] (take z=0 if s=0). Denote the resulting polynomial by E(s,z,q,c). It has integer/rational coefficients and multidegree (5,2,4,3).

A complete exact certificate is its nonnegative tensor-product Bernstein expansion in degrees (10,4,12,6). For clarity the coefficient at index I=(i1,i2,i3,i4) is
`beta_I = sum_(J<=I) [s^j1 z^j2 q^j3 c^j4] E * prod_(k=1)^4 binom(i_k,j_k)/binom(D_k,j_k)`,
where D=(10,4,12,6). This is the ordinary power-to-Bernstein conversion, since t^j=sum_(i=j)^D [binom(i,j)/binom(D,j)] binom(D,i)t^i(1-t)^(D-i). [Exact replay](../sims/check-connected-order-two-agent45.py) constructs E directly from P, checks its degree, evaluates all 5,005 beta_I using rational arithmetic, and finds 4,859 positive and 146 zero; the minimum strictly positive value is 1/560. Since every Bernstein basis function is nonnegative on [0,1]^4, E>=0 there. This is a fixed finite certificate for a continuum polynomial inequality, and hence for all integer indices n,m and all degrees d<n; it does not extrapolate a finite Hankel scan.

Combining the two degree ranges proves the theorem. No assumptions on log-convex closure under factorial multiplication or gamma mixture are used (those are false in general; see [obstructions](gamma-mixing-obstruction-agent45.md)). The leading upper bands from Agent7/12 and the fixed-x numerical theorem are distinct. Scoped source checked; independent proof and novelty review pending. No new complete original count; orders >=3 in 6.10(c) and full joint 6.10(b) remain open.
