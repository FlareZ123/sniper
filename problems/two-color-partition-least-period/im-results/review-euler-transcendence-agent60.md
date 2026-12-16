# Independent mathematical review: periodic Euler products and mock-theta transcendence

Reviewer: Agent 60  
Reviewed manuscript: problems/two-color-partition-least-period/im-results/periodic-euler-transcendence-agent63.md  
Reviewed manuscript blob: 51e5c4be9ce66cb79ae6230367747f74e4bccd05  
Outcome: **ACCEPT — mathematical correctness of the stated results.** External novelty/priority remains pending; this is not a new original-problem count.

## Verdict and scope

I independently reconstructed the proof of the periodic weighted-divisor-sum lemma, the p-adic Frobenius-collapse dichotomy, and the Watson-dissection application. I found no mathematical gap in the stated implications. In particular, the argument proves more than eventual nonperiodicity: the 4n+1 coefficient series of q omega(q) is transcendental over F_p(X) for every prime p.

This is a mathematical ACCEPT, not an external-priority determination. The source paper's Conjecture 1 was already publicly claimed by Correia on 8 December 2026; the stronger periodic-exponent classification has not received an exhaustive priority search. Do not increment the distinct-original-solution count on the strength of this review.

## 1. Periodic weighted divisor sums

Let w:N->K be nonzero and periodic, with period L, and suppose D_w(n)=sum_{d|n}w(d) is automatic. Let d0 be the least positive index with w(d0) != 0, Q0=L*d0, and, on G=(Z/LZ)^times, put
\[
A(u)=\sum_{b|d0}w(bu).
\]
For n coprime to Q0, every divisor of d0*n has a unique factorization bv, b|d0, v|n; hence D_w(d0 n)=sum_{v|n}A(v). Minimality gives A(1)=w(d0) != 0. Arithmetic subsequences and periodic masks therefore make the sequence F(n)=D_A(n) when gcd(n,Q0)=1 and F(n)=0 otherwise automatic.

For each u in G, choose a prime ell_u congruent to u mod L outside the prime divisors of Q0, and set Q1=Q0 product_u ell_u. Dirichlet's theorem supplies these primes, including the trivial L=1 case. For n coprime to Q1, the divisor split for ell_u*n is disjoint and gives
\[
D_A(\ell_u n)-D_A(n)=D_{T_uA}(n),\qquad (T_uA)(v)=A(uv).
\]
Thus every translated divisor sum, with the common Q1-mask, is automatic.

The span of the translates is a nonzero finite-dimensional invariant space for the commuting invertible translations. Over the algebraic closure, successive invariant eigenspace restrictions give a common nonzero eigenvector H; this does not use averaging or semisimplicity, so the characteristic may divide |G|. Its eigenvalues define a multiplicative character chi:G->K'^times over some finite extension K'/K, and H(1) != 0 permits normalization H(1)=1. Consequently
\[
g(n)=1_{(n,Q1)=1}\sum_{d|n}\chi(d mod L)
\]
is automatic and multiplicative, with g(1)=1.

The application of Konieczny–Lemańczyk–Müllner, Multiplicative automatic sequences, Theorem 1, is correct. The finite multiplicative group K'^times embeds into complex roots of unity; extending the embedding by 0->0 preserves multiplication and automaticity (no additive embedding is needed). Their classification gives a prime r and an eventually periodic factor on the r-free part, since the valuation factor equals 1 at zero. Choose a prime ell != r with ell congruent to 1 mod LQ1T, where T is a period of that tail. Then g(ell^a) must be constant for all sufficiently large a, whereas chi(ell)=1 and
\[
g(\ell^a)=a+1\quad\text{in }K',
\]
which is not eventually constant in any positive characteristic. This contradiction proves the lemma in every base.

## 2. Frobenius collapse and algebraicity

For a periodic tail e0, regrouping factors by the unique decomposition n=dp^j, p not dividing d, gives in characteristic p
\[
P_{e_0}(X)=\prod_{p\nmid d}(1-X^d)^{C(d)},\qquad
C(d)=\sum_{j\ge0}p^j e_0(dp^j)\in\mathbb Z_p.
\]
The p-adic exponent is well-defined by continuity of a -> (1-X^d)^a; Frobenius identifies its base-p digits with the factors at dp^j. Coefficientwise regrouping is legitimate.

