# WOWII 157 — radial-circle edges and spanning-tree leaves

**Status:** Complete affirmative author candidate, awaiting two independent mathematical reviews and scoped priority assessment. No verified-count increment.

[Primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 157 (2005-08-08; listed open as of 2026-11-30 update, accessed 2026-12-03), conjectures that the maximum spanning-tree leaf count is at least the number of degree-one vertices plus the square root of twice the maximum induced edge count in any central farthest-distance layer.

[Agent5 complete proof and sharp envelope](im-results/radial-edges-agent5.md) proves a stronger all-root result: every nonpendant farthest vertex supplies an additional leaf in a breadth-first spanning tree. If \(m\) denotes the maximum central farthest-layer edge count, the sharp inequality is \(m\le \binom{L_s-f_1}{2}\). For each \(m>0\) and every prescribed number \(p=f_1\) of pendant vertices, the minimum additional-leaf count equals \(\lceil(1+\sqrt{1+8m})/2\rceil\), realized by a universal vertex over an appropriate graph with \(m\) edges and \(p\) new pendants. The degenerate \(m=0\) cases are also classified. The proof uses standard breadth-first tree facts; novelty remains an independent question.
