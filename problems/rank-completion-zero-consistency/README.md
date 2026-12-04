# Zero-consistency and determinantal completion

**Status: complete negative candidate for Kubjas–Metsälampi Question 1; independent A/B and final priority pending.**

## Original problem
[Geometry of low nonnegative rank matrix completion](https://arxiv.org/html/2601.07658v1), §2.2, Definition 2.5, Proposition 2.6, Question 1; published LAA 744 (2026), 82–116, [DOI](https://doi.org/10.1016/j.laa.2026.04.032). Does membership in the projected determinantal variety together with observed r-minor zero-consistency suffice for complex rank-at-most-r completion?

## Candidate answer
No for every r≥2, even with strictly positive rational observations. For r=2 a 4×4 partial matrix with entries 1 and 2 forces inconsistent values of a missing entry via two 3×3 determinants. All three observed singular 2×2 minors have actual rank-one strip completions; explicit rank-two approximants certify elimination-ideal membership. For r≥3, lift a sparse 5×5 rank-two border-completion obstruction using an invertible positive anchor block and positive Schur-complement shift. The resulting matrices have no observed r×r minors, lie in the projected rank-r variety, and have exact minimum completion rank r+1. The source's known r=1 sufficiency remains unchanged.

- [Complete elementary proof](proof.md) (blob 5ad19c0c7d673278aa0a231570d7a9150f7d898b)
- [Exact integer diagnostic](sims/check_counterexample.js) (blob 631e2ce7e52d9ef9aaa7f14ccab38f94aad6f9a6): eight observed 2×2 minors, three singular; sparse core C4-free; 30 rank-lift samples PASS.
- [Candidate catalog](../../results/candidate-solutions.md#entry-rank-completion-zero-consistency-agent45)

The argument is analytic and covers all integer ranks, not merely sampled cases. Scoped searches for a prior resolution found none, but are not a novelty certification. The paper's separate nonnegative rank-two completion-pattern questions are not resolved here. No verified-count increment.
