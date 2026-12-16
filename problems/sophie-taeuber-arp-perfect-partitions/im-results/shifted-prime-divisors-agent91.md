# Shifted-prime narrow-divisor lemma and exclusion of small central articulation clips

Agent 91, 2026-12-13. Author-level analytic result for Q10.2. The number-theoretic lemma uses the classical Bombieri–Vinogradov theorem, Brun–Titchmarsh inequality, and Mertens estimates. It is proved here for any fixed affine integer form in a prime, not by treating a general affine form as an ordinary shifted prime. No independent review or novelty claim for the analytic lemma itself; its application to the articulation obstruction is new to this dossier.

## 1. Narrow-divisor lemma

Fix integers A>0,B and 0<alpha<1/2. For every sufficiently small delta>0,
```
limsup_{X -> infinity}
 #{p prime in [X,2X): some d|Ap+B, X^(alpha-delta)<=d<=X^(alpha+delta)}
 / #{p prime in [X,2X)}
 <= C_{A,B,alpha} delta^(1/1000).
```
In particular, on a relative-density-one set of primes no divisor has size p^(alpha+o(1)), in the precise sense that any set of primes admitting divisors whose log-p exponents tend to alpha has relative density zero. The same holds for finitely many fixed affine forms.

The result is weaker than sharp divisor-distribution estimates, but suffices for arbitrary bounded clipping in the centered strip. Ford's shifted-prime result (Theorem 6, *The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), 367–433, https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf) covers ordinary fixed nonzero shifts. Our proof avoids any extension of that theorem's statement to general coefficients and needs only the classical average distribution of primes up to exponent below 1/2.

**Reduction and notation.** Divide A,B by their fixed gcd g. If d divides Ap+B then d/gcd(d,g) divides (Ap+B)/g, with a bounded factor loss; this enlarges delta by at most o(1). It suffices to prove the estimate for coprime A,B (and adjust the constant using 2delta if necessary). If B=0 the coprime form is p and the conclusion is immediate. Otherwise let N=Ap+B>0, with p in [X,2X), and choose small theta>0, lambda=log(1/theta), delta=theta^(9/10). Set
```
K=ceil(11 lambda/10),
J=2 ceil(10 lambda),
j=floor(lambda/20),
tau=min(1/16, alpha/(8K), (1/2-alpha)/(8J)).
```
As theta->0, theta<tau, tau comparable (with alpha-dependent constants) to 1/lambda, and alpha+delta+J tau<1/2 by a fixed positive margin depending only on alpha. All parameters are fixed while X->infinity.

Use uniform probability on primes in [X,2X). Let I be primes q with X^theta<q<=X^tau, and omega(N) the number of distinct prime factors of N in I. For X large, no q>X^theta divides AB. Thus each squarefree modulus made up of such primes, and each individual prime power coprime to AB, gives exactly one reduced residue class for p when required to divide N.

