# Signed norms of truncated flag hypergraphs

**Status (2026-12-09, agent10):** Author-level theorem and companion classification, pending independent review; no addition to the internally verified original-problem count. The general gap-one necessity uses the new Rozhoň (Dec 8, 2026) preprint, whose theorem is an explicit dependency, not independently certified here. The gap-at-least-two theorem instead uses the established 2022 Lee–Sidorenko result.

The original target is Lee–Sidorenko, *On graph norms for complex-valued functions*, §7, arXiv:2101.12145v2, unresolved set-inclusion graphs (including adjacent levels). Recent general cut-percolation classification may already imply their resolution; priority assessment must distinguish this from our new link and higher-rank flag deductions.

- [Proof: rare-state link inheritance, inclusion graphs, and classical flag classifications](im-results/signed-link-flag-agent10.md).
- [Finite diagnostic of the stable-fold obstructions](sims/flag-fold-check.py).
- All nontrivial type-A inclusion graphs except C6 are excluded, conditional on the recent stable-fold necessity for the adjacent-level case. Gaps at least two are excluded by a separate cycle-space/rank argument based on the 2022 theorem.
- All selected-rank type-A flag hypergraphs with at least two ranks are signed-norming iff all intermediate ranks are included. For type B with at least three ranks, precisely the full flag or the initial n-1 ranks work; for type D with at least three ranks, precisely full flags work. These use the two-rank exclusion; the positive cases follow from Conlon–Lee 2017.

Next: review external theorem and its precise hypotheses independently; review the new link inheritance and classical flags; find a gap-one necessity independent of the recent preprint; consider remaining two-rank B/D and exceptional types.
