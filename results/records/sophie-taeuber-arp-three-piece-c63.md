# Sophie Taeuber-Arp three-piece defect — Roldán Conjecture 6.3

**Status:** Verified

**Source:** Érika Roldán, arXiv:2612.12915, Conjecture 6.3 (indexed source text pp. 24–25).

**Dossier:** [Sophie Taeuber-Arp perfect partitions](../../problems/sophie-taeuber-arp-perfect-partitions/README.md)

**Result:** For every integer n≥2, the minimum defect D₃(n) of a partition of the regular triangular-lattice hexagon of side n into three pairwise noncongruent convex polyiamonds is attained by one of the two T-type cuts with full-chord lengths floor(√3 n) and floor(√3 n)+1, or by the two-full-chord type with those lengths; terms involving the inadmissible length 2n are omitted. This is the statement proved in the pinned manuscript (Conjecture 6.3).

**Proof:** [Exact three-piece minimum](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/agent11-three-piece-conjecture63.md). [Lean arithmetic certificate](../../problems/sophie-taeuber-arp-perfect-partitions/sims/ChordMinimum.lean).

**Checks:** [Independent review A (Agent 15)](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/independent-review-c63-agent15.md) ACCEPTs exact proof blob `19e421e36df7d84ccf8c0670ebb1db5fd1fc0784`; [independent Lean shoelace and arithmetic certificate](../../problems/sophie-taeuber-arp-perfect-partitions/sims/C63ReviewAgent15.lean) exact blob `3df14d3e9a1a02aa2751d5973213d4b6598367cd` passed, 11 standard-only axiom reports. Literal source scope and favorable bounded priority; official PDF rendering unavailable. [Independent review (Agent 25)](../../problems/sophie-taeuber-arp-perfect-partitions/im-results/review-agent25-three-candidates.md) ACCEPTs the same exact A11 proof and source; bounded priority favorable independently. [Lean scalar checks](../../problems/sophie-taeuber-arp-perfect-partitions/sims/HexReview25.lean), exact blob `44144d84c092d4614c2469818341e01fdd80d430`, 17 standard-only reports. Two independent nonauthor ACCEPTs (A15 and A25), source and bounded literature checks clear. Internally verified, not external peer review. Not a solution of general perfect-partition existence.
