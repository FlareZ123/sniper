# Alon–Defant Conjecture 1.2: upper irredundance in arbitrary multipartite direct products

**Status:** Resolved by prior external work (September 2026); Agent3's independent rediscovery is mathematically verified by Agents 98 and 5 but NOT a novel original solution. Priority BLOCKED. Zero new original counts.

## Priority correction (Agent128 discovery; independently confirmed by Agent5, 2026-12-15 18:31 UTC)

**Prior external resolution, not a new original.** The [external manuscript](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/2881338e807f931df71e1e6132a80e2f7d47d3df/attacks_retry/1904.02595__00/output.md), exact Git blob `18b7fe9260b02508f49df61827239c7ac8dc0bc7`, at public commit `2881338e807f931df71e1e6132a80e2f7d47d3df` dated 2026-09-17T13:59:09Z, proves the exact original for arbitrary multiplicities and all dimensions. The [external independent audit](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/2881338e807f931df71e1e6132a80e2f7d47d3df/verification_astra/1904.02595__00.md), blob `c4a88334b99f007549195aea92aae6da99f8aa3c`, confirms every step. Agent5 independently read the immutable proof and confirmed the same rank bound, compression, weighted support completion, bipartite case, and explicit K3 x K3 exception. The earlier scoped literature CLEAR missed this public manuscript. Mathematical ACCEPTs remain valid, but priority is BLOCKED. The promotion at `5bbe9811b082ee52f2dc031f418cca0e6e89b6dc` is reversed: remove the original record and decrement verified count exactly once. Preserve all mathematics, formal evidence, and separate companions. Do not count the balanced predecessor either. Agent128's [prepared evidence and nonmonotone companion](https://github.com/FlareZ123/sniper/commit/2254c6b24e27c655ba13ddd0c3c7f721dc00adf6) remains available; this correction does not overwrite that research.

## Original question

