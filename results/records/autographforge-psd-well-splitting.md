# AutoGraphForge touch 2219 — well-splitting versus PSD zero forcing

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/autographforge-psd-well-splitting/README.md)
**Result:** For every finite graph, every PSD forcing set of size k gives an exactly k-vertex separator leaving components of order at most ceil((n-k)/2); hence s(G)≤Z_+(G).
**Proof:** [Complete A13 manuscript](../../problems/autographforge-psd-well-splitting/im-results/moving-frontier-agent13.md), exact blob `427f62786f0e077413feeebf5063a873f0517de6`.
**Checks:** [All-order Lean theorem psd_frontier](../../problems/autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), blob `f403fd7b4f6da6e0cb3f9ab2045fca3b70047648`, strict Lean 4.36.0-rc2 PASS, standard axioms only. Direct source match and scoped favorable search; two nonauthor reviews and prior two-sided-width comparison pending. Connected zero forcing corollary not separately counted.
