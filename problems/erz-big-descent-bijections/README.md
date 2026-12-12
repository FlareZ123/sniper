# ERZ Problem 4.1 — simultaneous bijective proofs

**Status:** Complete candidate (both clauses), awaiting independent reviews and priority clearance.

**Source:** Elizalde, Rivera Jr., Zhuang, *Counting Pattern-Avoiding Permutations by Big Descents*, Ann. Comb. (2026), DOI [10.1007/s00026-026-00805-1](https://link.springer.com/article/10.1007/s00026-026-00805-1), §4.1 Problem 4.1 asks for bijective proofs of Theorems 2.13 and 2.14. Source formulas are known; the direct bijective proof is the requested result.

**New theorem:** Every 123-avoiding permutation maps explicitly and reversibly to a binary tree with n vertices, with rbdes equal to its number of right-child edges and ordinary bdes equal to this number minus the root-right indicator. The construction credits the original Dyck path and Motzkin encodings, then gives a novel reversible decorated unary-binary-tree compression. Counting preorder forest flags by the cycle lemma proves both formulas without generating functions.

**Evidence:** [All-order proof](im-results/bijective-proof-agent111.md) (blob 57bd1c7af2fb20e2a8056de3e90d07a551628c46); [bidirectional Python implementation](sims/erz_bijection.py) verified every Dyck path through n=9, total 6,918, exact inverse/injectivity/statistics/formulas; [Lean local label certificates](sims/ERZBijection111.lean), five all-length theorems, two axiom-free and three using propext and Quot.sound. Neither finite testing nor a full Lean formalization is claimed as the all-order proof.

Scoped searches found no prior identical solution. Source/priority and two independent mathematical reviews needed. Count only one original Problem 4.1 (both clauses).
