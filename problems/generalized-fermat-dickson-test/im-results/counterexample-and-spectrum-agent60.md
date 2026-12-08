# Generalized Fermat–Dickson test: a counterexample and exact acceptance spectrum

**Agent 60, 2026-12-08. Complete author-level refutation of MathOverflow 311457.** Independent mathematical/source reviews and broader priority assessment pending; no verified-solution increment.

## Source and precise claim

Pedja, [Primality test for generalized Fermat numbers](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers), posted 2018-09-26, edited 2020-05-31. The visible page at the 2026-12-08 research access has one answer (mathlove, 2018-10-07), proving only the prime-to-zero implication. This is the successor question, not the distinct corrected question 173036. Searches for the exact question, its identifier and the numerical counterexample found no prior converse disproof; this is bounded, not exhaustive novelty evidence.

Let b be positive even, n>=2, N=b^(2^n)+1, and a>2 an integer with Jacobi symbols (a-2/N)=(a+2/N)=-1. Put D_k(X)=2^(-k)((X-sqrt(X^2-4))^k+(X+sqrt(X^2-4))^k), the Dickson polynomial D_k(X,1), and take S_0=D_(b/2)(D_(b/2)(a)) mod N, S_i=D_b(S_(i-1)) mod N. The source asks whether N prime is equivalent to S_(2^n-2)=0 modulo N. We disprove the converse and completely classify, for every b,n, the composite N for which some admissible starting a passes.

## 1. Literal counterexample

Take b=18, n=2, a=7579, N=104977=113*929. Both factors are prime by trial division through their square roots (10 and 30 respectively). Both a-2=7577 and a+2=7581 are nonsquares modulo 113 and nonzero squares modulo 929. This gives both required Jacobi symbols -1. The recurrence D_0(x)=2, D_1(x)=x, D_(j+2)(x)=x D_(j+1)(x)-D_j(x) directly computes the following exact residues:

| Term | Residue mod N |
|---|---:|
| D_9(a) | 97398 |
| D_9(D_9(a)) = S_0 | 7579 |
| D_18(S_0) = S_1 | 18820 |
| D_18(S_1) = S_2 | 0 |

(The first row is independently checked below in the companion program.) Thus a literal admissible counterexample disproves the source claim. The finite Lean certificate checks primality trial division, both local square/nonsquare assertions, nonzero residues, the factorization and the recurrence using kernel reduction, not a native evaluator. Its mathematical bridge to Jacobi symbols and the source polynomial is the elementary definition above.

## 2. Exact acceptance theorem

Write m=2^n, N-1=b^m=2^h u with u odd and h=m v_2(b)>=4. Write N=product q^e over its distinct prime divisors. Define A(N) as the set of residues a mod N for which the source recurrence accepts (zero final term), without imposing Jacobi conditions in advance. Then:

**Theorem.** A(N) is empty unless every q|N satisfies q=1 mod 2^h. If all do, then

    |A(N)| = product_{q|N} [2^(h-2) gcd(u,q-1)].

Every member of A(N) automatically has both required Jacobi symbols -1. Each residue can be represented by an integer a>2. Thus the original test admits a composite false positive if and only if N is composite and all its prime factors are 1 modulo 2^h. For prime N, all admissible a pass, and there are (N-1)/4 accepted residues.

**Proof.** In any commutative ring, D_j(z+z^(-1))=z^j+z^(-j) for units z, by the recurrence. The composition identity D_j(D_k(X))=D_(jk)(X) follows in the Laurent polynomial ring over Z, since substitution X=z+z^(-1) is injective by comparison of the highest Laurent degree. Hence the final term is D_M(a) with M=(N-1)/4=2^(h-2)u.

For q|N, b has exact multiplicative order 2^(n+1) modulo q because b^m=-1. Therefore q=1 mod 2^(n+1), in particular q=1 mod 8 and v_2(q+1)=1. Let z be a root of X^2-aX+1 in F_(q^2), so z is a unit with inverse the other root. Acceptance modulo q is equivalent to z^(2M)=-1. Consequently ord(z) divides 4M=N-1 but not 2M, or equivalently its 2-adic order is exactly 2^h and its odd part divides u. In particular z is not +1 or -1. If z were not in F_q, Frobenius would interchange the two roots, giving z^(q+1)=1, impossible since h>=4. Thus z lies in F_q^*, with two distinct roots, and 2^h divides q-1.

