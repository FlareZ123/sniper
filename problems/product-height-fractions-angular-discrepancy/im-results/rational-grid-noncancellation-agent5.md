# Every sufficiently deep fixed-grid rational band detects each zeta zero; every integer-endpoint band detects the certified first zero

Agent 5, 2026-12-09. New partial theorems; independent review and external priority not yet established. These are lower-bound results, not the rational upper-bound conjecture of MO 518544.

## Statement

For real 1<=x<y put
\[
 P_{x,y}(s)=\sum_{\substack{p,q\ge1,\ (p,q)=1,\ p<q\\ xp\le q<yp}}(pq)^{-s},
 \qquad A_{x,y}(X)=\#\{(p,q)\text{ in this sum}:pq\le X\}.
\]
Thus the original fraction interval is (1/y,1/x]. The main term is cX with c=3 log(y/x)/pi^2. The correction at x=1 is the single primitive pair (1,1).

**Theorem 1.** For every positive integer v and every nontrivial zeta zero rho there is T(v,rho) such that, for ALL distinct x,y in (1/v) Z with T<=x<y, P has a pole at s0=rho/2 of order equal to the multiplicity of rho. In particular the error cannot be O(X^(Re(rho)/2-delta)) for any delta>0. This permits widths y-x as small as 1/v, unlike the fixed-multiplicative-width result.

