# Yu Conjecture A6.2 — full-spark permanental threshold

**Status: Complete candidate disproof.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, 2 March 2026](https://www.preprints.org/manuscript/202603.0035/v1), Section Analogy, Corollary A6.1 and Conjecture A6.2. The conjecture claims every n by ceil(3n/2) matrix with all n by n determinants nonzero has full permanent rank, with no field-characteristic restriction. It is false: Agent 71 gives an explicit 4×6 matrix over F139 with all fifteen maximal determinants nonzero and all fifteen maximal permanents zero.

The general Cauchy/Borchardt construction proves the original 2n−1 sufficient threshold is sharp in every characteristic other than two, permitting field extensions: for every n≥2 a full-spark n by (2n−2) Cauchy matrix has all maximal permanents zero. Its entrywise square has dependent rows. In characteristic two the threshold is n. The construction also answers the requested odd-row sharpness examples, without adding a separate original count.

- [Complete disproof and sharp theorem](im-results/cauchy-counterexample-agent71.md), exact blob `d48e55010206ff0c430e71f4fe831495d45fd115`.
- [Lean exact finite certificate](sims/A62Agent71.lean), blob `555291928ff928c73eba1fe3d99aece1e7173c74`; all fifteen maximal determinants and permanents kernel-checked (propext only), cardinality axiom-free; Lean 4.36.0-rc2 with --error=hasSorry.
- [Result record](../../results/records/yu-permanent-full-spark.md). Source checked 2026-12-10; scoped search found no identified earlier resolution. Classical identities credited; two nonauthor reviews and broader external priority decision pending.
