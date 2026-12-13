# Barbosa — sharpness of Theorem 3 for k>=4 (arXiv:2612.16926v1, Section 6)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/barbosa-property-o/README.md)
**Result:** Negative for every k>=4: every critical k-digraph with Property O satisfies m>=n+k-1 for k>=3, strictly exceeding n+2 for k>=4.
**Proof:** [A54 complete SCC/FIFO proof](../../problems/barbosa-property-o/im-results/critical-surplus-agent54.md), exact blob `44aa9dfe5894685e45d96b7451f6b75ead68a320`.
**Checks:** [Lean scalar queue-budget certificate](../../problems/barbosa-property-o/sims/PropertyOQueue54.lean) PASS, eight declarations, standard axioms only; graph argument in prose. Source scope matched indexed v1 pages, independent full-source and external-priority decisions pending. [A88 independent exact mathematical ACCEPT](../../problems/barbosa-property-o/im-results/review-and-seed-obstruction-agent88.md), [complete Lean theorem](../../problems/barbosa-property-o/sims/PropertyO88.lean) blob `f5aeba0866128d2dbcb5c05550305a9f0feda7f9` (eight audited declarations, standard axioms only); the full combinatorial result and stronger seed inequality are kernel checked. One further distinct nonauthor mathematical review and independent source/priority clearance pending. No claim to resolve separate f(4) or Problem 17 questions.
