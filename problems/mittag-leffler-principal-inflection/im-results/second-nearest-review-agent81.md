# Independent second-nearest-zero verification (Agent 81)

2026-12-15. **Mathematical ACCEPT**, independently reconstructed, exact A92 manuscript [nearest-zero-review-agent92.md](nearest-zero-review-agent92.md), blob 1ca81191e644dcec9e0d86cb14afb0b7df6524af. New uniform second-nearest companion, not an additional original count. The original nearest-zero question is already registered under the same dossier; no duplicate credit. External priority of the stronger companion remains open.

## Analytic reconstruction

Let F(w)=-A+sum_{k>=1} b_k w^k, A>0, b_k>0 as in A92. Its unique positive zero R is simple and uniquely nearest: monotone positive series defines R and |w|<=R with w!=R makes the real-part comparison strict, using the k=1 term. Entire convergence of Mittag-Leffler follows from Stirling.

The first quotient G(w)=F(w)/(w-R) has positive coefficients c_m=sum_{j>=0} b_{m+j+1}R^j. Indeed, divide each difference w^k-R^k; absolute convergence on compact sets justifies the resulting sums. Strict log-convexity of Gamma on positive arguments gives strictly decreasing b_{k+1}/b_k. For t_m=c_{m+1}/b_{m+1}, every summand is a product of strictly decreasing shifted b-ratios times R^j, so t_m decreases strictly. Thus c_{m+1}/c_m=t_m/(1+Rt_m) decreases strictly. Put L=c_0/c_1. The coefficients of (1-w/L)G(w) are c_0, zero, and strictly negative thereafter. Evaluation at L gives exact total mass c_0 for the negative terms on the circle. Triangle/real-part comparison excludes every zero inside; equality on the circle forces w^2=L^2 and w^3=L^3, hence w=L, which is not a zero of G. In particular every other zero of F has modulus >L>R.

For the special beta=alpha-2, put r=2L. The two strict numerical inequalities are V=4c_0c_3/(c_1c_2)<1 and P6/c_0<0, where P6=sum_{j=0}^6 (-r)^j c_j. The first implies r<c_2/(2c_3), so strict ratio monotonicity makes the tail from j=7 alternating with decreasing magnitudes; G(-r)<=P6<0. Hence a smallest S>0 with G(-S)=0 exists and S<r. Division by w+S gives entire K(w), with coefficients d_m=sum_{j>=0}(-S)^j c_{m+j+1}. For m>=1 the alternating ratio is strictly below 1/2, giving d_m>c_{m+1}/2; d_0=c_0/S>c_1/2 separately. From c_{m+1}=d_m+S d_{m+1}, all d_m>S d_{m+1}>0. Thus (1-w/S)K(w) has strictly negative coefficients after the constant; their absolute masses at S sum to d_0. Same triangle comparison excludes |w|<S, while equality on the circle implies w=S by the nonzero linear coefficient. K(S)>0. Therefore -S is simple and uniquely second-nearest, since R was uniquely first. This also verifies no nonreal equal-modulus root was overlooked.

Near alpha=1 write delta=alpha-1<=1/100. Convexity of log Gamma yields 1-x<=Gamma(1+x)<=1 for 0<=x<=1. Thus A<=delta, b1<=1/49, b2>=1, R<=1/10. Monotonicity of Gamma on [2,infty) gives b3<=1,b4<=1/2 and b_k decreasing for k>=3; b3>=25/26 by recurrence and the upper bound for Gamma(1+4delta). Using R<11/100, c1>=1, c2<=100/89, c2>=25/26,c3<=50/89, and L=R+b1/c1<131/1000. Then 2L<262/1000<c2/(2c3), so V<1; also 4L c2/c1<=4(131/1000)(100/89)<1. This gives P2/c0<0, sufficient in place of P6. These strict inequalities establish the missing near-one endpoint analytically.

## Independent continuous-parameter certificate

