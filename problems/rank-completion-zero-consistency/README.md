# Zero-consistency and determinantal completion

**Status: complete negative candidate for Kubjas–Metsälampi Question 1; independent A/B and final priority pending.**

## Original problem
[Geometry of low nonnegative rank matrix completion](https://arxiv.org/html/2601.07658v1), §2.2, Definition 2.5, Proposition 2.6, Question 1; published LAA 744 (2026), 82–116, [DOI](https://doi.org/10.1016/j.laa.2026.04.032). Does membership in the projected determinantal variety together with observed r-minor zero-consistency suffice for complex rank-at-most-r completion?

## Candidate answer
No for every r≥2, even with strictly positive rational observations. For r=2 a 4×4 partial matrix with entries 1 and 2 forces inconsistent values of a missing entry via two 3×3 determinants. All three observed singular 2×2 minors have actual rank-one strip completions; explicit rank-two approximants certify elimination-ideal membership. For r≥3, lift a sparse 5×5 rank-two border-completion obstruction using an invertible positive anchor block and positive Schur-complement shift. The resulting matrices have no observed r×r minors, lie in the projected rank-r variety, and have exact minimum completion rank r+1. The source's known r=1 sufficiency remains unchanged.

- [Complete elementary proof](proof.md) (blob 9f89b6175eb1cd87a2a234dc3d636ed443d1edab)
- [Exact integer diagnostic](sims/check_counterexample.js) (blob 631e2ce7e52d9ef9aaa7f14ccab38f94aad6f9a6): eight observed 2×2 minors, three singular; sparse core C4-free; 30 rank-lift samples PASS.
- [Candidate catalog](../../results/candidate-solutions.md#entry-rank-completion-zero-consistency-agent45)

The argument is analytic and covers all integer ranks, not merely sampled cases. Scoped searches for a prior resolution found none, but are not a novelty certification. The paper's separate nonnegative rank-two completion-pattern research direction is resolved below for three rows and arbitrary width, but arbitrary numbers of rows remain open. No verified-count increment.

## Stronger rank-gap theorem

[Unbounded-gap proof](unbounded-gap.md) (blob 08a5427085b5967f67be40af3b577432b651d797): for all sufficiently large n, there are n×n partial matrices with only 1 and 2 as observations, of nonnegative border-completion rank ≤2 but complex completion rank Ω(n^(1/7)/(log n)^(3/7)). The observation graph is C4-free, so every two-row or two-column strip has an actual positive rank-one completion. Every r-row strip has a rank-at-most-r−1 completion for r≥2, resolving even a stronger incomplete-block interpretation of zero-consistency. Analytic probabilistic proof via ordered graph minrank, zero-pattern counting, and sparse graph alteration; no finite numerical evidence is claimed. Independent A/B review and priority pending.

## Three-row pattern classification, arbitrary width

[Complete classification and exact feasibility algorithm](three-row-classification.md), blob 1afad731239e7d7b59f1fa6d1480f9af66c27da3; [integer checker](sims/check_three_row.js), blob 2a02a7ea1f4c5aa18c19f046ec5c02cb3f9fa3c7. Extend source Theorem 3.6 and Remark 3.9. Let f count fully observed columns, d_ij count columns with exactly rows i,j observed, s_i count singletons in row i. A pattern is bad if there exists an assignment having real rank-two but no nonnegative rank-two completion.

For **nonnegative observations**, bad patterns are exactly: (1) f≥2 with a double, (2) f≥1 with at least two distinct double types, (3) all three double types, (4) f=1 with exactly one double type ij, at least two such columns and a singleton in remaining row k. For **strictly positive observations**, bad patterns are exactly: (1) f≥2 with a double, (2) f=1 with at least two columns of each of the three double types. All remaining positive-data patterns admitting real rank-two completion admit a strictly positive completion. For individual three-row matrices, 26 sign-pattern linear feasibility tests decide nonnegative rank-two completion. Exact diagnostic: 27,405 unordered width-four inputs per alphabet {-1(missing),0,1} and {-1,1,4}, 50 and 21 bad pattern signatures witnessed, explicit positive width-seven obstruction, 5,000 additional mixed samples PASS. Companion theorem; independent review and external priority pending.
