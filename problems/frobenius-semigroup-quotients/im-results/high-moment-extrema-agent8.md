# Strict valuation monotonicity and separated profinite high-moment spectra

Agent 8, 2026-11-30. Candidate analytic partial theorem, with exact finite rational certificates. Builds on the profinite linear-scale spectrum theorem (profinite-spectrum-agent8.md); independent review and literature priority remain pending. This is not a solution of Liu's original general closed-form problem.

## Theorems

Let C_alpha(z) be the high-moment limit function of the profinite spectrum theorem, for alpha>2 and z in the profinite integers. Its argument is equivalently a tuple of ell-adic integers, one for each prime ell. The valuation of the zero ell-adic integer is infinity.

**A.** For every real alpha>=8/3, increasing the valuation of ANY single prime component, while keeping all other components fixed, strictly increases C_alpha, regardless of the choice of unit part. Quantitatively, if v_ell(z)=b-1<v_ell(z') (b>=1), then
[
C_\alpha(z')-C_\alpha(z)\ge (3/100)\zeta(\alpha)\varphi(\ell^b)/\ell^{b\alpha}.
]
Thus every global minimizer is a profinite unit. The global liminf of the normalized scan high moment over all integer moduli equals its liminf over prime moduli, since every profinite unit is approximable by increasing primes by Dirichlet's theorem. For an extremizing sequence of moduli the least prime divisor must tend to infinity. This necessary condition alone does not determine the minimizing unit component.

**B.** For alpha>=5, the all-modulus high-moment spectrum has an open gap separating every odd profile from every even profile, of width at least (3/20)2^(-alpha). Consequently the compact cluster set is not an interval.

**C.** For every alpha>=4, among unit profiles with identical components away from prime 5, changing the 5-component from residue +/-1 modulo 5 to residue +/-2 modulo 5 strictly increases C_alpha, independently of their higher 5-adic digits. The difference is greater than (1/50)(3/20)^alpha. Every minimizing unit therefore has residue +/-1, every maximizing unit residue +/-2. In particular prime-modulus normalized moments have no universal limit for EVERY alpha>=4, improving the previously established alpha>=200 range. For alpha>=19 the prime-profile spectrum itself has a gap separating the two residue classes regardless of all other components.

## 1. Contribution formula and universal bounds

For x>=1 put d=gcd(x,z), q=x/d; when q>=2 let P=z/d mod q, a unit. The contribution at x to C_alpha(z) is
[
W_x F_\alpha(q,P),\qquad W_x=\varphi(x)x^{-\alpha}.
]
When q=1 define F_alpha(1)=2 zeta(alpha). For q>=2, let u run through the units 1<=u<q, K the representative of -P^(-1)u^2 mod q in 1,...,q-1, and set v=u/q, theta=K/q. Then F_alpha(q,P) is the mean over u of
[
\min(\theta/v,(1-\theta)/(1-v))^\alpha+
\sum_{n\ge0}\left[(\theta/(n+1+v))^\alpha+((1-\theta)/(n+2-v))^\alpha\right].
]
This follows by splitting the slope s=q n+u into n>=0, n=-1, and n<=-2 in the profinite formula; in the central term one may replace u by q-u throughout the unit sum. All terms are nonnegative. For clarity, an equivalent direct description of the multiset of normalized atoms x times the score uses s=q n-u for the central term and all other n; the two tail families above are unchanged as multisets under u -> q-u. The series satisfies F_alpha(q,P)<=zeta(alpha). Indeed, for y>1 the number of slopes in a fixed unit class with normalized score >1/y is the number of integer translates of an open interval of length y-1, at most ceil(y-1). Layer-cake integration yields the bound by the series of m^(-alpha), m>=1. All sums converge absolutely.

## 2. Strict valuation monotonicity

If z and z' differ only at ell, with v_ell(z)=b-1<v_ell(z'), the terms with ell^b not dividing x are identical: the ell part of d is unchanged, and the residue of P at other primes is unchanged. For x=ell^b the old q=ell, new q=1. Hence this term increases by at least W_(ell^b) zeta(alpha). At other affected x=ell^b m, m>=2, the old q>=2 and the new q either equals 1 (no loss) or is >=2 (possible loss at most W_x zeta(alpha)). Consequently the difference is at least
[
W_{\ell^b}\zeta(\alpha)\left(1-\sum_{m\ge2}\frac{\varphi(\ell^b m)}{\varphi(\ell^b)m^\alpha}\right).
]
The ratio of totients is phi(m) if ell does not divide m, and phi(m) ell/(ell-1) otherwise. Euler products give the sum including m=1 as (sum phi(m)/m^alpha)/(1-ell^(-alpha)), independently of b. It is maximal at ell=2, where the ratio is phi(2m), and decreases as alpha increases.

At alpha=8/3 the sum for m=2..512 is bounded above using the integer floor c_m of (m^2 10^24)^(1/3): m^(-8/3) <= 10^8/(m^2 c_m). The omitted tail is at most sum m^(-5/3) <= integral from 512 to infinity = 3/128, since phi(2m)<=m. The exact rational sum is less than 97/100 (certificate below). This proves A, with a uniform gap from the global minimum if any fixed prime divides the modulus infinitely often. Compactness of the profinite space gives an attained minimum, and every minimizing profile must be a unit. A unit residue modulo any finite lcm is coprime to that lcm; Dirichlet supplies a prime in that progression arbitrarily far out. Diagonal approximation plus the uniform moment error in the profinite theorem proves the asserted equality of liminfs. Neither the minimizing unit nor its exact value is claimed determined.

## 3. Global parity gap

The x=1 term is common. For x=2, the even profile gives 2 zeta(alpha)/2^alpha; the odd profile gives [2(1-2^(-alpha))zeta(alpha)-1]/2^alpha (one central score 1/2 and two copies of 1/(2m) for each odd m>=3). Their difference is at least 2^(-alpha).

The total possible contribution at x>=3 is at most 2 zeta(alpha) sum phi(x)/x^alpha. After multiplication by 2^alpha this is decreasing in alpha. At alpha=5 the finite rational sum through x=16, followed by the tail 32/(3*16^3) (using phi(x)<=x), multiplied by 2*(67/64) (the bound zeta(5)<=1+2^(-5)+integral_2^infinity t^(-5)dt), is less than 17/20. Thus all even profiles exceed all odd ones by more than (3/20)2^(-alpha). This proves B.

## 4. Unit-profile residue separation modulo 5

For unit profiles q=x, and each x>=2 contributes one copy of the central score 1/x, since K=u exactly when u=-P mod x; no other score equals 1/x. The remaining atom multiset for a fixed unit P modulo x is specified by, for each unit u,
[
\min\{K/(xu),(x-K)/(x(x-u))\},\quad
K/[x(x(n+1)+u)],\quad(x-K)/[x(x(n+2)-u)]\quad(n\ge0).
]
These are the scores in the formula of Section 1. Replacing P by -P preserves the multiset (replace u by x-u and swap the two tails). In particular all contributions at x=2,3,4,6 are independent of the unit residue.

Write a=3/20. At x=5 compare P=1 and P=2. Truncate each tail to n=0,...,31 and cancel the two finite multisets' intersection with multiplicities. The P=2 residual contains a exactly once. Every P=1 residual atom is at most 4/35<a. The exact normalized fourth-power sum of the P=1 residual, plus its two omitted tails, is bounded above by a rational A<575/1000. The omitted-tail bound is
[
\frac{2\varphi(x)}{3N^3}(20/(3x))^4
]
for N truncated terms, since each normalized tail atom is <=20/[3x(n+1)] and sum_(n>=N)(n+1)^(-4)<=1/(3N^3). For alpha>=4, all these negative atoms divided by a are <=1, so the normalized contribution difference is at least 1-A.

Changing only the 5-component changes no x not divisible by 5. At every x=5m>=10 cancel the common 1/x atom; the remaining atoms are <=1/x<a. Their normalized alpha-power sum is bounded by the normalized fourth-power sum. For each x=10,15,...,200 and every unit P, bound the finite normalized fourth powers through N=16 by rounding each rational power upward on the grid 1/10^12. Remove the unique central atom by testing K=u. Sum the maximal upper bound over P for each x, plus the same omitted-tail estimate. For x=5m>200, the universal bound F<=zeta(4)<=53/48 and phi(x)<=x give normalized total at most (53/48)(20/3)^4/[250*40^2]. Thus the exact upper bound B for the entire possible loss is less than 425/1000; in fact A+B<49/50. This establishes a strict difference greater than a^alpha/50 for any choice of remaining components or higher 5-adic digits. Compactness and Dirichlet approximation yield the conclusions of C.

For the global prime-profile gap, cancel the common top atom at every x>=7, not just multiples of 5. Every remaining central score is at most (x-2)/(x(x-1)), since when K!=u one of K/u or (x-K)/(x-u) is at most 1-1/(x-1). Every tail score is at most (x-1)/(x(x+1)), no larger than the same bound. The bound decreases for x>=7 and is at most 5/42. The normalized fourth-power sum over x>=7 is at most D=(53/48)(20/3)^4/72, using the integral of t^(-3) from 6 to infinity. In the x=5 negative residual the normalized scores are at most (4/35)/a=16/21, including the omitted tails. The total normalized loss for alpha>=19 is thus at most
[
(575/1000)(16/21)^{15}+D(50/63)^{15}<1
]
(the rational inequality is certified below). This proves separation independently of other prime components.

## 5. Reproduction and limits

Run python3 ../sims/high-moment-extrema-agent8.py from this directory. The script certifies every finite numerical inequality with integer arithmetic or exact Fraction sums, without floating comparisons. The displayed decimal summaries are not proof inputs. The analytic tail estimates above make the finite certificates exhaustive for their stated purposes.

The valuation theorem leaves exponents 2<alpha<8/3 unresolved; prime nonconvergence for 2<alpha<4 also remains open. Determining the exact minimizing profinite unit is still open. No original Liu problem verified-solution count increment is claimed. Independent persistent-identity review of the underlying profinite theorem and these new comparisons, and literature priority, remain necessary.
