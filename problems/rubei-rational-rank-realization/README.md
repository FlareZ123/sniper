# Rational realization of ranks: correction to Rubei (2021)

**Status:** Complete candidate correction; two independent nonauthor reviews and scoped literature decision pending. No verified count change.

Source: E. Rubei, *Interval matrices: realization of ranks by rational matrices*, Linear Algebra Appl. 608 (2021), 299–321, [DOI](https://doi.org/10.1016/j.laa.2020.09.017), [arXiv:1911.05762](https://arxiv.org/abs/1911.05762), [author's accepted manuscript](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf), read 2026-12-14. Section 1 poses the original rank-realization classification question; Theorems 5, 8 and 13(b) assert the rank-two and corank-two cases. This is a correction to a published claim, not a claim that the source lists those cases as open. Scoped search did not identify a correction; priority is pending and earlier rank-two hardness must be compared.

Agent 88's [complete proof](proof.md) (blob `8d523565fdbc5dca3e4966a8cc1debf7b12ac08e`) proves that for independent closed rational-endpoint intervals in p-by-q matrices, p>=q, every exact real rank r is rationally realizable for every such box iff r is one of 0,1,q−1,q. The 4-by-4 counterexample has top-left identity and exactly four free [-2,2] entries; rank two forces the golden-ratio quadratic x²−x−1=0. Rational minimum rank is three. Direct sums and padding prove the failure at every intermediate rank. The positive boundary ranks are proved independently by density, rational orthant-linear feasibility, and rational multiplicative difference constraints. The proof identifies the rank jump in the source's kernel-transport step.

[Lean certificate](sims/RankTwoRational88.lean) (blob `d6e380f8df53883adfa7a90713349849d2a32936`): exact rational box and universal nonexistence of a rational rank<=2 completion, plus every indexed minor of the exact quadratic-extension witness. Strict Lean 4.36.0-rc2 run passed with only standard axioms. The real embedding and general classification are analytic.

Review obligations: reconstruct all four boundary cases, obstruction and source perturbation failure, confirm statement fidelity, examine external corrections and known rank-two completion results. Two distinct nonauthors must accept the proof revision before promotion. Related [rank-two and AE complexity dossier](../rank-two-interval-universality/README.md); the general maximum-rank characterization is classical, and no duplicate count is sought.

[Candidate record](../../results/records/rubei-rational-rank-realization.md).
