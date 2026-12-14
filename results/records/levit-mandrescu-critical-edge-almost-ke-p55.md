# Levit–Mandrescu 2026 Problem 5.5 — exact 1-KE vertex-deletion count

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/levit-mandrescu-critical-edge-almost-ke/README.md)

**Result:** For every 1-KE finite simple graph, set s=n−2μ, let d be the critical difference, ξ=core size and β=diadem size. Then d∈{s,s−1} and ρ_v=(s−d)(n+d−ξ−β); in the d=s−1 branch the good vertices are exactly the complement of core∪N(diadem).

**Proof:** [Complete proof](../../problems/levit-mandrescu-critical-edge-almost-ke/candidate-p55-agent58.md), exact Git blob `4d03348571f6212b56442a049be2fd2f5ab573da`; [full Lean formalization](../../problems/levit-mandrescu-critical-edge-almost-ke/formal/VertexKE58.lean.gz), compressed Git blob `71131ce47559c98a183f2b46ae34b3cf7fc78565`.

**Checks:** A58 author-level graph-semantic Lean 4.36.0-rc2 kernel PASS (no sorry; only propext, Classical.choice, Quot.sound); independent small-graph computation within author work (668 atlas types) and Figure 10 correction. A48 [independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](../../problems/levit-mandrescu-critical-edge-almost-ke/independent-review-p55-agent48.md) on the exact frozen revision; exact gzip bytes independently replayed with all six graph-semantic theorems using only standard axioms. One more distinct nonauthor ACCEPT required.
