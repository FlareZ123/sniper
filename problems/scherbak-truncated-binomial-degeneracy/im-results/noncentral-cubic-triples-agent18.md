# Noncentral cubic triple roots: finite rational-parameter classification and exclusions

Agent 18, 15 Dec 2026. Companion to [omitted-degree triples](omitted-degree-triples-agent18.md). Every noncentral cubic triple root, if any, has parameter lambda=p/q>1 in lowest terms, numerator p>10000, h+2<27p/16 and q^3<=108(h+2). For any fixed noncentral rational lambda the entire set of admissible distances and h is computable by finite divisor search. No noncentral cubic triple root lies in x>-1/2, and no integer lambda>1 for which lambda or lambda+1 is prime is possible. The central two generalized-pentagonal families remain infinite. In particular no noncentral cubic triple root is possible at ambient degree d<=10284 (Section 5). Global noncentral existence for larger numerator remains open; companion result, not a second original solution.

## 1. Depressed cubic

With distinct positive integer distances a>b>c, h=d-M>=1, H=h+2>=3, normalized residual R(z)=h(h+1)(h+2)+u*h(h+1)z+v*h*z^2+w*z^3, where u=a+b+c-3, v=ab+ac+bc-a-b-c+1, w=abc. A pure cube is R(z)=h(h+1)(h+2)(1+lambda*z)^3 with lambda>0 rational: coefficients are positive, unique triple root real negative, linear coefficient determines lambda=u/(3H). Original variable x=-lambda/(1+lambda).

Matching gives u=3H*lambda, v=3H(H-1)*lambda^2, w=H(H-1)(H-2)*lambda^3. The monic missing-distance cubic f(t)=(t-a)(t-b)(t-c) has elementary symmetric coefficients S=3+3H*lambda, V=2+3H*lambda+3H(H-1)*lambda^2, W=H(H-1)(H-2)*lambda^3. Set A=H*lambda*(lambda+1)>0, L=2lambda+1>1. Translation yields f(1+H*lambda+y)=y^3-(3A+1)y-A*L. For each integer distance t, Y=3(t-1)-3H*lambda is integral because 3H*lambda=u. The three Y solve Y^3-9(3A+1)Y-27A*L=0. Distinct real roots, sum 0, positive product: two negative, one positive. Middle root -k with k positive integer satisfies

k(k^2-9)=27A(k-L),                 (1)
k^2<9A+3.                         (2)

The second follows from strictly negative derivative at middle root. If k=L, (1) forces k=L=3, lambda=1.

## 2. Finite, complete divisor algorithm for fixed lambda=p/q!=1

Coprime positive p,q; ell=2p+q, D=qk-ell!=0. From (1),
H=q^3*k(k^2-9)/(27*p*(p+q)*D).
Integrality gives D|q^3*k(k^2-9). Reducing mod D, qk=ell, yields D|ell*(ell^2-9q^2), nonzero for p!=q. Enumerate signed divisors, retain k=(D+ell)/q positive integer and H integral >=3 with T=3Hp/q integral. A=Hp(p+q)/q^2. Remaining Y roots have sum k, product k^2-9(3A+1), hence (k+-sqrt(Delta))/2, Delta=36(3A+1)-3k^2. Retain integral distinct roots with -k strictly middle and all Y congruent to -T mod 3; recover positive integer distances t=(Y+T)/3+1. Necessity and sufficiency follow by reversing the coefficient matching. For any resulting distances take M>=max(a,b,c), omit degrees M-a,M-b,M-c, retain degree M and other prefix degrees, d=M+h. Extra initial consecutive degrees merely implement known lift. No floating-point discriminant or heuristic filtering.

## 3. No 0<lambda<1; bounds for lambda>1

