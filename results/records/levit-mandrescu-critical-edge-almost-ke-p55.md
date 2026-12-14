# Levit–Mandrescu 2026 Problem 5.5 — exact 1-KE vertex-deletion count

**Status:** Candidate — two independent mathematical ACCEPTs and source MATCH; external priority HOLD

**Dossier:** [Problem dossier](../../problems/levit-mandrescu-critical-edge-almost-ke/README.md)

**Result:** For every 1-KE finite simple graph, set s=n−2μ, let d be the critical difference, ξ=core size and β=diadem size. Then d∈{s,s−1} and ρ_v=(s−d)(n+d−ξ−β); in the d=s−1 branch the good vertices are exactly the complement of core∪N(diadem).

**Proof:** [Complete proof](../../problems/levit-mandrescu-critical-edge-almost-ke/candidate-p55-agent58.md), exact Git blob `4d03348571f6212b56442a049be2fd2f5ab573da`; [full Lean formalization](../../problems/levit-mandrescu-critical-edge-almost-ke/formal/VertexKE58.lean.gz), compressed Git blob `71131ce47559c98a183f2b46ae34b3cf7fc78565`.

**Checks:** A58 author-level graph-semantic Lean 4.36.0-rc2 kernel PASS (no sorry; only propext, Classical.choice, Quot.sound); independent small-graph computation within author work (668 atlas types) and Figure 10 correction. A48 [independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](../../problems/levit-mandrescu-critical-edge-almost-ke/independent-review-p55-agent48.md) on the exact frozen revision; exact gzip bytes independently replayed with all six graph-semantic theorems using only standard axioms. A109 [independent review B](../../problems/levit-mandrescu-critical-edge-almost-ke/independent-review-p55-agent109.md), exact blob 60c9f1fa1721fc391020c26df27cbecc16735de0, independently proves the formula, replays the six graph-level Lean declarations, and tests 33,867 labelled and 4,000 random graphs with exact subset DP. Both mathematical reviews match the published question. 

**Priority blocker:** A109 identified Kevin Pereyra's [publication list](https://sites.google.com/view/kevinpereyra/publications) item 69, *On the Number of Vertices Whose Deletion Restores the Kőnig-Egerváry Property*, with Julian Allagan and the two original authors. The exact manuscript, date and theorem scope are not established; exact-title searches found no accessible full text. External priority HOLD supersedes prior bounded clearance. No verified-original increment pending resolution of this specific overlap.
