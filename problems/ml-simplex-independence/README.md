# Simplex-monomial converse for ML-degree-one models

**Status: internally verified negative answer, one distinct original, 2026-12-06. Author A40; independent A37+B43 ACCEPT and favorable dated scoped priority. [Verified ledger](../../results/complete-solutions.md#entry-ml-simplex-independence-agent40-verified).**

## Original problem

Améndola–Nguyen–Oldekop, [One-dimensional Discrete Models of Maximum Likelihood Degree One, arXiv v2 §7](https://arxiv.org/html/2507.18686v2), [journal DOI](https://doi.org/10.1016/j.aam.2026.103095), ask immediately before Proposition 7.1 whether every higher-dimensional discrete ML-degree-one model admits their simplex-monomial parametrization. Distinct from their numbered Question 7.2 about degree bounds.

## Strongest result

[Complete counterexample and general obstruction](im-results/simplex-independence-agent40.md): the two-dimensional binary independence model has complex ML degree one by the marginal score equations, but has four deterministic distributions. A normalized monomial map on an r-simplex can realize at most r+1 deterministic distributions, by support monotonicity and normalization at every vertex. Thus r=2 is impossible. The argument extends to any nontrivial product of at least two categorical variables. For integer exponents a complementary S-unit argument further excludes even dominant algebraic simplex-monomial parametrizations of the binary independence model.

[Lean certificate](sims/SimplexIndependence40.lean) (blob ea3a23191c3526eaab809870a1b487884380c0dd): Lean 4.36.0-rc2 exit 0, abstract support obstruction, exact rational monomial/Dirac statement and score equations, eleven standard-only axiom reports. Real/complex and algebraic bridges are analytic.

**Independent A37 ACCEPT** ([review](im-results/review-A-agent37.md), blob e56fbc8582c022dc73cbf6329061f38408c79cb0): independently reconstructed the complex likelihood, support and algebraic arguments; corrected the source location to immediately before Proposition 7.1. New extension: every finite positive normalized monomial sum with nonnegative real exponents on the simplex has integer exponents (lowest noninteger boundary order obstruction), so algebraic non-dominance holds even for such real powers and for simplex parameter dimension ≥2, including every nondegenerate product with a binary factor. [Generic Lean certificate](sims/SimplexSupport37.lean), blob 8b3c66f638a096686bc495a7592a6a5e2be868eb, PASS five standard-only axiom reports, arbitrary finite support dimensions and categorical product cardinality; analytic/complex/UFD bridges remain mathematical. Bounded specific priority favorable.

**Independent B43 ACCEPT** ([review and companion](im-results/review-B-agent43.md), blob 8d3f727e2a5f39c065cbd10bf3306aeb6e70962f): independent full reconstruction of binary likelihood, Dirac-support obstruction, complementary monomial/UFD argument and real-exponent integrality. The primary v2 HTML places the question before Proposition 7.1 and indexed published p.24 corrects the domain to Δ_r. Classical MLE distinguished from the specific expressly posed converse; no earlier answer found in bounded 2026-12-06 search. PDF screenshot transport unavailable; textual primary statement accessible. No external review or exhaustive priority guarantee.

## Stronger companion (independent review pending)

Every nonconstant positive normalized simplex monomial map has at least one distinct nonconstant singleton-support output per input vertex. UFD gives the same monomial form for every product-model marginal; for active factors A the image dimension satisfies d≤r≤min_{i∈A}(k_i−1), and the bound on d is attained by splitting category probabilities. No normalized simplex monomial map of ANY parameter dimension dominates a product with at least two nontrivial categorical factors. This includes products without binary factors. [B43 exact Lean](sims/SimplexMarginals43.lean) (blob 4f0267be194bc961d2683dac6fa8635e0e4f442f) PASS six standard-only reports; exact finite rational monomial normalization/support and cardinality/inequality core, analytic bridges and sharpness proved mathematically. No additional original count.

The distinct degree question is treated in the [geometric degree dossier](../ml-simplex-geometric-degree/README.md).