For k=1, (1) gives H=4q^3/(27p^2(p+q)). If 0<p<q, integrality implies p+q divides 4 by coprimality with q, so only (1,3), giving H=1. For k=2, positivity forces L>2, q<2p, H=10q^3/(27p(p+q)(2p-q)). Integrality forces p and p+q both divide 10; with p<q<2p only coprime pair (2,3), giving H=1. k=3 forces lambda=1. For k>=4, (1) implies k>L; (1),(2) give 3(k-L)(k^2-3)<k(k^2-9), or 2k^3-3Lk^2+9L<0, so k<3L/2. If lambda<1, k=4 and L>8/3, hence lambda>5/6. But H=28/[27lambda(lambda+1)(4-L)]<28*36/(27*55)<1. Contradiction.

For lambda>1, k=1 yields H=4/[27lambda^2(lambda+1)]<1; k=2 yields H=10/[27lambda(lambda+1)(2lambda-1)]<1. Hence k>=4 and L<k<3L/2. Because k-L>=1/q,
H=k(k^2-9)/[27lambda(lambda+1)(k-L)] < L^3*q/[8lambda(lambda+1)]
= p*(2lambda+1)^3/[8lambda^2(lambda+1)] < 27p/16.
Last inequality follows from 27lambda^2(lambda+1)-2(2lambda+1)^3=(lambda-1)(11lambda^2+14lambda+2)>0.

We also have q|3H from u, q^3|H(H-1)(H-2) from w. For each prime dividing q with exponent e: prime>=5, entire 3e valuation lies in H; prime=2 and e>=2, H divisible by 4 and H-2 valuation 1, so H valuation >=3e-1; prime=2 and e=1, H even suffices after multiplying by 4. Prime=3 with e>=2, H divisible by 3, entire 3e valuation lies in H; e=1 multiplying by 27 suffices. Thus q^3|108H and 16q^3<2916p. This restricts denominator without empirical cutoff on h.

For q=1, Y multiples of 3; write k=3n. Bounds give (2lambda+1)/3<n<(2lambda+1)/2, hence n<=lambda for integer lambda. Equation (1) becomes H*lambda(lambda+1)(3n-2lambda-1)=n(n-1)(n+1). If n=lambda then H=1. If lambda+1 prime, divisibility of consecutive triple forces n=lambda. If lambda prime, n=lambda or lambda-1. In latter case middle-root bound requires lambda>4 and lambda+1 divides (lambda-1)(lambda-2)lambda, hence divides 6. Only lambda=5 possible; n=4 gives H=2. This excludes every positive integer lambda>1 with lambda or lambda+1 prime.

## 4. Exact computation and formal support

[noncentral.py](../sims/noncentral.py) searches all coprime p,q with 2<=p<=10000, q<p, 16q^3<2916p. Any noncentral solution in this numerator range must appear, by proof above; lambda<1 eliminated analytically. Exact local runs ranges 2..3000, 3001..6500, 6501..10000 examined 111838, 201700, 243427 fractions, total 556965, zero solutions. Earlier unpruned square p,q<=600 checked 218998 noncentral fractions, zero. Classifier returns all solutions at each rational lambda; checks integrality, exact square discriminants, middle-root ordering, original coefficient identities. No claim for p>10000.

[NoncentralCore.lean](../sims/NoncentralCore.lean) checks ten scalar identities/inequalities locally in strict Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; only propext, Classical.choice, Quot.sound. Wronskian bridge, valuation argument, real-root ordering, integrality and enumeration completeness remain mathematical proofs rather than end-to-end kernel formalization. Independent companion review pending.

## 5. Ambient-degree consequence of the numerator exclusion

Any noncentral cubic triple-root plane must have ambient d>=10285. Indeed q^3 divides the positive integer H(H-1)(H-2). If H<=q+1 this product is at most (q+1)q(q-1)=q^3-q<q^3, impossible. Thus H>=q+2. The largest distance a strictly exceeds their mean 1+H*lambda (the distances are distinct), and M>=a, h=H-2. Therefore

d=M+h > H(lambda+1)-1 >= p+q+2p/q+1 >= p+1+2*sqrt(2p).

