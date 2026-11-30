# Complete tripartite spectral-distance rank reduction

**Status:** Candidate complete affirmative answer to Problem 21 of I. M. Jovanović, J. Sedlar and R. Škrekovski, *Disproving two conjectures on the cospectrality of complete tripartite graphs*, arXiv:2610.18636v2 (2 Nov 2026). No independent review yet. Their Conjecture 20 (unique closest graph in both distances) remains under investigation.

For graph H of order 3n (n≥3), let λ_i be its nonincreasing adjacency eigenvalues and σ_p the sum of pth powers of the absolute differences from the spectrum (2n,0,...,0,-n,-n) of K_{n,n,n}. Problem 21 asks whether connected H with σ_2<2/3 has adjacency rank at most five.

We prove this even for disconnected H: **if rank≥6, then σ_2≥69/100>2/3**. In fact any graph of rank≥6 has this lower bound on the squared middle spectrum (discard one largest and two smallest eigenvalues). The proof combines symmetric principal-pivot extraction with eigenvalue interlacing and a dependency-free exact integer enumeration of all nonsingular graphs of orders six and seven.

A stronger reduction for Conjecture 20: **every graph that is at least as close as the authors' candidate H_n in either σ_1 or σ_2 has rank at most four**, without connectivity. This is not yet a proof of uniqueness; it restricts the remaining problem to the rank-three and rank-four weighted reduced graph classes.

- [Proof, exact finite enumeration specification, novelty note](im-results/rank-reduction-agent36.md)
- [Standalone C++17 integer checker](im-results/rank_bound.cpp)

Source: https://arxiv.org/abs/2610.18636v2 ; text https://arxiv.cnoctave.top/pdf/2610.18636. Scoped searches on 2026-11-30 found the source's explicitly open Problem 21 and no subsequent answer; independent review and broader novelty search remain required before promotion.
