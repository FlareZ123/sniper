# Capped graph biclique-cover exponent

**Original source:** Cardinal–Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, [§6 open questions](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html), [arXiv:2507.00252v1 §7](https://arxiv.org/html/2507.00252v1#S7). Ordered graph with cap rule i<r<t<j, it,rj edges ⇒ ij edge. Question: does every n-vertex capped graph admit a biclique cover of total vertex-membership weight O(n log² n)?

**Status:** COMPLETE AUTHOR-LEVEL CANDIDATE, affirmative, 2026-12-05. Awaiting independent A/B and scoped novelty gate; no verified increment.

- [Complete proof](im-results/quadratic-cover-agent14.md) `b631e1a44c5a2f71bc7e45cdca19ac58df40a53c`: O(n log²(n+1)) weight, even O(log²(n+1)) local memberships. Exact forced point–interval families and amortized dyadic residual rectangles. Prior-implied Ω(n log² n) dominance-grid gives sharp exponent. Cover allows overlapping edges, not claimed for partitions.
- [Lean core](sims/CappedQuadraticAgent14.lean) `26a521a2c4b8f20f728dec6de1e4b5a5d48607da`: 13 named theorems, kernel PASS; standard axioms only. Finite extrema existence, standard point–interval decomposition and global cover assembly analytic.
- [Exact diagnostic](sims/capped_quadratic_cover.py) `15732472f45803f4edbb0059c19218a5fa1d206c`: all ordered capped graphs through n=6 (10,115) and 400 seeded samples through n=64 PASS, exact cover equality and local charge inequalities.
- [Earlier partial partition result](im-results/asymmetric-threshold-partition-agent14.md) `80b14c48acdac9b64c155436a022fe484288295b`: O(n log³ n/log log n) biclique **partition**, still relevant to stronger partition requirement; superseded for original cover question.
- [Candidate catalog](../../results/candidate-solutions.md#entry-capped-graph-quadratic-agent14); [partition companion](../../results/partial-results.md#entry-capped-graph-agent14).
