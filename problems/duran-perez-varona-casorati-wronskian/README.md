# Durán–Pérez–Varona — Casorati and Wronskian conjectures

## Original target and status

A. J. Durán, M. Pérez, J. L. Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), 123–132, [DOI](https://doi.org/10.1080/10586458.2014.958786), [full-text mirror](https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials), Conjecture 3.2. For every finite degree set F, universal strict positivity of the determinant of orthogonal polynomial values at any consecutive segment of the support of any discrete positive measure holds iff F is admissible (every noninitial maximal consecutive block has even length). Both finite and infinite ordered discrete support are included.

**Status:** Two complete author-level proof candidates for Conjectures 2.8 and 3.2. Two independent mathematical reviews and source/priority clearance pending. [Candidate record](../../results/records/duran-perez-varona-casorati-wronskian-c3-2.md).

## Current result

[Sign-variation manuscript](results/casorati-oscillation-agent77.md), exact Git blob e626b32440912cfe6de76f19ef7915c6e14f3f26. A consecutive eigenspace of a finite irreducible symmetric Jacobi matrix has maximum-minus-minimum sign variation at most k-1. Vanishing on an admissible set of k coordinates forces this difference to be at least k, by zero-block parity. Hence all target minors are nonzero. A diagonal limit, tracking positive-first-coordinate eigenvector orientations, proves strict positive sign on the connected Jacobi domain and provides a genuinely negative example for every nonadmissible F. An exact finite moment correction preserves the consecutive support segment and proves the full infinite-support assertion, not merely nonnegative limiting sign. Classical Jacobi oscillation is derived from additive exterior powers and Perron–Frobenius.

## Differential Wronskian Conjecture 2.8 — complete candidate

[Strict Wronskian manuscript](results/wronskian-strict-perturbation-agent77.md), exact Git blob e7ab2d208620ca86530fe344911c4df841cd1f36. C3.2 and coalescing inserted support nodes yield universal nonnegativity. The positive definite truncated moment cone admits every small signed moment perturbation. At a hypothetical nullity-q jet matrix, differentiate Gram orthogonalization; a highest-degree induction constructs rank-one moment directions making the q-by-q kernel-pairing determinant of either sign. Thus universal nonnegativity contradicts any singularity, proving strict positivity. For nonadmissible F, a diagonal-recurrence limit gives a negative Wronskian value and hence a real root. All measures and nullities are included. [Candidate record](../../results/records/duran-perez-varona-casorati-wronskian-c2-8.md). Independent verification/priority pending. Earlier Durán 2014 equivalent conjecture and source Theorem 4.3 distance-one implication are not counted again.

The full distance-two and higher-distance zero-counting conjectures remain open. See also the preceding [finite-moment consecutive-block strip theorem](../odake-mp-strip-regularity/im-results/finite-moment-strip-agent77.md).

## Literature

The authors explicitly conjecture the strict discrete statement after Karlin–Szegő's consecutive-degree theorem, and report extensive exact determinant experiments. The 2026-12-13 targeted title, conjecture-number, admissible-minor and Jacobi-oscillation searches found the paper and related classical-family results but no later full solution. Scope is from the accessible text mirror; the publisher full text was inaccessible. Independent priority review should especially check whether the exact result already occurs as an oscillation-theoretic corollary. No novelty is claimed for Perron–Frobenius or the classical consecutive-eigenvector sign variation principle itself.
