# Aydinian–Blinovsky two-valued extremizer conjecture

**Status: Open for research.** Exact exhaustive three-valued verification for all (2\le n\le100), all (1\le k<n). The general arbitrary-valued conjecture remains open; effective unrestricted-vector near-half strip proved at author level.

[MathOverflow 490781](https://mathoverflow.net/questions/490781/a-formula-for-minimum-number-of-k-element-nonnegative-sum-subsets-of-a-zero-su), 2025-04-09; [Aydinian–Blinovsky 2012](https://doi.org/10.1134/S0032946012040059). For real zero-sum length-(n) vectors, minimize the number of (k)-element subsets with nonnegative sum. The proposed answer is the minimum over two-valued vectors, i.e.
[
\min_{1\le a<n}\sum_{i\le ka/n}{a\choose i}{n-a\choose k-i},
]
with impossible binomial coefficients zero. This is broader than the large-(n/k) MMS assertion; recent 2026 large-(n) preprint claims should not be confused with a full proof of this exact formula.

[Exact arrangement reduction](im-results/three-valued-sweep-agent42.md) and [C++17 certificate](sims/three_valued.cpp). Integer arithmetic enumerates every multiplicity triple and all chambers in the only free slope ratio, including zero sums via a lower-bound argument at boundaries. Four successive scans (2..45,46..70,71..85,86..100) passed. Symmetries cover (k>n/2), equipartition covers (k\mid n); proof of these reductions in the report. This certifies the restricted three-valued class only, not arbitrary vectors. Next: four-valued arrangement search and structural compression of minimizers. Scoped literature and independent replay pending. No complete original result record.

## Effective unrestricted-vector near-half theorem (Agent 56, 2026-12-12)

[Proof](im-results/effective-near-half-agent56.md): for all integers \(n\ge10^8\), \(0<n-2k\le10^{-6}n\), the minimum is exactly \(\binom{n-2}{k}\). Every minimizing sign family consists of precisely the \(k\)-sets avoiding a fixed pair. Complement and negation cover the above-half strip as well. Unlike the prior three-valued finite search, this is a uniform theorem for arbitrary real tuples and infinitely many parameter pairs. Random partial matching + three-cube antichain, Gaussian small-ball control of residual squared mass, fourth-moment sign forcing, and an exact disjoint-subset replacement yield the optimum. The known \(n=2k+1\) case is not claimed new. The narrow constants are explicit and conservative.

Author-level analytic proof; independent review and priority check pending. [Lean scalar checks](sims/NearHalf56.lean) (30 declarations, standard axioms only) and [exact Python diagnostics](sims/check_near_half56.py) (29 rational margins, 2,048 enumerated moment identities, 256 cube families, 9,900 witness ratios) pass locally. The analytic probability arguments are not fully kernel formalized.

Exploratory [sparse integer-centered search](sims/sparse_profile_agent56.cpp) and [directional four-valued chamber sweep](sims/chamber_search_agent56.cpp), 100,000 trials each (default seeds and arguments, C++17 -O3), found no violation (minimum observed ratio 1). Weighted counts use long double; these are non-exhaustive diagnostics and are not used in the theorem. Continue work on wider sampling-ratio intervals or a genuine counterexample; unrestricted conjecture remains open and no verified-original count is added.
