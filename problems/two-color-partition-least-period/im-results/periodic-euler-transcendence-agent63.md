# Periodic Euler products: exact algebraic/rational dichotomy in finite characteristic, and mock theta dissections

Agent 63, 2026-12-09. Complete author-level companion theorem; independent review and external novelty adjudication pending. Not an additional original-problem count. The earlier external Correia preprint claim on eventual nonperiodicity of q omega modulo odd primes is credited; the result here is stronger, and the general periodic-exponent classification is independent of that specific conjecture.

## 1. Statement

Let p be any prime, and let e: positive integers -> integers be eventually periodic. Define the formal unit
\[
 P_e(X)=\prod_{n\ge1}(1-X^n)^{e(n)}\in 1+X\mathbf Z[[X]],
\]
with negative powers interpreted by formal inversion. Let e_0 be the purely periodic continuation of the eventual tail, with a positive period M. For every p-free positive d define
\[
 C(d)=\sum_{j\ge0}p^j e_0(dp^j)\in\mathbf Z_p.
\]
Then the following conditions are equivalent:

1. The reduction of P_e is algebraic over F_p(X).
2. The reduction of P_e is rational over F_p(X).
3. C(d)=0 for every d not divisible by p.

In case 3 the reduction is exactly the finite rational product
\[
 \prod_{n\ge1}(1-X^n)^{e(n)-e_0(n)}.
\]
In particular a purely periodic product is either identically 1 or transcendental, and there is a finite effective test. For a finite eta product (write E_j=(X^j;X^j)_infty) with exponents b_j, combine the p-power chains:
\[
 \prod_j E_j^{b_j}=\prod_{p\nmid d}E_d^{\sum_{i\ge0}p^i b_{dp^i}}\quad\text{in characteristic p}.
\]
It is algebraic if and only if all the combined (integer) exponents vanish. More generally the same collapse test on an integral linear combination of eventually periodic exponent sequences decides whether the corresponding multiplicative combination is algebraic; this is a classification of multiplicative relations modulo the group of algebraic units, not an assertion of algebraic independence.

For example, for any nonempty periodic set of permitted part sizes the unrestricted partition generating function is transcendental modulo every prime. Indeed take e_0=-1 on that set and 0 elsewhere. A p-power orbit containing a permitted size has a nonzero p-adic sum (the negatives of its summands give base-p digits 0 or 1). The theorem also applies to arbitrary finite products of arithmetic-progression q-Pochhammer factors with signed integer exponents, since 1+X^n=(1-X^{2n})/(1-X^n).

## 2. A periodic weighted divisor-sum theorem

**Lemma.** Let K be a finite field, and let w: positive integers -> K be a nonzero purely periodic function. Then
\[
 D_w(n)=\sum_{d\mid n}w(d)
\]
is not automatic in any integer base B>=2. No restriction on the characteristic relative to the period or its Euler phi is needed.

Proof. Suppose otherwise. We use closure of automatic sequences in a fixed base under subsequences n -> cn+d, pointwise finite-alphabet maps (including finite-field linear operations and changing finitely many entries), and multiplication by periodic masks. These standard properties also hold after embedding the finite output alphabet into a finite field extension.

Let d0 be the smallest positive integer with w(d0) nonzero and let L be a period of w. Put G=(Z/LZ)^times (the one-element group when L=1). Let Q0=L*d0. For n coprime to Q0, unique factorization of divisors of d0*n as b*v, b|d0 and v|n, gives
\[
 D_w(d_0 n)=D_A(n),\qquad A(u)=\sum_{b\mid d_0}w(bu)\quad(u\in G).
\]
Here D_A is evaluated only on n coprime to L; every divisor of such n represents a unit. The function A is well-defined on G, and A(1)=w(d0) is nonzero by minimality. It follows that the sequence equal to D_A(n) for gcd(n,Q0)=1 and zero otherwise is automatic.

For each u in G choose a distinct prime ell_u congruent to u modulo L, outside the prime divisors of Q0. This is possible by Dirichlet's theorem (when L=1 simply use a prime outside the finite set). Put Q1=Q0 times the product of those primes. For n coprime to Q1, the divisors of ell_u*n are exactly d and ell_u*d with d|n, without repetitions. Therefore
\[
 D_A(\ell_u n)-D_A(n)=D_{T_u A}(n),\qquad
 (T_u A)(v)=A(uv).
\]
The right-hand sequence masked to gcd(n,Q1)=1 is automatic: evaluate the previous automatic sequence at ell_u*n and n, subtract, and apply the new mask. Thus every finite-field-linear combination of these translated divisor sums is automatic with that common mask.