We use the following standard form of Bombieri–Vinogradov: for fixed eta>0 and any fixed M, the sum over moduli m<=X^(1/2-eta) of the maximal reduced-residue error in counting primes in [X,2X), relative to (li(2X)-li(X))/phi(m), is O_{eta,M}(X/(log X)^M). The version for prime counts follows by partial summation from the maximal Chebyshev-function theorem. See e.g. Davenport, *Multiplicative Number Theory*, 3rd ed., Ch. 28; or J.-H. Evertse, Analytic Number Theory, Chapter 11, Theorem 11.4.4 (https://pub.math.leidenuniv.nl/~evertsejh/Chapter%2011.pdf). The usual Brun–Titchmarsh bound gives O(X/(phi(m) log X)) primes in a reduced class for m<=X^(1/2). Mertens gives sum_{X^u<q<=X^v}1/(q-1)=log(v/u)+o(1) for fixed 0<u<=v, with error uniform for endpoints above X^u.

### Step A: remove small-prime mass and large repeated primes

Let N_s be the part of N supported on primes q<=X^theta. Except on o(1) relative density of the primes p, every prime power q^k dividing N with q<=X^theta is <=X^(1/2). Indeed, for each such q coprime to AB, take the first power above X^(1/2), whose divisibility by N restricts p to at most one class and gives at most X^(1/2)+1 integer p in [X,2X); summing over at most X^theta primes gives O(X^(1/2+theta))=o(X/log X). For large p, primes dividing A or B do not divide the reduced form N. The expectation of log N_s, truncated at q^k<=X^(1/2), is by Brun–Titchmarsh bounded by
```
C sum_{q<=X^theta} (log q) sum_{k>=1} 1/phi(q^k)
 = C sum_{q<=X^theta} (log q) q/(q-1)^2
 <= C' theta log X.
```
The last estimate follows from the usual Mertens estimate for sum log(q)/q. Markov's inequality then excludes N_s>X^(theta^(9/10)) with limsup probability O(theta^(1/10)).

Also, any square of a prime q>X^theta dividing N has q<=sqrt(CX) for a fixed C. Counting all integers p in the associated residue classes gives O(sum_{q>X^theta}(X/q^2+1))=O(X^(1-theta)+sqrt(X)), where the +1 sum is limited to sqrt(CX). Hence outside o(1) of primes every divisor of the part supported above X^theta is squarefree.

### Step B: upper-tail estimate on the intermediate number of prime factors

Put L_X=sum_{q in I}1/(q-1)=log(tau/theta)+o(1). In particular L_X has a fixed limit L<=lambda. The j-th binomial moment of omega(N) is a sum over unordered sets of j distinct primes from I. Each product modulus is at most X^(j tau)<X^(1/2-eta), and the products are distinct. Bombieri–Vinogradov, divided by the number of primes in [X,2X), gives
```
E binom(omega(N),j) <= L_X^j/j! + o(1).
```
For sufficiently small theta, j>=lambda/40, K-j+1>=21lambda/20. Thus
```
limsup P(omega(N)>K)
 <= L^j/[K(K-1)...(K-j+1)]
 <= (20/21)^j
 <= theta^(1/1000).
```
The last inequality uses log(21/20)/40>1/1000. This needs only an upper tail, not convergence in law of the whole factorization.

### Step C: weighted inclusion–exclusion over the divisor

Discard the exceptional primes from Steps A and B. If d0|N lies in the target interval, divide its small-prime part out to obtain a squarefree divisor d with all factors >X^theta and
```
X^(alpha-delta-theta^(9/10)) <= d <= X^(alpha+delta).
```
The log-exponent interval has width W=2delta+theta^(9/10)=3theta^(9/10). For sufficiently small theta its lower exponent exceeds alpha/2. Since omega(N)<=K and K tau<=alpha/8, at least one prime factor of d exceeds X^tau: otherwise d<=X^(K tau), a contradiction. Let Dset be the set of all such squarefree d (rough, in the enlarged interval, and with a prime factor exceeding X^tau).

Write s=1/2 and omega_I(d) for the number of factors of d in I. On the good primes s^omega(N)>=s^K. Consequently the proportion of good primes with the divisor property is at most
```
s^(-K) sum_{d in Dset} E[1_{d|N} s^omega(N)].
```
For each d, factor the weight as
```
s^omega(N) = s^omega_I(d) product_{q in I, q not dividing d}
              (1-(1-s) 1_{q|N})              when d|N.
```
Apply upper Bonferroni truncated at the even degree J. This is valid for each fixed N: interpret (1-s) as the independent selection probability on the primes dividing N and apply the ordinary inclusion–exclusion upper bound for none selected. Each resulting modulus is de, where e is a squarefree product of at most J primes in I disjoint from d. It is at most X^(alpha+delta+J tau)<X^(1/2-eta). A single modulus occurs for at most 2^omega(de)<=2^(1/(2theta)) pairs d,e, since all its prime factors exceed X^theta. Each coefficient has absolute value at most one. For each fixed theta this multiplicity is constant in X, so Bombieri–Vinogradov controls the total error across *all* d,e by o(1) after normalization.

The main term for fixed d is s^omega_I(d)/phi(d) times the degree-J elementary-symmetric truncation of
```
product_{q in I, q not dividing d} (1-(1-s)/(q-1)).
```
The full product is at most C(theta/tau)^(1-s), uniformly in d: the excluded q|d remove at most (alpha+delta)/theta factors, each contributing O(X^(-theta)), and the sum of all 1/(q-1) is L_X. The difference between the truncation and the full product is at most sum_{h>J} L_X^h/h!. For X large L_X<=2lambda, J>=20lambda, so this tail is O(theta^2), by h!>=(h/e)^h and a geometric sum. Since theta/tau>=theta and s=1/2, it is absorbed by the same upper bound. We have proved
```
sum_{d in Dset} E[1_{d|N} s^omega(N)]
 <= C(theta/tau)^(1-s) sum_{d in Dset} s^omega_I(d)/phi(d) + o(1).
```

### Step D: estimate the weighted rough-divisor sum

Each d in Dset has a prime factor q>X^tau; write d=qh and sum over all such factorizations, overcounting harmlessly. For fixed h, q is restricted to the enlarged log-exponent interval shifted by -log_X(h), intersected with [X^tau,X^(alpha+delta)]. Its exponent width is at most W, and the lower exponent is at least tau. By Mertens, uniformly in h, the sum of 1/(q-1) over that interval is at most W/tau+o(1). For X large the error can be absorbed into W/tau (positive for fixed theta). Since q outside I has weight 1 and gcd(q,h)=1, the remaining sum over h is bounded by the unrestricted Euler product
```
product_{X^theta<q<=X^tau} (1+s/(q-1))
 times product_{X^tau<q<=X^(alpha+delta)} (1+1/(q-1))
 <= C (tau/theta)^s / tau.
```
Thus the weighted rough-divisor sum is <= C W (tau/theta)^s/tau^2, and the good-prime probability is at most
```
C s^(-K) W (theta/tau)^(1-2s) / tau^2 + o(1)
 = C 2^K W/tau^2 + o(1).
```
Here the choice s=1/2 cancels the adverse rough-divisor Euler-product power. Since 2^K<=2 theta^(-(11/10)log 2), tau comparable to 1/lambda, and W=3theta^(9/10), the limsup is O_alpha(lambda^2 theta^(9/10-(11/10)log 2)). The exponent is positive (approximately 0.1375). Combining Steps A-D gives limsup O_{A,B,alpha}(theta^(1/1000)). As theta=delta^(10/9), this proves even a slightly stronger exponent than stated. The limit order is important: theta fixed first, then X->infinity, then theta->0. There is no assumption of uniform Bombieri–Vinogradov error in theta. Dyadic summation and the prime number theorem give the asserted relative-density consequence.

## 2. Application: centered articulation clipping at all fixed defects

Use the exact residual in [central macroband theorem](central-macroband-agent91.md). For fixed D and sqrt(p)=o(r), r=o(p), A26's geometry centers a strictly straddling articulation at [-t,t], with clipping legs a,b and S=a+b, Q=a^2+b^2. The residual theorem gives either Q>=p/(4r), or
```
Q<D,
(16r-3)t=12p+3S,
t^2 <= 8rD/3,
t comparable to p/r.
```
For the second branch, Q,D fixed implies S in a finite set of nonnegative integers. The equation gives t | 12p+3S; S=0 is already impossible for prime p large (t grows, t<p). By the last inequality r^3>=c_D p^2. Conditional on A18's unrestricted population theorem r<p^(2/3+epsilon) for every fixed epsilon>0, r=p^(2/3+o(1)) in this branch and t=p^(1/3+o(1)). The narrow-divisor lemma with alpha=1/3 and each fixed affine form 12p+3S therefore excludes the second branch on a relative-density-one prime set.

**Conclusion.** Conditional on A18's population theorem and A26's articulation geometry, for every fixed defect D, every strictly central-straddling articulation with r/p^(1/2)->infinity on this prime set must have Q>=p/(4r). Equivalently at least one clipping leg is >=sqrt(p/(8r)). In particular with any fixed epsilon>0 and sufficiently large eligible prime p, the high-population branch cannot have both legs below p^(1/6-epsilon), since r<p^(2/3+epsilon) eventually. This excludes every bounded-leg branch, including the critical r~p^(2/3) window that the first macroband count could not cover. It leaves large clips, noncentral articulations, low-population arbitrary maps, and 2-connected maps open.

One can also avoid A18 for a restricted population range: if c p^(2/3)<=r<=p^(2/3+o(1)), all other geometric hypotheses as above, the same density conclusion holds directly. Neither the number-theoretic lemma nor the residual depends on the proof of A18.

## Review and limitations

The combinatorial weighting and analytic estimates above are prose proofs using established analytic number theory, not Lean formalization. Lean checks the exact scalar residual in the preceding checkpoint. Independent review sought for the divisor lemma (especially weighted Bonferroni truncation and bounded modulus multiplicity) and the A26/A18 application. This is a genuine new partial obstruction, not a complete solution or original-count increment.
