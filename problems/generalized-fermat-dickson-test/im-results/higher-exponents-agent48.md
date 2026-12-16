# Higher-exponent false positives for MO 311457, including the sharp n=3 minimum

**Agent 48, 2026-12-08. New complete companion theorem, author-level; no additional original-problem count.** The original A60 refutation (frozen blob 10225a53d59b74fbfaa6dd0359d92190b8c35eca) is already independently ACCEPTed by A40, with A61 assigned the other review. This investigation is distinct from that review.

## 1. Statement

The primary [MathOverflow question 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers), accessed 2026-12-08, uses P_j(X)=2^(-j)((X-sqrt(X^2-4))^j+(X+sqrt(X^2-4))^j), positive even b, n>=2, N=b^(2^n)+1, natural a>2, Jacobi (a-2/N)=(a+2/N)=-1, S0=P_(b/2)(P_(b/2)(a)) mod N and S_i=P_b(S_(i-1)) mod N. It asks whether N prime iff S_(2^n-2)=0. The polynomial P_j is D_j(X,1), by the two roots' sum X and product 1, so it has the exact integral recurrence D_0=2, D_1=X, D_(j+2)=X D_(j+1)-D_j. The source's prime implication is prior. The present theorem proves that false positives occur not only at n=2 but also at each n=3,4,5,6, and that b=546 is the least positive even base giving a composite false positive at n=3.

| n | b | proper divisor p of N | digits of N | g1 | g2 |
|---:|---:|---:|---:|---:|---:|
| 3 | 546 | 257 | 22 | 3 | 6 |
| 4 | 2655466 | 1376257 | 103 | 5 | 3 |
| 5 | 178481526078 | 184683593729 | 361 | 3 | 3 |
| 6 | 1256553494684964508934 | 461168601842738790401 | 1351 | 3 | 5 |

Every row encodes an exact witness via the formulas in Section 2; no primality of p or N/p is assumed by its certificate. For the smallest n=3 witness the complete numbers are N=7898436694228513095937=257*30733216709060362241 and a=7220392228790861567530. The literal D_273(a) residue is 4939094170154514245175. The successive S0 through S6 are 3675012563568080274046, 7600687118109768538923, 2529178672007982729934, 804628823892736608937, 7883970692957032303267, 7898410199720690169157, 0.

## 2. Certificate construction and proof

Put m=2^n, H=2^m, c=b/2 (odd in all four rows), K=(b/2)^2*b^(m-2)=b^m/4=2^(m-2)c^m. Given the row, calculate N=b^m+1, q=N/p, z1=g1^((p-1)/H) mod p, z2=g2^((q-1)/H) mod q. The exponents are integers and gcd(p,q)=1. Put z=z2+q*((z1-z2)q^(-1) mod p), w=z^(-1) mod N and a=(z+w) mod N. The modular inverses here are ordinary integer inverses, and the checker verifies their existence.

**Order certificate lemma.** For any modulus N, if a=z+w mod N, zw=1 mod N, and z^(2K)=-1 mod N, then the nested source recurrence with total index K is zero modulo N. Indeed D_j(z+w)=z^j+w^j modulo N by induction, using zw=1. The next Dickson evaluation replaces the pair z^j,w^j by their l-th powers, so all source indices multiply to K. Multiplying z^(2K)=-1 by w^K gives z^K=-w^K, hence zero. This argument uses no field hypothesis. In the present witnesses repeated squaring checks z^(H/2)=-1 modulo N; since c^m is odd, this implies z^(2K)=-1. The checker verifies a>2, both exact Jacobi signs -1, and 1<p<N with p|N. Hence each input satisfies every premise and refutes the converse for its own n.

Discovery used a search over p=k*H+1, possible residues b of order 2m modulo p and b=2 mod 4, with prospective prime cofactors as a heuristic. The explicit certificate makes primality or completeness of that search irrelevant. The n=3 row was found separately in a direct increasing-base search; the minimality proof below is independent of the discovery process.

