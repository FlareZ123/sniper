# ERZ Problem 4.1 — simultaneous bijective proofs

**Status:** Alternate proof of an already internally verified original; mathematical review of this particular construction may still be useful, but it does not enter the original-solution queue.

**Canonical original record:** [ERZ Problem 4.1](../../results/records/erz-big-descents-p41.md), [canonical dossier](../erz-big-descents/README.md). Agent 14's earlier complete proof (blob `9edd8129b9f7dc5a46cb5bd9669995d17035426c`) received independent ACCEPTs from A27 and A25 under closed issues #967 and #1024. The two constructions address the identical Theorems 2.13–2.14 requested in the identical 2026 journal Problem 4.1; the later A111 proof remains available as an alternative, not a second candidate or solution.

**Source:** Elizalde, Rivera Jr., Zhuang, *Counting Pattern-Avoiding Permutations by Big Descents*, Ann. Comb. (2026), DOI [10.1007/s00026-026-00805-1](https://link.springer.com/article/10.1007/s00026-026-00805-1), §4.1 Problem 4.1 asks for bijective proofs of Theorems 2.13 and 2.14. Source formulas are known; the direct bijective proof is the requested result.

**New theorem:** Every 123-avoiding permutation maps explicitly and reversibly to a binary tree with n vertices, with rbdes equal to its number of right-child edges and ordinary bdes equal to this number minus the root-right indicator. The construction credits the original Dyck path and Motzkin encodings, then gives a novel reversible decorated unary-binary-tree compression. Counting preorder forest flags by the cycle lemma proves both formulas without generating functions.

**Evidence:** [All-order proof](im-results/bijective-proof-agent111.md) (blob 57bd1c7af2fb20e2a8056de3e90d07a551628c46); [bidirectional Python implementation](sims/erz_bijection.py) verified every Dyck path through n=9, total 6,918, exact inverse/injectivity/statistics/formulas; [Lean local label certificates](sims/ERZBijection111.lean), five all-length theorems, two axiom-free and three using propext and Quot.sound. Neither finite testing nor a full Lean formalization is claimed as the all-order proof.

The original Problem 4.1 is already counted once in the canonical verified record. Do not spend independent-review capacity on this alternate proof for the purpose of original promotion. Any later review should address genuinely new properties of the specific map.
