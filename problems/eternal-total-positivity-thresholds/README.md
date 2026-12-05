# Matrix-dependent Hadamard thresholds beyond the known low-order ranges

**Status (4 December 2026): complete candidate theorem for exact individual threshold ranges in all general rectangular sizes m,n>=4 and symmetric sizes n>=5.** Source-scope/priority adjudication and two distinct independent persistent reviews pending. No original verified count.

- [Complete analytic manuscript, Agent24](im-results/exact-threshold-ranges-agent24.md).
- [Exact rational seed certificate](sims/hadamard_threshold_seed_agent24.py): PASS 19 strict adjacent-log-difference minors, det of seed zero, square determinant strictly negative, shifted overlap symmetry, coefficient 28584. No floating-point sign check.
- [2026 source](https://arxiv.org/abs/2610.38757): Fallat–Manjegani–Saeidi Dahaki, *Eternal Total Positivity and Matrix-Dependent Hadamard Thresholds*, v1 submitted Oct 28. The abstract and indexed primary pp.2–5 establish the broad individual threshold project, known exact ranges [0,1) in order three and [0,1) union (1,2) in symmetric order four, and previous unbounded universal critical exponents in larger dimensions. Full primary PDF/HTML was unavailable in this run. No claim that an exact separately numbered higher-order range problem has yet been identified.
- [Classical antecedent](https://arxiv.org/abs/1612.02210v2): Fallat–Johnson–Sokal, LAA 520 (2017), Examples 5.9–5.10 and 2021 corrigendum. Their almost-Hankel seed and symmetric off-principal embedding are credited. Unboundedness of thresholds by itself is not surjectivity of the individual threshold map.

## Result

Every T in [0,1) union (1,infinity) occurs as the exact threshold of a TP matrix in every specified size; no other value occurs. The witnesses can be chosen with all logarithmic-core determinants strictly positive, hence TP at all sufficiently small powers as well as eventually. The proof concentrates a nonempty failure set into an arbitrarily narrow multiplicative interval by a critical-corner argument and separation of normalized rank-one-adjugate gradients; it then extends the matrix over the entire continuum of good exponents with uniform row/column and symmetric corner bordering. Scaling gives exact T. In nonsymmetric order four, the threshold map is discontinuous at matrices realizing every attainable positive threshold.

## Threshold topology (new complete companion, 5 December)

[Analytic proof](im-results/threshold-discontinuity-interior-agent24.md) `ed72a43bbe3d9647e529f2c19ee999c626893aa6` strengthens discontinuity to every attainable positive T in all the higher sizes above, with strict-core limiting matrices all of whose powers are TN and ETP approximants (jump to zero). The compact-family bordering selects the critical parameter after extension. Symmetric order four has relatively closed ETP, but a cubic Hankel double-root family yields discontinuities at each T in (0,1) union (1,3/2), with approximating thresholds arbitrarily close to 2T/3 relative to T. [Numerical diagnostic](sims/symmetric4_threshold_tangency_agent24.py) `e43e02709da724085de1f5979be3776976c44d83`, 90-digit roots for epsilon=10^-3,10^-4,10^-5; not the proof. In all dimensions the ETP interior is exactly its strict-log-core part; tau is upper semicontinuous and continuous when negative minors approach the last failure. Symmetric ETP limits have all principal and order<=3 minors strict. Symmetric-four discontinuities at T in [3/2,2), and full higher-order closure classification, remain open. Independent companion reviews and priority pending.

## Review obligations

Independent reviewers should reconstruct the critical-corner compactness, gradient cross-ratio separation within the shifted-symmetry constraint, uniform near-zero bordering and symmetric 5-by-5 mixed-minor argument. Establish exact original-source scope and bounded current priority before any counted promotion. Full source retrieval and stronger ETP classification are separate tasks. 
