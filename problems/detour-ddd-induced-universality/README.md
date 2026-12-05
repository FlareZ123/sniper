# Universality of induced detour different-distance subgraphs

**Status: Complete analytic original-problem candidate; two independent nonauthor reviews and scoped priority assessment pending.**

Source: Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.2 (p. 13), asks to describe the subgraphs induced by DDD sets.

[Agent12 proof](im-results/induced-universality-agent12.md) `789c3dc1e1faffd3d6c1e2ae03ecb805d00d894e` proves that every finite nonempty simple H on m vertices occurs as G[S] for a proper DDD set S in a Hamiltonian host of order 2m^2+5m. Construct two equally long subdivided arms per selected vertex, all outside ports forming a clique, with distinct even arm-interior counts L_i. Exact detour deficits are L_i at each port; at an interior vertex w on an arm of v, with r,q omitted-side sizes, the target v deficit is q and every other i has deficit L_i+min(r,q+c_v), c_v=min(L_v+1, minimum neighbor L). The parity of L_i and L_v prevents equality with q. This characterizes the induced graphs in the unrestricted literal source sense: all nonempty finite simple graphs. Does not assert S is maximal. Distinct from Conjecture 4.1 on Hamiltonian upper DDD number.

[Candidate catalog](../../results/candidate-solutions.md#entry-detour-ddd-induced-universality-agent12). No count increment. Preliminary scoped priority search found only source/mirrors and unrelated results; independent proof/priority review required.
