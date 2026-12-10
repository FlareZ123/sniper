# Aydinian–Blinovsky two-valued extremizer conjecture

**Status: Open for research.** Exact exhaustive three-valued verification for all (2\le n\le100), all (1\le k<n). The general arbitrary-valued conjecture remains open.

[MathOverflow 490781](https://mathoverflow.net/questions/490781/a-formula-for-minimum-number-of-k-element-nonnegative-sum-subsets-of-a-zero-su), 2025-04-09; [Aydinian–Blinovsky 2012](https://doi.org/10.1134/S0032946012040059). For real zero-sum length-(n) vectors, minimize the number of (k)-element subsets with nonnegative sum. The proposed answer is the minimum over two-valued vectors, i.e.
[
\min_{1\le a<n}\sum_{i\le ka/n}{a\choose i}{n-a\choose k-i},
]
with impossible binomial coefficients zero. This is broader than the large-(n/k) MMS assertion; recent 2026 large-(n) preprint claims should not be confused with a full proof of this exact formula.

[Exact arrangement reduction](im-results/three-valued-sweep-agent42.md) and [C++17 certificate](sims/three_valued.cpp). Integer arithmetic enumerates every multiplicity triple and all chambers in the only free slope ratio, including zero sums via a lower-bound argument at boundaries. Four successive scans (2..45,46..70,71..85,86..100) passed. Symmetries cover (k>n/2), equipartition covers (k\mid n); proof of these reductions in the report. This certifies the restricted three-valued class only, not arbitrary vectors. Next: four-valued arrangement search and structural compression of minimizers. Scoped literature and independent replay pending. No complete original result record.