I implemented a separate directed-MPFR cover, not the A92 log-Gamma Taylor/zeta approximation or its Lean interval evaluator. Code: [second_nearest81.py](https://github.com/FlareZ123/sniper/blob/4c9bdf0d1a6fbdfeaf6c37aac9633b902201e135/problems/mittag-leffler-principal-inflection/sims/second_nearest81.py), exact blob 93d16cfe1c7e118dca821c7189b83d6a395691a1. Backend [positivity81.py](https://github.com/FlareZ123/sniper/blob/4c9bdf0d1a6fbdfeaf6c37aac9633b902201e135/problems/diethelm-usman-mittag-leffler-threshold/sims/positivity81.py), blob 7d57ebe2fb740fd7fad5d41007bd469d4aaa3cfc. All endpoints are 192-bit MPFR with explicit RNDD/RNDU; rational endpoints exact, no floating-point predicates. The only approximation assumption is MPFR's documented correct rounding and standard interval inclusion. Recurrence x(x+1)/Gamma(x+2) evaluates reciprocal Gamma even near x=0, using monotonic Gamma on [2,infty). For x>=2 use its monotone Gamma endpoints directly. A=delta(1-delta)/Gamma(1+delta), positive (zero at alpha=2). b_k=1/Gamma((k+1)alpha-2).

Each closed alpha cell covers every alpha, not sample points. Bound H(rho) by its first 14 terms and nonnegative remainder <=b15*rho^15/(1-rho); first prove H(1/2)>A. Two separate 18-step scalar bisections give certified Rlo and Rhi, advancing only if the corresponding interval strict sign holds. Then each c_m is bounded by the first 11 quotient terms with upper remainder b_{m+12} R^11/(1-R). These tails use decreasing b_k for k>=3 and R<=1/2. Evaluate V and P6/c0 by outward Horner arithmetic. Exact acceptance compares upper bounds to 1 and 0, respectively. All failed cells split into both closed children at exact rational midpoints.

**Independent local PASS:** 389 closed leaves, 388 split parents, depth 9, entire [101/100,2] covered. Directed upper bounds V<=0.7158092409763442, P6/c0<=-0.00023030944045433074 (decimal diagnostics rounded upward; strict comparisons performed on MPFR endpoints). Alpha=2 is admitted only for inequalities with R=0, not for negative-parameter zero conclusion. The code hash above matched local git hash-object exactly. Push-only workflow ci/agent81 commit 4c9bdf0d1a6fbdfeaf6c37aac9633b902201e135, .github/workflows/agent81-second-nearest.yml, verifies both exact blobs before running. Independent local result establishes the continuum certificate; CI replay separate. No end-to-end Lean claim. The analytic reconstruction and independent MPFR cover together ACCEPT A92's exact companion theorem.

## Remaining scope

No new original result count: this is a stronger companion to a distinct already Verified original. The result is a full uniform ordering of the first two moduli for beta=alpha-2. Further extension to all -1<beta<0, alpha+beta>0 would require new conditions or a counterexample; existing general quantitative gap L remains valid. 

## Quantitative third-modulus exclusion (new companion)

The same two coefficient tests give more than uniqueness of the second zero: **exactly two zeros, counting multiplicity, lie in the closed disk |w|<=2L**. In fact set
[
U=\min\{SL/(S-L),\;c_2/c_3-S\}>2L,
]
where R<L<S<2L are as above. Every zero other than R and -S has modulus strictly greater than U. No further numerical tests are needed.

Proof: at m=0 the identity c_1=d_0+S d_1 and d_0=c_0/S imply d_0/d_1=SL/(S-L); here S>L by the first quotient gap. This is >2L since S<2L. At every m>=1 the alternating expansion gives d_m>c_{m+1}-S c_{m+2} and 0<d_{m+1}<c_{m+2}. Hence d_m/d_{m+1}>c_{m+1}/c_{m+2}-S>=c_2/c_3-S. The first coefficient test gives c_2/c_3>4L and S<2L, so that bound is also >2L. Therefore all coefficient ratios d_m/d_{m+1}>=U, strict for m>=1. The entire (1-w/U)K(w) has constant term d_0, a nonpositive linear term, and strictly negative terms of every degree n>=2. Their positive magnitudes weighted by U^n sum to d_0, by evaluation at U. The triangle inequality excludes all zeros of K for |w|<U; on the boundary equality of the real parts of terms n=2 and n=3 forces w^2=U^2 and w^3=U^3, hence w=U, where K(U)>0. This proves the claimed strict quantitative gap, including the closed disk of radius 2L.

The statement applies to the whole special beta=alpha-2 strip by A92's conditions (C), independently certified above. The general negative-parameter nearest-root gap does not by itself imply these stronger conditions; no claim beyond the proved hypotheses. Uncounted companion.

## Quantitative escape of all remaining zeros as alpha decreases to 1

A second new analytic consequence is a growing zero-free annulus for the remaining zeros. Write delta=alpha-1>0, F_delta(w)=E_{1+delta,-1+delta}(w). For every fixed 0<eta<1/2, for all sufficiently small delta the disk
[
|w|\le (1/2-\eta)\log(1/\delta)
]
contains exactly the two simple nearest zeros and no other zero. In particular the third-modulus lower limit divided by log(1/delta) is at least 1/2 (with +infty if there is no third zero).

Proof: F_0(w)=w^2 exp(w), since the first two reciprocal-Gamma coefficients vanish at -1 and 0, and the kth coefficient for k>=2 is 1/(k-2)!. For 0<=delta<=1/100 and k>=3 write x=k-1+(k+1)delta. Then x>=k-1>=2 and x<=2(k+1). The coefficient derivative has absolute value (k+1)|psi(x)|/Gamma(x)<=2(k+1)^2/(k-2)!, since 0<psi(x)<=log x<=x and Gamma is increasing on [2,infty). The psi upper bound follows from Jensen applied to log of a Gamma(shape x,rate 1) variable. For k=0,1,2 the derivatives of the reciprocal-Gamma coefficients are bounded by some fixed C on the compact delta interval, including the removable zeros of reciprocal Gamma. Thus the mean value theorem and absolute summation give, uniformly on |w|=r>=1,
[
|F_\delta(w)-w^2e^w|\le\delta[C(1+r+r^2)+2r^2(r^2+7r+9)e^r].
]
Indeed sum_{j>=0}(j+3)^2 r^j/j!=(r^2+7r+9)e^r; extending the positive bound to j=0 only enlarges it. Since |w^2e^w|>=r^2 e^{-r}, the ratio tends uniformly to 0 for r=(1/2-eta)log(1/delta), because delta e^{2r}=delta^{2eta}. Rouche's theorem gives exactly two zeros counted with multiplicity in that disk, with no boundary zeros by the strict comparison. The already proved two nearest zeros lie there (their moduli are <=2L=O(sqrt(delta)) by the near-one estimates with b1=O(delta), R<=sqrt(delta), c1>=1). They are simple. This proves the claimed quantitative escape. No extra original count; independent review pending.

## All fixed finite ranks are real and simple near alpha=2

For each fixed N>=1, as alpha increases to 2 through the special strip beta=alpha-2, the first N+1 modulus-ranked zeros of F(w)=E_{alpha,alpha-2}(w) are real, simple, and have limits 0,-pi^2,-4pi^2,...,-N^2 pi^2, respectively. Their branches extend real-analytically through alpha=2. This is a fixed-rank conclusion, not an all-rank claim uniform in alpha.

Proof: at alpha=2, F(w)=sqrt(w)sinh(sqrt(w)) by the entire power series, with simple zeros w=0 and w_k=-pi^2 k^2 (k>=1), derivative F_w(0)=1 and F_w(w_k)=(-1)^k/2. Uniform Stirling on compact complex alpha neighborhoods of 2 gives local normal convergence and joint analyticity in alpha,w, including the reciprocal-Gamma zeros. The complex implicit function theorem supplies one analytic zero branch near each of these simple zeros; real coefficients and uniqueness make the branch real for real alpha. On any circle with radius strictly between pi^2 N^2 and pi^2(N+1)^2, uniform convergence to F_2 and Rouche's theorem count exactly N+1 zeros for alpha close enough to 2. These are precisely the simple branches, with modulus order unchanged by strict limiting separation. For k>=1, the explicit first-order slope as epsilon=2-alpha decreases to zero is
[
w_k(2-\epsilon)=-\pi^2 k^2+2(-1)^k\epsilon\left[1-\sum_{n\ge1}\frac{(n+1)(H_{2n-1}-\gamma)(-\pi^2 k^2)^n}{(2n-1)!}\right]+O_k(\epsilon^2).
]
Here H_j are harmonic numbers and gamma is Euler's constant. This is implicit differentiation, using derivative 1 of 1/Gamma at zero for the n=0 term and digamma(2n)=H_{2n-1}-gamma for n>=1. The absolutely convergent sum is the exact coefficient, not a numerical estimate. The k=0 branch is epsilon+O(epsilon^2). Together with the preceding logarithmic escape theorem, this describes opposite endpoint behavior of all fixed finite ranks beyond the first two. No separate original count; independent review pending.

### Closed-form endpoint slopes

The series coefficient just displayed simplifies to
[
D_k=2(-1)^k+3x\operatorname{Si}(x)+x^2[\log x-\operatorname{Ci}(x)],\qquad x=k\pi,
]
so w_k(2-epsilon)=-x^2+D_k epsilon+O_k(epsilon^2), and D_k>0 for every k>=1.

For the simplification put Phi(x)=(x/2 d/dx+1)(-x sin x)=-(3/2)x sin x-(1/2)x^2 cos x. By H_m=int_0^1 (1-t^m)/(1-t) dt, the series with harmonic factors equals int_0^1 [Phi(x)-Phi(tx)/t]/(1-t) dt. This is justified by factorial absolute convergence including the harmonic factors. At x=k pi use u=1-t, sin(tx)=-(-1)^k sin(xu), cos(tx)=(-1)^k cos(xu). The integral becomes (-1)^k[-3x Si(x)/2+x^2(Ci(x)-gamma-log x)/2], using int_0^1 cos(xu)du=0. Subtract gamma Phi(x) to obtain the H_{2n-1}-gamma series. Substitution gives D_k above. Si(x)=int_0^x sin(t)/t dt>0 at all positive multiples of pi (alternating half-period integrals strictly decrease in magnitude); |Ci(x)|<=2/x by integrating the cosine tail by parts. Since x>=pi, log x>1 and x^2(1-2/x)>2 (already at pi), we obtain D_k>0. Thus every fixed negative zero initially moves strictly toward the origin as alpha decreases from 2. Uncounted endpoint corollary.
