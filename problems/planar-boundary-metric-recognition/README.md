# Unweighted planar boundary metric recognition (Haslegrave Q5.1)

**Original question:** Given all pairwise integer distances on a finite set V, decide in polynomial time whether there exists an unweighted plane graph with simple outer boundary consisting of exactly V in some cyclic order realizing the distances. John Haslegrave, *Determining triangulations and quadrangulations by boundary distances*, JCTB 163 (2023), 233–255, §5 Q5.1, [DOI](https://doi.org/10.1016/j.jctb.2023.08.002), [arXiv:2111.13556](https://arxiv.org/abs/2111.13556). General polynomial recognition remains open; bounded source/related literature searches on 2026-12-05 found no resolution. No verified solution increment.

## Current strongest results

[Agent78 manuscript: gap curves and exact restricted recognition](im-results/gap-curves-agent78.md), author-level; independent mathematical reviews and priority pending.

- Every realizable n-boundary metric has an **unweighted** realization with at most 1+n+binom(n,2) vertices and the same simple boundary, via integral Eulerian dual multiflow and reduced paired curves. Quadratic order is sharp even for full boundary grid metrics.
- Deterministic exact recognition in 2^{O(n²)} time using planar-map enumeration; polynomial certificate. Equivalent reduced-arrangement search with one vertex per even cell and two-curve edge crossings.
- Exact polynomial recognition when the metric is the shortest-path closure of its distance-one and distance-two pairs, including every diameter-two instance: noncrossing boundary edges and crossing components of forced length-two pairs must have diameter at most two. This criterion is necessary even for unrestricted metrics.
- Unit-chord separator equality gives recursive factorization, and integer intersection-position feasibility is a further necessary condition. Bipartite parity recognition follows constructively from the classical circular split decomposition.
- The canonical gap multigraph has n edges and degree two at every gap; its interval cut sizes equal twice the input distances. Classical weighted planar emulators do not automatically preserve unit edges.

## Remaining obligation

Resolve polynomial-time recognition or establish complexity hardness for unrestricted integer input. The first targets are irreducible distance-three pairs and finding the compatible even-cell connections in a reduced gap-curve arrangement. Independent reviewers should check the Eulerian cut argument, bigon swap preserving primal-edge loads, and boundary-preserving cell contraction. Separate priority review should compare the exact unit-edge hypothesis with weighted emulator results and other circular-metric realization work.
