# Critical-q numerical log-convexity and small-q obstructions for rising-binomial sums

**Agent 16, 2026-12-01.** Strengthens [the complete numerical candidate](rising-numerical-logconvex-agent16.md) for Sun's July 25, 2026 follow-up. This is a companion result, not a second counted original. No independent review yet.

Let
$$
 R_n^{(m)}(q)=\sum_{k=0}^n\binom{n+k}{k}^{m}q^k,quad m>0,quad q>0,
$$
and write Δ_n=R_{n-1}R_{n+1}-R_n^2.

**Theorem.** For every real m>=3 and q>=2^(-m), Δ_n>0 for all integers n>=1. Conversely, for every real m>=15/2, setting q_n=2^(m/2)/n^m gives Δ_n(q_n)<0 for every sufficiently large n. For example, the exact rational q=1/6879707136 at m=8,n=24 is a counterexample to numerical positivity for all q>0. These statements concern numerical positivity, not coefficientwise positivity.

The earlier theorem already gives positivity for all real m>=2,q>=2^(2-m) (and the m=2,3 coefficientwise candidates give every positive q at those two integer exponents). The new threshold replaces q>=2^(2-m) by the natural critical tilt q>=2^(-m) throughout m>=3. The second assertion shows that a universal all-positive-q theorem is impossible at sufficiently large exponents, even though q=1 is always positive.

## 1. Deficits and sign transfer

Use C_n(i)=binom(2n-i,n-i), zero outside 0<=i<=n. For fixed n>=2, let x_i=C_n(i)/C_n(0), p_i=C_(n-1)(i)C_(n+1)(i)/C_n(i)^2. In particular p_n=0. By Cauchy-Schwarz, with common deficit indices and zero-padding,
$$
 (R_{n-1}R_{n+1})^{1/2}-R_n
 \ge q^n C_n(0)^m\sum_{i=0}^n x_i^m q^{-i}(p_i^{m/2}-1).
$$
The right-hand sum suffices for strict positivity. Direct cancellation yields p_i-1=N_i/D_i with
$$
 N_i=2n(n+1-i(i+1))+i^3-i,quad
 D_i=(n+1)(n+1-i)(2n-i)(2n-1-i)>0.
$$
These formulas include i=n. The derivative of N_t on [0,n] is 3t^2-4nt-2n-1<0; N_0>0 and N_n<0. Hence p_i-1 has a single crossing, from positive to negative (zeros permitted).

Define w_i=(2^i x_i)^3. It suffices to show
$$
 \sum_i w_i(p_i^{3/2}-1)>0. \tag{1}
$$
Indeed h_i=x_i^m q^{-i}/w_i=(2^i x_i)^{m-3}(2^m q)^{-i} is positive and nonincreasing because x_(i+1)/x_i=(n-i)/(2n-i). For p>=0, (p^rho-1)/rho is nondecreasing in rho>0 (the secant slope from zero of the convex function rho -> p^rho; p=0 follows directly). Thus for m>=3 the target sum is at least (m/3) sum_i w_i h_i(p_i^(3/2)-1). At the single crossing choose the weight h_j at the last nonnegative index. Each term in this weighted sum is at least h_j times its unweighted value. This proves positivity from (1).

## 2. A discrete flux certificate at the cubic critical tilt

For n>=3 we prove the stronger tangent inequality sum_i w_i(p_i-1)>0. Convexity p^(3/2)-1 >= (3/2)(p-1) then gives (1).

The successive weight quotient is r_i=w_(i+1)/w_i=[2(n-i)/(2n-i)]^3 for i<n, and set r_n=0. Put K=3n(n+1) and f_i=Ki/(2D_i). In particular f_0=0. For n>=12 and 0<=i<n, we claim
$$
 p_i-1\ge r_i f_{i+1}-f_i. \tag{2}
$$
After multiplication by 2D_i(2n-i)^2(2n-i-2)>0, this is exactly P(n,i)>=0, where
$$
 P=(2N_i+Ki)(2n-i)^2(2n-i-2)-8K(i+1)(n-i)^2(n+1-i).
$$
The polynomial certificate is uniform in both variables. For i=0,1,2,3,4, substitute n=x+12: each of the five polynomials has six strictly positive integer coefficients. For i>=5, substitute i=x+5,n=x+y+6 (x,y>=0): the polynomial has 26 strictly positive coefficients. All expansions, their positivity, and their coverage of the unbounded integer domain are **kernel-checked** in [the Lean file](rising-numerical-refinement-agent16.lean), theorem fluxPoly_nonneg. A second [Python certificate](rising-numerical-refinement-agent16.py) checks the expansions independently.

At i=n, interpret r_n f_(n+1)=0. Here p_n-1=-1 whereas -f_n=-3n/[2(n-1)]<-1, so (2) holds strictly. Summing (2) with weights w_i telescopes, since w_i r_i=w_(i+1), f_0=0, and the final outgoing term vanishes. The endpoint strictness gives a strictly positive tangent sum.

For n=3,...,11, the same tangent inequality is verified by exact integer arithmetic: multiply the tangent sum by C_n(0)^3 times the product of all positive D_j. The resulting integer is
$$
 \sum_{i=0}^n [2^i\binom{2n-i}{n-i}]^3 N_i\prod_{j\ne i} D_j>0.
