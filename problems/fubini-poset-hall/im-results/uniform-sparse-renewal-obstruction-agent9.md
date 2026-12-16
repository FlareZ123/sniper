# Uniform sparse-to-linear-density obstruction to normalized matching

**Theorem.** Set alpha0=(1-exp(-8.5))/8.5. There exists an absolute integer N such that for every n>=N and every integer 2<=k<=alpha0*n, the adjacent ranks k and k+1 in the labelled ordered-partition poset fail the normalized matching property (NMP). For each pair a single cumulative cut event witnesses failure. Unlike the preceding [compact-density theorem](endpoint-renewal-obstruction-agent9.md), this quantifies uniformly over the entire interval, including fixed k and arbitrary sublinear k. Rank 1 is necessarily excluded: it has a single ordered partition and NMP into rank 2.

This is a partial answer to Rossi, arXiv:2611.34537v1, section 6(2), not a disproof of ordinary Hall matching or the Sperner conjecture. The absolute N is existential. The compact-parameter derivative sign uses the exact Lean certificate EndpointRenewal9.lean; the new uniform analysis below is prose and awaits independent review.

## 1. Notation and the cut test

Use W(n,k)=[z^n](exp(z)-1)^k, Z(n,k)=n! W(n,k), and q(n,k,r) the probability a uniformly sampled rank-k ordered partition has a proper cumulative size r. The exact identity is

    q(n,k,r) = sum_{i=1}^r W(r,i) W(n-r,k-i) / W(n,k).

An NMP coupling of the two uniform rank measures would add a cut, so q(n,k,r)<=q(n,k+1,r). It suffices to find a strict reverse inequality.

Write mu=n/k, lambda>0 for the solution mu=lambda/(1-exp(-lambda)), and L=1+lambda. The theorem's upper rank restriction implies lambda>=8.5. We split into three overlapping regimes: compact lambda<=11, logarithmically growing lambda when mu<=1000 log(n+1), and very sparse ranks mu>=1000 log(n+1). All logs are natural.

## 2. Logarithmically growing parameters: uniform local expansion

Let X be a positive-Poisson variable with p_j=lambda^j/(j!(exp(lambda)-1)), j>=1. Write sigma^2=Var(X), kappa_h its cumulants, and S_m the sum of m independent copies. For lambda>=10,

    sigma^2=lambda*mu'(lambda),   lambda/2<=sigma^2<=2lambda.

The inequalities follow by differentiating mu=lambda/(1-exp(-lambda)) and using lambda exp(-lambda)<10 exp(-10) for lambda>=10. For each fixed h, E[X^h]=O_h(L^h), by conditioning ordinary Poisson and its falling-factorial moments. The same polynomial bound holds for absolute centered moments and cumulants. Derivatives of cumulants are kappa_h'(lambda)=kappa_{h+1}/lambda, by the exponential-family parameter log(lambda). In particular all derivatives used below are polynomially bounded in L.

Uniform local lemma: for any fixed constants B,C>0, whenever 10<=lambda<=B log(n+1), m>=n/(B log(n+1)) - C log(n+1), m<=n, and |x|<=C L^2 with m mu+x an integer,

    Pr(S_m=m mu+x)=(2*pi*m*sigma^2)^(-1/2)
        * [1 + A_lambda(x)/m + O(L^M/m^2)],                 (1)

for some fixed M and absolute implied constant depending only on B,C, where

    A_lambda(x)= kappa_4/(8*sigma^4)-5*kappa_3^2/(24*sigma^6)
                -x^2/(2*sigma^2)-x*kappa_3/(2*sigma^4).

Here sigma^4=(sigma^2)^2 and sigma^6=(sigma^2)^3.

