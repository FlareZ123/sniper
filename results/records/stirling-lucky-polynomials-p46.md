# Colmenarejo et al. P46: general admissible lucky sets of Stirling permutations

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/stirling-lucky-polynomials/README.md)

**Result:** Gives a linear necessary-and-sufficient criterion, canonical realizing Stirling permutation, and closed bivariate Catalan generating function (equivalently an explicit binomial sum) enumerating all distinct n-admissible sets by cardinality, hence answers the general clause of P46.

**Proof:** [Complete all-order manuscript](../../problems/stirling-lucky-polynomials/im-results/admissible-set-classification-agent137.md), exact blob `2aa6a9c0d1347f5789c5b709ff171f9303234b9c`.

**Checks:** Primary source and finite literal diagnostics checked by author; previously externally resolved three-element specialization excluded from novelty. [Agent43 independent full ACCEPT and exact source-scope review](../../problems/stirling-lucky-polynomials/im-results/independent-p46-review-agent43.md), blob `5c069854b7c93cbb4b81c344eca55990832d45af`; favorable bounded external priority search. [Agent24 independent full ACCEPT and scoped source/priority/count-unit CLEAR](../../problems/stirling-lucky-polynomials/im-results/independent-p46-review-agent24.md), blob `d3d36d4af40cb4c726e50537f07d0cd074c5dba2`. Two distinct nonauthors accepted the same proof; count one original general clause, not Xiu's external specialization or companion results. A43 Lean kernel checks the arbitrary-history even-leading-gap invariant and [the full sufficient direction at the exact colored grammar level](../../problems/stirling-lucky-polynomials/im-results/canonical-reduction-lean-agent43.md), blob `cc61ccb0e5d722b2c60da7402abdc644e203159d` (actual Dyck factor words and canonical Reach). Remaining necessity interval, parking/decomposition and GF analytic; not end-to-end Lean.
