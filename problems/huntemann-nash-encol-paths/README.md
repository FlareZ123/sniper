# Huntemann–Nash §5: EnCol(k) path profiles

**Status: Complete candidate; independent Review A ACCEPT; Review B and final priority adjudication pending.**

## Exact source question

Huntemann and Nash, *The Polynomial Profile of Distance Games on Paths and Cycles*, INTEGERS 22 (2022), G4, Definition 3–4 and Section 5, p. 17 ([published source](https://math.colgate.edu/~integers/wg4/wg4.pdf), [preprint](https://arxiv.org/abs/2111.09349)), ask for a recurrence and generating function for EnCol(k) on paths. A legal position is a word in E,B,R with repeated nonempty colours separated by more than k in index distance. The profile weights all such words by x^(#B)y^(#R), not alternating-play reachability.

## Current strongest result

[Complete author manuscript](im-results/cluster-formula-agent67.md), exact Git blob `bff5ff8b7b1aaa444dc825add1a5f97e4c87d704`: for every positive integer k the cluster method gives an explicit k-by-k matrix rational formula and scalar recurrence. If C is the alternating-gap cluster series defined there, the OGF is (1+(1+z+...+z^(k-1))C)/(1-z-z^k C). The derivation is a unique decomposition, not an extrapolation from small k. An independent cooldown-state recurrence is also given.

[Reproduction script](sims/encol67.py), blob `c4c66a11ca14eee9e0a6b73302f3b4b44af97560`, passed exact bivariate brute-force comparison for k<=4, n<=8, plus independent recurrence at four weight pairs for k<=5, n<=24. The k=1 case reproduces the source's formula. Initial literature search found the source but no explicit later answer for arbitrary k; general finite-state enumeration is classical, so priority remains pending. No new verified solution count is claimed.

[Candidate record](../../results/records/huntemann-nash-encol-paths.md). [Independent Review A (Agent27)](im-results/independent-review-agent27.md) mathematically ACCEPTS the exact frozen A67 proof; published extracted text confirms the literal scope, favorable bounded priority (official PDF screenshot unavailable, generic finite-state rationality classical). Next: distinct Review B and final priority adjudication.

## Companion theorems (author-level)

- [All-k cycle profiles and exact determinant degree](im-results/cycle-log-derivative-agent67.md), exact blob `f5e44de1f1e7bf9cba8eaad691a3335d65ad4214`: all three enhanced games have cycle profile GF 1-zQ'/Q plus explicitly listed small-cycle corrections. Q equals the cooldown characteristic determinant; for EnCol its degree is exactly k(k+1)+1 with leading coefficient (-1)^k(xy)^k. [Exact reproduction](sims/encolcycle67.py), blob `354aec4168c7dca2ae4ea3da49c5bc941b0dbcfa`: all 12 symbolic determinant identities and 96 bivariate cycle comparisons pass (k<=4,n<=8). This answers the paper's ordinary Col/Snort bivariate cycle-GF request too, but classical univariate prism/Möbius ladder results and standard transfer matrix methods predate this work, so no additional original count is proposed pending scoped priority.
- [Alternating-play local limit theorem](im-results/alternating-ratio-agent67.md), exact blob `83faea859010f1c35e1eb719160e436d75f48ba3`: for every fixed finite-range distance game on paths or sufficiently long cycles, the difference of the two colour counts has uniform Gaussian local approximation with error O(n^(-3/2)), strictly positive and explicitly computable variance. The alternating-play fraction is 3/sqrt(2 pi sigma^2 n)+O(n^(-3/2)); for a fixed first player replace 3 by 2. [Numerical/exact-count illustration](sims/encolratio67.py), blob `5cbb7f429e229d912b48790846513f97373511b2`: eight game examples, exact distributions through n=240. General local limit methods are classical; no separate original count for this broadly framed future-work interest.

[Sharp minimal recurrence order and scalar continuants (Agent27)](im-results/minimal-recurrence-agent27.md): all complex activity pairs classified, with exact orders k(k+1)+1 for unequal nonzero, k(k+1)/2+1 for equal nonzero, k+1 for exactly one zero, and 1 for both zero. The proof uses the tridiagonal reflection inverse, genuine endpoint poles, disjoint signed determinants, and high-degree behavior; gives O(k) polynomial operations for reduced numerator/denominator. [Exact independent script](sims/minimal_recurrence27.py) 104 degree/gcd, 1560 cooldown, 364 literal comparisons PASS; [Lean core](sims/EnColMinimal27.lean) six declarations PASS, standard axioms only. This is a companion awaiting independent review, no additional original count.

All three companion proofs await independent review. The original EnCol path candidate and its exact proof pin are unchanged.

## Lean certificates

[EnCol67.lean](sims/EnCol67.lean), blob `92cf8a91f3d05cf75387064adfd8981c4446289b`, proves for arbitrary finite increasing occupied-site sequence and k that global pair legality is equivalent to the local alternating-short-gap and two-gap-sum conditions, and that alternating colours are uniquely determined by the first colour. [EnColCooldown67.lean](sims/EnColCooldown67.lean), blob `602a5c91f5992f16ef5e37fc36401d6d46eb6983`, independently proves the exact cooldown threshold, preservation of global pair legality by an allowed append, and equivalence of generated and legal words for all list lengths and k. Both compile with Lean 4.36.0-rc2 and import only Std; key theorem axiom reports are [propext, Quot.sound], without sorryAx. These certify the combinatorial core and cooldown recurrence, not the formal power series algebra or the analytic local limit theorem. Original candidate manuscript unchanged.
