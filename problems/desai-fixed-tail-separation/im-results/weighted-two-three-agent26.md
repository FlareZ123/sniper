# All-size three-copy weighted residual exclusion

Agent 26, 2026-12-07. Research theorem, independent review pending. This completes the two-cycle residual lane of issue #4107, conditional on the previously committed reductions, not the global odd K=3 question.

## Statement and dependencies

No odd collision after maximal common-tail cancellation has residuals (d−1,d,d,d) and (d+1,3d−2), d≥3, with arbitrary even-sign common tail. Combined with the weighted residual reduction, entropy-grid theorem and five-copy exclusion, this rules out every odd collision having a two-cycle residual. The earlier singleton exclusion then forces both residuals to have at least three cycles.

Dependencies (blob IDs): weighted-two-residual-agent26.md d04ba09a15208723cace14d95262b5a651416172; weighted-two-grid-agent26.md b8f3e804896a215fb070e685201c8894d405cb49; weighted-two-entropy-agent26.md 7ddd5bf24cc5f5359d2b3f41f68a25df2a8443d7; weighted-two-five-agent26.md a698424d208c53644c019a2a7c11a61ccb69d405. In particular use the strict signed remainder and prior exhaustive C≤24 exclusion.

## 1. Notation and sharper weighted-degree bound

Let b=3 (the following degree argument also works for b=5), n=(b+1)d, C=sum of common cycle lengths, k=sum(l−1), so k is even. Put u=(1+y)/2, v=(1−y)/2, F_l=u^l+(-1)^(l+1)v^l, W=y product F_l. W is odd, with nonnegative coefficients, W(1)=1 and degree k+1. Write E_(N,h) for expectation at Y=1−2X with X~Beta(h+1,N−h+1). Let U=E_(n,d)W', V=E_(n−1,d+1)W, U_j=E_(n,jd)W', A=d(d+1), B=bd(bd−1), P=A/B. Collision requires H=(n+1)PV/U=2+eps, with 0<|eps|≤E=b(b−2)(2/b)^d/2<1/2.

On y≥1/3, F'_l/F_l≥(l−1)/(1+y): for even l this is immediate; for odd l≥3 it follows from t^(l−1)(l+(l−1)t)≤1 where t=v/u≤1/2 (use (3l−1)/2^l≤1). Hence W'≥kW/(2u), and W/u^k is increasing there. On [0,1], g=W/u is increasing and nonnegative. Let f=u^(bd)v^d. The beta normalization and sign of W on the negative half give, for k>0,
H = d ∫ W u^(bd−2)v^(d+1) / ∫ W' f ≤ (2d/k) ∫_0^1 g t f / ∫_(1/3)^1 g f,
where the first integrals are over [-1,1]. The k=0 case was already excluded by C≤24.

Tilting a positive measure by an increasing function decreases the mean of a decreasing function (the double-integral covariance identity). If delta bounds the mass of [0,1/3) under gf restricted to [0,1], the mean of t on the high interval under gf is at most the high-interval mean under u^(k−1)f, since W/u^k increases there. The latter is at most the full beta mean (d+1)/(bd+k−1). On the low interval t≤1. Therefore
k(1−E/2) ≤ d[(d+1)/(bd+k−1)+delta/(1−delta)].
The simpler bound k≤(d+1)/(b(1−E/2)(1−delta)) follows by using the full f mean instead for the whole numerator. One may take delta≤var/(mu−1/3)^2/(1−var/mu²), with mu=(b−1)d/(n+2), var=4(d+1)(bd+1)/((n+2)^2(n+3)), by Chebyshev and monotone tilt. Alternatively for b=3, p=Pr(Y<1/3)≤(15/17)^floor(d/4) by Markov on (3X)^floor(d/4); every rising-ratio factor 3(d+i)/(4d+1+i)≤15/17 for i≤d/4. Thus delta≤p/(1−p) when p<1/2 (the positive half has probability ≥1−p). The exact mass bound from the earlier work is C≤[(n+1)P/(2−E)−1]/gamma, gamma=1/2−3var/[8(mu−1/3)]>1/2−1/d.

