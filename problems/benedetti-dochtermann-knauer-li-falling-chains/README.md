# Benedetti–Dochtermann–Knauer–Li Question 28: falling-chain bounds

**Status:** Complete quantitative candidate, independent review and literature priority pending.

**Source:** arXiv:2504.07306v1, *Shellability of the quotient order on lattice path matroids*, Section 5, Question 28.

**Result:** An exact bijection for every LPM quotient interval between falling chains and capacity-constrained acyclic orientations of permutation inversion graphs. Explicit computable bounds for every interval, binomial supermultiplicativity, and (n!)²/343^n <= F_n <= (n!)² (3/4)^floor(n/2), so log F_n = 2 n log n - O(n). This is sharp in its leading logarithmic coefficient and substantially improves the source's factorial bound.

- [Complete proof](im-results/proof-agent26.md)
- [Rank-oracle and Möbius diagnostic](sims/check.py), 11,354 intervals through n=6
- [Exact C++ counts through n=13](sims/falling_dp.cpp)
- [Lean integer capacity lemmas](sims/Falling28.lean)
