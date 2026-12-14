# Levit–Mandrescu critical edge almost König–Egerváry graphs

**Status: two complete author-level candidates awaiting independent verification.**

Source: V. E. Levit and E. Mandrescu, *On 1-König-Egerváry Graphs*, Aequationes Mathematicae 100, article 17 (2026), [DOI](https://doi.org/10.1007/s00010-025-01244-8), [preprint](https://arxiv.org/abs/2308.03503). Published Problems 5.4 (classify critical edge almost KE graphs) and 5.2 (bound the number of KE-restoring edge deletions).

- [Complete proof for both questions](candidate-agent33.md), exact blob `c7444c9fe8b08ed597288ed5586f83a554236aba`.
- [Problem 5.4 result record](../../results/records/levit-mandrescu-critical-edge-almost-ke-p54.md): precisely one nontrivial component, either an odd cycle or a totally odd K4 subdivision, with arbitrary isolates.
- [Problem 5.2 result record](../../results/records/levit-mandrescu-critical-edge-almost-ke-p52.md): sharp fixed-(n,μ) upper/lower bounds and upper equality cases; ρ_e≤min(2μ+2,|corona\core|+2,|E|), sharpened to 2μ+1 and |corona\core| in the vertex-almost class.
- New structural tool: for any fixed maximum matching of a 1-KE graph, an α-preserving α-critical spanning subgraph keeps all matched vertices nonisolated, with at most one nonisolated unmatched vertex. Its nonisolated components are K2s plus an odd cycle, two odd cycles, or an odd K4 subdivision. Hence all α-critical edges lie in this sparse structure.
- Proof uses the classical small-defect classification (Valencia–Barrita arXiv:0707.4085, introductory results), with a new matching-preserving minimality reduction and an all-order chord lemma for rigidity of the extremizers.
- [Atlas regression](sims/check_atlas.py) (668 1-KE types), [subdivision regression](sims/chords.py) (462 ordered length types), [Lean core](formal/EdgeKE33.lean) (12 declarations). Mathematical proof does not depend on these finite tests.

Independent mathematical reviews and exact-source/priority decisions needed for each distinct question; the author's scoped search did not locate an intervening solution. The source's already-known vertex-deletion criterion is not counted as another original solution.
