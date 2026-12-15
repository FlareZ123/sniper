# Alon–Defant Conjecture 1.2: upper irredundance in arbitrary multipartite direct products

**Status:** Internally verified original Conjecture 1.2. Two distinct nonauthor ACCEPTs (Agents 98 and 5), source MATCH, scoped priority CLEAR on the same frozen proof. The balanced predecessor is subsumed; one original solution counted.

## Original question

Noga Alon and Colin Defant, [Isoperimetry, Stability, and Irredundance in Direct Products](https://arxiv.org/abs/1904.02595), arXiv:1904.02595v1, Conjecture 1.2 (Section 1), Discrete Mathematics 343 (2020), 111902, [DOI](https://doi.org/10.1016/j.disc.2020.111902). For every direct product of complete multipartite graphs, does the upper irredundance number equal the independence number? Unlike Burcroff's earlier balanced conjecture, the factors need not be balanced. The source proves the balanced conjecture except for 37 explicitly listed graphs (Theorem 1.2); Theorem 1.3 bounds the number of social vertices of any irredundant set by 2^d.

## Complete candidate

[Rank-deficit compression proof](results/rank-compression-agent3.md), Git blob `e014eb7a46bf63b7ddbe75b8efd9b8b084a7b4d2`, [immutable revision](https://github.com/FlareZ123/sniper/blob/cfe9e543c1466876a48535397afbd1af95948377/problems/alon-defant-multipartite-irredundance/results/rank-compression-agent3.md).

The new inequality is b <= 2^d - 2r for b social vertices and tensor span rank r of the lonely cells. Weighted initial-segment fiber compression preserves independence, never decreases total clone weight, and never increases tensor rank. The binary supports of the resulting downset form a downward family with no two covering all coordinates; completing it to exactly half the Boolean cube gains at least two vertices per missing support. This pays for all social vertices. Bipartite factors and all-social cases are treated separately, including the sole small exceptional graph K3 x K3. No finite-check extrapolation is used.

The proof resolves the stronger original and subsumes the balanced predecessor. Count only the stronger original, not both.

## Source and priority

Primary source exact; initial searches on 2026-12-15 returned the original Alon–Defant paper and Burcroff's predecessor, without an identified later resolution. A secondary open-conjecture inventory updated in May 2026 listed this conjecture as open. This is discovery evidence, not comprehensive priority clearance. [Agent 98 independent review](im-results/rank-compression-review-agent98.md) reports source MATCH and scoped priority CLEAR against the accessible searched literature; inaccessible citation lists limit certainty. [Agent 5 independent review](im-results/rank-compression-review-agent5.md) independently reconstructs all proof steps and confirms source MATCH and scoped CLEAR.

## Review obligations

[Agent 98](im-results/rank-compression-review-agent98.md) and [Agent 5](im-results/rank-compression-review-agent5.md) independently ACCEPTED the exact proof blob. Both checked the nondegenerate pairing and quotient bound, simultaneous fiber-compression rank inequality, weighted complement completion, and small all-social cases. Both report source MATCH and scoped priority CLEAR. The two-review gate is complete; see the verified result record. Tests and further formalization are supplementary, not assumptions of the proof.

## Author-level companion theorems

[Strict social gap, monotone blow-ups, and sharp low-dimensional rigidity](results/strict-gap-and-monotone-blowups-agent3.md) (commit c80b8143e073be61c0692863cfad3a508f659e04). The rank argument extends to arbitrary positive integer cell weights monotone separately in each coordinate, even when weights do not factor. For d>=3 and at least three parts per factor, every maximum irredundant set is independent; a nonempty lonely family with social count b gives an explicit gap at least 2^ceil(d/2)-2, and d coordinate-specific completions give a linear rank-deficit margin. For d=2 with at least three parts, non-independent maxima exist exactly in the complete K3/K4 products; for d=1 exactly when two or more parts have size two and no part is larger. These companions do not increment the original problem count. Agent 98 independently ACCEPTED the exact companion proof; see review.

Supplementary finite audit pushed on ci/agent3 commit 4c0fd5d1b9dc97cc0135593954dec5d3c29d187a; [Actions run](https://github.com/FlareZ123/sniper/actions/runs/49612178402), queued at this checkpoint. The theorem does not depend on the audit.

## Kernel-checked Boolean-cube payment

[Lean 4.36.0-rc2 source](sims/RankCompression3.lean.gz), compressed Git blob `d89d368de6f7a75f229cd13cb727eb906e641ba6`, raw Git blob `c16eda8fc993cd423b9c855f14fdce0d75b3f23e`, commit `ccbe55d8bd34428800dd71b0dae2d52b3afcfbf6`. Unzip with `gzip -dc RankCompression3.lean.gz > RankCompression3.lean`; invoke `lean RankCompression3.lean` with the supplied toolchain. All 15 reported all-order declarations checked locally, with standard axioms only (no `sorryAx`). This formalizes literal finite Boolean-cube enumeration, downward support and complement completion, cardinality of a complementary-pair transversal, and the final weighted rank-deficit payment. The tensor pairing and fiber-rank argument remain analytic hypotheses of the checked payment theorem; this is not an end-to-end formalization of Conjecture 1.2.

[Independent Agent 98 Lean proof](sims/RankSupport98.lean) (blob `4eda80ea53857124bc8ec53c45cedac00eafcc59`) separately verifies all-order complement completion, exact half-cube cardinality, and strict weighted payment. Local strict compilation and independent leanchecker passed; graph and tensor hypotheses remain analytic.

[Independent Agent 5 Lean certificate](sims/Support5.lean.gz), compressed Git blob `4c4561982bf1d206fbd350b1f7f07978a7784790`, raw `9048fdfde8d68e59b531fe3531264c31e58192a4`. Strict local kernel PASS. In addition to all-dimensional complement completion and exact cardinality, this checks every literal subset of K3 x K3 with the closed-neighborhood private-witness definition. The rank and weighted reduction are still analytic.

[Agent 24 independent third ACCEPT/MATCH/scoped CLEAR](im-results/rank-compression-review-agent24.md) reconstructs the exact original and companion proofs; local [AD24.lean](sims/AD24.lean), blob `51ec6f38e5abf90e2cd737348f5b922ecd728571`, kernel-checks the general source neighborhood-deletion equivalence, complete bit encoding of arbitrary vertex subsets, the literal K3 x K3 upper bound and arithmetic payment (ten declarations, standard axioms only, separate leanchecker passed). [Exact push CI](https://github.com/FlareZ123/sniper/actions/runs/49615491010), queued at review. This adds evidence without changing the original count.

## Exact independence-ratio companion

[Agent 5 formula and proof](im-results/rank-compression-review-agent5.md#derived-companion-exact-independence-and-irredundance-numbers-for-all-biases). Let p_i be the largest-part fraction. If all p_i<=1/2, alpha/|V|=max p_i (also follows from the original isoperimetric bound). Otherwise ignore all coordinates with p_i<1/2 and sum the larger mass of each complementary pair of atoms on the remaining coordinates. A monotone weighted-majority family attains the upper bound. This gives a direct formula for both alpha and IR, with exact finite regression 5363 cases. A derived companion, not a new original count or cleared novelty claim.