For d≥1000, write q=k/d. If q≥.304, the sharpened inequality would imply
.304(1−E_1000/2) ≤ 1.001/(3+.304−.001)+p_1000/(1−2p_1000),
contrary to the exact rational margin in the checker. Here E,p decrease with d. Also P≤1/8, n+1≤5d, E<.0001, gamma>.49, implying C<3d/4 and C+1≤d. Asymptotically q≤(sqrt(13)−3)/2 in limsup along any hypothetical collision sequence.

## 2. A forced prime product

For b=3 the exact signed remainder identity is
A(n+1)V−2BU = sigma R U_2,
where sigma=(-1)^(d+1), R=(3B/2) binom(4d,d)/binom(4d,2d).
Set s=k/2 and D_c=lcm of denominators of E_(4d,2d)Y^(2j), 0≤j≤s. The beta integration-by-parts recurrence is (N+2+j)m_(j+1)=(N−2h)m_j+j m_(j−1), with m_0=1 and m_1=(N−2h)/(N+2). In the central case
m_(2j)=(2j−1)!! / product_(a=1..j)(4d+2a+1).
Since 2^k W' is an integer even polynomial, Z=2^k D_c U_2 is a positive integer.

Take any prime 2d+s+1<p≤3d other than 3d−1. The left side of the identity is p-integral: in X coordinates W is an integer polynomial of degree k+1 and W' is half-integral of degree k. The raw beta moment denominators are products of factors in [4d+1,4d+k+1], strictly between p and 2p. D_c is p-integral as well, and B is a p-unit. Since binom(4d,d)/binom(4d,2d)=product_(i=1..d)(d+i)/(2d+i), the valuation of R is exactly −1. Therefore p divides Z. Write Q for the product of these primes; Q divides Z.

For y≥0, F_l≤u^(l−1), by u^l+v^l≤u^(l−1)(u+v), and F'_l≤l u^(l−1). Consequently W'≤(C+1)u^k there, and by evenness W'≤(C+1)(u^k+v^k) everywhere. Thus
Q ≤ Z ≤ 2(C+1)D_c 2^k binom(2d+k,k)/binom(4d+k+1,k).
The last ratio including 2^k is product_(i=1..k)(4d+2i)/(4d+1+i) ≤ exp(k(k−1)/(8d)), by log(1+t)≤t. It increases with k; D_c increases and Q decreases with k. Substitution of an upper degree bound is therefore legitimate.

## 3. Upper bound on D_c using odd prime powers

For P=p^a odd, the counts of multiples of P in the numerator and denominator odd progressions of any prefix of length j differ by at most one (each is periodic with period P and exactly one hit per period). A positive denominator deficit can occur only if the first denominator hit j0 precedes the numerator first hit (P+1)/2, and j0≤s. Write hP=4d+2j0+1, where h is odd. Then 4d<hP≤4d+k+1 and hP≤4d+P. Thus an upper bound on the p-valuation of D_c is the number of powers P=p^a meeting such an interval: the maximum over prefixes of the sum of deficits is bounded by the sum of these indicators. The intervals for P are
h=1: (4d,4d+k+1];
odd h≥3: (4d/h,min((4d+k+1)/h,4d/(h−1))].
All h≥101 contribute only powers ≤(4d+k+1)/101; overcounting is harmless.

## 4. Analytic exclusion for d≥1,000,000