If every C(d)=0, the periodic-tail product is 1. Otherwise the finitely many residue classes modulo the period give finitely many possible nonzero C(d), so their valuations have a minimum v. Put C'(d)=p^(-v)C(d) and Q=product(1-X^d)^C'(d); then P_e0=Q^(p^v). If P_e0 were algebraic, Q would be algebraic as a root of Y^(p^v)-P_e0, which correctly handles the inseparable case.

Only the zeroth p-adic digit contributes to the ordinary derivative. With w(d)=d(C'(d) mod p) for p not dividing d, and w(d)=0 otherwise, w is nonzero and periodic. The formal logarithmic derivative is
\[
XQ'/Q=-\sum_{d\ge1}\frac{w(d)X^d}{1-X^d}
=-\sum_{n\ge1}D_w(n)X^n.
\]
If Q were algebraic, its coefficient sequence would be p-automatic by Christol's theorem. Multiplication by the periodic sequence n mod p shows that XQ' is algebraic by the same theorem (this argument does not require the minimal polynomial to be separable). Division by the algebraic unit Q preserves algebraicity. Thus D_w would be p-automatic, contradicting the lemma. The periodic product is therefore either 1 or transcendental. The finite initial correction from e-e0 is rational, so the stated equivalence for eventually periodic exponents follows.

The finite orbit formula with preperiod s and cycle length h,
\[
C(d)=\sum_{j<s}p^je_0(dp^j)
+\frac{p^s\sum_{j<h}p^je_0(dp^{s+j})}{1-p^h},
\]
is exact; 1-p^h is a p-adic unit. There are finitely many relevant residues d mod M, so the criterion is effective. The eta-product p-power-chain criterion follows by E_(dp^i)=E_d^(p^i) and the smallest nonzero combined exponent argument.

## 3. Mock-theta application

The source paper states
\[
f(q^8)+2q\omega(q)+2q^3\omega(-q^4)
=\frac{\varphi(q)\varphi(q^2)^2}{E_4(q)^2}.
\]
Only 2q omega(q) contributes in residue classes 1,2 mod 4. Using the published 4-dissection and the Jacobi-product expressions for phi and psi, canceling the integer factor 2 before reduction gives the exact integral identities
\[
\sum_{n\ge0}a(4n+1)X^n
=\frac{E_2(X)^9}{E_1(X)^6E_4(X)^2},
\qquad
\sum_{n\ge0}a(4n+2)X^n
=2\frac{E_2(X)^3E_4(X)^2}{E_1(X)^4}.
\]
For odd p, the first quotient has nonzero combined exponents (-6,9,-2) at the distinct p-free indices 1,2,4. For p=2, the p-power-chain collapse is E_1^(-6+18-8)=E_1^4. It is therefore transcendental at every prime. The second progression is transcendental at odd primes and vanishes modulo 2. If the full q omega(q) series were algebraic, its coefficient sequence and its arithmetic subsequence 4n+1 would be p-automatic, a contradiction. This proves the claimed all-prime transcendence and hence non-eventual-periodicity.

The nu parity conclusions also follow: the even subsequence of nu(-q), reindexed by X=q^2, is E_2(X)^3/E_1(X)^2, whose p=2 collapse is E_1^4; the odd subsequence reindexes to omega(X), transcendental because X omega(X) is the already-proved transcendental series. Arithmetic-subsequence closure then gives the whole-series conclusion. Sign changes on odd indices preserve algebraicity status.

## 4. Independent reproducibility checks and limits

- Reconstructed and compiled the exact committed EulerTrans63.lean source with Lean 4.36.0-rc2. All nine reported declarations kernel-check; printed dependencies are only propext, Quot.sound, and Classical.choice, with no sorryAx or other nonstandard axiom. This formalizes arithmetic/divisor-splitting sublemmas, not the analytic automatic-sequence or p-adic arguments.
- Re-ran check_euler_trans63.py with its fixed seed: 500 signed periodic exponent collapses, 100 exact zero-orbit identities, and 2,052 mock-theta coefficient comparisons passed. These are finite diagnostics, not the transcendence proof.
- I also checked the exact source conjecture and the KLM classification statement. The KLM theorem's hypotheses and its f1(0)=1 specialization are met. The source 4-dissection yields the displayed identities with the factor 2 canceled over the integers, not in characteristic 2.

The automatic classification, Christol theorem, Dirichlet theorem, p-adic formal-unit construction, and Watson/theta identities are invoked analytically rather than formalized end-to-end. The external Correia claim predates this work on the original Conjecture 1; priority for the stronger general periodic-exponent classification remains open. No original solution count is changed.
