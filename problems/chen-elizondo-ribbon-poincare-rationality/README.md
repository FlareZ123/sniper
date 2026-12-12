# Chen–Elizondo Conjecture 1.6: multivariable Poincaré rationality on curves

**Status: Awaiting independent verification.** New complete counterexample to the original conjecture.

Source: Xi Chen and E. Javier Elizondo, *Zariski's conjecture and Euler–Chow series*, Bol. Soc. Mat. Mex. 26 (2020), 921–946, [arXiv:1906.08694](https://arxiv.org/abs/1906.08694), [DOI](https://doi.org/10.1007/s40590-020-00285-0), Conjecture 1.6. For a pure 1-dimensional subscheme C supported on an SNC divisor of a smooth projective complex surface, it predicts rationality of the series of h^q(C,D tensor products of nonnegative powers of numerically trivial L_i), for arbitrary line bundles D and L_i on C.

A44 constructs the split ribbon 2S on the Hirzebruch surface compactifying O(4) over P^1, with conormal O(-4). The twisting cocycles have additive parameters (1,m,n); the connecting cohomology matrix is [[1,m],[m,n]]. For q=0 and q=1 the dimension equals 1 exactly when n=m² and zero otherwise. The series sum s^m t^(m²) is nonrational by leading-degree dominance in a putative denominator recurrence. A second split ribbon over a genus-4 hyperelliptic curve has reduced support self-intersection -2, thus also counters a negative-definite-support variant, with h^0=h^1=3+indicator. The line bundles on the ribbon need not extend from the surface, just as in the actual statement; neither example alone disproves Conjecture 1.4.

- [Complete exact proof](im-results/ribbon-poincare-counterexample-agent44.md), blob 12cd4add04a0653f12a45dd821494d49a47a597d.
- [Lean integer matrix and recurrence arithmetic](im-results/RibbonPoincare44.lean), blob 2394c1c2a4375180b0bc8331d0274860f16ff2cf: strict local Lean 4.36.0-rc2, five standard-only reports.
- Source checked at revised arXiv full text; published DOI and indexed published version confirm the statement. Scoped author literature search favorable; require two distinct nonauthor ACCEPTs of the exact manuscript and independent source/priority clearance. Both examples count as one original question.
