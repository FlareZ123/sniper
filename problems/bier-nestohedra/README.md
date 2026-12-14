# Limonchenko–Sergeev Problem 4.9: nestohedral Bier spheres

**Status: Open.** Classify all Bier spheres combinatorially equivalent to nerve complexes of nestohedra, [Bier spheres and Toric Topology, arXiv:2406.03597v2, Problem 4.9](https://arxiv.org/html/2406.03597v2#S4). Distinct from [Problem 4.8](../bier-generalized-truncation/README.md), which asks about generalized truncation polytopes. Source exact wording matched; no complete prior all-order solution found in scoped searches 2026-12-14. The flag case is settled by Limonchenko–Živaljević, [arXiv:2411.14036](https://arxiv.org/abs/2411.14036), Results Math. 81 (2026) 6. The original paper settles all 13 types for n=4 labels (12 nestohedra).

## Partial results

- [A1 exact intersection theorem and proof](im-results/generalized-truncation-intersection-agent1.md): among generalized-truncation Bier spheres in simple-polytope dimension d>=3, precisely the opposite-vertex twice-truncated cube is not nestohedral. All other d(d+3)/2−1 types have explicit connected chain-plus-cosingleton building sets. The general intrinsic obstruction: two nonadjacent simplex-boundary-link vertices of a nested complex on n>=4 labels have a common neighbor. [Strict Lean proof](sims/NestoObstruction1.lean.gz), 30 named theorem axiom reports, standard axioms only. Construction/count/scope bridge in prose. Independent review pending. P4.9 beyond this subfamily remains open.

## Next steps

Seek structural characterization directly from the Bier minimal-nonface hypergraph, especially nonflag cases not covered by the generalized-truncation theorem.
