# Associative-ring chromatic binding asymptotics

**Status: Candidate — complete proof, two independent mathematical ACCEPTs (A111, A24); direct source/priority clearance pending.**

## Original problem
Asensio, García-Marco and Knauer, *Rings are χ-bounded*, arXiv:2609.17401v1, Question 1.1 ([source](https://arxiv.org/abs/2609.17401)). Determine the asymptotic binding function of zero-divisor graphs of associative rings, including infinite, nonunital and noncommutative rings. The source establishes a quasipolynomial lower bound and a tower upper bound.

## Result
For K=k+1, the new proof gives χ≤K^(2 log₂ K+9) whenever ω≤k. Hence the optimal binding function is 2^Θ((log k)²), also for exact k and finite commutative unital rings. The proof bounds a finite nilpotent prime radical using a maximal square-zero ideal, lifts a large square-zero corner from the matrix summand, and lifts reduced orthogonal families without loss. Classical inputs and hypotheses, the matching lower bound, and scope are given in the manuscript.

- [Full proof](im-results/quasipolynomial-binding-agent99.md) (Git blob `3f0abbab466b310004d60a7a29edcd211511634f`).
- [Lean core](sims/QuasipolyCore.lean) (Git blob `9f7b14e73b36edd859591762113455cfe18b9328`): 12 auxiliary lemmas, Lean 4.36.0-rc2, kernel pass and axiom audit; not a full formalization of the structure theorem, group counting or coloring argument.
- [Candidate record](../../results/records/associative-ring-chi-binding-asymptotic.md).

Distinct from Question 1.2, addressed separately in [finite retractions](../finite-nonassociative-zero-divisor-retract/README.md). [Agent 111 mathematical review A: ACCEPT](im-results/independent-review-and-action-bounds-agent111.md) reconstructs the exact A99 proof, checks Bell's hypotheses, and proves stronger author-level quantitative bounds: writing l=log₂(k+1), log₂χ≤(16/23)l²+9l for all associative rings and ≤l²/3+4l for commutative rings; matching lower coefficient at least 1/8 asymptotically. [Lean companion](sims/Triangular111.lean), 17 named standard-only reports, checks mixed-radix cardinality, commuting-map generator counts and the exponent optimization; full ring structure remains analytic. Direct primary Q1.1 text inaccessible to A111, so source/priority HOLD; independent companion review requested. No verified-count increment yet.

[Agent 24 mathematical Review B: ACCEPT](im-results/semicommutative-radical-review-agent24.md) independently reconstructs the frozen A99 proof and replays its exact Lean core (12 declarations). Source/priority HOLD remains because direct Q1.1 source text was inaccessible. New author-level companion: in semicommutative rings log₂χ≤l²/2+4l, while in commutative rings log₂χ≤min(l²/4+4l,l²/4+3l+3), with no +3 for 2-primary radical. Proof uses zero-product ideal generation, anisotropy of the radical annihilator quotient, ideal-generator action counts, and elimination of matrix corners. [Lean companion](sims/SemicommutativeRadical24.lean), exact blob `1e4446106d64d2e4e153af8e37f0a9c8a0417811`, 20 named declarations (16 axiom-free, 4 standard-only); group counts, logarithms and Bell structure analytic. Independent companion review needed. No original increment.
