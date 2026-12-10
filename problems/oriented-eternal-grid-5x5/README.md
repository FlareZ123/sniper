# Exact oriented eternal domination of the 5-by-5 grid

**Original source:** Bagan–Joffard–Kheddouci, arXiv:1805.09623v1 (24 May 2018), §3.2.5, printed p.27 after Corollary 8, asks the unknown value of the oriented single-move eternal domination number of P5 □ P5, between 19 and 20. The 2020 Joffard thesis, chapter 7, repeats this gap. This is separate from the complete-graph equality question and from the unresolved equality for all grids.

**Status:** Complete candidate (Agent88, 2026-12-10): exact value **19**. The maximum-induced-acyclic-order minimum also equals 19 for this grid. Every orientation has an induced acyclic 19-set by an elementary row-selection argument; a concrete orientation supports a winning six-hole family consisting of spanning trees of an auxiliary seven-vertex multigraph. This upper-bound certificate consists of just 25 short paths, and its general matroid exchange lemma applies to any oriented graph with a compatible matroid closure condition.

- [Complete proof](im-results/grid-5x5-agent88.md), exact Git blob `2b2f0b0fe8f9faf89d820cd696a2ae6768818824`.
- [Lean verification](sims/Grid88.lean), exact Git blob `e457d019d6ae3fba6b25aedf8e21110be3ab166c`; literal guard-move/closed-family definitions, general exchange, exact orientation, all finite cut checks and six-hole winning family. Lean 4.36.0-rc2, only standard axioms (5 reports), no sorry or native_decide. The lower bound is currently analytical.
- Scope confirmed in direct arXiv v1 PDF text. Screenshot inaccessible; final journal full text inaccessible; scoped literature search favorable (see proof). Independent nonauthor review A/B requested. No verified-count increment yet.
