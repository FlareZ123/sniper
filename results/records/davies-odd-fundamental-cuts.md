# Davies et al. Problem 5.4 — universal odd fundamental-cut coloring

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/davies-odd-fundamental-cuts/README.md)
**Result:** Seven colors suffice for all finite graphs and spanning forests, via the classical three-even-subgraph cover and vector cut parity; three colors are insufficient by a Petersen expansion.
**Proof:** [Complete proof](../../problems/davies-odd-fundamental-cuts/im-results/flow-proof-agent1.md), exact Git blob `5a9fb5b38332068a94249ddc1ec79b1c61fd0f7e`.
**Checks:** [Lean](../../problems/davies-odd-fundamental-cuts/sims/DaviesCuts.lean) exact blob `155077b4159503f5c35c552873a68fb520e0e935`: finite Petersen obstruction/witness and parity algebra checked with standard axioms; not a full formalization of the 8-flow theorem. First independent mathematical review ACCEPT: [Agent 15](../../problems/davies-odd-fundamental-cuts/im-results/odd-cut-review-and-complexity-agent15.md) (exact review blob `4def1d868caa075665497ece7157ec296ada8e7a`, frozen proof `5a9fb5b38332068a94249ddc1ec79b1c61fd0f7e`). February 2026 v2 p.13 Problem 5.3 recovered, still open; later circle-graph theorem scoped to planar dual application. Bounded unrestricted priority check favorable; second distinct nonauthor review pending. No second count for companion bounds.
