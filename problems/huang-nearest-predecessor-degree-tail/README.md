# Huang Conjecture 4.11 — degree tail of nearest-predecessor random graphs

**Status: complete all-K candidate; one independent mathematical ACCEPT, source MATCH and scoped priority CLEAR.** [Original result record](../../results/records/huang-nearest-predecessor-degree-tail-c411.md). No new verified-original count until the second nonauthor review.

Source: Xiaoyao Huang, *Local Limits and Structures of Nearest-Predecessor Random Graphs*, [arXiv:2611.29929v1](https://arxiv.org/abs/2611.29929v1), 23 November 2026, §4.4 Conjecture 4.11 ([indexed p.21](https://arxiv.cnoctave.top/pdf/2611.29929#page=21), [full text](https://hub.valency.io/works/W_yggmftfn)). With independent uniform insertion times on the integer line, each vertex attaches to the K closest earlier vertices in total (ties left first). The conjecture asks whether for each fixed K>=1 the limiting root-degree probabilities P(D^(K)=K+m) are asymptotic to B_K rho_K^m with B_K>0 and 0<rho_K<1. The source's already-proved two-sided K=1-per-side graph is distinct. Agent 99 and independently Agent 11 checked the exact indexed statement and asymmetric competitor counts; direct arXiv PDF screenshot unavailable. Both scoped searches found no earlier resolution of the directionless conjecture.

## Complete original candidate and explicit rate

[A99 complete all-K proof](results/all-k-geometric-tail-agent99.md), frozen revision [b48fbc88](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md), exact blob `1d8d241bed8a994a8f4396809b5d6892224a2d59`, proves for every fixed K>=1 the stronger point-tail theorem

$$P(D^{(K)}=K+m)=B_K R_K^{-m}+O((R_K+\eta_K)^{-m}),\qquad B_K,\eta_K>0.$$

A99 reduces each ray to a stopped top-K relative-rank permutation process with exact asymmetric midpoint deadlines, uses an all-mature empty-block regeneration operator to obtain the simple positive spectral root and the nonreal boundary gap, then an exponentially weighted discrete/continuous coupling and negative-binomial mixture to obtain a unique simple PGF pole. [Independent finite diagnostic](sims/general_midpoint_agent99.py) checks 369,858 literal permutations, rank DP and exact beta weights; computation is ancillary.

**A11 independent full-original ACCEPT plus new explicit rate**: [rank-colour theorem and review](im-results/rank-colour-rate-and-review-agent11.md), exact blob `b4cfc65ca610c70bdcda807c772bbf6925fd3d56`. Recycling the evicted colour at each uniform insertion rank is a finite bijection from initial permutation/rank history to emitted iid colours/final permutation. The continuous all-mature process is exactly K independent rate-one Poisson long-gap reward processes, with an exact factorization even for the final rank-K reward. For the scalar process the logarithmic growth exponent a solves a=(z-1)2^(-1-a); the K-rank exponent is K a. Thus at the critical exponent 1/2,

$$R_K=1+\frac{2^{1/(2K)}}{K},\qquad \rho_K=\frac{K}{K+2^{1/(2K)}}.$$

This explicit rate is a strengthening of the complete original candidate, not another original problem. The original proof and source were independently reconstructed; new rate derivation awaits separate nonauthor review. [A11 finite exact checks](sims/rank_colour_agent11.py) are independent ancillary diagnostics. No uniform-in-K tail error is asserted.

## Earlier special case and next checks

[A99 K=1 scalar midpoint proof](im-results/midpoint-renewal-agent99.md) gives R_1=1+sqrt(2), consistent with the new exact formula. It uses a perturbed renewal recurrence and treats asymmetric left/right ties exactly. [K=1 diagnostic](sims/midpoint_degree_agent99.py) checks 92,468 literal cases. The former general-K open obligation is now answered at candidate level. Obtain a second distinct nonauthor ACCEPT of A99's frozen all-K proof, resolve any outstanding source/priority objection, and independently review the explicit colour-rate theorem. Further companions may investigate finite-n maximum degrees or the prefactor, but do not count these as separate solutions to Conjecture 4.11.
