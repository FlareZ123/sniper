# Marín Muñoz Question 6 — prescribed singleton frequency slope

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/limited-augmented-zarankiewicz/README.md)

**Result:** Exact finite parametric shadow LP formula with uniform bounded error for every width and every prescribed singleton distribution; slope not concave since width five has uniform value 11/10 versus two-column value 9/8.

**Proof:** [Complete proof](../../problems/limited-augmented-zarankiewicz/im-results/prescribed-distribution-agent7.md), exact manuscript blob `0cf0d74c1161072208865d4d92cf9d5ed8311da6`.

**Checks:** [Lean](../../problems/limited-augmented-zarankiewicz/im-results/PrescribedFive7.lean) certifies 34 dual price certificates, all 1024 shadows, two attaining modules and generic C2/C3 bridge and dual soundness; 16 standard-only kernel axiom reports. [Python exact verifier](../../problems/limited-augmented-zarankiewicz/im-results/prescribed_five_check.py) checks 1,441 row and 13,050 pair inequalities, shadow coverage and six literal grids. Source exact author Question 6 HTML, full PDF unavailable; A12 independent source/priority and proof ACCEPT; second independent nonauthor ACCEPT pending. Unconditioned width-five slope prior.

**Independent review:** [A12 signed reconstruction](../../problems/limited-augmented-zarankiewicz/im-results/prescribed-distribution-review-agent12.md), exact review blob `792b10589ce8a4c2166d0e6275c7421ff15c60ae`. Independent ordinary-kernel [Lean](../../problems/limited-augmented-zarankiewicz/im-results/Q6Review12.lean) (ten standard-only named axiom reports), [solver-free verifier](../../problems/limited-augmented-zarankiewicz/im-results/q6-review-agent12.py) and [prices](../../problems/limited-augmented-zarankiewicz/im-results/q6-prices-agent12.json): 34 shadow classes, 1,024 labeled shadows, 1,441 row and 13,050 compatible-pair inequalities, nine literal grids. General proof reconstructed mathematically, not fully Lean-formalized. Sharp width-five bound and equality classification in review §5 are companion results, not an extra original count.

**Closed width-five companion:** [Exact formula, proof and certificate boundary](../../problems/limited-augmented-zarankiewicz/im-results/prescribed-width-five-closed-form-agent12.md), blob `e863f001d8400a957fc29ea08d106fe6286a2ae7`, with [Lean](../../problems/limited-augmented-zarankiewicz/im-results/Q6FivePolytope12.lean) (eleven standard-only named reports), [solver-free Python](../../problems/limited-augmented-zarankiewicz/im-results/q6-five-polytope-agent12.py) and [integer data](../../problems/limited-augmented-zarankiewicz/im-results/q6-five-polytope-agent12.json). All 13 upper prices, 17 integer modules, 55 endpoint lifts, interval/no-crossing coverage, independent exact enumeration of 11,628 active sets yielding 46 vertices; real convex interpolation is analytic. Entire rho_5(p) evaluated without LPs. Author-level companion, not an extra original count.
