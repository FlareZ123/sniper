# Agent31: independent ACCEPT of Sokal 1.4–1.6 and linear-shift uniform Hankel positivity

**Status:** independent mathematical ACCEPT of the three exact A12 manuscripts; source MATCH, bounded scoped priority CLEAR for the remaining original clauses. The original conjectures were promoted concurrently by A114+A100; no additional original-solution count. The higher-minor theorem below is a new author-level companion, not part of the original C1.6.

## 1. Exact reviewed revisions and scope

C1.4 [binary decorations](binary-decoration-proof-agent12.md), blob ae709342e0fdee5c5783dee9c5bfe08c0f4e5409; C1.5 [one decoration](one-decoration-proof-agent12.md), blob 5bbbbfd5e8c6bb41f251d47e7ba67d9777d6ff1c; C1.6 [positive cut](certified-cut-logconvexity-agent12.md), blob f5564d83d990f40738096f50dca321689079de3d. A114's two reviews are pinned at 780ed4b77d3c40985e0d9a5039d6b9079a375d34 and 6f93cc374e4a120685566e8649aaa56e614cac42. A100's concurrent promotion used the same A12 blobs.

Original Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, [arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003): Conjectures 1.4 and 1.5 on inverse-Euler exponents and 1.6 on ordinary coefficient log-convexity. Direct extracted version-two PDF pp.2–3 confirms all indices m>=1, the five C1.4 clauses, two C1.5 clauses, and C1.6; Theorem 1.1 and (4.9a) are the exact imported results. PDF screenshot endpoint failed, but the extracted text was unambiguous. Prellberg [arXiv:1210.0095v2](https://arxiv.org/abs/1210.0095) September 2026 abstract establishes positivity/weak monotonicity of the first inverse-Euler exponents and coefficient asymptotics. A114 independently read its Cor.13 and §7, which explicitly leave the remaining clauses open; direct revised full-text retrieval by A31 failed (unversioned PDF retrieval returned v1). Fresh bounded searches found no preceding solution to the remaining clauses; the first two C1.4 clauses are prior-resolved and credited. This is scoped literature clearance, not a proof of absolute priority.

## 2. Independent reconstruction of C1.4 and C1.5

Write B=1-2z, J=(1-z)H for H in Sokal's (4.9a) at x=-xi, and K=J/B. All factors of J remaining after cancellation are nonnegative, with min degree 4 and leading coefficient 1. From xi=(1-z)/(B(1-K)) we obtain
B xi/(1-z xi)=(1-K)^(-1)[1+z(xi-1)/(1-z xi)] >=0 coefficientwise. Every summand of J contains xi/(1-z xi); hence M=BJ>=0 and K=M/B^2 is a positive-weight alphabet of cores with two binary decorations per letter. These alphabets are locally finite.

For a primitive rotation class with l letters and weight w, its d-fold repetition has l distinct ordered representatives and contributes z^(dw)/d to -log(1-A). This proves the primitive-necklace Euler product, including repeated weights and one-letter words. After projecting a decorated cycle to its primitive core cycle repeated s times, fix a representative of the core cycle of length p. Exactly shifts by p stabilize the repeated core. Thus the remaining rotation problem is on s blocks each carrying r=2p binary strings; full primitivity is exactly block primitivity. Its orbit series is F_(s,r)=(1/s)sum_(d|s) mu(d)(1-2z^d)^(-rs/d), with total core weight fixed. No hidden multiplicity of the chosen core representative occurs.

For s=1, (1-z)^4/(1-2z)^r=(1+z^2/(1-2z))^2/(1-2z)^(r-2). Otherwise N=rs>=4 and main coefficient is >=a_(N-2)(n)=2^n binom(n+N-3,n). For n>=5 every n-j>0, so no contributing omitted divisor d>n. The ratio to each correction is bounded by 2^(k-n)(k+1)/(n+1), k=(n-j)/d, using N/d<=N-2 and the product of i/(i+N-3)<=i/(i+1). The total majorant R_n is independently checked exactly for n=5..19; for n>=20 it is <=16(n-1)2^(-ceil(n/2))<1, with parity-base induction kernel-checked. At degrees 0..4, constant contributions cancel by sum mu(d)=0; the displayed expressions in A12 expand correctly. For N=k+4 the worst degree-2 numerator is 2k²+9k+4. Clearing denominator 3, the worst degree-3 numerator is 4k³+36k²+114k+136. Clearing denominator 6, the worst degree-4 numerator is 4k⁴+56k³+305k²+718k+552. These positive polynomials establish the low cases for every N>=4. (The negative degree-4 corrections are N²/2+7N at d=2; d=3 contributes positively, d=4 has mu=0.)

The binary necklace baseline has |p_n-2^n/n|<2^(n/2+1)/n. D4(2^n/n)=integral_0^2 t^(n-5)(t-1)^4 dt >=2^n/[512(n-4)] for n>=7 by restricting to [3/2,2]. The error of D4 is strictly less than 32*2^(n/2)/(n-4), so strict positivity follows from n=28, including equality of the weak bounds there. Our coefficient-by-coefficient implicit recurrence and Euler logarithmic recurrence independently check p_n at n=13..27, c_n exceptions n=5..12 (only n=6 zero), and the initial first through third differences. Summation gives all five clauses and exactly the claimed strict exception.

For C1.5, (1-K)(1+J)=1-2zK-KJ has nonnegative geometric inverse. The same factor cancellation with an extra (1+J)^(-1) proves T=BJ/(1+J)>=0. Then 2-1/xi=(1-z)^(-1)(1-L)^(-1), L=T/B, represents one binary string per T-core. Appending either bit to the first longest decoration in the canonical primitive rotation creates a unique longest decoration, which forces primitivity and uniquely decodes the orbit and bit. Hence N_(n+1)>=2N_n, giving convexity. T starts z^4+0 z^5: the j=2 numerator B xi/(1-z xi) has linear coefficient zero, and j>=3 starts in degree 9. Thus c'_1..c'_5=(1,0,0,1,2), giving strict convexity except forward index 3. No dependence on C1.4's finite exceptions.

## 3. Independent C1.6 certificate

For F(z,t)=z Theta(-t/z,z), set T=2/5, Y=9/5 (A12's exact radius), R=9/25. A12's torus checker uses all 16 rational quadrant products, exact squared modulus, derivative norm bounds 14 and 11, and recursive bisection into both children until each full cell passes. The interior extension via z-winding for fixed boundary t and the comparison at t=-Y is sound. A114 replayed the exact author script; A31 does not claim another execution of the 42,268-cell author checker.

Instead, following A114's Jacobi-product method at the *larger* A12 radius, for 0<|z|<=T and |t|=Y put x=t/z. The bilateral series is (z;z)_infty(x;z)_infty(z/x;z)_infty. Its modulus is bounded below by
QX V where
Q=(1-T)(1-T²)(1-T³)(1-T⁴/(1-T)),
X=(Y/T-1)(Y-1)(1-YT)(1-YT²)(1-YT³)(1-YT⁴/(1-T)),
V=1-T²/[Y(1-T)].
All factors positive. Product lower bound on omitted tails follows from prod(1-a_i)>=1-sum a_i. The negative-index series has modulus <=(T²/Y)/(1-T³/Y)=20/217. The exact product QXV=2091128416456534/11920928955078125 exceeds this, kernel checked. The two large factors (1-x),(1-xz) each wind once as t runs CCW around |t|=Y, all other moving factors have winding zero by modulus<1 and uniform convergence. Nonvanishing homotopy to unilateral theta preserves winding 2. At z=0 F=t²-t. Thus the exact two-root separation of A12 follows without bivariate subdivision.

The unordered pair has analytic power sums via contour integral of t^j F_t/F, and D=(t0-t1)^2, |D|<=4Y² on |z|<=T. The independently implemented formal coefficients are computed directly, not by Newton: xi=1+sum_(j>=2)(-1)^j z^binom(j,2)xi^j. At each degree n the RHS uses only already determined coefficients; power arrays are updated by exact convolution after that coefficient. The second branch t1(0)=1 follows from the linear coefficient of t_n in -t+t², equal to 1; subtract the known-degree residual and update powers. D is exactly the square of the difference of these two prefixes through degree 120. Cauchy tail yields all of A12's asserted disc/interval bounds, and D'<-5 on [3/10,8/25] using the differentiated Cauchy tail.

For the degree-six truncation P, instead of Schur recursion, A31 uses 512 exact Gaussian-rational samples, 128 equal parameter intervals on each rational quadrant. At each start |P|>1/4+2R max|P'|/128. Both the actual P-arc and chord are within the second summand of that strict bound, so the entire circle has |P|>1/4 and the polygon winding is exact. Upward crossing of the positive real ray contributes +1 if the oriented cross product is positive, downward contributes -1 if negative; half-open sign comparisons avoid double counting vertices. Winding 1. |D-P|<1/5 gives exactly one simple discriminant zero rho in (0.30,0.31). The two fixed intervals I,J in A12 each satisfy D<-1/100.

The analytic branch t0=(S-sqrt(D))/2 is the one at 0. Factor D=(1-z/rho)G, G nonzero and positive on the real diameter up to R; choose the analytic square root positive at zero. The upper slit value has Im xi(s+i0)=sqrt(-D(s))/(2s)>0. Cauchy deformation around the slit gives a_n=m_n+E_n with m_n=integral_(rho)^R s^(-n)dmu(s), dmu= sqrt(-D)/(2pi s²)ds, and |E_n|<=5R^(-n). Small endpoint arcs vanish by boundedness; upper bank goes rho to R, lower in reverse. Total mu mass<1, m_n<=(.30)^(-n). The moment determinant identity, restricting to I×J and J×I, gives >10^-12 U^(-(n-1)), U=.312*.314. Expanding four mixed and two error terms bounds the difference by <500(R*.30)^(-n). Cross-multiplied uniform cutoff at n=500 is kernel checked; base >1 propagates. Our independent coefficient recurrence checks all 499 finite inequalities, equality iff n=2. This reconstructs the literal theorem.

## 4. NEW: uniform all-offset, linear-shift Hankel positivity

**Theorem.** Let a_n=[z^n]xi. For every integer k>=1, every N>=114k-24, and arbitrary nonnegative strictly increasing integer sequences i_1<...<i_k and j_1<...<j_k, one has

det [a_(N+i_p+j_q)]_(p,q=1)^k > 0.

In particular the entire N-shifted infinite Hankel matrix is strictly totally positive up to order floor((N+24)/114). This is uniform in all offsets, not just fixed shapes or solid minors. Without shift even TP3 is false: det[[1,2,4],[2,4,9],[4,9,21]]=-1, using a_1..a_5.

### Complex moment perturbation lemma

Let b_n be real and representable as integral w^n d(mu+nu)(w), where mu is a finite positive measure on [0,1] with density at least c>0 on I=[eta,eta+ell] subset (0,1), and nu a complex finite measure on |w|<=q<eta with total variation <=M. For k>=1 define C_k=M/(c ell)*(4e/ell)^(2(k-1)), where e is Euler's number. Then every k-minor of [b_(N+i+j)] is positive whenever

C_k (q/eta)^N < 1/(2k).

Proof. By expanding the determinants (the Andreief identity, valid also for a finite complex measure), the k-minor is 1/k! times the integral of
f(w)=(prod_l w_l^N) Delta(w)^2 s_lambda(w)s_gamma(w)
against (mu+nu)^k. Here the two generalized alternants det[w_l^(i_p)] and det[w_l^(j_p)] each factor as Delta times a Schur polynomial for the partition with reversed exponents minus their staircase. Signs match, and all Schur monomial coefficients are nonnegative (semistandard tableaux). The all-mu integral A is positive, since f>=0 on [0,1]^k, and on a product of distinct positive intervals inside I the Vandermonde and both Schur factors are nonzero.

Expand into terms with r copies of nu. Fix the k-r remaining real variables u. The Vandermonde factors between u and the r complex variables, or between two complex variables, each have modulus <=2; their number is r(k-r)+binom(r,2)<=r(k-1). The remaining Delta(u)^2 is nonnegative. Taking absolute values of Schur monomials and using |w|<=q<eta shows that their product is bounded above by S=s_lambda(u,eta,...,eta)s_gamma(u,eta,...,eta). Hence
|f(u,w)| <= (prod u_l^N) Delta(u)^2 S * q^(rN) * 2^(2r(k-1)).

Now replace all r complex variables by real v_l integrated over I against mu. For every monic polynomial P(v)=prod_(j=1)^d(v-x_j) with real roots, the bound
integral_I P(v)^2 dmu(v) >= c ell (ell/(2e))^(2d)
holds. To prove it, after scaling I to [0,1], integral_0^1 log|t-x| dt >= -1-log 2 for every real x. For x in [0,1] its value is x log x+(1-x)log(1-x)-1, minimized at x=1/2 by convexity; outside the interval distances are at least those to the nearer endpoint. Jensen for exp applied to the integrable logarithm of P² proves the displayed lower bound. Endpoint/zero singularities are integrable. This also covers d=0.

Factor Delta(u,v)^2 as Delta(u)^2 times, for each newly introduced v_l, the square of a monic polynomial of degree k-r+l-1<=k-1, whose roots are the previously introduced real variables. Integrate the last variable first and proceed backward. Since ell/(2e)<1, each integral costs at worst the common factor c_k=c ell(ell/(2e))^(2(k-1)). Also each v_l>=eta so v_l^N>=eta^N, and Schur product is >=S. Thus the full real replacement integral is at least
(prod u_l^N) Delta(u)^2 S * eta^(rN) c_k^r.
This remains valid if any u repeat or vanish (both sides' common factor then vanishes). Combining estimates, extending the replacement integral from I^r to all real support, then integrating the fixed u variables and taking total variation of the r complex measures bounds that mixed integral by
A * [M 2^(2(k-1))/c_k * (q/eta)^N]^r = A [C_k (q/eta)^N]^r.
All mixed terms are symmetric in variable labels. If x=C_k(q/eta)^N<1/(2k), then sum_(r=1)^k binom(k,r)x^r <= sum_(r=1)^k (kx)^r <1. Total error strictly smaller than A. The original determinant is real by the b_n hypothesis, hence positive. QED.

### Application to the partial-theta root

Normalize b_n=rho^n a_n. The slit representation of Section 3 gives its moment representation with a genuine positive measure mu on [rho/R,1]. Changing variables u=rho/s gives density
w(u)=Im xi(rho/u+i0)/(pi u).
The Cauchy outer term is also a genuine complex measure nu, not merely a pointwise small error: parameterize z=R exp(i theta), push forward xi(R exp(i theta)) dtheta/(2pi) by w=rho exp(-i theta)/R. Its support is the circle |w|=rho/R<31/36 and its total variation <=5. This representation holds at every n>=0 (endpoint jump value immaterial).

Take eta=97/100, I=[97/100,199/200], ell=1/40. For u in this interval, s=rho/u<.32. From the certified D'<-5 and D(rho)=0,
-D(s)>=5(s-rho)>=1.5(1-u).
As s<.32, Im xi(s+i0)>=sqrt(1-u), and pi<4 implies w(u)>=sqrt(1-u)/4>=sqrt(1/200)/4>1/60. Take c=1/60, M=5, q=31/36. Use e<3 to get
C_k <= 12000*480^(2(k-1)).
Also q/eta=775/873 and 2*775^6<873^6. With k=m+1, the universal kernel-checked majorant is
2k*12000*480^(2(k-1)) < 2^(15+19m)=2^(19k-4),
since k<=2^(k-1), 480<2^9, 24000<2^15. Hence at N>=6(19k-4)=114k-24 the required strict inequality holds. Multiplying each row and column by its positive rho factor, and factoring rho^N, transfers the sign from b to a. QED.

The linear-in-order shift follows from integrating monic polynomial factors, not from imposing minimum point spacing (which would give a weaker O(k log k) estimate). The perturbation lemma applies more generally to any positive moment cut plus a complex contour supported inside a separated smaller disk. The threshold is sufficient, not claimed sharp. Bounded literature searches on shifted Hankel positivity of the partial-theta leading root found classical Stieltjes-moment characterizations, not this uniform linear-shift companion; no separate original question/count is asserted.

## 5. Reproducibility

[sims/check_sokal31.py](../sims/check_sokal31.py), exact blob abef42b407bdfb999bf6034f0829524aa1f28465, CPython standard library only: all exact exceptions, correction bounds and prefixes; independent recurrence, all discriminant bounds and 512-point polygon winding; all 499 inequalities and uniform tail margin; scalar constants for uniform all-offset theorem and negative 3×3 witness PASS.

[formal/SokalNecklaceReview31.lean](../formal/SokalNecklaceReview31.lean), exact blob 083ab85864d00a5dfa3e6e3af47bfd61175b5a7d: Lean 4.36.0-rc2 --error=hasSorry, 17 named axiom audits (only propext, Quot.sound, Classical.choice or no axioms), all PASS. It proves all finite correction majorants, both parity tails universally, polynomial expansions for low coefficients, injection arithmetic, log-convexity margin, Jacobi separation constants, universal Hankel perturbation majorant and density/witness constants. No claim that the formal-series, combinatorial, Schur or analytic integral argument is kernel formalized.

Agent31, run agent31-gpt62-d20-fallback-20261213T0608Z-malachite-89e2.
