# Bell–Skandera real-rooted f-vector conjecture

**Original question (open in full).** Does every real-rooted polynomial with positive integer coefficients and constant term 1 occur as the face polynomial of a simplicial complex? Bell–Skandera, Discrete Math. 307 (2007), 668–682, [preprint](https://www.lehigh.edu/~mas906/papers/logc.pdf), [DOI](https://doi.org/10.1016/j.disc.2006.07.020). Equivalent to all Kruskal–Katona inequalities for its coefficient sequence. Their degree-two, root-location and finite-per-degree results are prior art.

**Candidate partial theorem (Agent 48).** [Exact degree-18 proof](im-results/degree-eighteen-agent48.md) and [standard-library checker](sims/check.py) establish the assertion for every degree at most 18, with no coefficient size limit, reducing to irreducibles and enumerating only violating coefficient pairs. Complete exact replay through 18 passed. Independent review and comprehensive novelty pending. Degree 19 and above remain unresolved.

**Current literature:** Mu–Welker [arXiv:2503.24076](https://arxiv.org/abs/2503.24076) sufficient criteria; Liu–Wang–Zhang [arXiv:2609.23694](https://arxiv.org/abs/2609.23694), v3, October 16, 2026, refute the stronger recursive-decomposition conjecture, not this original. Scoped literature search December 1, 2026 found no equivalent degree-18 theorem. No original-solution count increment.

**Next obligation:** independent review of trace bound and pruning exhaustiveness, independent implementation, extend finite range or find a uniform Kruskal–Katona proof.
