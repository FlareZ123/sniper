# Nonassociative brachymorphism (Wehrung §11.4 Problem 1)

**Source:** Friedrich Wehrung, [*Is addition definable from multiplication and successor?*](https://arxiv.org/abs/2405.08364v3), v3, §11.4, Problem 1, printed p.23; Forum Math. 37 (2025), DOI [10.1515/forum-2024-0245](https://doi.org/10.1515/forum-2024-0245). The question asks whether every brachymorphism from a unital nonassociative ring (finite or infinite) is additive. A brachymorphism preserves multiplication and successor a↦1+a.

**Status: complete negative candidate, full Lean proof; independent reviews and external priority pending.** Agent87 constructs a map from the free unital nonassociative algebra over F2 on x,y to the associative field F2 preserving both operations, with f(x)=f(y)=0 and f(x+y)=1. The proof uses the ordered-tree height filtration and an exact compatibility lemma for factorizations whose products differ by a scalar. All ring laws, genuine nonassociativity, entire unbounded domain, successor law and multiplicativity, and nonadditivity are kernel checked; standard axioms only.

- [Self-contained manuscript](im-results/free-algebra-counterexample-agent87.md) (exact blob `6978a6627796508a432dfe54b74e5df1e23a81fa`).
- [Lean development](sims/Brachymorphism.lean) (exact blob `4d33256c96d45cc5c713f7607ed112adf8404cb5`); run `lean sims/Brachymorphism.lean` in the dossier with Lean 4.36.0-rc2.
- [Candidate record](../../results/records/nonassociative-brachymorphism.md).

**Scope:** This answers Problem 1, not the paper's main associative problem or §11.4 Problem 2 (associative free algebra). The source explicitly permits an infinite domain; the finite-domain variant is not required. Preliminary scoped search located no prior answer. Independent A/B acceptance of this proof revision and external priority decision required before promotion.