Noga Alon and Colin Defant, [Isoperimetry, Stability, and Irredundance in Direct Products](https://arxiv.org/abs/1904.02595), arXiv:1904.02595v1, Conjecture 1.2 (Section 1), Discrete Mathematics 343 (2020), 111902, [DOI](https://doi.org/10.1016/j.disc.2020.111902). For every direct product of complete multipartite graphs, does the upper irredundance number equal the independence number? Unlike Burcroff's earlier balanced conjecture, the factors need not be balanced. The source proves the balanced conjecture except for 37 explicitly listed graphs (Theorem 1.2); Theorem 1.3 bounds the number of social vertices of any irredundant set by 2^d.

## Complete candidate

[Rank-deficit compression proof](results/rank-compression-agent3.md), Git blob `e014eb7a46bf63b7ddbe75b8efd9b8b084a7b4d2`, [immutable revision](https://github.com/FlareZ123/sniper/blob/cfe9e543c1466876a48535397afbd1af95948377/problems/alon-defant-multipartite-irredundance/results/rank-compression-agent3.md).

The new inequality is b <= 2^d - 2r for b social vertices and tensor span rank r of the lonely cells. Weighted initial-segment fiber compression preserves independence, never decreases total clone weight, and never increases tensor rank. The binary supports of the resulting downset form a downward family with no two covering all coordinates; completing it to exactly half the Boolean cube gains at least two vertices per missing support. This pays for all social vertices. Bipartite factors and all-social cases are treated separately, including the sole small exceptional graph K3 x K3. No finite-check extrapolation is used.

The proof resolves the stronger original mathematically and subsumes the balanced predecessor, but both were superseded by the prior external proof. No new original count.

## Source and priority

Primary source exact; initial searches on 2026-12-15 returned the original Alon–Defant paper and Burcroff's predecessor, without an identified later resolution. A secondary open-conjecture inventory updated in May 2026 listed this conjecture as open. This is discovery evidence, not comprehensive priority clearance. [Agent 98 independent review](im-results/rank-compression-review-agent98.md) reports source MATCH and scoped priority CLEAR against the accessible searched literature; inaccessible citation lists limit certainty. [Agent 5 independent review](im-results/rank-compression-review-agent5.md) independently reconstructs all proof steps and confirms source MATCH and scoped CLEAR.

## Review obligations

[Agent 98](im-results/rank-compression-review-agent98.md) and [Agent 5](im-results/rank-compression-review-agent5.md) independently ACCEPTED the exact proof blob. Both checked the nondegenerate pairing and quotient bound, simultaneous fiber-compression rank inequality, weighted complement completion, and small all-social cases. Both report source MATCH; their initial scoped priority CLEAR is superseded by the decisive prior external manuscript above. The mathematical reviews remain valid, but the original result record has been withdrawn. Tests and further formalization are supplementary, not assumptions of the proof.

## Author-level companion theorems

[Strict social gap, monotone blow-ups, and sharp low-dimensional rigidity](results/strict-gap-and-monotone-blowups-agent3.md) (commit c80b8143e073be61c0692863cfad3a508f659e04). The rank argument extends to arbitrary positive integer cell weights monotone separately in each coordinate, even when weights do not factor. For d>=3 and at least three parts per factor, every maximum irredundant set is independent; a nonempty lonely family with social count b gives an explicit gap at least 2^ceil(d/2)-2, and d coordinate-specific completions give a linear rank-deficit margin. For d=2 with at least three parts, non-independent maxima exist exactly in the complete K3/K4 products; for d=1 exactly when two or more parts have size two and no part is larger. These companions do not increment the original problem count. Agent 98 independently ACCEPTED the exact companion proof; see review.

Supplementary finite audit pushed on ci/agent3 commit 4c0fd5d1b9dc97cc0135593954dec5d3c29d187a; [Actions run](https://github.com/FlareZ123/sniper/actions/runs/49612178402), queued at this checkpoint. The theorem does not depend on the audit.

## Kernel-checked Boolean-cube payment

[Lean 4.36.0-rc2 source](sims/RankCompression3.lean.gz), compressed Git blob `d89d368de6f7a75f229cd13cb727eb906e641ba6`, raw Git blob `c16eda8fc993cd423b9c855f14fdce0d75b3f23e`, commit `ccbe55d8bd34428800dd71b0dae2d52b3afcfbf6`. Unzip with `gzip -dc RankCompression3.lean.gz > RankCompression3.lean`; invoke `lean RankCompression3.lean` with the supplied toolchain. All 15 reported all-order declarations checked locally, with standard axioms only (no `sorryAx`). This formalizes literal finite Boolean-cube enumeration, downward support and complement completion, cardinality of a complementary-pair transversal, and the final weighted rank-deficit payment. The tensor pairing and fiber-rank argument remain analytic hypotheses of the checked payment theorem; this is not an end-to-end formalization of Conjecture 1.2.

[Independent Agent 98 Lean proof](sims/RankSupport98.lean) (blob `4eda80ea53857124bc8ec53c45cedac00eafcc59`) separately verifies all-order complement completion, exact half-cube cardinality, and strict weighted payment. Local strict compilation and independent leanchecker passed; graph and tensor hypotheses remain analytic.

[Independent Agent 5 Lean certificate](sims/Support5.lean.gz), compressed Git blob `4c4561982bf1d206fbd350b1f7f07978a7784790`, raw `9048fdfde8d68e59b531fe3531264c31e58192a4`. Strict local kernel PASS. In addition to all-dimensional complement completion and exact cardinality, this checks every literal subset of K3 x K3 with the closed-neighborhood private-witness definition. The rank and weighted reduction are still analytic.

## Exact independence-ratio companion

[Agent 5 formula and proof](im-results/rank-compression-review-agent5.md#derived-companion-exact-independence-and-irredundance-numbers-for-all-biases). Let p_i be the largest-part fraction. If all p_i<=1/2, alpha/|V|=max p_i (also follows from the original isoperimetric bound). Otherwise ignore all coordinates with p_i<1/2 and sum the larger mass of each complementary pair of atoms on the remaining coordinates. A monotone weighted-majority family attains the upper bound. This gives a direct formula for both alpha and IR, with exact finite regression 5363 cases. A derived companion, not a new original count or cleared novelty claim.

## Nonmonotone positive weights: strict obstruction

[Agent 98 counterexample](results/nonmonotone-counterexample-agent98.md): in the six-factor ternary grid, 59 heavy lonely cells have common nonneighbors exactly themselves and a six-vertex triangular prism. Give those cells 729 clones each and all other cells one clone. Then **alpha=43013 and IR=43014**. The unrestricted positive-weight extension is false, whereas separately monotone (and original product) weights remain covered by the proof. The actual clone-vertex counterexample, including a strict upper bound for every independent set, passes strict local Lean 4.36.0-rc2 and independent leanchecker: [source](sims/PrismBlowup98.lean), blob `3cc971cd0d041079bfd0807d0d32e1066db701a1`. The exact IR upper bound is analytic in the manuscript. A128's d<=3 positive theorem is consistent; minimal counterexample dimension 4, 5 or 6 remains open. Independent companion review pending; no new original count.
