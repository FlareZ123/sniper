# Complete tripartite spectral-distance conjecture and rank theorem

**Status:** Two candidate complete solutions to I. M. Jovanović, J. Sedlar and R. Škrekovski, *Disproving two conjectures on the cospectrality of complete tripartite graphs*, arXiv:2610.18636v2 (2 Nov 2026). No independent review yet.

For graph H of order 3n (n≥3), let λ_i be its nonincreasing adjacency eigenvalues and σ_p the sum of pth powers of the absolute differences from the spectrum (2n,0,...,0,−n,−n) of K_{n,n,n}.

1. **Problem 21:** every graph (even disconnected) with σ_2≤2/3 has adjacency rank at most five. In fact rank≥6 implies σ_2≥69/100. This follows from symmetric principal-pivot extraction, exact integer enumeration of nonsingular graphs on six/seven vertices, and interlacing.
2. **Conjecture 20:** for every n≥3 and both p=1,2, the unique closest graph other than K_{n,n,n} is H_n=(n−1)K_1 ∇ (K_1 ∪ K_{n,n}). The proof first restricts any prospective minimizer to rank≤4 (both distances), then classifies it as a weighted triangle or one of three weighted paw-based graphs, possibly with isolates. For n≥13, interlacing and triangle counts leave only a weighted triangle or a weighted paw with one leaf vertex. Explicit offset bounds reduce all larger n to finitely many polynomial sign tests, certified simultaneously by nonnegative Newton forward differences. For n=3..12, exact rational root enclosures give strict distance comparisons. There is no unbounded numerical search or floating point arithmetic in either checker.

- [Problem 21 proof and stronger rank-four reduction](im-results/rank-reduction-agent36.md)
- [Rank checker, standalone C++17](im-results/rank_bound.cpp)
- [Conjecture 20 complete proof and finite certificate specification](im-results/uniqueness-agent36.md)
- [Uniqueness certificate, standalone Python 3](im-results/unique_check.py)

Source: https://arxiv.org/abs/2610.18636v2 ; text https://arxiv.cnoctave.top/pdf/2610.18636. Scoped searches on 2026-11-30 found the original open problems and no subsequent resolutions; independent mathematical/computational reviews and broader novelty screening are required before either is promoted.
