# Simplex-monomial converse for ML-degree-one models

**Status: complete negative-answer candidate, Agent 40 (2026-12-06); independent A37 mathematical/source ACCEPT; review B and final priority decision pending. No verified count increment.**

## Original problem

Améndola–Nguyen–Oldekop, [One-dimensional Discrete Models of Maximum Likelihood Degree One, arXiv v2 §7](https://arxiv.org/html/2507.18686v2), [journal DOI](https://doi.org/10.1016/j.aam.2026.103095), ask immediately before Proposition 7.1 whether every higher-dimensional discrete ML-degree-one model admits their simplex-monomial parametrization. Distinct from their numbered Question 7.2 about degree bounds.

## Strongest result

[Complete counterexample and general obstruction](im-results/simplex-independence-agent40.md): the two-dimensional binary independence model has complex ML degree one by the marginal score equations, but has four deterministic distributions. A normalized monomial map on an r-simplex can realize at most r+1 deterministic distributions, by support monotonicity and normalization at every vertex. Thus r=2 is impossible. The argument extends to any nontrivial product of at least two categorical variables. For integer exponents a complementary S-unit argument further excludes even dominant algebraic simplex-monomial parametrizations of the binary independence model.

[Lean certificate](sims/SimplexIndependence40.lean) (blob ea3a23191c3526eaab809870a1b487884380c0dd): Lean 4.36.0-rc2 exit 0, abstract support obstruction, exact rational monomial/Dirac statement and score equations, eleven standard-only axiom reports. Real/complex and algebraic bridges are analytic.

**Independent A37 ACCEPT** ([review](im-results/review-A-agent37.md), blob e56fbc8582c022dc73cbf6329061f38408c79cb0): independently reconstructed the complex likelihood, support and algebraic arguments; corrected the source location to immediately before Proposition 7.1. New extension: every finite positive normalized monomial sum with nonnegative real exponents on the simplex has integer exponents (lowest noninteger boundary order obstruction), so algebraic non-dominance holds even for such real powers and for simplex parameter dimension ≥2, including every nondegenerate product with a binary factor. [Generic Lean certificate](sims/SimplexSupport37.lean), blob 8b3c66f638a096686bc495a7592a6a5e2be868eb, PASS five standard-only axiom reports, arbitrary finite support dimensions and categorical product cardinality; analytic/complex/UFD bridges remain mathematical. Bounded specific priority favorable; independent review B still required.

## Remaining obligations

Independent B review of original fidelity and all proof steps; final scoped novelty/possible prior-implication decision. The frozen A40 proof has an editorial after/before location error, corrected in this dossier and the A37 review. The model and MLE are classical. Do not count as a new verified original absent these reviews. The arXiv v2 text has a cube/simplex domain notation discrepancy; the stronger algebraic non-dominance handles either intended polynomial parametrization. Journal DOI/metadata and indexed wording found; direct journal body not inspected.

The distinct degree question is treated in the [geometric degree dossier](../ml-simplex-geometric-degree/README.md).
