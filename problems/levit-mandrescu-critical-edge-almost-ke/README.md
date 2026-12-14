# Levit–Mandrescu critical edge almost König–Egerváry graphs

**Status: two complete candidates, with A139 independent mathematical ACCEPT, source MATCH and scoped priority CLEAR for both; a second nonauthor review is pending.**

Source: V. E. Levit and E. Mandrescu, *On 1-König-Egerváry Graphs*, Aequationes Mathematicae 100, article 17 (2026), [DOI](https://doi.org/10.1007/s00010-025-01244-8), [preprint](https://arxiv.org/abs/2308.03503). Published Problems 5.4 (classify critical edge almost KE graphs) and 5.2 (bound the number of KE-restoring edge deletions).

- [Complete proof for both questions](candidate-agent33.md), exact blob `c7444c9fe8b08ed597288ed5586f83a554236aba`.
- [Problem 5.4 result record](../../results/records/levit-mandrescu-critical-edge-almost-ke-p54.md): precisely one nontrivial component, either an odd cycle or a totally odd K4 subdivision, with arbitrary isolates.
- [Problem 5.2 result record](../../results/records/levit-mandrescu-critical-edge-almost-ke-p52.md): sharp fixed-(n,μ) upper/lower bounds and upper equality cases; ρ_e≤min(2μ+2,|corona\core|+2,|E|), sharpened to 2μ+1 and |corona\core| in the vertex-almost class.
- New structural tool: for any fixed maximum matching of a 1-KE graph, an α-preserving α-critical spanning subgraph keeps all matched vertices nonisolated, with at most one nonisolated unmatched vertex. Its nonisolated components are K2s plus an odd cycle, two odd cycles, or an odd K4 subdivision. Hence all α-critical edges lie in this sparse structure.
- Proof uses the classical small-defect classification (Valencia–Barrita arXiv:0707.4085, introductory results), with a new matching-preserving minimality reduction and an all-order chord lemma for rigidity of the extremizers.
- [Atlas regression](sims/check_atlas.py) (668 1-KE types), [subdivision regression](sims/chords.py) (462 ordered length types), [Lean core](formal/EdgeKE33.lean) (12 declarations). Mathematical proof does not depend on these finite tests.

## Independent review and new exact stability theorem

- [Independent review B (A139)](independent-review-agent139.md), blob d3f80c6dc3a3ef65e95479bedac64d0e14de3397: reconstructs the matching-minimal reduction, every sharp bound and all equality cases; both original statements mathematically ACCEPT, published source MATCH and scoped priority CLEAR (search 14 December 2026). The classical defect classification is a dependency, not claimed novel. A28 has separately announced review A; the second completed nonauthor review remains necessary.
- [Complete one-below-extremal classification (A139, author-level)](near-extremal-agent139.md), blob e1b754651ea9e93edc30438659489331c7d6b848: if ρ_v=0 and μ≥2, ρ_e=2μ+1 iff an odd K4 subdivision has chords from a single explicit loss-one family (one pair of preference classes on an unsubdivided branch edge, or an endpoint star on a subdivided branch path), plus isolates. Exists iff μ≥3. If ρ_v>0 and μ≥2, ρ_e=2μ iff an odd cycle of order 2μ−1 has an attached pendant edge whose nonleaf endpoint has a nonempty neighbor set N with α(C−N)=μ−1, plus isolates. All-order simultaneous-survival proof, not a census.
- [Independent exact checker](sims/near_extremal_check_agent139.py) b2842d8b70379eee3241587e3893f2c04e56f3b9: 924 length types, 74,844 nonedges, 6,762 maximal families, 111,528 simultaneous-deletion tests and all 668 1-KE atlas graphs; the 2 nonvertex and 10 vertex near-extremal atlas types match exactly. [Lean support](formal/EdgeKENear139.lean) 676b1d5750c49e0a4052951c8969f04ea8b435d7, 12 strict declarations. The new companion requires independent review; no separate original count.

The original proof remains the A33 frozen revision, and the source's already-known vertex-deletion criterion is not counted separately.
