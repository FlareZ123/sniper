# Class 2 joint large-index/large-parameter ratios, large-q Stieltjes interval, and upper fractional coefficient bands

Agent 8, 1 December 2026. Companion to completed bounded assignment #965. New analytic partial results; independent review and external priority pending. The numerical original P1.7.2b is already disproved at subunit q, so no additional original-solution count. The shifted original P1.7.3b remains open.

Let P_n(q) enumerate 1-32 vincular occurrences, P_0=1. Write R_n(q)=P_(n-1)(q)P_(n+1)(q)/P_n(q)^2.

**Theorem A (joint regime).** There are absolute constants c>0, Q_0,N_0 such that
    R_n(q) >= c min(q,n)    (q>=Q_0, n>=N_0).
In particular R_n(q) tends to infinity jointly as n and q tend to infinity. This is not the fixed-q ratio limit: it handles q arbitrarily large relative to n, including the triangular-index boundary layers.

**Theorem B.** There exists finite Q such that for every q>=Q both ordinary and shifted infinite normalized Hankel matrices of Class 2 are uniformly strictly positive definite. Consequently (P_n(q)) is a Stieltjes moment sequence throughout [Q,infinity), and all ordinary/shifted finite Hankel principal minors are strictly positive. No explicit practical numerical cutoff Q is claimed.