Proof of uniformity: let psi(t)=E exp(it(X-mu)). For |t|<=c/L, with c a sufficiently small absolute constant, |psi(t)-1|<=1/2 by the absolute first moment bound. Taylor's formula for exp(itY), Y=X-mu, through degree 5 has remainder O(L^6 |t|^6), using E|Y|^6. The power-series expansion of log(1+z) on |z|<=1/2 then gives the cumulant expansion through degree 5 with the same polynomial remainder. (Equivalently, compose the degree-5 Taylor polynomials and bound the higher products by the same order.) In Fourier inversion substitute t=u/sqrt(m), restrict to |u|<=m^(1/16). This lies within c/L for all sufficiently large n in the stated regime. The exponent after the Gaussian is

    m^(-1/2) A1 + m^(-1) A2 + m^(-3/2) A3
        + O(L^6 |u|^6/m^2),
    A1=-i(xu+kappa_3 u^3/6), A2=kappa_4 u^4/24,
    A3=i*kappa_5 u^5/120.

All perturbations are uniformly o(1) on this interval, since L=O(log n), m>=n/polylog(n) and the largest degrees are at most 6. Expanding their exponential through degree 3 in m^(-1/2) leaves an absolute error bounded by m^(-2) L^M (1+|u|^D), for some fixed M,D; this follows from the exponential Taylor remainder and polynomial bounds on A1,A2,A3, using |u|<=m^(1/16). Integrate against exp(-sigma^2 u^2/2). The odd terms of orders m^(-1/2),m^(-3/2) vanish. The even term A2+A1^2/2 gives exactly A_lambda(x) by the Gaussian moments of degrees 2,4,6. The integrated error relative to the Gaussian integral is O(L^M/m^2), since sigma^2>=5 and all fixed normalized Gaussian moments are bounded.

For the discarded tails, take j=floor(lambda). Ordinary Poisson probabilities at j and j+1 are each >=c1/sqrt(L) by Stirling's bounds (conditioning on positivity only increases them). Thus

    |psi(t)|^2 <= 1-2*p_j*p_(j+1)*(1-cos(t))
               <= exp(-c2*t^2/L),  |t|<=pi,

using 1-cos(t)>=2t^2/pi^2. The outer integral is bounded by 2*pi*exp(-c3*m^(1/8)/L), smaller than any inverse power of m uniformly because L=O(log n). Gaussian polynomial tails after truncation are likewise negligible. This proves (1).

## 3. Uniform first differences

Suppose now 11<=lambda and mu<=1000 log(n+1). Select r=floor(lambda)+2, so r=O(L) and k>=n/(1000 log(n+1)). The same estimates hold for lambda at rank k+1, and all intermediate values of lambda, with lower bound 10 for sufficiently large n. For each i<=r let a_i(lambda)=lambda^r W(r,i)/(exp(lambda)-1)^i=Pr(S_i=r). In particular sum_i a_i<=1 (the events S_i=r are disjoint for strictly positive increments). Exact coefficient extraction gives

    W(n-r,k-i)/W(n,k)
        = lambda^r/(exp(lambda)-1)^i
          * Pr(S_(k-i)=n-r)/Pr(S_k=n).

The numerator shift x=i mu-r is O(L^2); m=k-i is in the regime of (1). Expanding the quotient, including sqrt(k/(k-i)), therefore yields uniformly

    q(n,k,r)=u_r(lambda)+C_r(lambda)/k+O(L^M/k^2),
    u_r=sum_i a_i,
    C_r=sum_i a_i [i/2+A_lambda(i mu-r)-A_lambda(0)].       (2)

Increasing M if needed absorbs all polynomial errors. In deriving (2), the error after summation is still O(L^M/k^2) because sum_i a_i<=1. For fixed r=O(L), u_r'' and C_r,C_r' are bounded by O(L^M), uniformly also at nearby parameters: a_i'=a_i(r-i mu)/lambda, and differentiating once more adds polynomial factors; use the cumulant and variance derivative bounds for the bracket. This step does not differentiate an asymptotic error.

Let lambda+ be the parameter for rank k+1. The mean-value theorem and 1/2<=mu'<=2 give

    Delta=lambda+-lambda<0,   c4*L/k<=|Delta|<=c5*L/k,

