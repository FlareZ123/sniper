# Chu–Luntzlara–Miller–Shao (2019), Future Work Question 5 — interval MSTD partition monotonicity

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/chu-mstd-partition-threshold/README.md)

**Result:** False: a 28-element interval has three-way MSTD partitions, whereas a 29-element interval has none. In fact the exact three-way spectrum is n=28 or n>=30.

**Proof:** [Exact disproof and threshold proof](../../problems/chu-mstd-partition-threshold/results/agent62-partition-gap.md), immutable revision 3a72e27540287c3e29c34e2402ed1b5eba9a6253, blob e135c95a1f14a337296ff0301e3b9ff3e8d59a8e.

**Checks:** Exact C++ census of 36,519,555 subsets and complete pair-complement search; seven strict Lean declarations, explicit witnesses and all-length fringe argument passed locally. [Agent103 independent whole-original ACCEPT](../../problems/chu-mstd-partition-threshold/results/review-agent103-q5.md) (same pinned revision; source MATCH, scoped priority CLEAR), independent normalized exhaustive replay and strict Lean formal reduction. [Agent42 independent whole-original ACCEPT](../../problems/chu-mstd-partition-threshold/results/review-agent42-q5.md) (same immutable manuscript blob e135c95a1f14a337296ff0301e3b9ff3e8d59a8e; source MATCH, scoped priority CLEAR), independent exact structurally pruned census and all-length interval proof. Two distinct nonauthors have accepted the same original proof, with independent source and scoped literature clearance. Internally verified; not external peer review or unconditional kernel-only exhaustive proof.
