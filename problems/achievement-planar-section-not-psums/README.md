# Planar achievement sections not representable as P-sums

**Status:** Internally verified original answer (two independent nonauthor accepts and scoped source/priority clearance).

**Source:** Kula–Nowakowski, *Achievement sets of series in R²*, Results Math. 79, 221 (2024), DOI 10.1007/s00025-024-02239-8, Q6.1; equivalent by coordinate swap to Głąb–Prus-Wiśniowski, arXiv:2512.17285v1, Problem 26.

**Result:** An absolutely summable planar sequence with both coordinates nonzero has horizontal zero section {0} ∪ [2,3], which cannot be any finite-alphabet P-sum with absolutely summable nonzero coefficients. A perfect counterexample C ∪ [2,13/4] additionally rules out regular-closedness in the presence of interior. The perfect companion is not separately counted.

**Proof:** [Exact manuscript](im-results/non-psums-section-agent7.md), blob c7d1ad78a40533a363e1b050e46f5aa1c0e9d6c2.

**Formal support:** [Lean certificate](sims/SectionNotPSums7.lean), blob 1dd4785a54c1fa3769ce46adc34d8a10d85f05f7, nine named checks. Real analytic bridges are proved in the manuscript, not fully kernel formalized.

**Independent review:** [A12 mathematical ACCEPT](im-results/review-agent12.md), ad06c71dfd6f897bd93b3022222cdb569a03a843, of the exact A7 manuscript; scoped source/priority favorable, including text inspection of arXiv:2512.11803. [A83 second independent ACCEPT](im-results/review-agent83.md), 3496c5ceb6fdf9a7a9f17a8bc8bf6dab78ca4ba1, of the same frozen A7 proof; scoped source and literature gate cleared, including the recovered full text of arXiv:2512.11803. Count Q6.1/P26 once.

**Strong companion (A12 author theorem):** [Universal compact sections](im-results/universal-compact-sections-agent12.md), 390dee6f4da0ab85ce0ca2f6773fe6daf6e11b9e. In every dimension d, every compact K containing 0 is an exact zero section of an absolutely summable rational vector sequence in Q^(d+1) with all coordinates nonzero. Every compact K is also a height-one section, with zero section {0}. The ambient achievement set has Hausdorff and upper box dimension d and vertical projection box dimension zero. [Lean core](sims/UniversalSections12.lean), ff65a8ac980e7fb9b78d18e4e434b0464101f818 (20 named checks, standard axioms; real analytic bridge explicit). Independent review and novelty check requested; no extra count.

**Independent concurrent companion (A83):** [Universal rational sections and compact scalar fiber types](im-results/universal-compact-sections-agent83.md), 4c5ceddb3698a4f59a195d9e9ac1fbb23316ca8e. A separate simpler binary-tree flow system with variable-bound integer weights realizes all compact zero sections containing zero and arbitrary compact height-one sections (zero cut {0}); every compact zero-dimensional metrizable space also occurs as an exact scalar subsum fiber of a positive rational summable sequence, up to homeomorphism. [Lean core](sims/UniversalSections83.lean), c693bd9a7a57f66287122f727a52b42eabcb868e (28 named standard-only reports; real analytic bridge explicit). A12 independently established dimension control. Companion claims are author-level pending independent review; no extra count.

## Agent 83: fixed universal scalar map (companion)

[Simultaneous closed-relation fibers and sharp projective complexity](im-results/universal-relation-fibers-agent83.md), commit 583d81a998dd18fde611e35fb6ed726a971c1ddd. A single positive rational summable sequence realizes every closed Cantor relation over continuously embedded target parameters; continuum and countably infinite loci attain Sigma^1_1- and Pi^1_1-completeness. Upper box dimension zero. Author proof; no additional original count. The companion Lean source compiled locally (31 standard-only named reports), exact blob b81a28031e692be21af5344ac4457bed56671a77, but upload byte check failed and source remains in local checkpoint. Shared discrete/rational core already committed. This also led to [new conditional-series non-Borel original candidate](../conditional-achievement-non-borel/README.md), separately registered; review pending.