since mu(lambda+)-mu(lambda)=-n/(k(k+1)). Apply (2) twice with the SAME r, Taylor-expand only u_r and use a first-order bound for C_r:

    q(n,k+1,r)-q(n,k,r)=u_r'(lambda)*Delta+O(L^M/k^2).    (3)

The prior analytic derivative proof, section 3.2, gives uniformly for lambda>=11 and this r

    D(lambda,r)> (1-1/1000-5/6-1/100)*(r-lambda),
    u_r'(lambda)=p_r(lambda)*D(lambda,r)/lambda.

Since 1<r-lambda<=2 and p_r>=c6/sqrt(L) by Stirling, the main term in (3) is <= -c7/(k sqrt(L)). The ratio of the error bound to this magnitude is O(L^(M+1/2)/k)=o(1) uniformly over the entire logarithmic regime. Hence all these pairs fail NMP for sufficiently large n. No lower bound on k/n was used.

For 8.5<=lambda<=11, invoke the compact-density theorem on the closed interval [(1-exp(-11))/11, alpha0]. Its proof takes the derivative at rank k and uses a slightly enlarged compact interval for the expansion at k+1, so it includes the endpoints. This handles the remaining bounded parameters.

## 4. Very sparse ranks: an elementary binomial comparison

Assume 2<=k<n and mu=n/k>=1000 log(n+1). Take r=ceil(mu)+1, a proper cut position for n large (and certainly whenever the displayed bound is possible). A uniform rank-k labelled ordered partition is a uniform random function [n] -> [k], conditioned on surjectivity. For the unconditioned function, the probability of cumulative count r at boundary i is the binomial mass

    b_i(k)=Pr(Bin(n,i/k)=r).

The cut event is the union of these boundary events, possibly overlapping before conditioning. The difference between any conditional and unconditional event probability is at most the probability of nonsurjectivity, by total probability. The latter is <=k exp(-n/k). Thus

    q(n,k,r)>=b_1(k)-k exp(-mu),
    q(n,k+1,r)<=b_1(k+1)+sum_{i=2}^k b_i(k+1)
                          +(k+1) exp(-n/(k+1)).          (4)

For the first masses let b(p)=binom(n,r) p^r (1-p)^(n-r). On the interval 1/(k+1)<=p<=1/k,

    d log b(p)/dp=(r-np)/(p(1-p))>=k

because r>=mu+1 and p(1-p)<=1/k. Integrating gives b_1(k+1)<=b_1(k) exp(-1/(k+1)). At p=1/k, a mode m0=floor((n+1)/k) has mass >=1/(n+1), and 0<=r-m0<=2. For m0<=j<r,

    b(j+1)/b(j)=(n-j)/((k-1)(j+1))
              >=(mu-1)/(mu+2)>=1/2

where b(j) now denotes the probability of value j at fixed p. Hence b_1(k)>=1/[4(n+1)]. Using 1-exp(-s)>=s/2 for 0<=s<=1,

    b_1(k)-b_1(k+1)>=1/[8(n+1)^2].                    (5)

For i>=2 at rank k+1, the binomial mean nu>=2n/(k+1)>=4mu/3. Since mu>=18, r<=mu+2<=10mu/9<=5nu/6. The standard Chernoff lower-tail bound (or Markov applied to exp(-t Bin), with the usual optimization) gives b_i(k+1)<=exp(-nu/72)<=exp(-mu/54). Also n/(k+1)>=2mu/3. The sum of the three error terms in (4) is at most 3n exp(-mu/54)<=3n (n+1)^(-1000/54), which is strictly smaller than (5) for sufficiently large n. Therefore q(n,k,r)>q(n,k+1,r).

## 5. Conclusion

The three regimes cover every 2<=k<=alpha0*n. All error statements are uniform in their stated regimes, and taking the maximum of the three finite thresholds proves the theorem. This strengthens the preceding result in the quantifier over k: not merely each fixed positive density, but all sparse-to-linear ranks simultaneously. The theorem leaves the density interval alpha0<k/n<1, including the mode near 0.7213, unresolved. It has no implication of ordinary Hall failure. No original-solution count increment.
