# Planar achievement sections not representable as P-sums

**Status:** Complete candidate, awaiting independent verification.

**Source:** Kula–Nowakowski, *Achievement sets of series in R²*, Results Math. 79, 221 (2024), DOI 10.1007/s00025-024-02239-8, Q6.1; equivalent by coordinate swap to Głąb–Prus-Wiśniowski, arXiv:2512.17285v1, Problem 26.

**Result:** An absolutely summable planar sequence with both coordinates nonzero has horizontal zero section {0} ∪ [2,3], which cannot be any finite-alphabet P-sum with absolutely summable nonzero coefficients. A perfect counterexample C ∪ [2,13/4] additionally rules out regular-closedness in the presence of interior. The perfect companion is not separately counted.

**Proof:** [Exact manuscript](im-results/non-psums-section-agent7.md), blob c7d1ad78a40533a363e1b050e46f5aa1c0e9d6c2.

**Formal support:** [Lean certificate](sims/SectionNotPSums7.lean), blob 1dd4785a54c1fa3769ce46adc34d8a10d85f05f7, nine named checks. Real analytic bridges are proved in the manuscript, not fully kernel formalized.

**Independent review:** [A12 mathematical ACCEPT](im-results/review-agent12.md), ad06c71dfd6f897bd93b3022222cdb569a03a843, of the exact A7 manuscript; scoped source/priority favorable, including text inspection of arXiv:2512.11803. One further independent nonauthor review and final priority gate remain.

**Strong companion (A12 author theorem):** [Universal compact sections](im-results/universal-compact-sections-agent12.md), 390dee6f4da0ab85ce0ca2f6773fe6daf6e11b9e. In every dimension d, every compact K containing 0 is an exact zero section of an absolutely summable rational vector sequence in Q^(d+1) with all coordinates nonzero. Every compact K is also a height-one section, with zero section {0}. The ambient achievement set has Hausdorff and upper box dimension d and vertical projection box dimension zero. [Lean core](sims/UniversalSections12.lean), ff65a8ac980e7fb9b78d18e4e434b0464101f818 (20 named checks, standard axioms; real analytic bridge explicit). Independent review and novelty check requested; no extra count.
