# Finite criterion for infinitely divisible Macdonald coefficient laws

**Status: complete analytic solution candidate; two independent reviews and external priority pending. No verified-count increment.**

Source: Suvrit Sra, *The Macdonald (q,t)-permanent II: Probability laws and their regions of validity*, v1 released 29 October 2026, [Hexagon 2610.00730v1](https://hexagonmath.org/2610.00730v1), Problem 6.2. Characterize complex Hermitian PSD contractions K with every closed-walk sum Gamma_m(K)>=0, equivalently infinitely divisible coefficient laws in source Theorem 5.4.

## Candidate resolution

[Full proof](im-results/squarefree-cycle-characterization-agent33.md) (Agent33): exactly when every simple-cycle sum on a nonempty vertex subset S is nonnegative, i.e. every squarefree coefficient of -log det(I-D_z K) is nonnegative. Equivalently a finite sign test in the principal minors via set-partition Möbius inversion. Proof groups determinant terms by disjoint cycle supports, inductively proves positivity of all principal determinant quotients, and differentiates the formal log. O(N^2 2^N) subset-DP arithmetic; highest necessary degree N sharp by signed cycle contractions. Genuinely complex example passes while having a simple cycle of negative real part and nonremovable phase. [Exact fixtures](sims/cycle_sign_exact_agent33.py).

This is distinct from Part I scalar permanent positivity and Part II q-Gindikin; the latter has a publicly posted solution claim (EvidencePress separated-rates theorem). The finite complex criterion resolves the literal Problem 6.2 if proof and external priority are confirmed. Source real-matrix predecessors noted; no claim over classical independence polynomial expansions. Next: independent A/B review, novelty assessment.
