# Degree-sequence lower bounds for hard-core occupancy

**Status:** New partial analytic class results, review and priority pending; general Davies–Kang Conjecture A remains open.

Source: Davies–Kang, The hard-core model in graph theory, arXiv:2501.03379, Conjecture A. At positive uniform fugacity lambda, the target is E|I| >= sum_v lambda/(1+(d_v+1)lambda). Davies–Sandhu–Seo–Tan arXiv:2605.05149v1 Theorem 1 proves their stronger degree-sequence expression for all activities <1/Delta. Their unrestricted unequal-fugacity statement is already publicly refuted by [trureturing](https://www.trureturing.org/research/davies-sandhu-seo-tan-2026-multivariate-occupancy-refutation/), so it is not counted here.

- [Split-graph and clique-expansion theorem](im-results/split-occupancy-agent31.md): for arbitrary positive activities x, E|I| >= sum_v x_v/(1+sum_{u in N[v]} x_u) on all split graphs and all their clique expansions, equality exactly on cluster graphs. Over arbitrary graphs this multivariate formulation is equivalent to the original uniform-fugacity conjecture, by rational clique blowups and continuity. Uniform complete multipartite graphs are also settled analytically. [Exact regression](sims/verify-split-occupancy-agent31.py): 5050 labelled incidence matrices, 10,100 uniform and unequal integer-activity cases, including exact equality characterization.
- [Matrix covariance theorem](im-results/matrix-variance-agent31.md): Cov(X) >= diag(p_v) M^{-1} diag(p_v) >= diag(p_v^2/[x_v(1-P(at least two occupied neighbours))]) >= diag(p_v^2/x_v) in Loewner order, with exact weighted residual Laplacian M and equality characterization for the weakest bound. Companion to the clique-corona occupancy envelope; no count increment.

Next: extend the split proof to clique-separator decompositions or more general graph classes; establish unrestricted conjecture or genuine counterexample. Both proofs are self-contained but independently unreviewed; no verified increment.