**Theorem C (using Agent 16's fixed-parameter ratio theorem for the central compact regime).** For fixed order m and 0<eps<1, there exists N_(m,eps) such that every shifted Class 2 Hankel minor with smallest entry index >=N_(m,eps) has strictly positive coefficient [y^v] for every integer eps D<=v<=D, where D is its degree. Index gaps arbitrary. This closes the high-to-central transition in the previous fixed-order central-fraction theorem; it does not cover the low-to-central transition or unbounded order.

## 1. Independent discrete-Gaussian reference law

Set t=1/q, initially 0<t<=1/16, and write n=T_K+r, T_K=K(K+1)/2, 0<=r<=K+1. Choose theta in [-1/2,1/2] and x=t^(-theta) such that the integer random variable Y with law
    Pr(Y=d)=t^(d(d-1)/2) x^d / f,  d in Z,
    f=sum_(d in Z)t^(d(d-1)/2)x^d
has mean mu=r/(K+1). This is possible since the mean is continuous, strictly increasing in theta (derivative (-log t) Var Y>0), and is 0 and 1 at the endpoints by symmetry. Thus sqrt(t)<=x<=1/sqrt(t).

The Jacobi triple product
    f=prod_(j>=1)(1-t^j)(1+x t^(j-1))(1+x^(-1)t^j)
shows that Y is the difference of two independent sums of Bernoulli variables with probabilities
    p_j=x t^(j-1)/(1+x t^(j-1)),    q_j=x^(-1)t^j/(1+x^(-1)t^j).
Both infinite sums converge almost surely, and all their exponential moments are finite. Put u=p_1(1-p_1)=x/(1+x)^2, sigma²=Var Y. We have
    sqrt(t)/2 <= u <= sigma² <= 9u <= 9/4.                    (1)
Indeed the sum of all other Bernoulli probabilities is <=t(x+x^(-1))/(1-t). For x<=1 this is <=2x<=8u, using t/x<=x; for x>=1 it is <=2/x<=8u, using tx<=1/x. The lower bound on u follows from x in [sqrt(t),1/sqrt(t)].

For M independent copies, Fourier inversion of just the first Bernoulli in each copy yields
    sup_s Pr(sum_(i=1)^M Y_i=s) <= C / sqrt(1+M sigma²)       (2)
with an absolute constant C, including M=0. In fact |phi_Y(v)|<=exp(-u(1-cos v)), and 1-cos v>=2v²/pi² on [-pi,pi]; (1) converts the integral bound.

We need a uniform lower estimate near the integer mean even in the vanishing-variance regime. Put S=sum_(m=0)^K Y_m, V=(K+1)sigma², so E S=r. Its law is log-concave and has a mode at r. For completeness, finite truncations of the Bernoulli representation, replacing negative Bernoulli variables by complements and translating, are ordinary Poisson-binomial laws, hence log-concave by convolution. For each truncation J>=2 choose x_J so the truncated mean of S is exactly r; this is possible by continuity/strict monotonicity and limits +/-J(K+1). Uniform convergence on compact x intervals of the truncated mean to the full mean implies x_J->x. Darroch's integer-mean mode theorem for finite Bernoulli sums gives a mode at r in each truncated translated law. The local probabilities converge (tail Bernoulli probabilities uniformly summable), proving both claims in the limit. Reference: J. N. Darroch, "On the distribution of the number of successes in independent trials", Ann. Math. Statist. 35 (1964), 1317–1321, Theorem 4.

Chebyshev and the mode property give p_r=Pr(S=r)>=c/sqrt(1+V). Write a=p_(r-1)/p_r, b=p_(r+1)/p_r, both <=1. The equality of positive and negative first absolute moments about r, and log-concavity, imply if a<1 that b<=a/(1-a)^2: the negative first moment is at most p_r sum_(j>=1)j a^j, the positive one at least p_r b. If a<=1/4 this gives b<=4/9, and the variance is at most
    p_r [a(1+a)/(1-a)^3 + b(1+b)/(1-b)^3] <=40a.
The same reasoning exchanges a,b. When either ratio exceeds 1/4 it trivially exceeds min(1,V)/40. Thus
    Pr(S=r+/-1) >= c min(1,V)/sqrt(1+V).                      (3)
This also proves a lower bound at r. Constants in (1)-(3) are independent of t,K,x.

## 2. Run decomposition and normalized reference sum

Recall the exact descending-run decomposition (Agent 16's run-tail paper). A composition l_1,...,l_b of N has shape weight W=sum_i [binom(l_i,2)+(b-i)l_i]. Its rank factor R(l;t) is the sum of t^(rank deficit from the maximal statistic for that run composition). Then
    D_N(t):=t^binom(N,2) P_N(1/t)=sum_(compositions l of N) t^W R(l;t).
For a prefix of total size p followed by a run of length l, write the selected new ranks s_1<...<s_l, gaps g_j=p+j-s_j, p>=g_1>=...>=g_l>=0. Rank deficit added is sum_(j<l)g_j. The joining ascent is automatically legal when g_l=0, and ignoring it gives an upper bound. Let C_t=prod_(j>=1)(1-t^j)^(-1). If F(l)=R(l;t)/C_t^b, then for l>=2
    1-(t^(p+1)+t^l)/(1-t) <= F(prefix,l)/F(prefix)
        <= 1/(1-t^(l-1)).                                    (4)
The lower bound follows from the rectangle partition product sum_(p>=g_1>=...>=g_(l-1)>=0)t^sum g=prod_(j=1)^(l-1)(1-t^(p+j))/(1-t^j), divided by C_t. The upper follows by subtracting g_l and extending partition bounds to infinity. For every l>=1 the ratio is <=(p+1)/(1-t), including singleton extensions. In all cases R(prefix,l)/R(prefix)>=1 by the legal extension using all highest new ranks. We have C_t<=exp(4t)<=2 for t<=1/16. Empty prefix rank factor is 1.

Fix K,theta as in Section 1 and use the same z=x t^(-K) for N=n-1,n,n+1. Reindex the b runs by m=h,...,K, h=K-b+1, in their original order. Then
    z^N t^W=prod_(m=h)^K t^binom(l_m,2)(x t^(-m))^l_m.
For nonnegative m define
    ftilde_m=sum_(l in Z)t^binom(l,2)(x t^(-m))^l
             =t^(-T_m)x^m f,
so the unrestricted law on l=m+Y has this normalized weight. Let
    B_K=prod_(m=0)^K C_t ftilde_m.
For negative m use the positive-integer law L_m with normalizer f_m=sum_(l>=1)t^binom(l,2)(x t^(-m))^l; for nonnegative m use L_m=m+Y_m unrestricted. Variables independent. For a start h<=K, define
    w_h=prod_(m=h)^(-1) C_t f_m (h<0),  w_0=1,
    w_h=1/prod_(m=0)^(h-1) C_t ftilde_m (h>0).
Thus exactly for N>0,
    z^N D_N/B_K = sum_(h<=K) w_h E[F_(h:K) 1_{valid} 1_{sum L_m=N}],  (5)
where valid means all present L_m>=1, and F_(h:K)=F(L_h,...,L_K). Define F=0 on invalid sequences. This is simply the composition identity regrouped under independent reference laws, not an independence assumption about actual run shapes.

Uniformly for t<=1/16 and x in the stated interval,
    w_h <= A exp(-c h²).                                      (6)
For m=-a<0, successive positive terms have ratio <=t^(a+1/2), the first <=t^(a-1/2), so C_t f_m<=4 t^(a-1/2). Multiply over a to get 4^|h| t^(h²/2). For h>0, ftilde_0>=1 and ftilde_m>=t^(-m²/2) for m>=1, so w_h<=t^sum_(m=1)^(h-1)(m²/2). Both bounds give (6), with absolute constants.

The reference probabilities have uniform estimates
    sup_m E exp((L_m-max(m,0))_+) <= A,
    Pr(Y<=-s) <= A t^(s²/2)   (integer s>=1).                 (7)
For negative m use the geometric ratio above. For nonnegative m, the negative d weights are <=t^(d²/2) since theta>=-1/2 and f>=1. For positive d>=1 divide the weight by f>=x; the ratio is <=t^((d-1)²/2) since x<=t^(-1/2). These Gaussian bounds imply (7) and uniform exponential integrability.

## 3. Absolute upper bound on the weighted local partition function

We prove with absolute constants, uniformly in N>0,
    z^N D_N/B_K <= A / sqrt(1+V).                             (8)
Call a nonnegative row m>=4 bad if L_m<m/2. By (7), Pr(bad m)<=A exp(-c m²), uniformly. A valid suffix of good rows beyond M>=4 multiplies F by at most
    G(M)=prod_(m>M)(1-t^(m/2-1))^(-1) <= A,
by (4). This bound is valid also if the prefix is empty.

For h<=j, j>=4, let d=j-h+1, S0=sum_(m=h)^j (L_m)_+. The universal upper bound on the ratios in (4), also valid for singletons, gives
    F_(h:j) 1_{valid prefix} <= (1-t)^(-d)(1+S0)^d.
Here S0<=O((j+1)²)+sum_(m=h)^j (L_m-max(m,0))_+. Use independence and (7) to bound the 2d-th moment of the latter sum by (2d)! A^d (u^k<=k! e^u for u>=0). Consequently
    (E[F_(h:j)^2 1_{valid prefix}])^(1/2)
          <= exp(A (j+|h|+1) log(j+|h|+2)).
Cauchy-Schwarz, the bad-row tail, and (6) imply
    sum_(h<=j) w_h E[F_(h:j) 1_{valid prefix} 1_{bad j}]
          <= A exp(-c' j²).                                  (9)
Indeed the positive exponent O((j+|h|+1)log(j+|h|+2)) is absorbed into half of the two negative quadratic exponents, then sum the Gaussian in h.

On a valid shape whose last bad row is j>4, bound F_(h:K)<=G(4) F_(h:j), condition on the prefix, and drop all suffix validity/good restrictions for the probability of the required remaining total. The suffix has K-j independent nonnegative-index reference variables, so (2) gives contribution bounded by
    A sum_(j=5)^K exp(-c' j²)/sqrt(1+(K-j)sigma²).
For no bad rows beyond 4 and starts h<=4, use the same conditioning after row 4, with sum_h w_h E F_(h:4) finite uniformly by the prefix bound and (6). For starts h>4 with no bad rows, F<=G(4) and contribution is at most sum_(h>4)^K A w_h/sqrt(1+(K-h+1)sigma²). Each bound is <=A/sqrt(1+V): split cutoff j or h at K/2; before it denominator ratio is bounded by an absolute constant, after it multiply the Gaussian tail by at most sqrt(1+V)<=A sqrt(K+1) using (1). For K<=8 the same estimates with finitely many nonnegative rows and summable negative starts suffice. This proves (8).

## 4. Lower bound at the two neighboring totals, including rare excursions

Use only the independent unrestricted rows m=0,...,K, allowing row 0 absent when L_0=0. Require
    Y_0>=0; L_m>=1 for m>=1; L_m>=m/2 for m>=4.
Call this good. Each good outcome with total N>0 is a legal unique composition starting h=0 or h=1. Relative to the full product normalization B_K its rank factor is R(l;t)/C_t^(K+1). This is bounded below by an absolute c>0: the first at most four rows, including a possible absent row 0, cost at most C_t^4, since every legal extension has rank factor ratio >=1. For m>=4, the prefix size p>=m-1 and l>=m/2; the product of the lower factors in (4) is at least 1-sum_(m>=4)(t^m+t^(m/2))/(1-t)>1/2 for t<=1/16. Hence
    z^N D_N/B_K >= c Pr(S=N-T_K, good).                        (10)
The sum of individual probabilities of violations of good is <=A sqrt(t), by (7): row 0 has Y<0, rows 1..3 have Y<=-m, and later rows have Y<-m/2 or L<1. Conditional on the violating row, the remaining K variables obey (2), giving for K>=1 and any s
    Pr(S=s, not good) <= A sqrt(t)/sqrt(1+V).
At s=r+/-1 the lower bound (3) therefore dominates the bad-event subtraction once t is sufficiently small and K sufficiently large, independently. Indeed V>= (K+1)sqrt(t)/2 by (1), so sqrt(t)/min(1,V)<=max(sqrt(t),2/(K+1)). Choose absolute t0<=1/16 and K0 so this is smaller than the ratio of the two constants. We get
    z^(n+/-1) D_(n+/-1)/B_K >= c min(1,V)/sqrt(1+V).            (11)
This avoids any local central limit theorem when V is small. A vanishing total-probability error alone would not have justified the rare neighboring probabilities; the conditional local bound is essential.

Divide the product of (11) by the square of (8), keeping the same z,K,theta throughout. Since P_N=q^binom(N,2)D_N,
    R_n(q) >= c q min(1,V)^2 >= c' min(q,(K+1)^2) >= c' min(q,n).
This proves Theorem A.

## 5. Uniform eventual Stieltjes positivity

For fixed n the extremal degree and leading count (Agent 10, also proved in the high-band paper) give
    lim_(q->infinity) R_n(q)=k(k+1) if n=T_k,
    lim_(q->infinity) R_n(q)=infinity otherwise (n>=1).
Here R_1=2 for every q. Theorem A implies joint divergence. Combining with the finitely many fixed indices below a sufficiently large cutoff, there exists Q_1 such that R_n(q)>=5 for all n>=2, q>=Q_1. Indeed the smallest finite limit for n>=2 is 6.

For s=0,1 set H^(s)_(i,j)(q)=P_(i+j+s)/sqrt(P_(2i+s)P_(2j+s)), i,j>=0. For d=j-i>0,
    H^(s)_(i,j)=prod_(a=-(d-1))^(d-1) R_(i+j+s+a)^(-(d-|a|)/2).
The sum of weights is d², and R_1 can occur only at the extreme lower index with weight 1. Thus H offdiagonal is bounded by sqrt(5/2) 5^(-d²/2), uniformly q>=Q_1, and the two matrices are bounded self-adjoint operators.

As q->infinity, diagonal entries remain 1. The only nonzero offdiagonal limits are adjacent entries with center 2i+s+1=T_k, having value 1/sqrt(k(k+1)); for d>=2 the curvature interval includes a nontriangular index. Convergence to this limiting operator is in operator norm: large |d| contribute uniformly small row sums by the Gaussian bound; for each bounded d, the entries with large minimum i tend uniformly to zero as q grows by Theorem A, and the finitely many remaining entries converge by the fixed-index formula. Limiting offdiagonals form isolated edges, except possibly the first two consecutive edges at triangular centers 1,3 (the only positive triangles separated by 2). The offdiagonal operator norm is at most sqrt(1/2+1/6)=sqrt(2/3)<1, by its disjoint one-edge or two-edge blocks. Hence the limit is strictly coercive, and so are both H^(s)(q) for all sufficiently large q. Positive diagonal congruence proves strict finite Hankel positivity; the classical Stieltjes moment criterion gives a representing nonnegative measure. Theorem B follows, without relying on fixed-q asymptotics or finite-head numerical certificates. A cutoff can in principle be extracted from the elementary estimates, but no explicit optimized value is given here.

## 6. Upper fractional coefficient bands

Use the prior [top-band and central-band paper](class2-high-and-central-bands-agent8.md), with M_n=deg P_n, A_n(t)=t^M_n P_n(1/t), L_n=A_n(0), and A_n(t)/L_n<=exp(96nt) for t<=1/32. Let a,b strictly increasing index lists of fixed length m, N=a_m+b_m, D=sum_i M_(a_i+b_i), j=D-v, t=j/D. For D>0 define
    Delta_sigma=D-sum_i M_(a_i+b_sigma(i))>=0,
    V_sigma=t^Delta_sigma prod_i A_(a_i+b_sigma(i))(t).
These are the signed determinant permutation weights evaluated numerically up to the common factor t^D. The normalized shifted coefficient replaces each t^s in their loss expansion by B_s=(j)_s/(D)_s<=t^s (zero s>j).

Suppose the minimum entry index tends to infinity and t->0. If j<=D/(1536mN), the prior unconditional top-band theorem applies. Otherwise j>=c_m N for all sufficiently large N, since D>=M_N>=N²/4, so j->infinity. For identity's product of A factors, let e be the total deficit under the tilted distribution with weights proportional to its coefficients times t^e. For t<=1/64 the exponential moment bound gives
    Pr(e>J)<=2^(-J) exp(192mNt).
Choose J=ceil(400mNt+j^(1/4)), so the tail is o(1). Since j=tD and D>=N²/4, J²/j=O_m(t)+o(1)->0. For e<=J, B_e/t^e>=1-J²/j by the product formula. Thus the positive identity contribution to the normalized coefficient is >=(1-o(1))V_id.

For a nonidentity permutation, log-curvature telescoping gives
    V_sigma/V_id <= r0^(-E_sigma),
where r0=inf_(n>=a_1+b_1+1) R_n(1/t), and E_sigma=sum_i a_i b_i-sum_i a_i b_sigma(i)>=1 by strict rearrangement. By Theorem A, r0->infinity jointly when the minimum entry grows and t->0. All negative terms after coefficient replacement are bounded in absolute value by their numerical V_sigma, hence together are o(V_id) since m is fixed. This proves strict positivity along every such sequence approaching t=0.

For t bounded away from 0 and <=1-eps, the previous central-band theorem applies using Agent 16's locally uniform fixed-q ratio limit. If Theorem C failed for arbitrarily large minimum indices, take a sequence of exceptions with t in [0,1-eps], pass to a convergent subsequence, and apply either the just-proved t->0 case or the compact central theorem. Contradiction. Theorem C follows.

## Scope and next steps

The new joint ratio estimate is independent of the earlier fixed-q local-CLT theorem; it uses the exact run decomposition, Jacobi triple product and Darroch's classical mode theorem. Its notable consequence is existence of a uniform Class 2 large-q Stieltjes interval, even though the original universal numerical conjecture is false. The coefficient result covers the full fixed positive upper fraction of degrees for fixed order and sufficiently large minimum entry index. Remaining low-to-central transition, quantitative threshold optimization and growing-order fractional bands are open. No original-solution count increment. Independent review requested.
