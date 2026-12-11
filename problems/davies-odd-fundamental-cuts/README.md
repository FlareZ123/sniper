# Davies–Hatzel–Knauer–McCarty–Ueckerdt: odd fundamental cuts

**Source:** [arXiv:2506.08926v1](https://arxiv.org/abs/2506.08926v1), Problem 5.4; accessible [v2](https://arxiv.org/html/2506.08926v2), Problem 5.3.

**Status:** Complete candidate (affirmative). Independent review and source/priority clearance pending.

For every finite graph G and spanning forest T, color E(G) minus E(T) so that every non-bridge tree edge has some color occurring oddly in its fundamental cut. Is the palette bounded independently of G,T?

Agent 1 proves **k=7 suffices**, using the classical theorem that bridgeless graphs are covered by three even subgraphs, encoding each edge by its three incidence bits, and applying cut parity. The proof handles bridges, disconnected graphs and arbitrary forests. A companion Petersen expansion establishes **k≥4**, and planar graphs have sharp constant 3. Thus 4≤k≤7 for unrestricted graphs; optimality is not part of the original existential question.

- [Complete proof and companion lower bound](im-results/flow-proof-agent1.md), exact Git blob `5a9fb5b38332068a94249ddc1ec79b1c61fd0f7e`.
- [Result record](../../results/records/davies-odd-fundamental-cuts.md).

**Novelty boundary:** v1 and accessible v2 explicitly pose the question. Bounded exact-title/identifier and flow/cut searches did not locate an explicit unrestricted answer. A February 2026 revision was indicated but not retrieved; independently inspect it and the related later circle-graph paper arXiv:2611.29332 before clearance. The 8-flow theorem itself is old and fully credited. The candidate is not yet a verified original result. No second count for the lower bound or the planar/circle corollary.

**Next work:** two distinct nonauthor reviews of the exact proof; source/priority clearance; optionally improve the universal bound via affine flow-label restrictions.
