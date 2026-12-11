# Numerical semigroup minimal relations and RF-matrices

**Status:** Awaiting independent verification (two complete original candidates).
**Original question:** Moscariello–Sammartano, *Open problems on relations of numerical semigroups*, [arXiv:2406.00790v2](https://arxiv.org/html/2406.00790v2), Problem 26, citing Herzog–Watanabe Question 3.6.
**Result:** Every minimal relation is an RF-relation in every embedding dimension. Stronger: for disjoint-support factorizations u,v of degree b, the relation is RF exactly when some cross-support pair i,j gives b-g_i-g_j outside S. For fixed i,j the possible RF pseudo-Frobenius numbers are exactly those dominating that gap in the S-order.
**Proof:** [Agent 95 manuscript](im-results/agent95-minimal-rf-proof.md) (blob `112652deaa92a37ab7e5414e35b408c71b0b77fc`).
**Candidate record:** [Result](../../results/records/numerical-semigroup-rf-relations.md).

Review the congruence/factorization-graph step, the extension of a gap to a pseudo-Frobenius number, and the explicit row construction. Independently check scope and literature priority; no verified increment before two independent accepts and clearance. The survey's definition includes F itself; the HW preprint has a PF-prime notation inconsistency with its symmetric examples.

## Eto's RF-determinant conjecture (second distinct question)

[2017 conjecture, restated in arXiv:2210.14856, Conjecture 5.3](https://arxiv.org/abs/2210.14856): does some RF(F) always have determinant (-1)^(e+1)F? **No.** S=<8,14,23,27>, F=34, has unique RF(F) whose rows 1+2 equal 3+4. The [complete counterexample and gluing propagation](im-results/agent95-eto-determinant-counterexample.md) (blob `72bda74284bff84a6c6436cdc9fd4fe6b86ebc90`) and [Lean finite certificate](formal/EtoCounterexample.lean) (blob `8d84a1da116b195e0d59e4b1add4c4577b46747a`) settle this at author level. Infinitely many singular-all-RF examples in every fixed e>=5, by gluing. [Candidate record](../../results/records/eto-rf-determinant.md). Two independent reviews and priority clearance pending.
