# Odake 2019 Meixner–Pollaczek strip regularity conjecture

**Status:** Awaiting independent verification (complete author-level candidate).

## Original problem

S. Odake, *Exactly Solvable Discrete Quantum Mechanical Systems and Multi-indexed Orthogonal Polynomials of the Continuous Hahn and Meixner-Pollaczek Types*, PTEP 2019, 123A01, [DOI](https://doi.org/10.1093/ptep/ptz124), [arXiv:1907.12218v2](https://arxiv.org/abs/1907.12218v2), §4.3, Conjecture 1; see also (2.5), (3.31), (4.7), (4.11), (4.14).

For real a>1/2, 0<phi<pi, and strictly increasing nonnegative integer degrees D=(d_1,...,d_M) with d_M<2a−1, the twisted Meixner–Pollaczek denominator Casoratian is conjectured to be nonzero on the closed strip |Im x|≤1/2 if and only if d_j≡j−1 (mod 2) for every j.

## Contribution

[Full proof candidate](results/mp-parity-regularity-proof.md) proves both implications. Reciprocal triangular Toeplitz minors identify the virtual determinant with a reflected ordinary state-deletion Casoratian. The sufficiency direction uses boundary exclusion by overlapping evaluations and the Hermite limit. Necessity follows from a positive norm identity derived with a polynomial clearing all intermediate adjoint poles, so that no assumed regularity of intermediate deletion sets is needed. The ordinary MP even-block state-deletion criterion follows as an equivalent corollary; it is not counted as another original problem.

The [exact check program](sims/mp_parity_exact.py) uses rational/Gaussian-rational polynomial arithmetic and exact root counting. Completed: 762 complement identities, 198 alternating boundary tests, 66 closed-strip tests, 200 composed factorization identities. Reproduce with `python sims/mp_parity_exact.py --max-d 6 --skip-factors` and `python sims/mp_parity_exact.py --factors-only`. Finite tests are supporting evidence, not the proof.

## Verification obligations

Independent mathematical review of both implications, particularly the pole-clearing and adjoint argument in §6, and independent source/priority review. Scoped search found related Casoratian identities and the classical Hermite Krein–Adler theorem, explicitly credited; no prior full proof of this specific conjecture was identified. The author-level candidate is not an independently verified solution.