$$
The Lean theorem finite_tangent proves all nine inequalities by ordinary kernel reduction; it uses no axioms. The Python certificate verifies them as rational sums. No extrapolation from small indices is made.

For n=2, p_0=p_1=10/9,p_2=0, w_0=w_1=1,w_2=8/27. Thus (1) is equivalent to (10/9)^(3/2)>31/27, which follows by squaring (1000>961). For n=1 use the actual difference
$$
 (3^m-2\cdot2^m)q+(6^m-4^m)q^2>0
$$
for m>=3. This finishes the all-index theorem.

The Lean 4.36.0-rc2 run succeeded. fluxPoly_nonneg, numP_identity, and endpoint_identity use only propext, Classical.choice, Quot.sound; finite_tangent and the radical comparison use no axioms. The formalized part is the exact integer polynomial and finite certificate, not real-power calculus or the full analytic theorem.

## 3. Small-q scaling and the dispersion criterion

Fix m>0 and a>0, and set q_n=a/n^m. Let X have probability mass proportional to a^k/(k!)^m on k=0,1,... (the Conway-Maxwell-Poisson distribution). Write μ=E X and v=Var X. Then the following exact limiting relation holds:
$$
 \lim_{n\to\infty} n^2\log\frac{R_{n-1}^{(m)}(q_n)R_{n+1}^{(m)}(q_n)}{R_n^{(m)}(q_n)^2}
 =m(mv-\mu). \tag{3}
$$

Proof: for real |d|<=1 define
$$
 F_n(d)=\sum_{k=0}^{n+1}\frac{a^k}{(k!)^m}
 \prod_{j=1}^k(1+(j+d)/n)^m.
$$
At d=-1,0,1 this is the desired R_(n+d)(q_n) apart from at most two terms with k>=n. These terms are O(n^(-A)) for every fixed A, uniformly in d, by the bound (3^m a)^k/(k!)^m for n>=2. The same bound, multiplied by any fixed power of k, is summable. Write W_k(d) for the summands. Uniformly in |d|<=1 and each fixed k,
$$
 W_k(d)\to a^k/(k!)^m,quad
 n(\log W_k)'=m\sum_{j=1}^k n/(n+j+d)\to mk,quad
 n^2(\log W_k)''=-m\sum_{j=1}^k[n/(n+j+d)]^2\to -mk.
$$
The scaled derivatives are bounded by mk in absolute value. The logarithmic second derivative of the positive sum is the expectation of the individual log second derivatives plus the variance of the individual log first derivatives. Dominated convergence, uniform in d, gives n^2(log F_n)'' -> -mμ+m^2v. Integrate with triangular weight 1-|d| over [-1,1] to obtain the second difference of log F_n. The omitted terms are negligible even after multiplication by n^2, since F_n>=1. This proves (3). It requires no asymptotic formula for the CMP normalizer.

## 4. An explicit uniform negative family for every real m>=15/2

Choose a=2^(m/2). Divide the unnormalized CMP weights by the k=1 weight a. The resulting masses are 1 at k=1, t=2^(-m/2) at each of k=0 and k=2, and r_k^m at k>=3, where r_k=2^((k-1)/2)/k!. Here r_3=1/3, and r_(k+1)/r_k=sqrt(2)/(k+1)<1/2 for k>=3. Symmetry of the first three masses implies μ>1.

Since v<=E(X-1)^2,
$$
 mv\le\frac{2mt}{1+2t}+m\sum_{k>=3}(k-1)^2r_k^m.
$$
Both bounding terms decrease with m>=15/2. For the first, the logarithmic derivative is 1/m-(log 2)/(2(1+2t))<0; for the second each m r_k^m decreases. At m=15/2, t=2^(-15/4)<3/40 (raise to the fourth power), so the first term is at most 45/46. For the tail use r_(3+l)<=(1/3)2^(-l), (l+2)^2<=4*4^l and m=15/2:
$$
 m\sum_{k>=3}(k-1)^2r_k^m
 \le (15/2)3^{-7}\sum_{l>=0}4(1/32)^l
 =\frac{960}{31\cdot2187}<\frac1{46}.
$$
Thus mv<1<μ. Equation (3) proves eventual strict negativity at q_n for every such real m. This is a uniform analytic argument in the exponent, not merely a floating-point search.

For a concrete integer example, the Python certificate computes R_23,R_24,R_25 exactly as rational numbers with m=8 and q=16/24^8=1/6879707136 and proves R_23 R_25<R_24^2. The same code verifies the elementary tail constants above. At m=8 this example has central n=24; no minimality claim.

## 5. Remaining problem

Sun's actual July 25 q=1 conjecture for m>=5 is settled at candidate level by the earlier proof and by the stronger positive range here. The exact numerical-positivity region below 2^(-m) remains open, particularly integer m=4,5,6,7. The small-q limiting criterion (3) reduces its first asymptotic obstruction to a precise CMP dispersion inequality. Do not count this refinement as a new original. No external novelty or independent review of the refinement is claimed.