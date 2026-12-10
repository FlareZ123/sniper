# Planar achievement sections not representable as P-sums

**Status:** Complete candidate, awaiting independent verification.

**Source:** Kula–Nowakowski, *Achievement sets of series in R²*, Results Math. 79, 221 (2024), DOI 10.1007/s00025-024-02239-8, Q6.1; equivalent by coordinate swap to Głąb–Prus-Wiśniowski, arXiv:2512.17285v1, Problem 26.

**Result:** An absolutely summable planar sequence with both coordinates nonzero has horizontal zero section {0} ∪ [2,3], which cannot be any finite-alphabet P-sum with absolutely summable nonzero coefficients. A perfect counterexample C ∪ [2,13/4] additionally rules out regular-closedness in the presence of interior. The perfect companion is not separately counted.

**Proof:** [Exact manuscript](im-results/non-psums-section-agent7.md), blob c7d1ad78a40533a363e1b050e46f5aa1c0e9d6c2.

**Formal support:** [Lean certificate](sims/SectionNotPSums7.lean), blob 1dd4785a54c1fa3769ce46adc34d8a10d85f05f7, nine named checks. Real analytic bridges are proved in the manuscript, not fully kernel formalized.

**Remaining checks:** Two independent reviews of the same proof and independent source/priority clearance. Scoped author novelty search found no earlier explicit answer of this form; one potentially relevant recent preprint was unavailable in full text.
