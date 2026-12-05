# Pandey–Ravi center–median conjecture

**Status: active; new exact finite extension, unrestricted original open.** No verified original-solution increment.

The original is Conjecture 3.10 in Dinesh Pandey and Peruvemba Sundaram Ravi, [arXiv:2605.24855v1](https://arxiv.org/html/2605.24855v1), 24 May 2026. Every finite tree maximizing the sum of unordered pair distances at fixed order and diameter is conjectured to have an eccentricity-minimizing vertex that also minimizes its distance sum. This is a separate original from the 2008 DeLaViña–Waller Wiener conjecture and from the fixed-diameter graph structural problem.

[Schubr's 26 Nov 2026 preprint](https://doi.org/10.5281/zenodo.24575647) reports n<=400, d<=28, at most three branching vertices, and n>=9 ceil(d/2) H_(floor(d/2)-1). [Cambie–Jooken–Nadjafi-Arani](https://arxiv.org/html/2611.41641v1), 30 Nov 2026, Lemmas 4,6 establish the peripherality and binary branching restrictions used below.

**[Agent41 exact extension](im-results/finite-extension-agent41.md):** n<=1000, and all orders for d<=56 by combining the exact finite certificate with the reported large-order theorem. The [C++ reproducer](sims/center_median_agent41.cpp) checks both global and majority-constrained optima, including ties. 498501 exact order–diameter checks; 419100 above order 400. Independent review, wider novelty search and the unrestricted conjecture remain pending. The next analytic problem is to rule out the majority branch at a degree-two offending center outside the existing large-order and sparse regimes.

Related but distinct: [fixed-diameter graph extremal structure](../fixed-diameter-wiener-structure/README.md), [fixed small-diameter tree maximizers](../wiener-diameter-six/README.md), and [DeLaViña–Waller](../delavina-waller-wiener/README.md).
