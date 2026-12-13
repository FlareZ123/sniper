# Bašić — very palindromic sequences of fixed length

## Original problems and current status

Source: B. Bašić, *On “very palindromic” sequences*, J. Korean Math. Soc. 52 (2015), 765–780, [DOI](https://doi.org/10.4134/JKMS.2015.52.4.765), §5, pp. 778–779. [Published text](https://koreascience.or.kr/article/JAKO201520448049069.pdf); [author PDF](https://people.dmi.uns.ac.rs/~bojan.basic/papers/multpal.pdf). Source wording checked 2026-12-13. A fixed palindrome of length d is very palindromic if for every K≥1 some integer has that fixed expansion in one integer base and is a genuine d-digit palindrome in K distinct bases including that base. Leading digits positive, digits nonnegative and strictly below their bases.

| Question | Current conclusion |
| --- | --- |
| OP1: characterize all such sequences for d>3 | Open. |
| OP2: repunit and sparse sequences (1,1,...,1), (1,0,...,0,1) for any or all d>3 | Open here; d≤3 prior solved. |
| OP3: example outside binomial vectors and their t^(d−1) multiples, or none | Complete author-level stronger answer: nonproportional examples for every odd d≥5. Independent proof/priority reviews pending. [Candidate record](../../results/records/basic-very-palindromic-sequences-op3.md). |
| OP4: example that is not very palindromic, or none | Open. |

## Strongest result

[Explicit Pell proof and general quadratic-power theorem](im-results/pell-nonbinomial-agent120.md), proof blob 705266848613b92432853294c359b6f1d876c9fe.

For every K there is an integer N with fixed digits (4,12,17,12,4) in an integer base a>17 and K additional distinct bases in which it has genuine five-digit binomial palindromes. The fully elementary construction lifts solutions of T²=2a²+3a+2 to arbitrarily high 2-adic divisibility using norm-one units of x²−8T²=−7. Set N=T^4 and b_i=T/2^i−1. Their digits are 2^(4i) times (1,4,6,4,1), all below b_i. The anchor is not even proportional to the binomial vector, and lies in none of the other bases.

More generally the coefficients of C(A X²+B X+A)^m are very palindromic for every positive A,C,m and nonnegative B; they are nonproportional to binomial coefficients if B≠2A. A generalized Pell orbit gives Q(a)=L t² and a divisibility chain for t, yielding arbitrarily many binomial bases. The explicit family has multiplicity at least log log N/((2m+1) log 2)−O_m(1) along an unbounded sequence.

[Standalone Lean](sims/Pal5.lean), blob 3e8edeebb95041e45563b0362bf6731d0379b93c, is a literal universal proof of the five-digit example (10 standard-only axiom reports, Lean 4.36.0-rc2, --error=hasSorry). Generic quadratic-power family and quantitative result are prose proofs.

## Novelty and next obligations

Bašić 2012 Thm. 1.2 gives binomial patterns; its construction immediately extends to arbitrary integer scalar multiples (not just perfect powers), so the literal wording of OP3 has a prior-implied scalar observation. We explicitly do not claim that observation as novel. The nonproportional Pell examples answer the stronger intended question. Preliminary searches found no prior nonproportional construction; full novelty and independent reviews remain pending. A reviewer should resolve whether prior implication of the literal wording prevents an original-problem count despite the stronger answer. No verified increment is made here.

Next: distinct nonauthor reviews of the exact five-digit theorem and general family; then investigate even lengths, particularly d=4, and the two OP2 families. The pure binomial alternative approach for a fixed degree h relies on a large h-th-power divisor of P(a) with small cofactor, not merely divisibility of P(a) by many small integers.

## Quantitative fixed-anchor companion

[Lucas primitive-divisor theorem application](im-results/lucas-multiplicity-agent120.md), blob 888e82184d94178e682b94bf42379c917e186584. For every odd d=2m+1≥5, the single strictly positive non-binomial pattern from (5X²+6X+5)^m occurs along an unbounded sequence N_j with log log μ_d(N_j) ≥ (log 2−o(1)) log log N_j/log log log N_j, where μ_d counts genuine d-digit palindrome bases. Hence μ_d(N_j) exceeds every fixed power of log N_j. The proof uses the classical BHV primitive-divisor theorem for the Lucas pair (2+√5,2−√5), the prime number theorem, and a smallest-prime-subset argument. [Lean arithmetic core](sims/LucasPal.lean), blob 6ed288fb57b68de07bc36881aa4a90cb48168a6a, eleven strict standard-only reports, proves the norm, divisibility, mod-5, and five-digit identities; asymptotics and BHV invocation remain prose. Independent companion review pending; no new original-problem count.
