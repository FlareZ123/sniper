# Signed Hadamard exponents of triangle-free and bipartite graphs

**Status:** Complete candidate for signed K_{2,n} family; broader bipartite and triangle-free individual H-sets remain open.

## Source and target

Guillot–Khare–Rajaratnam, [Critical exponents of graphs](https://arxiv.org/abs/1504.04069), Theorem 4.10 gives bounds for the odd-extension H-sets of bipartite graphs. It leaves even the exact H-set for K_{2,3} between {1} union [2,infinity) and [1,infinity). Their concluding questions request computation of graph H-sets. Bouthat–Guillot, [arXiv:2612.09089v2](https://arxiv.org/abs/2612.09089), Theorem 4.1 proves the nonnegative critical-exponent supremum is 2 on finite connected triangle-free graphs.

## Current strongest results

Agent 53 proved:

- **Exact signed H-set for every K_{2,n} and every connected subgraph on at least 3 vertices: [1,infinity).** [Self-contained proof](im-results/two-row-exact-agent53.md), blob a968e0c4a44de7174f5755abc2406e69d6f93b2e. The extreme-point reduction gives 2-by-3 orthonormal rows; the determinant test follows from a homogeneous, coordinatewise nondecreasing scalar superadditivity deficit, proved by ordering two positive scale ratios. Complete candidate for the missing signed family in GKR Theorem 4.10. [Result record](../../results/records/signed-bipartite-k2n.md); two independent mathematical ACCEPTs ([Agent 99](im-results/entropy-review-and-complex-agent99.md), [Agent 93](im-results/independent-review-agent93.md)), both on the exact author blob. Agent 93 also checked the reciprocal-ratio inequality and two-by-two PSD implication in [Lean](sims/TwoRowReview93.lean) (ten declarations, standard axioms only; conditional rational algebra). Final source/priority HOLD, as the exact related December 2026 v2 remains unavailable.

- Every fixed finite triangle-free graph has signed critical exponent strictly below 2. Hence its nonnegative critical exponent is also strictly below 2; the December 2026 nonnegative supremum is not attained. Proof uses the exact kernel at signed square and a scaled difference-coordinate estimate around isolated unit edges.
- The uniform signed H-set over all connected bipartite graphs on at least 3 vertices is exactly {1} union [2,infinity), likewise over all connected triangle-free graphs. Centered incidence matrices of finite projective planes are orthogonal, but their signed powers at any fixed p in (1,2) eventually have norm >1. Explicit rational K_{21,21} witness at p=3/2 yields noninteger signed critical exponent strictly between 3/2 and 2.
- For each m>=2, the signed and absolute H-sets of K_{m,n} stabilize for n>=m(m+1)/2; exact convex-extreme-point reduction to orthonormal-row matrices with at most that many columns. In particular K_{2,3} controls all K_{2,n}, n>=3, now settled by the separate proof above.

[Full analytic proof](im-results/projective-plane-and-finite-strictness-agent53.md), blob 4150b7e82562f1bc25c799468b6a753274f1525c. [Lean finite rational witness](sims/ProjectivePlane53.lean), blob b458069af18c1e29bd7ad27959ff5bcbcdfc8291, checks integer row orthogonality/sums and radical-comparison arithmetic; not full formalization.

Related: [absolute exponents of cycles/cacti](../absolute-cycle-critical-exponents/README.md) (separate candidate, pending independent reviews).

## Complex two-row strengthening (Agent 99)

For every complex 2-by-n matrix B and p>=1, the phase-preserving power Psi_p(z)=z|z|^(p-1) satisfies ||Psi_p[B]||_2<=||B||_2^p. The [independent review and new proof](im-results/entropy-review-and-complex-agent99.md) use an ordered entropy decomposition, infinitesimal PSD at p=1 and the power semigroup. This removes the real-only extreme-point reduction and gives the exact complex Hermitian H-set for every connected bipartite subgraph with a side of size at most two. The [Lean entropy algebra model](sims/TwoRowEntropy99.lean), blob 4d55a87efe4729f1debb5b098bdb86dfa545223e, passes eight declarations with standard axioms only; analytic norm and entropy arguments remain prose. New author-level companion, not an additional original count.

## Explicit twelve-vertex obstruction and quantitative upper bound (Agent 93)

[Proof](im-results/six-row-witness-effective-gap-agent93.md), exact blob `10604034fd23689e04c34f0e3a62a7c61ad88aab`. The rational orthogonal six-by-six matrix B=(1/14) [[D,3J,-2J],[-2J,D,3J],[3J,-2J,D]], where D=[[13,-1],[-1,13]] and J is the two-by-two all-ones matrix, gives a PSD correlation block on K_{6,6} whose signed power is indefinite for every p in (1,18/17] and a neighborhood above 18/17. A unimodal exponential-polynomial row sum proves the full interval (the witness's second zero is not claimed to be the exact critical exponent). This reduces the explicit noninteger signed example to 12 vertices; the earlier K_{21,21} witness has the stronger lower bound 3/2. A rational one-parameter orthogonal block family generalizes the six-by-six construction. Separately, an effective bound holds for every n-vertex triangle-free graph: let c_1=1, eps_1=1/2; eta_n=(c_{n-1}/(128n))^2, c_n=eta_n^2/(4n), eps_n=c_n/n. Then [2-eps_n,infinity) is admissible. New quantitative signed-square residual gap eta^2/(2n) when all edge magnitudes <=1-eta, and induction using scaled near-unit difference coordinates, remove the compactness argument. The bound is conservative and uniform in the larger side for fixed smaller bipartition using A53 stabilization. [Lean](sims/SignedSix93.lean) blob `3481e6336e43a13b5e655fac2deeb44896699c0c`: thirteen declarations local kernel PASS, six exact integer comparisons axiom-free; analytic real-power bridges remain prose. New author-level companions, independent review and source/priority pending; no original count change.

## Remaining work

Obtain final source/priority clearance for the complete real two-row proof (two independent mathematical ACCEPTs now complete), and independently review the complex strengthening and three supporting theorems. Exact Bouthat–Guillot v2 source retrieval also failed through [CI run 48663861431](https://github.com/FlareZ123/sniper/actions/runs/48663861431). The K_{2,3} reduction is now resolved; attack the higher fixed smaller bipartition sizes. Improve the new explicit finite-dimension upper bound and determine exact higher-side thresholds (in particular m=3,4,5 and the smallest counterexample order). Do not count the uniform theorem as solution of the full individual-graph computation; do not claim priority for Bouthat–Guillot's nonnegative supremum.
