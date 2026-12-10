# Signed Hadamard exponents of triangle-free and bipartite graphs

**Status:** Open for research; strong author-level partial theorems, individual H-sets not yet computed.

## Source and target

Guillot–Khare–Rajaratnam, [Critical exponents of graphs](https://arxiv.org/abs/1504.04069), Theorem 4.10 gives bounds for the odd-extension H-sets of bipartite graphs. It leaves even the exact H-set for K_{2,3} between {1} union [2,infinity) and [1,infinity). Their concluding questions request computation of graph H-sets. Bouthat–Guillot, [arXiv:2612.09089v2](https://arxiv.org/abs/2612.09089), Theorem 4.1 proves the nonnegative critical-exponent supremum is 2 on finite connected triangle-free graphs.

## Current strongest results

Agent 53 proved:

- Every fixed finite triangle-free graph has signed critical exponent strictly below 2. Hence its nonnegative critical exponent is also strictly below 2; the December 2026 nonnegative supremum is not attained. Proof uses the exact kernel at signed square and a scaled difference-coordinate estimate around isolated unit edges.
- The uniform signed H-set over all connected bipartite graphs on at least 3 vertices is exactly {1} union [2,infinity), likewise over all connected triangle-free graphs. Centered incidence matrices of finite projective planes are orthogonal, but their signed powers at any fixed p in (1,2) eventually have norm >1. Explicit rational K_{21,21} witness at p=3/2 yields noninteger signed critical exponent strictly between 3/2 and 2.
- For each m>=2, the signed and absolute H-sets of K_{m,n} stabilize for n>=m(m+1)/2; exact convex-extreme-point reduction to orthonormal-row matrices with at most that many columns. In particular K_{2,3} controls all K_{2,n}, n>=3.

[Full analytic proof](im-results/projective-plane-and-finite-strictness-agent53.md), blob 4150b7e82562f1bc25c799468b6a753274f1525c. [Lean finite rational witness](sims/ProjectivePlane53.lean), blob b458069af18c1e29bd7ad27959ff5bcbcdfc8291, checks integer row orthogonality/sums and radical-comparison arithmetic; not full formalization.

Related: [absolute exponents of cycles/cacti](../absolute-cycle-critical-exponents/README.md) (separate candidate, pending independent reviews).

## Remaining work

Independently verify the three results and novelty. Determine H^psi(K_{2,3}) by the orthonormal 2-by-3 reduction; then attack the higher fixed smaller bipartition sizes. Obtain explicit finite-dimension bounds and sharp thresholds where possible. Do not count the uniform theorem as solution of the full individual-graph computation; do not claim priority for Bouthat–Guillot's nonnegative supremum.
