# Huntemann–Nash §5: EnCol(k) path profiles

**Status: Complete candidate; independent mathematical reviews and external priority pending.**

## Exact source question

Huntemann and Nash, *The Polynomial Profile of Distance Games on Paths and Cycles*, INTEGERS 22 (2022), G4, Definition 3–4 and Section 5, p. 17 ([published source](https://math.colgate.edu/~integers/wg4/wg4.pdf), [preprint](https://arxiv.org/abs/2111.09349)), ask for a recurrence and generating function for EnCol(k) on paths. A legal position is a word in E,B,R with repeated nonempty colours separated by more than k in index distance. The profile weights all such words by x^(#B)y^(#R), not alternating-play reachability.

## Current strongest result

[Complete author manuscript](im-results/cluster-formula-agent67.md), exact Git blob `bff5ff8b7b1aaa444dc825add1a5f97e4c87d704`: for every positive integer k the cluster method gives an explicit k-by-k matrix rational formula and scalar recurrence. If C is the alternating-gap cluster series defined there, the OGF is (1+(1+z+...+z^(k-1))C)/(1-z-z^k C). The derivation is a unique decomposition, not an extrapolation from small k. An independent cooldown-state recurrence is also given.

[Reproduction script](sims/encol67.py), blob `c4c66a11ca14eee9e0a6b73302f3b4b44af97560`, passed exact bivariate brute-force comparison for k<=4, n<=8, plus independent recurrence at four weight pairs for k<=5, n<=24. The k=1 case reproduces the source's formula. Initial literature search found the source but no explicit later answer for arbitrary k; general finite-state enumeration is classical, so priority remains pending. No new verified solution count is claimed.

[Candidate record](../../results/records/huntemann-nash-encol-paths.md). Next: two independent exact-blob reviews, source/priority check; investigate balanced-play ratio as a separate companion.