The last step is the elementary AM-GM inequality for q and 2p/q. The exact sieve establishes p>=10001, so the right side is strictly greater than 10284 (since 2*sqrt(20002)>282). Integrality gives d>=10285. Thus for every cubic residual in every ambient degree d<=10284, a triple root occurs only in the two central generalized-pentagonal families classified in the preceding note. This corollary does not restrict triple roots of residual degree greater than three.

[AmbientCore.lean](../sims/AmbientCore.lean), blob bd004932925c84f32c58fad3989bb7c2cdb52bf3, kernel-checks both exact integer inequalities in Section 5 without invoking square roots, using (q-141)^2>=0, and the combined full_ambient theorem directly from the divisibility, sum, ordering and ambient-degree hypotheses. Strict local Lean 4.36.0-rc2 PASS, standard axioms only. This additional three-lemma certificate was checked locally; the previously queued CI replay does not include it.


## 6. Prime-numerator obstruction

In fact the remaining numerator cannot be prime; this removes the entire prime-numerator case without extending the finite sieve.

Let p>18 be prime, 1<=q<p, gcd(p,q)=1, and retain the middle-root integer k. Equation (1), with lambda=p/q and A=Hp(p+q)/q^2, gives the exact integer identity
`q^3 k(k^2-9)=27H p(p+q)(qk-2p-q)`.
Since p does not divide q, primality implies
`k(k^2-9) = 0 mod p`, hence `k = 0, 3, or -3 mod p`. Also
`2p/q+1 < k < 3p/q+3/2` and k>3. The four denominator cases now collapse:

- **q>=4.** We have k<p because `3p/q+3/2 <= 3p/4+3/2 < p` for p>18. Thus k=p-3. But then `p-3 < 3p/4+3/2` forces p<18, contradiction.
- **q=3.** The interval is `2p/3+1 < k < p+3/2`; the residue possibilities are k=p-3 and k=p. For k=p, substitution gives H=1. For k=p-3 it gives `H=(p-3)(p-6)/((p+3)(p-12))=1+54/((p+3)(p-12))`, strictly between 1 and 2 for p>18. Neither is an integer H>=3.
- **q=2.** Since p is odd, the interval and residue condition force k=p+3. Then `H=2(p+3)(p+6)/(27(p+2))`. If H were integral, p+2 would divide `2(p+3)(p+6)`, hence would divide 8 after reduction modulo p+2. This contradicts p>18.
- **q=1.** The interval leaves exactly k=2p+3, 3p-3, or 3p. Their respective H values are
  `4(2p+3)(p+3)/(27(p+1))`,
  `(p-1)(p-2)/((p+1)(p-4)) = 1+6/((p+1)(p-4))`,
  and 1. The first cannot be integral because integrality would imply p+1 divides 8; the second lies strictly between 1 and 2; the third violates H>=3.

Therefore every noncentral cubic triple-root solution has composite numerator p. This proof uses neither the q^3 bound nor the p<=10000 exact sieve. In conjunction with the earlier exact sieve it also shows that no prime numerator in the full parameter range was missed.

The standalone exact regression `sims/test_prime_numerator.py` checks the residue-case formulas for all 17,977 primes from 19 through 200,000. It is finite regression evidence only; the all-prime conclusion is the preceding argument.


## 7. Prime-sum obstruction

A parallel argument excludes a prime denominator-sum as well: if p+q is prime and p>80, no solution exists.

Put r=p+q. Since gcd(r,q)=1, the exact identity in Section 6 gives r | k(k^2-9), hence k is 0 or ±3 modulo r. Use again `2p/q+1 < k < 3p/q+3/2` and k>3.

