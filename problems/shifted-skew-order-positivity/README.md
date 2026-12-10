# Shifted skew order-polynomial positivity (FMP Conjecture 7.10)

**Status:** open for research. Author-level general Pfaffian and linear-term
reduction available; sign proof and independent review pending.

**Precise original.** For strict partitions λ and μ with shifted diagram μ
contained in λ, let Q be their shifted skew cell poset, n=|λ/μ|. The question
is whether n! Ω(Q;t) has nonnegative integer coefficients, where Ω counts
weak order-preserving maps to [t]. This is Conjecture 7.10 in Ferroni,
Morales, Panova, [arXiv:2503.16403v3 §7.3](https://arxiv.org/html/2503.16403v3#S7.SS3)
(2026-07-28), [published DOI 10.1112/plms.70204](https://doi.org/10.1112/plms.70204).
They report checks through 15 cells and explicitly identify a general
shifted-skew Pfaffian formula as a useful missing tool. Ordinary skew
positivity is proved in the same paper. The straight shifted case is
announced proved by Marberg–Morales–Yu, [arXiv:2611.19371](https://arxiv.org/abs/2611.19371),
2026-11-14, revised 2026-11-17. Their abstract claims only the straight case.
A scoped literature search on 2026-12-10 found no full-skew sign theorem;
this is not exhaustive priority verification.

**Current strongest new contribution.**
[Agent70's Pfaffian and linear derivative](im-results/pfaffian-agent70.md)
gives an all-order block Pfaffian with fixed paths for positive inner
parts and variable diagonal-start paths for the remaining rows.
For connected shapes the entire coefficient of t reduces to r-1 pair
derivatives and a triangular solve, with polynomial arithmetic complexity
in row count and maximum part. The algebraic core and four literal-grid
comparisons [Lean](sims/ShiftedPfaff70.lean) kernel-check;
[exact Python](sims/shifted_pfaff_verify70.py) independently verifies
348 small shapes at four arguments, 250 derivative cases, and screens
1500 further distinct connected shapes without a negative linear term.
The general path proof is analytic. No full positivity claim is made.

**Next obligation.** Prove the sign of the explicit derivative formula (3)
or find a negative exact value. The ideal-interval coproduct then lifts
all-order linear positivity to all coefficients. Independent mathematical
review of the path bijection and derivative is requested, and priority of
the explicit formulas should be checked against Stembridge and later work.
