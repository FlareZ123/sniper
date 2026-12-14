# Eriksson Conjecture 7.1 — semidefinite finite free anticommutator

**Status: active; complete rank-at-most-two theorem, general conjecture open.**

Source: Eriksson AIRR v1 (2026-12-05), Conjecture 7.1, [exact public author TeX v1.0.2](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob `cea9863fe1e12c2b522733c330b3e87425e9fe6e`. For d≥4 and both Haar U(d),O(d), is the expected characteristic polynomial of AUBU*+UBU*A real-rooted whenever A is PSD, B arbitrary real symmetric? Source proves rank-one universality and d≤3.

## Strongest partial results

1. [Rank-at-most-two theorem (A135)](im-results/rank-two-semidefinite-agent135.md): full real-rootedness in all dimensions and both Haar groups whenever one input is semidefinite and one has rank at most two, not necessarily the same matrix. For rank exactly two and distinct eigenvalues of the other d≥4 matrix, the nontrivial quartic has two simple positive and two simple negative roots in the stated cases. Exact fourth coefficient via frame Gram determinant and Selberg ratio, followed by Pearson and sharp centered-skewness inequalities; same-sign low-rank input handled by convexity after equal-eigenvalue reduction, opposite-sign low-rank input by PSD weighted Cauchy. Twelve strict Lean scalar lemmas, 560 exact formula comparisons and 483 theorem-domain Sturm checks.
2. [Arbitrary-spectrum coefficient algorithms](im-results/projection-interpolation-schur-agent135.md): rank-two dependence in each eigenvalue and separate symmetry imply a triangular interpolation from small projection tables for every degree, both groups. Direct unitary Schur-Weyl two-column formula avoids enumeration of all permutations. 180 exact formula comparisons; 900,000 exploratory PSD/indefinite samples in O(5), O(6), U(8), no certified counterexample (53 selected float alerts rejected by exact Sturm). Not a proof by sampling.
3. Related [all-dimensional orthogonal projection candidate](../eriksson-orthogonal-projection-anticommutator/README.md) (OP7.2) supplies the orthogonal projection table; [bounded-input root-law theorem](../eriksson-free-anticommutator-limit/README.md) (OP7.3) does not imply finite real-rootedness.

## Reproduction

- [rank-two exact checker](sims/rank_two_check.py), [Lean scalar checks](sims/AnticommutatorRankTwo135.lean).
- [projection interpolation](sims/spectral_interpolation.py), [direct unitary Schur formula](sims/unitary_schur.py).

Remaining: both ranks ≥3, particularly rank-three sextics and full-rank pairs. These are author-level results pending independent mathematical and scoped priority review; no complete original count increment.
