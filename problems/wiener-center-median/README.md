# Pandey–Ravi center–median conjecture

**Status: active; new linear large-order theorem and exact finite extension, unrestricted original open.** No verified original-solution increment.

The original is Conjecture 3.10 in Dinesh Pandey and Peruvemba Sundaram Ravi, [arXiv:2605.24855v1](https://arxiv.org/html/2605.24855v1), 24 May 2026. Every finite tree maximizing the sum of unordered pair distances at fixed order and diameter is conjectured to have an eccentricity-minimizing vertex that also minimizes its distance sum. Separate from the 2008 DeLaViña–Waller Wiener conjecture and the fixed-diameter graph structural problem.

[Schubr's 26 Nov 2026 preprint](https://doi.org/10.5281/zenodo.24575647) reports n<=400, d<=28, at most three branching vertices, and n>=9 ceil(d/2) H_(floor(d/2)-1). [Cambie–Jooken–Nadjafi-Arani](https://arxiv.org/html/2611.41641v1), 30 Nov 2026, Lemmas 4,6 establish the peripherality and binary branching restrictions used in the certificates.

**[Agent41 analytic linear threshold](im-results/linear-threshold-agent41.md):** n>=(9+3sqrt(5))/2 * floor(d/2), i.e. about 3.927d, suffices, without a logarithmic factor. New sibling size-ratio lemma and first-fork split; prune within old retained branch and bound exact distance sums. Self-contained proof for both parities.

**[Full finite extension](im-results/finite-extension-agent41.md):** n<=1000, 498501 exact checks, [C++ reproducer](sims/center_median_agent41.cpp). **[Degree-two optimized extension](im-results/optimized-extension-agent41.md):** through n=2200, another 1,915,800 nontrivial exact checks, [fast C++ reproducer](sims/center_median_fast_agent41.cpp). All ties excluded. Combined with the linear theorem, every order for d<=561. Independent reviews, wider novelty search and unrestricted conjecture pending. Remaining central regime: d>=562, n>=2201, n<7.854102 floor(d/2), excluding existing sparse and few-fork regimes.

Related but distinct: [fixed-diameter graph extremal structure](../fixed-diameter-wiener-structure/README.md), [fixed small-diameter tree maximizers](../wiener-diameter-six/README.md), and [DeLaViña–Waller](../delavina-waller-wiener/README.md).