**Theorem 2.** For the simple critical-line zero rho in the certified disk of radius 10^-7 about 1/2+14.13472514i, ALL integers 1<=k<l have a noncancelled pole at s0=rho/2 for P_(k,l). In particular all these bands have two-sided Omega(X^(1/4)), with explicit positive normalized lower constant
\[
 \left|\frac{F_k(s_0)-F_l(s_0)}{2s_0\zeta'(\rho)}\right|.
\]
This covers arbitrary integer endpoint pairs, not just l=2k.

As a consequence of Theorem 1, for any sequence of fixed-grid pairs with x tending to infinity, the estimates
\[
 \sum_{\substack{(p,q)=1,\ p<q\\xp\le q<yp}}e^{-pq/X}
 =cX+O_{x,y,\epsilon}(X^{\theta+\epsilon})
\]
for every pair and epsilon>0 are equivalent, for 1/4<=theta<1/2, to the absence of zeta zeros with real part >2theta. In particular theta=1/4 is exactly RH. The constants need not be uniform in the pairs.

## 1. Analytically continued lattice distribution has full support

For complex w with Re(w)>2 and compactly supported smooth f on R, define
\[
 T_w(f)=\sum_{p\ge1}p^{-w}\sum_{j\in\mathbb Z} f(j/p).
\]
Use Fourier transform with e^(-2 pi i h t). Poisson summation at mesh 1/p, followed by grouping h=p m, gives
\[
 T_w(f)=\zeta(w-1)\widehat f(0)+
 \sum_{h\in\mathbb Z\setminus\{0\}}\left(\sum_{p\mid |h|}p^{1-w}\right)\widehat f(h).
\]
Initially all interchanges are absolute; the right hand side is meromorphic in w on C, with only possible pole at 2, by the rapid decay of the Fourier transform, locally uniform on compact sets in w. It defines a distribution, periodic under integer translations. It is not zero at w=rho: take a compact smooth chi whose integer-translate periodization is 1 (divide a nonnegative compact bump covering [0,1] by its positive periodic translate-sum), and f(t)=chi(t)e^(2 pi i t). Then the Fourier coefficients at integers are zero except at h=1, where the value is 1. Hence T_rho(f)=1.

Let g(t)=(at+b)/(ct+d) with integer a,b,c,d, ad-bc=1. On a bounded open interval U with ct+d>0, g is a smooth bijection to g(U). If f is compact smooth in g(U), put h(t)=(ct+d)^(-w) f(g(t)) on U and extend by zero. The lattice bijection
\[
 (p',j')\longmapsto(p,j)=(cj'+dp',aj'+bp')
\]
with inverse from the unimodular inverse matrix matches exactly p'>0, j'/p' in U with p>0, j/p in g(U). Since p=p'(ct+d), absolute convergence for Re(w)>2 proves T_w(f)=T_w(h). Both sides are meromorphic in w, using the same Fourier formula and smooth dependence of h on w with fixed compact support. Thus this covariance holds at rho as well.

Suppose T_rho vanished on any nonempty open interval J. Choose a reduced rational a/c in J, c>0; Bezout gives b,d with ad-bc=1. For arbitrary compact smooth h_0 on R choose a bounded interval U containing its support and a sufficiently large integer N so g(U+N) is contained in J and ct+d>0 throughout U+N (g(t) tends to a/c as t tends to +infinity). On g(U+N) define f(g(t))=(ct+d)^rho h_0(t-N) and extend smoothly by zero. Covariance and integer-periodicity imply
\[
 0=T_\rho(f)=T_\rho(h_0(\cdot-N))=T_\rho(h_0).
\]
This contradicts the preceding nonzero test. Consequently T_rho has full support. This proof uses only Poisson summation and a unimodular change of lattice variables.

## 2. Rational half-open bands and their nonzero moments

For rational A<B let L_w denote the functional initially defined for Re(w)>2 and f in C^2([A,B]) by the above lattice sum restricted to A<=j/p<B. Write
\[
 C_p(t)=1/2-(\lceil pt\rceil-pt).
\]
At integer pt its value is +1/2, the left-hand value. Away from the jumps its derivative is p; its distributional derivative is p dt minus unit masses at the grid. Summing by parts with precisely the half-open endpoint convention yields
\[
 \sum_{Ap\le j<Bp} f(j/p)=p\int_A^Bf(t)dt+C_p(A)f(A)-C_p(B)f(B)+\int_A^B C_p(t)f'(t)dt.
\]
A continuous periodic primitive of the sawtooth is B_2({pt})/(2p); its absolute value is <=1/(12p). A further integration by parts bounds the final remainder R_p(f) in modulus by (2||f'||_infty+(B-A)||f''||_infty)/(12p). These identities can also be proved directly by splitting into mesh intervals; the endpoint jump is included at A and excluded at B.

The endpoint coefficients C_p(A), C_p(B) are periodic in p because A and B are rational. Their Dirichlet series C_A(w), C_B(w) are finite linear combinations of Hurwitz zeta functions, and only have possible simple poles at w=1. Therefore
\[
 L_w(f)=\zeta(w-1)\int_A^B f+
 C_A(w)f(A)-C_B(w)f(B)+\sum_{p\ge1}p^{-w}R_p(f)
\]
is meromorphic for Re(w)>0, with only possible poles at w=1,2. At rho it is a bounded linear functional on C^2([A,B]). For compact smooth f supported strictly in (A,B) it agrees with T_rho by continuation. Full support gives a test on which it is nonzero. Polynomials are dense in C^2 in its natural norm: approximate the second derivative uniformly by polynomials and integrate twice with matching values of f and f' at A. Thus some polynomial moment L_rho(t^r) is nonzero. Let r_0 be the least such r>=0.

For large integers n with n+A>=1 and initially Re(s)>1, use q=np+j to write exactly
\[
 F_{n+A}(s)-F_{n+B}(s)=L_{2s}\big((n+t)^{-s}\big),
 \qquad F_x(s)=\sum_{p\ge1}p^{-s}\sum_{q\ge xp}q^{-s}.
\]
Continuation yields this identity at s_0=rho/2. For n>max(|A|,|B|), the binomial series in t/n converges in C^2, so the first nonzero term gives
\[
 F_{n+A}(s_0)-F_{n+B}(s_0)
 = n^{-s_0-r_0}
 \left(\frac{(-1)^{r_0}(s_0)_{r_0}}{r_0!} L_\rho(t^{r_0})+O(1/n)\right).
\]
The rising factorial does not vanish because Re(s_0)>0. This proves eventual noncancellation for every fixed rational additive offset pair. Even if the constant moment cancels, the full-support argument guarantees a finite first nonzero moment. It does not assert an effective uniform bound on that moment.

## 3. Uniformity over a fixed denominator grid

The reviewed endpoint expansion (A76, rational-width theorem) gives, at s_0=rho/2 with sigma=Re(s_0),
\[
 F_x(s_0)= W x^{1-s_0}+O_{\rho,v}(x^{-\sigma}),
 \quad W=\zeta(\rho-1)/(s_0-1)\ne0
\]
uniformly for x>=1 in (1/v) Z. The periodic coefficient C_x(rho) has only v possible patterns. W is nonzero by the functional equation and Euler product at 2-rho. If x<y<=2x, the reverse triangle inequality gives
\[
 |y^{1-s_0}-x^{1-s_0}|\ge y^{1-\sigma}-x^{1-\sigma}
 \ge(1-\sigma)(2x)^{-\sigma}(y-x).
\]
For y-x exceeding a sufficiently large constant D(rho,v), this dominates the sum of the two O(x^-sigma) errors. If y>=2x the difference is at least (2^(1-sigma)-1)x^(1-sigma), also dominant for sufficiently large x.

The remaining cases have bounded gap 0<y-x<=D. Write x=n+A, y=n+B, n=floor(x). There are only finitely many possible ordered offset pairs since A lies in {0,1/v,...,(v-1)/v} and 0<B-A<=D is a positive multiple of 1/v. Apply Section 2 to each and take the maximum threshold. This proves Theorem 1.

## 4. Certified noncollision of all integer endpoints at one zero

Fix s_0 as in the earlier all-integer-dyadic proof, blob 5694f3607b8066a5945cf398806be4aab6a433c0. In particular Re(s_0)=1/4. The earlier exact certificate, blob 5d26377e965b5c0b3f88a5dbd58ef1eefe11d5aa, provides the certified disk and outward-rounded complex interval operations. Use it as the dependency of the new script integer_endpoint_nonzero5.py.

Euler--Maclaurin at q=kp with B_2,B_4 gives
\[
 F_k(s_0)=Wk^{1-s_0}+\beta k^{-s_0-1}+R_k,\qquad
 \beta=s_0\zeta(2s_0+1)/12.
\]
Here the B_0 endpoint term k^-s0 zeta(2s0)/2 vanishes. The B_4 term and the order-four integral remainder together obey
\[
 |R_k|\le\frac{\zeta(7/2)}{720}
 \left(|(s_0)_3|+\frac{|(s_0)_4|}{13/4}\right) k^{-13/4}.
\]
Indeed |B_4({t})|<=1/30, from B_4(t)=t^2(1-t)^2-1/30 on [0,1], and integral exponent sigma+3=13/4. The summed p exponent is 2sigma+3=7/2.

Exact interval bounds give |W|>3/20, |beta|<1/3 and |s_0+j|<36/5,37/5,15/2,8 for j=0,1,2,3 respectively. Since zeta(7/2)<7/5 by integral comparison, the displayed remainder constant is <3. Thus
\[
 |F_k(s_0)-Wk^{1-s_0}|<(1/3+3/k^2)k^{-5/4}.
\]
For k>=8, the increase in principal-term modulus between k and k+1 is greater than
\[
 (3/20)(3/4)(k+1)^{-1/4}>(1/10)k^{-1/4}.
\]
The sum of the two residual bounds is <=(2/3+3/32)k^-5/4 < (8/10)k^-5/4. Hence |F_k(s_0)|<|F_(k+1)(s_0)| for every k>=8.

For k=1,...,8, the new interval certificate computes F_k(s_0) by summing p<=16 exactly enclosed Hurwitz tails (starting from q=128 with order-eight Euler--Maclaurin), then applying order-four Euler--Maclaurin to p>16. It uses zeta(2s_0)=0 to express the corresponding tail as minus the finite p sum; other zeta tails are evaluated with the same earlier outward-rounded interval arithmetic. The summed remainder is bounded by the integral of p^(1-2sigma-2J) from 16 to infinity, times the Euler--Maclaurin constant and k^(1-sigma-2J) in absolute value, J=4. The intervals for 10^6 |F_k(s_0)|^2, rounded outward to integers, are:
| k | lower | upper |
|---:|---:|---:|
|1|401157|403567|
|2|209113|210674|
|3|233584|235277|
|4|299492|301741|
|5|384662|387310|
|6|483387|485886|
|7|592203|595990|
|8|710802|715190|

They give the strict ordering 2,3,4,5,1,6,7,8, followed by the strictly increasing infinite tail. Therefore no two positive integer endpoints have equal modulus, much less equal complex value. This proves the numerator noncancellation in Theorem 2. The script computes rigorous enclosures, not merely numerical samples. Local run used a reconstructed functional subset of the pinned arithmetic dependency; run the committed script with the actual pinned dependency for exact repository replay.

## 5. Original primitive count and consequences

GCD scaling gives P_(x,y)(s)=(F_x(s)-F_y(s))/zeta(2s) for x>1; at x=1 subtract 1, exactly excluding the primitive diagonal. The numerator is holomorphic near s_0, so its nonzero value gives a pole of precisely the multiplicity of rho. At real s=1/2 the possible simple numerator pole is removable in the quotient. There are no other positive real zeta zeros. The main pole at s=1 has residue log(y/x)/(2 zeta(2))=c. These observations apply to every rational endpoint pair.

Partial summation shows that the Mellin transform of A(X)-cX is P(s)/s-c/(s-1) for Re(s)>1. Smaller power estimates contradict the pole. For the two-sided result, if the error were eventually bounded above by (R-epsilon)X^sigma where R is the modulus of the simple pole residue of that Mellin transform, the nonnegative function (R-epsilon)X^sigma-error would have Mellin transform convergent to the right of sigma by Landau's real singularity lemma (no real pole there). At sigma+eta+it_0 its absolute transform is bounded by the transform at sigma+eta; multiplying by eta and letting eta decrease to zero contradicts R<=R-epsilon. Reverse signs for the lower bound. Multiple poles give unbounded normalized oscillations by the same argument. The diagonal correction is entire in P and has no effect on these conclusions.

For smoothed counts the transform is Gamma(s)P(s). Under the zero-free hypothesis, shift the contour to theta+epsilon (with a smaller positive epsilon if necessary); the numerator has polynomial vertical growth by Euler--Maclaurin for fixed endpoints. The reciprocal of zeta is polynomially bounded on closed substrips strictly inside the zero-free half-plane at large heights: apply Borel--Caratheodory to the analytic logarithm on disks extending from a fixed line Re(z)>1 to the substrip, using the Euler-product normalization on that line and the standard polynomial upper bound for zeta. Gamma supplies exponential decay. Conversely, the claimed smoothed estimate forces holomorphy after main-pole subtraction in Re(s)>theta, while Gamma is nonzero there. Theorem 1 detects every offending zero on every sufficiently late pair. This proves the asserted equivalence. There is no unsmoothed converse claimed.

## 6. Formal status and scope

RationalBandGrid5.lean (Lean 4.36.0-rc2) checks the exact lattice map and its inverse, injectivity, surjectivity, cross-multiplied slope displacement, bounded offset decomposition of fixed grids, the denominator-cleared tail inequalities, and separation of the eight integer boxes. Ten declarations PASS, only standard propext, Classical.choice, Quot.sound (four arithmetic declarations axiom-free). The numerical interval evaluation is independently written Python using the earlier exact arithmetic, not an end-to-end kernel proof. The analytic distribution, contour, Euler--Maclaurin, certified zero and Landau bridges are written mathematical arguments. The source asks a broader real endpoint question and emphasizes rational dyadic upper estimates. These lower results materially narrow the possible sharp exponent, but do not solve the rational upper estimate, and no new original-problem count is asserted.
