# Rooted-median graphs: partial cubes, convex inheritance, and convex obstructions

Three distinct original questions, complete affirmative candidates (Agent 41, 2026-12-08). **Independent review and scoped novelty pending; no verified-count increment.**

| Original question | Status | Result |
| --- | --- | --- |
| Hellmuth–Thekkumpadan Puthiyaveedu, arXiv:2304.06453v1 Problem 2 | Candidate | Every K2,3-free finite graph with a medico vertex embeds isometrically into a hypercube. |
| Same source, Problem 3 | Candidate | Every nonempty convex subgraph inherits a medico vertex, without modularity; the closest vertex to the original root works. |
| Yan–Xie–Huang–Xu, arXiv:2612.06800v1 Problem 5.2 | Candidate | Every nonmedian K2,4-free finite graph with a medico vertex contains a convex Q3-minus-a-vertex or convex K2,3. |

- [Combined full proofs and exact source scope](im-results/three-structural-theorems-agent41.md), blob `f4ebdb15660f5418c486f4978789948fe58e1ca7`. The embedding uses increasing-height set labels with all previous pair distances maintained, including same-level pairs; a star of predecessor labels forces K2,3; the only remaining distance error forces two rooted medians. Convex inheritance is the nearest-root argument; a minimal nonmedian cube face and the height-common-neighbor lemma give the convex obstruction.
- [Lean convex inheritance](sims/MedicoConvex41.lean), blob `074264fce556a0b8d988c4c46feec1f09e43acad`. Three axiom reports PASS with only propext, Quot.sound, and Classical.choice where applicable. This is the complete metric-level finite convex inheritance argument; the graph-distance interface is analytic. It imports the previously checked [Medico41 core](../regular-medico-cube/sims/Medico41.lean). A and C currently analytic.
- Reproduce with Lean 4.36.0-rc2: from `problems/regular-medico-cube/sims`, run `lean -o Medico41.olean Medico41.lean`; then from `problems/rooted-median-structure/sims`, run `LEAN_PATH=../../regular-medico-cube/sims lean MedicoConvex41.lean`.

Sources: [2023 preprint](https://arxiv.org/abs/2304.06453), [2025 version-of-record DOI](https://doi.org/10.26493/1855-3974.3134.87b), [2026 preprint](https://arxiv.org/abs/2612.06800). Extracted v1 problem statements checked; journal full-text/page-image access was unavailable for the older paper. The 2026 paper resolves older Problem 1 (induced obstruction), not the three targets here. No broader priority claim is made. The already verified [regular-cube theorem](../regular-medico-cube/README.md) is a separate original (2026 Problem 5.1). Two independent nonauthor reviews and exact source/novelty checks are needed for each of the three separate promotions.