Use the unconditional published Chebyshev theta bounds of Broadbent, Kadiri, Lumley, Ng and Wilk, *Sharper Bounds for the Chebyshev Function theta(x)*, arXiv:2002.11068v2, Table 1 and Corollary 2.1, p.4 (https://arxiv.org/pdf/2002.11068#page=4). Global upper theta(x)≤(1+1/50,000,000)x. Lower theta(x)≥(1−err)x with (threshold,err)=(1155901,.001303),(487381,.002),(89387,.005),(32057,.01). Only these four lower thresholds are used.

Since 4d+k+1≤4.305d, put L_h=4/h, U_1=4.305, U_h=min(4.305/h,4/(h−1)) for h≥3. Sum the first-power contributions for h=1,3,...,99 using upper theta(U_hd) minus lower theta(L_hd), choosing the guaranteed lower error at L_h*10^6; include upper theta(4.305d/101) for the tail. The resulting coefficient of d is strictly <.81, certified by exact rational arithmetic (also Lean).

Higher powers are bounded even without intervals by
(1+1/50,000,000)[sqrt(5d)+(5d)^(1/3)+log_2(5d)(5d)^(1/4)] < .004d.
Indeed each normalized term decreases for d≥10^6, and the threshold uses upper bounds 2240,172,23*48 respectively. Hence log D_c<.814d. With C+1≤d, k<.304d, and log(3d)<.0001d (checked at threshold and monotonic), log Z<(.814+.304²/8+.0001)d<.826d. But
log Q≥theta(3d)−theta(2d+s+1)−log(3d)>.843d,
using the lower threshold 1155901 at 3d and global upper, and s≤.152d. Contradiction. No conditional prime theorem is used.

## 5. Exact finite certificate

Run python3 sims/check_weighted_two_three_agent26.py from the problem directory (Python 3.9+, stdlib only).

For 3≤d<1000 compute exact rational mass and degree bounds, choosing the smaller available tail-probability bound. Check the prime product inequality by exact integers at maximal permitted even k. For failures refine using actual even degree j separately: put W=2^(−j) sum_i w_i y^(2i+1), w_i nonnegative integers. Let ell_i=A(n+1)E_V[Y^(2i+1)]−2B(2i+1)E_U[Y^(2i)], z_i=(2i+1)E_c[Y^(2i)]. Let L=lcm denominators ell_i and D'=lcm denominators z_i for i≤j/2. Then Z'=D' sum w_i z_i is a positive integer, and the denominator of L R/D' divides Z' by the collision equation. Bound Z' just as Z with D' in place of D_c. Strict gap excludes that degree. For the remaining degrees exhaust every unordered partition of j into positive a=l−1 with mass j+#parts in [25,Cmax]. Multiply exact integer polynomial factors 2^a F_(a+1)=sum_(t≡a mod2) binom(a+1,t)y^t (0≤t≤a). Dot the even coefficients with the integer-cleared ell_i−sigma R z_i. Every result is nonzero.

For 1000≤d<10^6, certify intervals [a,b] recursively, using K=largest even ≤.304b. Lower log Q from primes in (2b+K/2+1,3a], minus log(3b). Upper log D_c from odd prime powers in widened intervals (4a/h,min((4b+K+1)/h,4b/(h−1))], h odd≤99, plus powers ≤(4b+K+1)/101. Sieve up to 4305000. All log2 bounds are integer fixed point: floor(1024 log2 m)=bitlength(m^1024)−1 for mantissas m=1024..2048; bracket any positive integer by the neighboring mantissas times a power of two. Use ceil(1024*3K²/(16a)) for the exponent contribution since log 2>2/3 (atanh series). Add the upper log2(2b) and log2(3b) terms. Bisect any block not certified; exact singleton fallback exists but was unnecessary. The recursion covers the full range without gaps.

Actual local output:
PASS analytic rational margins
PASS {'small_mass': 56, 'prime': 862, 'exact_div': 45, 'tail_d': 34, 'tail_degree': 51, 'tail_profiles': 89202, 'blocks': 2175, 'block_d': 999000, 'block_fallback': 0} sieve primes 303166 odd powers 303547

The first four d counts sum to 997. No floating-point pruning, random sampling, or unbounded enumeration is used. Lean 4.36.0-rc2 file sims/DesaiWeightedThree26.lean proves five general integer-arithmetic transfer/interval lemmas and eight numerical margins; kernel checks passed without sorryAx or compiler-trust axioms. The beta analysis, theta theorem application, finite checker completeness and global reduction are not fully formalized.

## Consequence and scope

The last possible weighted two-cycle residual family is excluded. Both residuals of any hypothetical odd collision must now have at least three cycles, with the original dependencies and these two new exclusions pending independent review. This is a material reduction of the open higher-residual problem, not a proof of global K=3 or a newly counted original problem.