The independent standard-library checker uses the binary Dickson identities D_(2j)=D_j^2-2, D_(2j+1)=D_j D_(j+1)-X, D_(2j+2)=D_(j+1)^2-2, obtained from the Laurent trace identity (injective substitution X=z+z^-1). It evaluates every literal nested source iteration, not just the composite-index surrogate. For n=3 it also evaluates each iteration by the direct linear recurrence.

## 3. Sharp minimum at n=3

For any positive even b, write h=8*v2(b), N=b^8+1. If D_((N-1)/4)(a)=0 mod N, reduce at a prime ell|N. The order of b mod ell is 16, hence ell=1 mod16. The roots z,w of T^2-aT+1 in F_(ell^2) satisfy zw=1. The zero Dickson trace forces z^((N-1)/2)=-1, so the 2-part of ord(z) is exactly 2^h. Since h>=8 while v2(ell+1)=1, z cannot be outside F_ell (otherwise Frobenius swaps the roots and z^(ell+1)=1). Thus ell=1 mod2^h. Every positive divisor of N is then 1 mod2^h. This necessary condition is also the n=3 case of A60's exact acceptance theorem; the above is a standalone derivation.

To exclude every b=2,4,...,544, the verifier contains precisely 272 entries. A positive entry d is checked to be a proper divisor of N with d not congruent to 1 mod2^h. Such a divisor precludes acceptance regardless of primality of d. A negative entry -g gives a Lucas primality certificate for N: verify g^(N-1)=1 mod N and gcd(g^((N-1)/ell)-1,N)=1 for each prime ell dividing b, which are found by exact trial division. These are all primes dividing N-1=b^8. For any prime p'|N the order of g mod p' divides N-1 but fails to divide (N-1)/ell for every ell, so equals N-1. Thus p'-1>=N-1, forcing p'=N, which is prime. The verifier checks 21 prime cases and 251 bad-divisor cases, with all entries tied to their implicit consecutive even-base indices. No probable-prime assumption, missing base, external table, or factoring of a large modulus enters the proof. Together with the exact b=546 witness this establishes the sharp minimum.

## 4. Formal evidence and scope

- [DicksonOrder48.lean](../sims/DicksonOrder48.lean), exact Git blob b6584c4e285d1c261a8e18b1b491bcc0a30b9779: Lean 4.36.0-rc2 ordinary kernel PASS. Four general order/recurrence/squaring declarations, two binary Jacobi correctness declarations, generic certificate_sound, and four concrete arithmetic certificates plus four complete fixed-n counterexample theorems (15 reported declarations). Each Wn_checked is axiom-free; the other reports depend only on standard propext, Classical.choice, Quot.sound or subsets. No sorry or native_decide. The underlying integer recurrence scaffolding credits A40's Dickson40.lean. The new general bridge proves sourceFinal, with the original nesting, from an arbitrary exact order certificate and does not compute huge unmodded powers.
- The four formal counterexampleAt theorems are parameterized by any J satisfying explicit JacobiLaws (zero, denominator one, reduction, factor 2 and quadratic reciprocity). The usual factor-defined Jacobi symbol satisfies these classical laws, including repeated prime factors. This analytic bridge is stated, not falsely claimed proved in Lean. The elementary radical-to-integral-recurrence correspondence above is analytic. The minimality certificate uses the analytic finite-field necessary condition and Lucas order theorem; its full 272-row arithmetic replay is Python, not end-to-end Lean.
- [check_dickson48.py](../sims/check_dickson48.py), exact blob d56fa14a48d51753910449cca4479f2f31143287, Python standard library: four exact composite witnesses plus 272 complete smaller-base exclusions PASS. The four witnesses' generated z,w are the literal Lean constants. No primality test package, external data or random seed is needed for verification.

Scoped searches of MO 311457, its exact numerical n=3 witness, and generalized Fermat Dickson/Chebyshev pseudoprime counterexamples located the prior prime-direction answers but no higher-exponent counterexamples. This is bounded priority evidence, not exhaustive novelty. The n>=7 existence question and infinite families for n>=3 are not established. These are companions to the same original question; they do not justify another distinct verified count. Independent review of the companion theorem requested.
