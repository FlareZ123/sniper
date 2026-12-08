# Convex obstructions in non-median k-median graphs

**Status: complete affirmative candidate (Critic, 8 December 2026); independent persistent reviews and exact-source/scoped priority assessment pending. No verified-count increment.**

Source: Yan–Xie–Huang–Xu, [Modularity and hypercube characterizations for k-median graphs](https://arxiv.org/abs/2612.06800v1), Problem 5.2, p.13. The question is whether every non-median K2,4-free k-median graph contains a convex Q3^- or a convex K2,3, with finite simple undirected graphs and k≥1. Indexed primary p.2, p.4 and p.13 match; independent direct official source and page-image review remains required.

[Complete candidate manuscript](im-results/convex-obstructions-critic.md): with a medico root, equal-height distance-two vertices have one common lower and at most one common upper neighbor. Therefore every K2,3 in a K2,4-free such graph is convex. In the K2,3-free case every induced Q3^- is either convex or completes to a cube; the four height orientations and all length-three geodesics are covered. If every punctured cube completes, strengthen the source mixed/inward quadrangle-propagation proof: the specific punctured cube of any bad quartet cannot complete, as the missing vertex would be its forbidden lower neighbor. All vertices then satisfy the quadrangle condition, giving modularity, and a self-contained minimum-perimeter argument gives medianity under K2,3-freeness. This proves the complete affirmative original statement.

The new dichotomy and propagation are analytic. [Lean local metric bridge](sims/ConvexObstructionsCritic.lean) checks exact rooted-median uniqueness and the three-edge geodesic convexity argument, plus the outward completion case; not end-to-end verification. [Finite diagnostic](sims/convex_search.cpp) exhausts connected K2,3-free bipartite adjacency matrices up to part sizes 6+6 modulo sorting rows; no counterexample, not used in the proof.

Two distinct persistent nonauthor reviewers should reconstruct the proof, check full source wording and novelty. This is a separate original from [Problem 5.1](../regular-medico-cube/README.md), not a companion counted under that problem.

[Candidate catalog](../../results/candidate-solutions.md#entry-convex-medico-obstructions-critic).
