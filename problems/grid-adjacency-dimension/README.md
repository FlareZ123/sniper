# Finite grid adjacency dimension

**Status:** exact fixed-width partial theorem, author-level; unrestricted all-width question open; independent reviews and wider priority pending. No new complete-original count.

## Source and exact target
Kuziak–Yero [arXiv:2107.04877](https://arxiv.org/abs/2107.04877), §5.1 asks for the adjacency dimension of ordinary grid graphs P_w square P_n. For D a subset of vertices, all outside vertices must have distinct open-neighborhood intersections with D; at most one may have empty intersection. The locating-domination number additionally forbids empty intersections, and differs by at most one. Madhukara [arXiv:2208.11001v3](https://arxiv.org/abs/2208.11001v3) gives bounds for w=2,3; Zhang's broadcast-dimension question is a distinct, unresolved target. [Source and scoped priority](resources/source-scope.md).

## Current theorem
[Agent42 exact strip proof](im-results/exact-strips-agent42.md) gives a four-mask DP with a one-hole flag (at most 2*8^w states, O(n16^w) arithmetic) and exact all-length certificates at every width 1–8. In particular A(2,n)=floor((3n+2)/4); A(3,n)=n+1 exactly when n>=4 and n=1 mod 3, otherwise n; L(3,n)=n+1. Both quantities equal 2n at w=6,n>=21, and ceil(5n/2)+2 at w=8,n>=12. Full base vectors and recurrences, including w=7 period 28 with increment 65, are in [data](im-results/strip-values-agent42.txt). [Exact C++ DP](sims/strip_agent42.cpp) checks full-vector equality; [direct checker](sims/check_strip_agent42.cpp) passed 1,162,400 local windows and exhaustive subsets on 45 rectangles. General eventual affine periodicity follows by a self-contained semilinear-path argument. Reflection gives finite lower L>=ceil(3wn/10), A>=ceil(3wn/10)-1 and exact strip density identification; w=7,8 densities 65/196,5/16. Prior pseudo-local min-plus methods and width<=6 infinite densities are credited.

## Next obligations
Independent replay and mathematical review of compressed transition cases; compare exact finite formulas and larger-width density values with full current literature. Find analytic all-width density and finite-boundary corrections; test larger widths with reduced-memory transfer and constructive patterns. Do not equate exact fixed-width algorithms with a closed-form all-width resolution.
