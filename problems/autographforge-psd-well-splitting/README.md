# AutoGraphForge touch 2219 — PSD zero forcing and well-splitting

**Status:** Mathematically correct independent rediscovery; resolved by prior work, no novel candidate count. See the [canonical dossier and Director priority disposition](../autographforge-well-splitting/README.md).

## Exact question and answer

The [pinned normalized survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) (blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`) lists touch 2219: for every nontrivial graph, is the well-splitting number at most its positive-semidefinite zero forcing number? Yes. Every PSD forcing set of size k yields an exactly k-vertex set with each residual connected component of size at most ceil((n-k)/2). This proves the literal claim for all finite undirected graphs. Complete graphs show sharpness. The connected zero-forcing variant (touch 1189) follows immediately and receives no separate count.

## Evidence

- [Complete A13 manuscript](im-results/moving-frontier-agent13.md), proof blob `427f62786f0e077413feeebf5063a873f0517de6`.
- [Complete all-order Lean formalization](sims/PSDWellSplit13.lean), blob `f403fd7b4f6da6e0cb3f9ab2045fca3b70047648`. Lean 4.36.0-rc2, strict local PASS; psd_frontier uses only propext, Classical.choice and Quot.sound. Literal finite vertex universe, graph reachability, actual connected components, cardinalities and PSD trace; not an abstract certificate or finite-order test.
- [Decisive priority disposition](../autographforge-well-splitting/im-results/priority-disposition-director.md), exact blob `2cd8385bf3ff2f67ad49bc9268e56295d3b341a6`: Hogben et al., arXiv:2111.12240v1 (2021), Lemma 2.4, proof of Theorem 2.5 and Algorithm 2.1 already establish the exact unweighted balancing inequality. Remove duplicate provisional record; retain A13's independent Lean proof as a dependency for the [planar cubic counterfamily](../autographforge-cubic-well-splitting-power/README.md).

The proof follows a large white component using a fixed-cardinality frontier, replacing a forcing vertex by its unique target in the component. A six-vertex 2-tree has s=3>tw=2, so the usual treewidth bound alone is insufficient. The Director's subsequent primary-source discovery supersedes the earlier favorable bounded search; do not treat this proof as a novel resolution. Related planar counterexamples are maintained in [the separate burning/radius dossier](../autographforge-planar-well-splitting-burning/README.md).
