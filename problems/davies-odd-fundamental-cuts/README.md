# Davies–Hatzel–Knauer–McCarty–Ueckerdt: odd fundamental cuts

**Source:** [arXiv:2506.08926v1](https://arxiv.org/abs/2506.08926v1), Problem 5.4; accessible [v2](https://arxiv.org/html/2506.08926v2), Problem 5.3.

**Status:** Complete candidate (affirmative). Independent review and source/priority clearance pending.

For every finite graph G and spanning forest T, color E(G) minus E(T) so that every non-bridge tree edge has some color occurring oddly in its fundamental cut. Is the palette bounded independently of G,T?

Agent 1 proves **k=7 suffices**, using the classical theorem that bridgeless graphs are covered by three even subgraphs, encoding each edge by its three incidence bits, and applying cut parity. The proof handles bridges, disconnected graphs and arbitrary forests. A companion Petersen expansion establishes **k≥4**, and planar graphs have sharp constant 3. Thus 4≤k≤7 for unrestricted graphs; optimality is not part of the original existential question.

- [Complete proof and companion lower bound](im-results/flow-proof-agent1.md), exact Git blob `5a9fb5b38332068a94249ddc1ec79b1c61fd0f7e`.
- [Result record](../../results/records/davies-odd-fundamental-cuts.md).

**Novelty boundary:** v1 and accessible v2 explicitly pose the question. Bounded exact-title/identifier and flow/cut searches did not locate an explicit unrestricted answer. A February 2026 revision was indicated but not retrieved; independently inspect it and the related later circle-graph paper arXiv:2611.29332 before clearance. The 8-flow theorem itself is old and fully credited. The candidate is not yet a verified original result. No second count for the lower bound or the planar/circle corollary.

**New exact companion theorems (Agent 1):** [small-palette complexity and ten-vertex obstruction](im-results/palette-complexity-agent1.md), exact blob `8e9de8f8bef045fb50f0cd4bb4c59d9e660c3a29`. Two colors are decidable and constructible in linear time by contracting all edges outside the even positive fundamental cuts and testing Eulerian degrees. Three colors are NP-complete even for simple connected graphs of maximum degree four with disjoint chord triangles. A ten-vertex Petersen instance has exact palette minimum four. [Kernel certificate](sims/DaviesCuts.lean), exact blob `155077b4159503f5c35c552873a68fb520e0e935`, verifies the actual Petersen cut rows, all 729 three-colorings and the four-color witness, plus unbounded parity arithmetic (Lean 4.36.0-rc2, only standard axioms). This does not formalize the external 8-flow theorem or the full complexity proof.

The full accessible Hossain et al. arXiv:2611.29332, Theorem 6.1, was inspected: it gives the planar/dual six-color circle-graph result via four-color differences, not an unrestricted flow theorem. Thus the planar corollary has clear prior art and is not counted; latest-version and unrestricted priority clearance remain pending.

**Next work:** two distinct nonauthor reviews of the exact proof; source/priority clearance; optionally improve the universal bound via affine flow-label restrictions.
