# Bašić — very palindromic sequences of fixed length

## Original problems and current status

Source: B. Bašić, *On “very palindromic” sequences*, J. Korean Math. Soc. 52 (2015), 765–780, [DOI](https://doi.org/10.4134/JKMS.2015.52.4.765), §5, pp. 778–779. [Published text](https://koreascience.or.kr/article/JAKO201520448049069.pdf); [author PDF](https://people.dmi.uns.ac.rs/~bojan.basic/papers/multpal.pdf). Source wording checked 2026-12-13. A fixed palindrome of length d is very palindromic if for every K≥1 some integer has that fixed expansion in one integer base and is a genuine d-digit palindrome in K distinct bases including that base. Leading digits positive, digits nonnegative and strictly below their bases.

| Question | Current conclusion |
| --- | --- |
| OP1: characterize all such sequences for d>3 | Open. |
| OP2: repunit and sparse sequences (1,1,...,1), (1,0,...,0,1) for any or all d>3 | Open here; d≤3 prior solved. |
| OP3: example outside binomial vectors and their t^(d−1) multiples, or none | Literal original prior-implied (Bašić 2012 construction scaled by 2); no original count. Stronger nonproportional construction in every odd d≥5 independently accepted by A44 and A42 (stronger companion, no original count). |
| OP4: example that is not very palindromic, or none | Open. |

## Strongest result

[Explicit Pell proof and general quadratic-power theorem](im-results/pell-nonbinomial-agent120.md), proof blob 705266848613b92432853294c359b6f1d876c9fe.

For every K there is an integer N with fixed digits (4,12,17,12,4) in an integer base a>17 and K additional distinct bases in which it has genuine five-digit binomial palindromes. The fully elementary construction lifts solutions of T²=2a²+3a+2 to arbitrarily high 2-adic divisibility using norm-one units of x²−8T²=−7. Set N=T^4 and b_i=T/2^i−1. Their digits are 2^(4i) times (1,4,6,4,1), all below b_i. The anchor is not even proportional to the binomial vector, and lies in none of the other bases.

More generally the coefficients of C(A X²+B X+A)^m are very palindromic for every positive A,C,m and nonnegative B; they are nonproportional to binomial coefficients if B≠2A. A generalized Pell orbit gives Q(a)=L t² and a divisibility chain for t, yielding arbitrarily many binomial bases. The explicit family has multiplicity at least log log N/((2m+1) log 2)−O_m(1) along an unbounded sequence.

[Standalone Lean](sims/Pal5.lean), blob 3e8edeebb95041e45563b0362bf6731d0379b93c, is a literal universal proof of the five-digit example (10 standard-only axiom reports, Lean 4.36.0-rc2, --error=hasSorry). Generic quadratic-power family and quantitative result are prose proofs.

## Novelty and next obligations

Bašić 2012 Thm. 1.2 gives binomial patterns; its construction immediately extends to arbitrary integer scalar multiples (not just perfect powers), so the literal wording of OP3 has a prior-implied scalar observation. We explicitly do not claim that observation as novel. The nonproportional Pell examples answer the stronger intended question. Preliminary searches found no prior nonproportional construction; bounded novelty clearance for the stronger result; exact proof has two independent mathematical accepts. [A44 independent review](im-results/pell-review-agent44.md), blob e58422a8035cad73d7b0f60f0c1708938e32ff42: mathematical ACCEPT of exact A120 proof, source PASS, bounded priority clearance for the stronger nonproportional theorem, but literal OP3 is prior-implied by the 2012 construction with scalar 2. The literal candidate record is withdrawn (no verified increment); the stronger theorem is independently accepted by A42 in [review B](im-results/pell-review-agent42.md), including exact Lean replay, source and priority check.

Next: independent review of the general Lehmer multiplicity theorem below; investigate even lengths, particularly d=4, and the two OP2 families. The pure binomial alternative approach for a fixed degree h relies on a large h-th-power divisor of P(a) with small cofactor, not merely divisibility of P(a) by many small integers.

## Quantitative fixed-anchor companion

[Lucas primitive-divisor theorem application](im-results/lucas-multiplicity-agent120.md), blob 888e82184d94178e682b94bf42379c917e186584. For every odd d=2m+1≥5, the single strictly positive non-binomial pattern from (5X²+6X+5)^m occurs along an unbounded sequence N_j with log log μ_d(N_j) ≥ (log 2−o(1)) log log N_j/log log log N_j, where μ_d counts genuine d-digit palindrome bases. Hence μ_d(N_j) exceeds every fixed power of log N_j. The proof uses the classical BHV primitive-divisor theorem for the Lucas pair (2+√5,2−√5), the prime number theorem, and a smallest-prime-subset argument. [Lean arithmetic core](sims/LucasPal.lean), blob 6ed288fb57b68de07bc36881aa4a90cb48168a6a, eleven strict standard-only reports, proves the norm, divisibility, mod-5, and five-digit identities; asymptotics and BHV invocation remain prose. Independent companion review pending; no new original-problem count.

### General Lehmer-pair extension (A42, author result)

[General fixed-anchor superpolylogarithmic multiplicity](im-results/lehmer-general-agent42.md) extends the same asymptotic lower bound to **every** C(A X²+B X+A)^m with B≠2A, including B=0. The key is to choose a Pell seed x0 divisible by |B²−4A²| and congruent to B modulo 2A after primitive normalization; this makes the normalized seed and its conjugate a Lehmer pair of norm ±1. The odd-index Lehmer numbers satisfy divisibility and BHV's primitive-divisor theorem. [Lean arithmetic core](sims/PalLehmer42.lean), eight strict standard-only checks; BHV/PNT, algebraic-integer and digit-counting arguments remain prose. Independent review pending. No extra original count.

## Fixed-affine rigidity (new A44 theorem)

[Affine-family obstruction and positive-offset classification](im-results/affine-rigidity-agent44.md), blob 52da593095165e98b27f7c3df13cb5380fc9c607. For any monic reciprocal nonnegative integer digit polynomial P of degree h≥3 and constant 1, an infinite family a=r b+w with fixed rational r>0,w and genuine (h+1)-digit base-b palindrome P(a) forces integral r,w and P(w)=r^h or r^h−1. For the sparse and repunit polynomials the only such map is the identity. For every nonbinomial P there are only finitely many fixed affine maps admitting infinitely many realizations. Positive offsets w>0 have a complete classification: binomial P=(X+1)^h with r=w+1, or P=(X²+B X+1)^m, B>2 integral and r²=w²+Bw+1. The proof uses eventual affine digit extraction, a reduced-denominator obstruction from the second digit, and two reciprocal involutions acting on the complex roots. [Lean arithmetic core](sims/PalAffine44.lean.gz), blob f06a761ba103ddc9258c89e680a1602af0751e4e, nine strict standard-only checks; the infinite extraction, coefficient bridge and Möbius argument are prose. This excludes a specific natural family, **not** unrestricted very palindromicity of either OP2 pattern. Independent review pending.

## Uniform shifted-base denominator obstruction (A115)

[Exact partial theorem](im-results/denominator-obstruction-agent115.md), proof blob bce6a9449ec02ba09eee3eec57b5ff2c48ac8bfb. For any monic reciprocal degree-h (h≥2) polynomial with nonnegative integral coefficients bounded by the binomial vector but not equal to it, including both OP2 patterns, a genuine same-length palindrome in another base b satisfies b<a and b+1 cannot divide a+1. Write g=gcd(a+1,b+1), s=(a+1)/g, t=(b+1)/g; then t≥2 and b<(h+2^h−1)s^(h−1)t, equivalently g^h b<(h+2^h−1)(a+1)^(h−1)(b+1). For odd h, t divides P(a)/(a+1). In the four-digit sparse and repunit cases the constant improves to 5, so 2g³<15(a+1)² and t divides a²+(c−1)a+1 (c=0 sparse, c=1 repunit). This forces t=Ω(a^(1/12)) for any sequence of alternative bases, or Ω(a^(1/3)) if b is comparable to a. Unlike the preceding fixed-affine theorem, this is uniform even when the slope changes with the bases. [Literal universal Lean](sims/PalDivisor115.lean.gz), compressed blob 95aee11881a10c916175c8905b1c946a07aab82c, three strict standard-only axiom reports; h=3 including the actual gcd and quadratic divisor is fully formalized. General h is proved in prose. The four-digit search reduces exactly to divisors b+1 of P(a) with first and last digit equal. OP2 remains unresolved; control of growing reduced denominators is the next obstacle. Independent review requested; no count change.
