# Capped graph biclique-cover exponent

**Original source:** Cardinal–Yuditsky, ESA 2025, [§6 open questions](https://drops.dagstuhl.de/storage/00lipics/lipics-vol351-esa2025/html/LIPIcs.ESA.2025.67/LIPIcs.ESA.2025.67.html), arXiv:2507.00252v1 §7. Ordered graph with cap rule i<r<t<j, it,rj edges ⇒ ij edge. Question: does every n-vertex capped graph admit a biclique cover of total vertex-membership weight O(n log² n)?

**Status:** open; author-level substantial partial improvement, no verified increment. Original upper O(n log³ n), lower Ω(n log² n) prior-implied via dominance-grid example.

- [A14 proof](im-results/asymmetric-threshold-partition-agent14.md) `80b14c48acdac9b64c155436a022fe484288295b`: biclique *partition* O(n log³ n/log log n) by asymmetric threshold pieces. Globally, row lists sum O(n log n), query lists O(n log² n); b-ary prefix partitions with b=ceil(log₂ n) save a log log factor. Lower example and dynamic laminar ancestor characterization also recorded.
- [Lean core](sims/CappedThresholdAgent14.lean) `71c128c07d8706b72a5f2bd702921ecda50259b3`: threshold iff, least threshold, empty threshold, nested future and noninterleaving maximal endpoint lemmas; Lean 4.36.0-rc2 Std PASS, four axioms-free and one propext only. Analytic partition proof not fully formalized.
- Scope: distinct from [geometric L and box question](../geometric-biclique-cover-sharp-bounds/README.md); scoped search 2026-12-05 did not locate matching improved upper. Independent review/priority pending.
- Next: exploit persistent laminar forest or share threshold pieces to attain O(n log² n), or prove a stronger lower bound.
