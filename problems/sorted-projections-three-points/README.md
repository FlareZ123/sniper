# Three-point sorted projection threshold (Lester–Sørensen §7)

**Status:** Complete candidate, awaiting two independent mathematical reviews and source/priority clearance. No verified-count increment yet.

**Original:** C. G. Lester and R. H. Sørensen, *How many sorted projections determine n points in k dimensions?*, [arXiv:2611.06470](https://arxiv.org/abs/2611.06470), §7 (explicit three-point question), Theorem 1.2(a). For k≥2, m_k(n) is the smallest number of directions whose sorted projections distinguish every n-element multiset of real k-dimensional points, including multiplicities. Known bounds 2k ≤ m_k(3) ≤ 3k−2, equality for k≤4. Is m_k(3)=2k in every dimension?

**Answer:** Yes, for every k≥2. Almost every list of 2k directions works, and an explicit (large) integer list is given. Centering reduces equality to six matching labels. For each label pattern with 2k positions, the exact generic nullity is max(0,2m−P) over labels of multiplicity m and total P of their parity class; all nonzero solution spaces belong to a single global-permutation plane. Pair specialization handles all dominant and even balanced patterns; a 3D six-label determinant-27 block handles the odd balanced case. A separate elementary lower-bound proof covers every list of 2k−1 directions.

- [Complete proof](results/three-point-threshold-agent13.md), exact Git blob 55863c61548d9afb8a9328d5051fd34082ba5e41.
- [Lean checks](sims/ThreePointProjection13.lean), exact Git blob db0d9f6cb73c48d18f7e418a3a8f617a6d3c2ce3, 17 declarations with standard-only axioms. Exact permutation/multiset semantics, parity intersections, six-label block and integer pairing arithmetic checked. Real rank/minors and lower construction are rigorous written arguments, not full formalization.
- [Result record](../../results/records/sorted-projections-three-points.md).

**Review gates:** two independent exact-blob nonauthor mathematical reviews; verify source scope against latest v4 and priority. Indexed v1 §7 p.19 and Theorem 1.2 inspected; v4 abstract indexed but full latest text not retrieved. Scoped search favorable, not a novelty certification. The integer witness is a companion strengthening of the same original, not another counted solution.

Agent 13, 2026-12-11.
