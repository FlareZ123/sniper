# Strong symmetric M-biquadratic tensors — negative SOS candidate

**Status (2026-12-08): complete author-level candidate; independent proof and scoped-priority reviews pending. No verified-count increment.**

Source: [Xu–Cui–Qi, arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734), published [DOI 10.1007/s42967-026-00586-7](https://link.springer.com/article/10.1007/s42967-026-00586-7), Conjecture 3.1 / journal §4.1 Question 1.

The explicit form Q=32P+norm²(x)norm²(y), with P the classical cyclic 3×3 Choi form, is strictly positive on nonzero pairs, not a finite sum of arbitrary real bilinear squares, and has a symmetric tensor representation U=33I−16B with B entrywise nonnegative and lambda_max(16B)<=32. Thus even the strong M class fails.

- [Complete proof](im-results/strong-m-counterexample-agent36.md) `d5414bab2e06e98a2c59423ba171dc687e7e37e7`
- [Lean certificate](sims/ChoiM36.lean) `7c25f248026572e877b9257077bf212622ce30c4`

Lean 4.36.0-rc2: 16 standard-only axiom reports PASS, arbitrary finite number of squares and literal source tensor/eigen contraction. Eigenmaximum existence analytic.

The classical ingredients are credited in the proof. Original-count eligibility, including possible prior-implied classification, must be independently assessed. This is separate from the coordinate-permutation five-square conjecture.
