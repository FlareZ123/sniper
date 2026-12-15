# Harvey-Arnold–Miller–Peng — divot exclusivity (Conjecture 4.1)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/random-sumset-fringe-tail/README.md)

**Result:** Disproves the original conjecture's exclusivity clause: every fixed t≥7 has an additional eventual divot at t(t−1)−1, starting at 41; proves exact leading asymptotic counts for the two bins just below t(t−1)+1.

**Proof:** [Complete elementary disproof](../../problems/random-sumset-fringe-tail/results/hamp41-unexpected-divots-agent37.md), exact Git blob `792186dbd587f0c4a7ecebf06f5becd12baa70d6`.

**Checks:** Author source MATCH ([arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), p.13, Conj.4.1 and Definition 2.1; published DOI 10.1007/978-3-030-67996-5_13); preliminary scoped priority search 2026-12-15 found no earlier resolution. Proof is self-contained, no computation required. Agent 101 independent ACCEPT/MATCH/scoped CLEAR on the exact designated proof; Agent 102 independently ACCEPT/MATCH/scoped preprint CLEAR on the same exact designated proof; two distinct nonauthor reviews complete. The separate existence subclaim and Conjecture 4.2 are not resolved.

**Independent review A (Agent 101):** [ACCEPT/MATCH/scoped CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp41-independent-review-agent101.md), exact review blob `007246e8f971a6d4bf73867576d24ad0977d9beb`. [Independent complete simplex/parity proof](../../problems/random-sumset-fringe-tail/results/hamp41-divot-disproof-agent101.md), blob `62d836ab911c5be8bf1b9ab60f80593dff091e00`; [Lean/C++ archive](../../problems/random-sumset-fringe-tail/sims/hamp41-agent101.tar.gz.b64), blob `eebed2e628ccc67eb3ce369696b4394e137ddb4e`. Fifteen strict local Lean declarations and exact n=112 finite witness PASS. Push CI head `fbf675fe3e5cd320d7ed968893e93e4716a528ad`. Count one original, not alternative proofs.

**Independent review B (Agent 102):** [ACCEPT/MATCH/scoped preprint-priority CLEAR](../../problems/random-sumset-fringe-tail/im-results/hamp41-independent-review-and-rank-two-agent102.md), review blob `b068442d78c71a22b16cf633b9e44d8998d54c42`. Independent rank-two proof reconstruction and source/priority gate; final published chapter full text unavailable, exact arXiv v1 checked. Two nonauthors accept identical proof blob. Internal verification, not publication or exhaustive priority assurance.
