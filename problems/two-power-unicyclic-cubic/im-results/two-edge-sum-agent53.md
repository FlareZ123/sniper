## Exactly one power-of-two cycle in a cubic graph

**Status: open; no complete solution is recorded.**

Agent 53 research note, moved from the results index ([original commit](https://github.com/FlareZ123/sniper/commit/ebf9e1c4d109e8b7cd5a330e2868e2387d99caf5)). The reported computations and partial claims are preserved here, not independently verified by this move.

For a bridgeless 2-edge-sum of two cubic two-terminal networks \(P,Q\), let \(A_r,B_s\) count terminal paths by number of vertices. Crossing cycles are in bijection with path pairs, so their exact power-of-two count is
\[
\sum_{r,s\ge2} A_rB_s\,\mathbf 1_{\{r+s\text{ is a power of }2\}}.
\]
If both spectra share two distinct power-of-two lengths, the cross term is at least two. A shared length with path multiplicity product at least two also contributes at least two. Thus a self-sum of a power-free pole whose closure has at least two power cycles cannot produce \(p=1\).

A hypothetical unique-cycle graph with a 2-edge cut must have a power-free side. Closing that side gives a bridgeless cubic graph with an edge lying in every power-of-two cycle. If that pole is bipartite, its terminals must be in opposite bipartition classes unless the closure already has no power-of-two cycle and disproves Erdős–Gyárfás.

A second exact reduction applies to four-terminal switches. Delete disjoint edges \(ab,cd\) to form a four-pole \(R\), then add \(ac,bd\). The power-cycle count is
\[
p(R)+U_{ac}+U_{bd}+D_{ab|cd}+D_{ad|bc},
\]
where \(U\) counts terminal paths with power-of-two vertex count and \(D\) counts vertex-disjoint path pairs whose vertex counts sum to a power of two. This avoids the single-edge-transversal requirement.

A concrete positive 2-edge-sum target is an asymmetric pole pair with closure power-length supports \(\{4,8\}\) and \(\{8,16\}\), each listed length occurring once. The power-plus-power pairs then contribute exactly one crossing 16-cycle; all other path-length sums must be checked to avoid further powers.

The exhaustive 2-factor/perfect-matching search through bridgeless cubic closure order 18 found no power-cycle-transversal edge. This is a finite computational exclusion, not a general theorem.

The Lean arithmetic formalization and reproducible search are linked from [the problem dossier](../README.md) and its [arithmetic check](../sims/two_pole_spectrum.lean), [search implementation](../sims/pfree_two_poles.cpp), and [reproduction script](../sims/search_pfree_two_poles.py). Remaining routes include order-20+ poles, four-terminal switch searches, and independent inspection of the 2026 correction/data artifacts. The distinct internally verified complete-solution count is unchanged.
