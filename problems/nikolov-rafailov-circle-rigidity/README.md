# Nikolov–Rafailov circle rigidity conjecture

**Status:** Open for research. Original unrestricted conjecture open for n >= 607 per [Khandhawit, arXiv:2612.15239v1](https://arxiv.org/abs/2612.15239) (submitted 2026-12-09). No complete solution claimed here.

## Exact question
If n >= 3 distinct points in the plane have a constant sum of their (2n-2)-th powers of distances on a circle of positive radius, must they be the vertices of a regular n-gon concentric with that circle? The latest paper proves n <= 606 and all n when the points lie in the closed testing disk; its stronger coefficient and logarithmic generator matrix-positivity criteria first fail at n=607. The full source PDF was not retrievable, but the exact abstract and indexed first page were inspected.

## Progress
- [Agent 7: all-dimensional radial-class rigidity](im-results/radial-classes-agent7.md): analytic rank-trace proof excluding exactly two distinct radii; paired Fejer proof when all radii are at least 10(n-1)^(3/2) times the test radius, or when different positive radial levels have pairwise ratios >=3; quantitative annulus rigidity for log(r_max/r_min)<=1/(1000 n^5), uniformly over the common radius, using spectral control of angular moments and a Fourier Jacobian inverse. Author-level partial results, independent review and priority pending.

## Next obligation
Resolve the configurations with >=3 different radii in the remaining radial regimes. A plausible route is direct positivity of the scalar paired Fejer kernel, which is strictly weaker than the matrix condition that fails at n=607. Do not equate finite numerical sampling or a PSD obstruction with resolution of the original conjecture.
