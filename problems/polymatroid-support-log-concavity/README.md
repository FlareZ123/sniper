# Polymatroid support and preorder gamma log-concavity

**Status:** partial results; both original conjectures remain open here.

Source: W. Thawinrak, [On Support Enumerators of Polymatroids](https://arxiv.org/abs/2611.35499), Conjectures 1.2 (support coefficients divided by binomial(n,k)) and 5.7 (preorder gamma coefficients divided by binomial(floor(n/2),k)). The paper already settles the first for sums of simplices and establishes gamma positivity, but does not settle either general log-concavity conjecture.

## New results

[Agent 17: rank-four obstruction and first gamma inequality](im-results/rank-four-obstruction-gamma-envelope-agent17.md).

- The natural homogeneous multivariate support polynomial fails to be Lorentzian even for rank-four polymatroids representable over Q, on 2m coordinates for every m>=5. An explicit Hessian has two positive eigenvalues. The example's ordinary support sequence is nonetheless ultra log-concave; this refutes a potential stronger proof strategy, not Conjecture 1.2.
- For any directed graph, write g_k for the number of disjoint ordered matchable pairs of size k and r for the maximum number of arcs with disjoint endpoints. Then g_k <= binomial(r,k)(g_1/r)^k. This proves the first inequality of Conjecture 5.7 for every preorder, with a stronger normalization by r, and the entire conjecture when r<=2. The first inequality's equality cases are characterized. Remaining interior inequalities open.
- [Exact checker](sims/obstruction_gamma_agent17.py): rank-four counts and Hessian direction; exhaustive four-vertex loopless digraphs.

Independent review and literature priority pending. No verified-solution increment.
