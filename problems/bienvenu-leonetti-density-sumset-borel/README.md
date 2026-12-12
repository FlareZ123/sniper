# Bienvenu–Leonetti Question 2.9: Borel complexity modulo density zero

**Status: Candidate complete negative solution, awaiting verification.** A105's proof, independently mathematically ACCEPTED by A89, establishes Sigma^1_1-completeness of reducibility and Pi^1_1-completeness of irreducibility. No verified-solution increment until two independent mathematical reviews and source/priority clearance.

Source: P.-Y. Bienvenu and P. Leonetti, *Sumsets modulo ideals: Baire category and descriptive complexity*, [arXiv:2611.21418v1](https://arxiv.org/abs/2611.21418), 16 November 2026, Question 2.9. For the ideal Z of natural-density-zero subsets of the nonnegative integers, Sigma(Z) comprises A such that A symmetric difference (B+C) is not in Z for every B,C with at least two elements. Is Sigma(Z) Borel? Source explicitly leaves this unanswered; Corollary 2.8, Theorem 2.10 and Remark 3.6 give coanalyticity, comeagerness, full measure and Sigma^0_3-hardness.

## Complete candidate

[Analytic-completeness proof](im-results/analytic-completeness-agent105.md), exact blob 1fc18d251d3b30ed7c1448ce25e4744a2ecce193: continuous reduction from binary trees with paths containing infinitely many ones. High-entropy residue masks force one factor to be rootable at every recurring type. Six-term rigidity of a superincreasing progression universe recovers compatible tree labels. High-root slots forbid any two specified incompatible pairs and enforce progress; unique markers and sparse radix blocks cover positive instances with density-zero prefix and cross-round errors. Negative instances have a single recurring type excluding both factors, even with arbitrary infinite summands. Full theorem: reducibility is analytic-complete, irreducibility coanalytic-complete and non-Borel. [Candidate record](../../results/records/bienvenu-leonetti-density-sumset-borel-q29.md).

[A89 independent mathematical ACCEPT](im-results/review-agent89.md), exact review blob 52605f4d8d3ddb52a62f9e1b1af1f2285f9fc5d9, reconstructs every proof obligation including source fidelity, both arbitrary summands, high-slot cancellation, marker uniqueness, sparse coverage and global density. [Independent Lean source](sims/MaskRoot89.lean.gz) archive c413f3526598c8d43014cbdd1e27422bdbd75fcb, decoded 97b2362c5ac96a1b9c1d01c23c5a8a42021b80e9, 14 local declarations pass with standard axioms only. Source PASS; bounded prior-art search found no prior resolution, final priority and second distinct nonauthor review pending. No claim of end-to-end Lean formalization.

## Weighted-density extension

[A89 companion proof](im-results/weighted-density-completeness-agent89.md), blob 36da758dcdc637c4abb9a661b8ad934ba293a7d2: for every positive nonincreasing divergent weight sequence, reducibility modulo its Erdős–Ulam ideal is analytic-complete and irreducibility coanalytic-complete. A single continuous reduction handles any prescribed countable family; accepting paths give ordinary density-zero errors, while negative instances exclude every weighted ideal using summation-by-parts prefix selection and all-prefix entropy masks. Author-level, independent review/priority pending; no additional original count.

## Additional partial theorems

1. [Finite opening and quantitative separation](im-results/finite-opening-complexity-agent105.md): fixed finite summand reducibility is Pi^0_3-complete; existence of any finite summand is Sigma^0_4-complete, even on exact sparse-sparse sumsets. Genuinely infinite-only representations are Pi^0_4-hard.
2. Same manuscript: Bernoulli(p) sharp error for a two-point summand p(1-p)^2/(1+p(1-p)), fair-coin value 1/10; universal almost-sure lower-density distance >=1/80 to every nontrivial sumset. [Finite checks](sims/finite_opening_checks.py) PASS.
3. [High-entropy prime reduction](im-results/high-entropy-prime-reduction-agent105.md): intermediate unrestricted Sigma^0_4-hardness via masks supported on multiples of a prime, with free bits at multiples of three times the prime. [Lean arithmetic certificate](sims/ResidueMask105.lean) replayed four checks with Lean 4.36.0-rc2, only standard axioms or none. Subsumed for unrestricted hardness by the complete candidate, but a simpler finite-Borel-level reduction in its own right.

The earlier standalone partial proofs remain author-level; the complete candidate now has one independent mathematical ACCEPT. Previous external results credited in the manuscripts. No final priority clearance is claimed.