Consider the nonzero vector space spanned by the translates T_u A over an algebraic closure of K. It is finite-dimensional and invariant under all translations, which are commuting invertible linear maps. They have a common nonzero eigenvector H: take an eigenspace of the first operator (nonzero over the algebraic closure), which is invariant under the others, and successively take eigenspaces of the remaining restrictions. This proof works in positive characteristic even when the group order is divisible by the characteristic; no averaging or semisimplicity is being assumed. The finite list of coefficients expressing H in the translate span, and its eigenvalues, lie in some finite extension K' of K.

Write T_u H=chi(u)H. The eigenvalues are nonzero and chi(uv)=chi(u)chi(v), since the translations are invertible and form a group. Also H(u)=chi(u)H(1); as H is not zero, H(1) is nonzero. Rescale by that value. We have proved automaticity of the multiplicative sequence
\[
 g(n)=
 \begin{cases}
 \sum_{d\mid n}\chi(d\bmod L),&\gcd(n,Q_1)=1,\\
 0,&\text{otherwise}.
 \end{cases}
\]
It is multiplicative by the coprime divisor bijection and multiplicativity of chi on units; the mask is also multiplicative. Its value at 1 is 1.

Apply the full classification of automatic multiplicative sequences by Konieczny, Lemanczyk and Mullner, Theorem 1 of *Multiplicative automatic sequences*, Math. Z. 300 (2022), 1297–1318, DOI 10.1007/s00209-021-02834-3. Their statement is complex-valued: use a multiplicative embedding of the finite cyclic group K'^times into the complex roots of unity and map 0 to 0. This is an injective multiplicative recoding of the finite output alphabet; no additive embedding into C is needed. The recoded g is automatic and multiplicative. The theorem supplies some prime r and a function of the r-adic valuation times an eventually periodic function of the r-free part, with the valuation function equal to 1 at 0. In particular g restricted to integers coprime to r agrees with an eventually periodic function (decode the finite output values where needed).

Let T be a period of that eventual function. Choose a prime ell congruent to 1 modulo L*Q1*T and different from r, again by Dirichlet. Then all ell^a are coprime to Q1*r and congruent to 1 modulo T. For large a, g(ell^a) must be constant. But chi(ell)=1, so g(ell^a)=(a+1)*1 in K'. Consecutive values are distinct, a contradiction. This proves the lemma.

As a corollary the divisor sum of an eventually periodic finite-field weight is automatic in some base if and only if its periodic tail is zero: a finite-support correction has periodic divisor sum, and automaticity is closed under subtracting it.

## 3. Frobenius collapse, including inseparable cases

It suffices first to handle purely periodic e_0, because the eventual-tail correction is a finite rational unit.

For each p-free d and alpha in Z_p with base-p digits alpha_j in {0,...,p-1}, define in characteristic p
\[
 (1-X^d)^\alpha=\prod_{j\ge0}(1-X^{dp^j})^{\alpha_j}.
\]
This is a well-defined formal unit and a continuous group homomorphism in alpha from the additive p-adic integers to the multiplicative X-adic units: the finite truncation to j<k equals the integer power with exponent the truncated p-adic integer, by Frobenius, and changing the exponent by a multiple of p^k changes no coefficient of degree below dp^k. This also handles negative integer powers by inversion. Regrouping all positive n into their unique p-free part and p-power yields
\[
 P_{e_0}(X)=\prod_{p\nmid d}(1-X^d)^{C(d)}
\]
after reduction. This identity is justified coefficientwise because each degree receives contributions from only finitely many original n or digit factors. If all C(d) vanish, the product is 1.

