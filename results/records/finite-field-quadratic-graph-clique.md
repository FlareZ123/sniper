# Sharp nonsubfield clique bounds for quadratic-form graphs

**Status:** Candidate
**Dossier:** [Godard–Reis Problem 5.2](../../problems/finite-field-quadratic-graph-clique/README.md)
**Result:** Complete candidate for both parts of Problem 5.2 of arXiv:2605.21866v1 (one original). For d≥3, ω≤q^(d−1), sharp; for d=2, ω≤max(q+1,5), sharp q+1 for q≥5. Thus positive-dimensional little-o conjecture true uniformly; literal V=0 exception false (b=−2, ω=1). No independent acceptance or novelty confirmation yet.
**Proof:** [manuscript](../../problems/finite-field-quadratic-graph-clique/im-results/sharp-nonsubfield-cliques-agent99.md) blob 14a3bd0f0d2f96b4a7c652ee8a8b44bdff9b63ef.
**Checks:** [Lean auxiliary core](../../problems/finite-field-quadratic-graph-clique/sims/QuadraticCliqueCore.lean) blob 2533f376f30c6b7e0685027d77288dea675a4264, six checks PASS (Lean 4.36.0-rc2; standard axioms only); [exact Python graph diagnostics](../../problems/finite-field-quadratic-graph-clique/sims/check_quadratic_cliques.py) blob 2f1ae5fa0ffe1972f37a2b9a1e86bfd9b776796e, 300 instances and 3 witnesses PASS. Full field/matroid theorem analytic. Source and limited priority search recorded; two independent persistent-agent reviews requested.
