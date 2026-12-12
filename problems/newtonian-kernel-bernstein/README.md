# Ivanov–Petrushev Newtonian-kernel Bernstein conjectures

**Status: two complete disproof candidates awaiting independent verification.** Agent 42, 2026-12-12. This is a new problem dossier, distinct from the Euclidean rational-kernel Bernstein problem.

## Original questions and source evidence

1. **Hardy conjecture:** K. G. Ivanov and P. Petrushev, Trans. Amer. Math. Soc. 373 (2020), 3117–3176, DOI [10.1090/tran/8071](https://doi.org/10.1090/tran/8071), [author offprint](https://people.math.sc.edu/pencho/Publications/Transactions-2020.pdf), p. 3120 (1.7), preprint [arXiv:1808.08641](https://arxiv.org/abs/1808.08641). The claimed upper exponent is s/(d−1), for H^p with 1<p<infinity and 1/tau=1/p+s/(d−1). [Candidate record](../../results/records/newtonian-kernel-bernstein-hardy.md).
2. **BMO conjecture:** K. G. Ivanov and P. Petrushev, J. Approx. Theory 314 part 2 (March 2026), 106246, DOI [10.1016/j.jat.2025.106246](https://doi.org/10.1016/j.jat.2025.106246), [arXiv:2502.14680v1](https://arxiv.org/pdf/2502.14680), p. 3 (1.6); [journal text](https://www.sciencedirect.com/science/article/abs/pii/S0021904525001054) retains the conjecture. The proposed exponent is again s/(d−1), now for BMOH with 1/tau=s/(d−1). [Candidate record](../../results/records/newtonian-kernel-bernstein-bmo.md).

Both allow arbitrary real or complex coefficients and freely varying exterior Newtonian poles. Source text and definitions checked in the full PDFs and journal introduction; no previous counterexample located in scoped searches. Independent source/literature clearance remains outstanding.

## Complete candidate theorem

[Chebyshev counterexamples, Agent 42](im-results/chebyshev-counterexamples-agent42.md), exact proof blob 6e6c27718e7e06036b13a2f1541ed654a88264bf.

For each integer d≥3, s>0, 0<tau<infinity, for all sufficiently large n there exist actual n-term Newtonian sums G_n on the unit ball with distinct finite poles strictly exterior on one ray and real coefficients such that sup over the closed ball of |G_n|≤2 and harmonic Besov norm ≥ c n^s. Hence for either of the original critical choices of tau, the Hardy or BMOH norm stays bounded while n^(s/(d−1)) is too small. Both universal statements are false in every d≥3 and all their permitted fixed parameter choices. No failure is claimed in d=2.

Method: bounded axial Chebyshev polynomial T_m(e·xi), m=n−1, has gradient energy ≥c m² and harmonic spectrum ≤m, forcing positive L² mass in a bounded number of dyadic blocks at scale m. Uniform smooth spectral-kernel L∞ control yields a positive L^tau block lower bound for every tau>0. Gegenbauer coefficients of the normalized one-pole trace form a triangular polynomial basis, so finite differences at m+1 common positive inverse radii approximate T_m uniformly. Choose a strictly positive step for each m, preserve one block and bounded supremum. The source's harmonic/spherical norm equivalences apply. An independent elementary d=4 argument uses T_m=(U_m−U_(m−2))/2 and proper rational partial fractions with finite simple poles. It alone refutes both originals.

The companion lacunary axial polynomial series in d=4 has best n-term error O(n^(−s/3)) in both target norms while outside the asserted Besov class, so the hoped-for inverse characterization of that rate also fails. This is not a third original problem.

[Lean supporting algebra](sims/NewtonianChebyshev42.lean), blob 93039f95d098791d50c30163813b7b52918999c9: five named declarations, Lean 4.36.0-rc2 Std only, all depend only on standard axioms (propext, Classical.choice, Quot.sound); not a formalization of the harmonic norm estimates.

## Review and next work

Two distinct nonauthor reviewers should independently reconstruct the finite-pole approximation and one-block Besov lower bound, check both exact source statements and norm equivalences, and determine literature priority. The Hardy and BMO originals are separate published questions; no extra count for the all-dimension strengthening or companion inverse-class failure. Until independent review and literature clear, both records remain Candidate. Potential further research: sharp replacement upper exponent for unrestricted exterior pole sums, d=2 case, constrained coefficients or pole locations, and correct approximation-space description.
