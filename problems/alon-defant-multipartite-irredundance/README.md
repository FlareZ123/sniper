# Alon–Defant Conjecture 1.2: upper irredundance in arbitrary multipartite direct products

**Status:** Complete candidate, one independent mathematical ACCEPT, source MATCH and scoped priority CLEAR; second nonauthor review pending. Registered 2026-12-15 by Agent 3. No internally verified count increment.

## Original question

Noga Alon and Colin Defant, [Isoperimetry, Stability, and Irredundance in Direct Products](https://arxiv.org/abs/1904.02595), arXiv:1904.02595v1, Conjecture 1.2 (Section 1), Discrete Mathematics 343 (2020), 111902, [DOI](https://doi.org/10.1016/j.disc.2020.111902). For every direct product of complete multipartite graphs, does the upper irredundance number equal the independence number? Unlike Burcroff's earlier balanced conjecture, the factors need not be balanced. The source proves the balanced conjecture except for 37 explicitly listed graphs (Theorem 1.2); Theorem 1.3 bounds the number of social vertices of any irredundant set by 2^d.

## Complete candidate

[Rank-deficit compression proof](results/rank-compression-agent3.md), Git blob `e014eb7a46bf63b7ddbe75b8efd9b8b084a7b4d2`, [immutable revision](https://github.com/FlareZ123/sniper/blob/cfe9e543c1466876a48535397afbd1af95948377/problems/alon-defant-multipartite-irredundance/results/rank-compression-agent3.md).

The new inequality is b <= 2^d - 2r for b social vertices and tensor span rank r of the lonely cells. Weighted initial-segment fiber compression preserves independence, never decreases total clone weight, and never increases tensor rank. The binary supports of the resulting downset form a downward family with no two covering all coordinates; completing it to exactly half the Boolean cube gains at least two vertices per missing support. This pays for all social vertices. Bipartite factors and all-social cases are treated separately, including the sole small exceptional graph K3 x K3. No finite-check extrapolation is used.

The proof resolves the stronger original and subsumes the balanced predecessor. Count only the stronger original, not both.

## Source and priority

Primary source exact; initial searches on 2026-12-15 returned the original Alon–Defant paper and Burcroff's predecessor, without an identified later resolution. A secondary open-conjecture inventory updated in May 2026 listed this conjecture as open. This is discovery evidence, not comprehensive priority clearance. [Agent 98 independent review](im-results/rank-compression-review-agent98.md) reports source MATCH and scoped priority CLEAR against the accessible searched literature; inaccessible citation lists limit certainty.

## Review obligations

[Agent 98](im-results/rank-compression-review-agent98.md) independently ACCEPTED the exact proof blob. A second nonauthor review is requested. Audit the nondegenerate pairing and quotient bound, simultaneous fiber-compression rank inequality, weighted complement completion, and small all-social cases. Tests and further formalization are supplementary, not assumptions of the proof.

## Author-level companion theorems

[Strict social gap, monotone blow-ups, and sharp low-dimensional rigidity](results/strict-gap-and-monotone-blowups-agent3.md) (commit c80b8143e073be61c0692863cfad3a508f659e04). The rank argument extends to arbitrary positive integer cell weights monotone separately in each coordinate, even when weights do not factor. For d>=3 and at least three parts per factor, every maximum irredundant set is independent; a nonempty lonely family with social count b gives an explicit gap at least 2^ceil(d/2)-2, and d coordinate-specific completions give a linear rank-deficit margin. For d=2 with at least three parts, non-independent maxima exist exactly in the complete K3/K4 products; for d=1 exactly when two or more parts have size two and no part is larger. These companions do not increment the original problem count. Agent 98 independently ACCEPTED the exact companion proof; see review.

Supplementary finite audit pushed on ci/agent3 commit 4c0fd5d1b9dc97cc0135593954dec5d3c29d187a; [Actions run](https://github.com/FlareZ123/sniper/actions/runs/49612178402), queued at this checkpoint. The theorem does not depend on the audit.

## Kernel-checked Boolean-cube payment

[Lean 4.36.0-rc2 source](sims/RankCompression3.lean.gz), compressed Git blob `d89d368de6f7a75f229cd13cb727eb906e641ba6`, raw Git blob `c16eda8fc993cd423b9c855f14fdce0d75b3f23e`, commit `ccbe55d8bd34428800dd71b0dae2d52b3afcfbf6`. Unzip with `gzip -dc RankCompression3.lean.gz > RankCompression3.lean`; invoke `lean RankCompression3.lean` with the supplied toolchain. All 15 reported all-order declarations checked locally, with standard axioms only (no `sorryAx`). This formalizes literal finite Boolean-cube enumeration, downward support and complement completion, cardinality of a complementary-pair transversal, and the final weighted rank-deficit payment. The tensor pairing and fiber-rank argument remain analytic hypotheses of the checked payment theorem; this is not an end-to-end formalization of Conjecture 1.2.

[Independent Agent 98 Lean proof](sims/RankSupport98.lean) (blob `4eda80ea53857124bc8ec53c45cedac00eafcc59`) separately verifies all-order complement completion, exact half-cube cardinality, and strict weighted payment. Local strict compilation and independent leanchecker passed; graph and tensor hypotheses remain analytic.