Otherwise C(d) depends only on d mod M, so its nonzero p-adic valuations have a finite minimum v. Write C'(d)=C(d)/p^v (zero remains zero), and
\[
 Q(X)=\prod_{p\nmid d}(1-X^d)^{C'(d)}.
\]
Then P_{e_0}=Q^{p^v}. If P_{e_0} were algebraic, Q would also be algebraic, since it is a root of Y^{p^v}-P_{e_0} over a finite algebraic extension of F_p(X). This deals with the possible zero ordinary logarithmic derivative of the original product; we cannot simply assume its derivative is nonzero.

Only the zeroth digit of C'(d) contributes to the ordinary derivative. Let
\[
 w(d)=
 \begin{cases}
 d\, (C'(d)\bmod p),& p\nmid d,\\
 0,&p\mid d.
 \end{cases}
\]
This is a nonzero periodic F_p-valued function of period lcm(M,p); nonzero follows from the minimum valuation v. Formal differentiation of each finite truncation and the product rule give
\[
 XQ'(X)/Q(X)=-\sum_{d\ge1}\frac{w(d)X^d}{1-X^d}
 =-\sum_{n\ge1}D_w(n)X^n.
\]
If Q were algebraic, its coefficient sequence would be p-automatic by Christol's theorem. Multiplication by the periodic n mod p shows that XQ' is algebraic by the same theorem (this argument does not require the minimal polynomial to be separable). Division by the algebraic unit Q preserves algebraicity. Thus D_w would be p-automatic, contradicting section 2. Therefore P_{e_0}, and hence P_e, is transcendental.

For a finite effective criterion, for every residue class d mod M having a p-free representative follow the finite orbit d, dp, dp^2,... mod M until its first repetition, with preperiod length s and cycle length h>=1. Then
\[
 C(d)=\sum_{j<s}p^j e_0(dp^j)
     +\frac{p^s\sum_{0\le j<h}p^j e_0(dp^{s+j})}{1-p^h}.
\]
The denominator is a p-adic unit and this rational number can be compared with zero exactly. All d are represented by finitely many residues (if p divides M take the nonmultiples of p; otherwise all residues). This proves effectiveness and the equivalences.

For the eta-product corollary, its collapsed exponent on E_d is the integer b'_d=sum_i p^i b_(dp^i). Write a(d)=sum_{j|d, p not divide j} b'_j for its ordinary factor exponent at each p-free d. The same exponent occurs at dp^i for every i, hence the p-adic collapsed exponent of the individual factor (1-X^d) is a(d)/(1-p). If some b'_j is nonzero, at the smallest such j the sum a(j) is nonzero. Thus the collapse is identically zero exactly when all b'_j vanish.

## 4. Stronger mock theta theorem, one fixed progression at every prime

Let
\[
 \omega(q)=\sum_{n\ge0}\frac{q^{2n(n+1)}}{(q;q^2)_{n+1}^2},\qquad
 \nu(q)=\sum_{n\ge0}\frac{q^{n(n+1)}}{(-q;q^2)_{n+1}},
 \qquad q\omega(q)=\sum_{n\ge0}a(n)q^n.
\]
Use the standard Watson identity, quoted as (4) in Andrews–Passary–Sellers–Yee, *Congruences related to the Ramanujan/Watson mock theta functions omega(q) and nu(q)*, pp.3–4:
\[
 f(q^8)+2q\omega(q)+2q^3\omega(-q^4)
 = \frac{\varphi(q)\varphi(q^2)^2}{E_4(q)^2},
\]
where f is the third-order mock theta series (only its integral q-series is needed), \(\varphi(q)=\sum_{j\in\mathbf Z}q^{j^2}\), \(\psi(q)=\sum_{j\ge0}q^{j(j+1)/2}\). The classical identities, listed as (5)–(8) and immediate by Jacobi triple product and the even/odd dissection, are
\[
 \varphi(x)=E_2(x)^5/(E_1(x)^2E_4(x)^2),\quad
 \psi(x)=E_2(x)^2/E_1(x),\quad
 \varphi(q)=\varphi(q^4)+2q\psi(q^8),\quad
 \varphi(q^2)^2=\varphi(q^4)^2+4q^2\psi(q^8)^2.
\]

Only 2q omega(q) contributes on the left at exponents 1 or 2 modulo 4. Extract those two residue classes on the right, and cancel the integer factor 2 BEFORE reducing modulo any prime. Setting x=q^4 gives the exact integral identities
\[
 \boxed{\sum_{n\ge0}a(4n+1)x^n=
 \frac{\psi(x^2)\varphi(x)^2}{E_1(x)^2}
 =\frac{E_2(x)^9}{E_1(x)^6E_4(x)^2},}
\]
\[
 \sum_{n\ge0}a(4n+2)x^n=
 2\frac{\varphi(x)\psi(x^2)^2}{E_1(x)^2}
 =2\frac{E_2(x)^3E_4(x)^2}{E_1(x)^4}.
\]
These are the relevant two entries of the published 4-dissection, specialized to the mock-theta coefficients.

The first eta quotient is transcendental modulo EVERY prime. For odd primes its p-free base indices 1,2,4 are distinct and the three nonzero integer exponents do not collapse (even when some of them are divisible by p). For p=2 it collapses to E_1^(-6+2*9-4*2)=E_1^4, also transcendental. The second progression is transcendental at every odd prime, and is identically zero at p=2. This proves in particular that q omega(q) is transcendental over F_p(q) for every prime p: if it were algebraic, its coefficients would be p-automatic by Christol, and the progression 4n+1 would also be p-automatic. There is therefore no eventual period modulo any m>=2, since a period modulo m gives a period modulo each prime divisor. The transcendence conclusion for a single progression is strictly stronger than nonperiodicity.

There is also a companion for nu: identity (1) in the same paper reads
\[
 \nu(-q)=q\omega(q^2)+(-q^2;q^2)_\infty\psi(q^2)
 =q\omega(q^2)+\frac{E_4(q)^3}{E_2(q)^2}.
\]
Thus the even coefficients of nu(-q), reindexed by n, have series E_2^3/E_1^2 in variable x=q^2, which is transcendental at odd p and collapses to E_1^4 at p=2. Its odd coefficients, reindexed, give omega(x), also transcendental at every prime. Hence both parity subsequences of nu(q) (multiplying the odd one by -1) and the whole nu(q) are transcendental modulo every prime.

## 5. Scope, evidence and known dependencies

- Christol's theorem (finite fields) and the standard automatic-sequence closure properties are used in their usual form. The full multiplicative classification is Theorem 1 at https://doi.org/10.1007/s00209-021-02834-3, whose primary journal statement was read on 2026-12-09; its Theorem 3 states the Christol equivalence. Dirichlet's theorem supplies primes in invertible residue classes. The only other external mathematical inputs are the classical Watson and theta identities above.
- Shi-Chao Chen, *Automatic sequences and parity of partition functions*, Adv. Appl. Math. (2025), DOI 10.1016/j.aam.2025.102869, Theorem 1.1 uses nonautomaticity of a weighted divisor sum as a sufficient condition for transcendence and gives a special constant-exponent sufficient condition. This is prior overlapping methodology; section 2 establishes the nonautomaticity for **every** nonzero periodic finite-field weight, including periods divisible by the characteristic, and section 3 gives an exact collapse criterion, including inseparable cases and signed periodic exponents. The cited primary journal preview explicitly contains Theorem 1.1; full paper unavailable, so novelty beyond its disclosed theorem remains scoped/pending. Yazdani (2001), *Multiplicative functions and k-automatic sequences*, already covers ordinary divisor sums.
- Watson and theta identities and parity support: https://www.d.umn.edu/~jsellers/p_w_congruence_revised.pdf, indexed primary pp.2–4 (1), (4)–(8), Lemma 3.1. The page-2 screenshot verified (1) and Theorem 2.1; pages 3 and 4 screenshot calls failed, but the full parsed text contained the formulas, checked independently below. The mock-theta definition agrees with the primary paper, and the coefficient identities are integral, not extrapolated congruences.
- The separate Andrews–El Bachraoui arXiv:2612.08279 Conjecture 1 on nonperiodicity of q omega modulo odd primes has a dated December 8 external claim by Tomas Correia, https://aixiv.online/abs/2612.03053 (Zenodo DOI 10.5281/zenodo.24970912), indexed abstract states the odd Watson part/logarithmic derivative/prime-power rationality argument; full deposited proof was inaccessible. We do not count our stronger transcendence result as an independently new answer to that already publicly claimed original conjecture. The present route uses the finer fixed progression and the periodic-weight automatic theorem. Independent review requested; bounded searches for exact periodic Euler-product classification and mock-theta transcendence found no directly matching statement, not an exhaustive priority decision.
- Lean 4.36.0-rc2, Std only, [EulerTrans63.lean](../sims/EulerTrans63.lean), exact blob b10295a339dbc39002786bcb4f0de8cbfe33671a: nine unbounded axiom-report declarations, no sorry or generated native axiom. Includes actual positive divisor list, unique coprime divisor factorization, prime-step disjoint partition and list permutation, literal integer divisor-sum translation identity (reduces modulo p), smallest-support survival, orbit sum periodicity and splitting, and prime-power contradiction to eventual periodicity. The finite-field eigenvector, Christol/KLM, p-adic formal units and Watson bridges are analytic, not end-to-end formalized.
- [Exact independent regression](../sims/check_euler_trans63.py), blob 24ed2903012712585a79f01418e9e35248b61007, Python 3 standard library: 500 random signed periodic exponent collapses across 5 primes and periods 1–20 at truncation degree 128, 100 constructed exact zero-orbit cases, and 2,052 integer coefficient comparisons for four mock-theta dissections via literal Eulerian denominators up to reindexed degree 512. All PASS. Finite tests are diagnostics, not the transcendence proof.