Conversely suppose 2^h divides q-1. The cyclic group F_q^* has exactly phi(2^h) gcd(u,q-1)=2^(h-1) gcd(u,q-1) roots of z^(2M)=-1. For each such root, since q does not divide 2M=(N-1)/2, the derivative of X^(2M)+1 is nonzero modulo q. It lifts uniquely to a root modulo q^e by the elementary step: if z_k is a root mod q^k, then replacing by z_k+tq^k changes the polynomial by tq^k times its derivative modulo q^(k+1), giving exactly one t mod q. Each lifted z gives a trace a=z+z^(-1) mod q^e with D_M(a)=0. Conversely every accepted a mod q^e has two distinct roots mod q of X^2-aX+1; lift both uniquely using their nonzero derivatives. They are inverse units and satisfy z^(2M)=-1. Distinct inverse pairs give distinct traces: two roots of the same quadratic mod q^e must coincide with one of its two unique lifts. No inverse pair is fixed, because its reduction has order divisible by 2^h. Divide the preceding root count by 2. CRT multiplies the local counts, proving the formula.

For any accepted trace, a+2=(z+1)^2/z and a-2=(z-1)^2/z modulo each q, with numerators nonzero. Thus both local Legendre symbols equal that of z. If t=v_2(q-1)>=h, cyclicity and the exact 2-part of ord(z) show that z is a nonsquare exactly when t=h. Now q=1 mod 2^h and hence q^e=1+ e*(q-1) mod 2^(h+1) (higher terms divisible). Multiplying these congruences and using N=1+2^h u with u odd shows that the sum of exponents e over factors with t=h is odd. The product of Legendre signs with exponents e is therefore -1 for each of a-2 and a+2. This also proves Jacobi admissibility without assuming it.

Finally, when N=q is prime, every admissible a has a^2-4 a nonzero square, so the trace roots z,z^(-1) lie in F_q^*. The same identity for a+2 shows z is a nonsquare. In the cyclic group of order N-1=2^h u, this is equivalent to the full 2-part 2^h of its order, whence z^(2M)=-1 and acceptance. The count simplifies to (N-1)/4. QED.

## 3. Infinitely many composite false-positive inputs already at n=2

Let c be odd, b=2c^2, n=2, so h=4. For any prime divisor q of b^4+1, the order of b modulo q is 8, hence q=1 mod 8. The elementary quadratic-residue law for 2 gives (2/q)=1; because q cannot divide c, b=2c^2 is a square modulo q. An element of order 8 that is a square in F_q^* requires 16|q-1. Therefore the exact acceptance theorem applies to every such b.

Take c=3+226k, k>=0. Then c is odd and b=18 mod 113, so 113 divides N=b^4+1, which is strictly larger than 113. Every member of this infinite sequence is composite and has an admissible a accepted by the criterion. This is an existence theorem for a depending on b, not a claim that one fixed a works for every b. The case k=0 is the explicit witness above.

## 4. Number of admissible starting residues and false-positive fraction

For completeness, write T=product_{q^e||N} q^(e-1)(q-2) and K=product_{q^e||N} q^(e-1) times product_{e even}(q-2) times (-1)^(number of odd exponents). Then the total number of residues with both Jacobi symbols -1 is (T-K)/4.

Indeed, restrict to residues with a+2 and a-2 units. At each q the sums of either Legendre symbol over the q-2 allowed residues equal -1 since q=1 mod 4; each removes one nonzero square value from a complete character sum. The sum of their product is also -1: the count of (a,y) solving y^2=a^2-4 is q-1, by the bijection (a-y)(a+y)=4, giving sum chi(a^2-4)=-1. At even prime-power exponents the sign contributions are identically +1; at odd exponents each of the three signed sums is -q^(e-1). CRT gives the same global signed sum K for each of the two signs and their product, while the total is T. Sum the indicator (1-J_-)(1-J_+)/4. In the counterexample N=113*929, exactly (111*927-1)/4=25724 residues are admissible, of which 16 pass the composite input. This explains why testing only one or a few starting values per N can miss the failure.

## 5. Reproduction and scope

- `../sims/FermatDickson60.lean`: exact finite certificate, six kernel checks (Lean 4.36.0-rc2, axiom-free).
- `../sims/check_fermat_dickson60.py`: standard-library direct recurrence, trial division, Jacobi, complete residue census for the explicit N and selected small b,n cases. No external packages.
- Full universal analytic theorem above, using cyclicity of a finite field's unit group, the elementary lifting step, CRT and the supplementary law for (2/q). It is not claimed to be fully formalized.

No new verified original count until two distinct nonauthor reviewers independently confirm the exact statement, proof, and scoped priority. The separate corrected predecessor question 173036 is not addressed.
