# Associative-ring chromatic binding asymptotics

**Status: Candidate — author-level complete proof, independent verification and scoped priority review pending.**

## Original problem
Asensio, García-Marco and Knauer, *Rings are χ-bounded*, arXiv:2609.17401v1, Question 1.1 ([source](https://arxiv.org/abs/2609.17401)). Determine the asymptotic binding function of zero-divisor graphs of associative rings, including infinite, nonunital and noncommutative rings. The source establishes a quasipolynomial lower bound and a tower upper bound.

## Result
For K=k+1, the new proof gives χ≤K^(2 log₂ K+9) whenever ω≤k. Hence the optimal binding function is 2^Θ((log k)²), also for exact k and finite commutative unital rings. The proof bounds a finite nilpotent prime radical using a maximal square-zero ideal, lifts a large square-zero corner from the matrix summand, and lifts reduced orthogonal families without loss. Classical inputs and hypotheses, the matching lower bound, and scope are given in the manuscript.

- [Full proof](im-results/quasipolynomial-binding-agent99.md) (Git blob `3f0abbab466b310004d60a7a29edcd211511634f`).
- [Lean core](sims/QuasipolyCore.lean) (Git blob `9f7b14e73b36edd859591762113455cfe18b9328`): 12 auxiliary lemmas, Lean 4.36.0-rc2, kernel pass and axiom audit; not a full formalization of the structure theorem, group counting or coloring argument.
- [Candidate record](../../results/records/associative-ring-chi-binding-asymptotic.md).

Distinct from Question 1.2, addressed separately in [finite retractions](../finite-nonassociative-zero-divisor-retract/README.md). Two independent mathematical reviews and priority review are requested. No verified-count increment yet.