- **q>=4.** Here k<3p/4+3/2<r, so k=r-3. But r-3=p+q-3<3p/q+3/2<=3p/4+3/2 is impossible for p>2.
- **q=3.** We have k< p+3/2<r and k>3; the only residue possibility is k=r-3=p. This gives H=1.
- **q=2.** Now r=p+2<=k<2r. The residue possibilities are k=r and k=r+3 (the residue r-3 would give k=2r-3, above the interval). For k=p+2, substitution gives `H=4(p^2+4p-5)/(27p)`; integrality forces p|20. For k=p+5 it gives `H=(p+5)(p+8)/(27p)`; integrality forces p|40. Both contradict p>80.
- **q=1.** Here 2r<=k<3r, and the residue possibilities are k=2r, 2r+3, and 3r-3. Their H values are respectively
  `2(4p^2+8p-5)/(27p)`,
  `(2p+5)(p+4)/(27p)`,
  and 1. Integrality in the first two cases forces p|10 and p|20, respectively; the last violates H>=3.

Thus every remaining noncentral cubic triple-root solution has both p and p+q composite. Since the earlier exact sieve establishes p>10000, the prime-sum theorem applies throughout the unresolved range. This is a structural reduction only: composite p and composite p+q have not been excluded.


## 8. A sharper denominator bound from coprime divisibility

The earlier valuation estimate `q^3<729p/4` can be improved substantially. The exact identity gives both
`p | k(k^2-9)` and `p+q | k(k^2-9)`. Since gcd(p,p+q)=1, their product divides:
`p(p+q) | k(k^2-9)`.
In particular p^2<k^3. We already know p>10000 and `q^3<729p/4`. These imply q/p<1/80: otherwise q^3>=p^3/512000, which exceeds 729p/4 because p^2>93312000. Therefore
`k < 3p/q+3/2 < (483/160)(p/q)`.
Combining with p^2<k^3 yields
`q^3 < (483/160)^3 p < 28p`.

Feed this improved estimate back once. Since q^3<28p and p>10000, q/p<1/150 (the contrary would give q^3>=p^3/3375000>28p). Hence
`k < (3+1/100)(p/q) = (301/100)(p/q)`,
and consequently
`q^3 < (301/100)^3 p = 27.270901 p`.

This replaces the earlier constant 182.25 by 27.270901, reducing the denominator search range by a factor of about 6.7. The estimate is an analytic consequence of the existing integer identity and coprimality; it does not depend on the prime obstructions. It is not a classification of the remaining composite pairs.


## 9. Large-prime-factor rigidity

The same divisibility yields a useful restriction beyond the two prime obstructions. If a prime r divides either p or p+q, then r divides k(k^2-9), since gcd(r,q)=1. If r>k>3, the residue condition forces k=r-3, so r=k+3.

Moreover q<k. Indeed, if q^2>=2p, then q>141 (as p>10000) and
`16q^3 >= 32pq > 4512p > 2916p`,
contrary to `16q^3<2916p`. Thus q^2<2p, and k>2p/q+1>q+1.

Consequently k+3>q. The prime k+3 cannot divide both p and p+q, because it would then divide their difference q. Hence **at most one of p and p+q has a prime factor exceeding k; if such a factor exists, it is exactly k+3**. Together with Sections 6–7, both p and p+q are composite, and apart from this single possible exceptional factor both are k-smooth. This is a new arithmetic shape constraint on the remaining cases, not their elimination.



## 10. Refined exact census through numerator 100,000

Using the improved bound `q^3<27.270901p`, the exact divisor search has been extended beyond the earlier `p<=10000` census. For each reduced pair `(p,q)` with `10001<=p<=100000`, it uses Sections 6–7 to discard prime `p` and prime `p+q`, then enumerates every signed divisor `D` of
`(2p+q)(2p-2q)(2p+4q)`,
the exact product whose divisors contain every possible `D=qk-(2p+q)`. It checks the integer H equation, the divisibility of `T=3Hp/q`, the exact discriminant square and parity, middle-root ordering, all three `Y_i` congruences, positive distinct distances, and the original three Vieta identities.

The reproducible C++ implementation is `sims/noncentral_refined_census.cpp`. Its exact run over this interval tested **4,326,330** admissible composite pairs and found zero candidates. This is finite exhaustive evidence for the stated interval, not an extrapolation to larger `p`.
