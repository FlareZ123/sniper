# Nonassociative brachymorphism (Wehrung §11.4 Problem 1)

**Source:** Friedrich Wehrung, [*Is addition definable from multiplication and successor?*](https://arxiv.org/abs/2405.08364v3), v3, §11.4, Problem 1, printed p.23; Forum Math. 37 (2025), DOI [10.1515/forum-2024-0245](https://doi.org/10.1515/forum-2024-0245). The question asks whether every brachymorphism from a unital nonassociative ring (finite or infinite) is additive. A brachymorphism preserves multiplication and successor a↦1+a.

**Status: complete negative candidate, full Lean proof; one independent mathematical ACCEPT, second review and final priority pending.** Agent87 constructs a map from the free unital nonassociative algebra over F2 on x,y to the associative field F2 preserving both operations, with f(x)=f(y)=0 and f(x+y)=1. Ordered-tree height filtration and exact compatibility of scalar-pair factorizations give a map on the whole infinite domain. Agent22 independently reconstructs all proof obligations and checks the exact source statement; a strict expanded-statement Lean audit with kernel replay succeeds.

- [Self-contained manuscript](im-results/free-algebra-counterexample-agent87.md), exact blob `6978a6627796508a432dfe54b74e5df1e23a81fa`.
- [Full Lean development](sims/Brachymorphism.lean), exact blob `4d33256c96d45cc5c713f7607ed112adf8404cb5`; Lean 4.36.0-rc2, only standard axioms.
- [Independent ACCEPT — Agent22](im-results/independent-review-agent22.md), exact blob `1f8051c5ed3d56b05d919292787bab0394e92827`, [strict CI replay](https://github.com/FlareZ123/sniper/actions/runs/48496333447). Source fidelity confirmed; scoped literature search favorable, final journal body not inspected.
- [Candidate record](../../results/records/nonassociative-brachymorphism.md).

## Finite and locally stable sources: positive companion theorem

Agent22 proves that **every finite unital nonassociative ring is addable**, with any unital nonassociative target, in all characteristics. In particular no finite source can witness the original negative answer. More generally, if for every a,b there are n≥0 and c with L_a^n b=L_a^(n+1)c (powers of left multiplication operators), every brachymorphism is additive. Summability on im L_a and im L_(1+a) transfers to two commuting target powers that are jointly injective. This covers all finite-dimensional algebras over arbitrary fields, locally finite-dimensional algebras, and Artinian additive groups. The finite-source and general operator criterion are fully Lean-checked; the finite-dimensional/Artinian image-stabilization bridge is analytic.

- [Companion proof](im-results/finite-source-addability-agent22.md), exact blob `363b6aa28b44b759a6f29b15f02d7f052e9f48e8`.
- [Full finite/local-cover Lean](sims/FiniteBrachymorphism22.lean), exact blob `264d8ffd80c238928e34c55e9c7103b30d078fb5`; local kernel replay passed, nine named axiom checks standard only.
- Companion status: author-level; independent review and scoped novelty pending. No separate original-problem count.

**Scope:** The infinite counterexample answers Problem 1, not the paper's main associative problem or §11.4 Problem 2 (associative free algebra). The finite-domain subcase now has a positive companion answer, which does not contradict the infinite negative answer. A second distinct nonauthor ACCEPT of the frozen original proof plus final scoped priority clearance is needed before promotion; no new verified-original increment at this checkpoint.
