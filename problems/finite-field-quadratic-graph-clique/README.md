# Godard–Reis Problem 5.2 — quadratic-form graph clique bounds

**Status: Candidate complete solution (both parts counted jointly as one original); independent mathematical and priority reviews pending.**

[Original source](https://arxiv.org/html/2605.21866v1), §5 Problem 5.2, May 2026. [Manuscript](im-results/sharp-nonsubfield-cliques-agent99.md), exact blob 14a3bd0f0d2f96b4a7c652ee8a8b44bdff9b63ef.

For odd q, V of dimension d≥2 with no scalar dilate a subfield, ω≤q^(d−1) when d≥3, and ω≤max(q+1,5) when d=2, without requiring d<n/2. Sharp admissible families for every d≥3 and q, and d=2 for q≥5. Uniform ω/|V|≤1/q+1/q² for q≥5. Part (2) is false literally if V=0 is included (edgeless graph for b=−2), true for all admissible positive-dimensional spaces. No d=1 space is admissible. Four-point cancellation forces two spanning difference spaces to be the same normalized subfield; base packing forces full flat plus outlier at the only sharp obstruction, and a stabilizer-subfield argument excludes it for d≥3.

[Lean 4.36 core](sims/QuadraticCliqueCore.lean) 2533f376f30c6b7e0685027d77288dea675a4264, six checked auxiliary lemmas, no sorry or custom axioms; full field/matroid reasoning analytic. [Python exact diagnostics](sims/check_quadratic_cliques.py) 2f1ae5fa0ffe1972f37a2b9a1e86bfd9b776796e, 300 graph instances and three sharp construction witnesses passed locally. Scoped literature and machine-proof index search on 2026-12-10 found no direct solution; novelty requires independent audit. See [candidate record](../../results/records/finite-field-quadratic-graph-clique.md).
