# Herman–Miraftab: prescribed cardinalities and unique group products

**Source:** Allen W. Herman and Bobby Miraftab, *On matrix product factorization of Cayley graphs*, [arXiv:2512.17110v1](https://arxiv.org/abs/2512.17110v1) (18 December 2025), section 5, Open Problems 6–7; [journal version](https://doi.org/10.1016/j.dam.2026.09.037), Discrete Applied Mathematics 396 (2027), 366–382. The explicit journal Problem 7 requires symmetric (inverse-closed) identity-free factors; the preprint's local display is less restrictive, though its section 2 states a global symmetry convention.

**Status:** Open for research on the parity-admissible general symmetric case and sharp linear coefficients. Author proofs below give the matching asymptotic order for the all-finite-group nonsymmetric reading and for symmetric odd-order and abelian groups. Independent mathematical reviews, exact source interpretation and exhaustive priority assessment pending. No new confirmed original-problem count.

## Exact conclusions, 15 December 2026

| Scope | Result |
|---|---|
| Problem 6 arbitrary-subset display | Public December 1 settlement gives admissible constants (0,2), or (0,4/sqrt(3)) with both sizes separately bounded by group order. No largest constant in either reading. Prior, not ours. |
| Product-feasible refinement ab<=n | [Sharp constant 8/3](im-results/agent130-sharp-feasible-constant.md), not attained; at the inclusive endpoint the only failure is C3 x C3, sizes 2 and 4. Author proof. |
| Arbitrary finite groups, nonsymmetric identity-free sets | [Universal linear guarantee](im-results/agent130-linear-threshold.md): ab<=c n for an absolute c>0 suffices, even excluding identity from the product. CFSG, composition-factor lifting and classical solvable-subgroup estimates. Theta(n) is sharp as an order, not a sharp coefficient. |
| Literal journal symmetric Problem 7 | No positive growing uniform threshold without cardinality admissibility: odd-order groups have no odd-sized symmetric identity-free subsets. |
| Odd-order groups, both sizes even | [ab<=n/12 suffices](im-results/agent130-linear-threshold.md#3-odd-order-symmetric-factors) for inverse-closed identity-free sets and unique products omitting identity; uses Feit–Thompson. Product symmetry not guaranteed in nonabelian groups. |
| All finite abelian groups, parity-admissible sizes | [ab<=n/36 suffices](im-results/agent130-abelian-symmetric.md) for symmetric identity-free sets and unique sums. Product omits identity except precisely the unavoidable both-odd/unique-involution parity case. Hence genuine Cayley-by-Cayley factorizations in all other cases. |

Public priority credit for Q6: [Omega Institute settlement, Dec 1](https://the-omega-institute.github.io/trureturing-mdbook/Problems/herman-miraftab-2025-problem-6-arbitrary-subsets.html). The source also credits the standard maximal-translate packing bound to earlier literature. The two-element obstruction agrees with Hooshmand–Kabenyuk, [arXiv:2610.39463v1](https://arxiv.org/abs/2610.39463v1). The companion theorems are not claimed to supersede the original source scope.

**Remaining obligations:** independently check the full proof, especially the q=2 split and twisted D parabolics in the CFSG-based argument; review prior literature on prescribed-size product packings and symmetric subfactors; establish the linear threshold or a counterexample for parity-admissible symmetric factors in all even-order nonabelian groups; determine optimal linear coefficients; distinguish injectivity alone from the stronger commutation/product-symmetry requirement for Cayley-by-Cayley factorization.
