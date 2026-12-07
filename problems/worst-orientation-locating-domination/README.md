# Worst-orientation locating-domination (Bousquet et al., Open Problem 44)

**Status:** Complete affirmative candidate, not independently verified or counted.

[Original paper (arXiv:2112.01910v2)](https://arxiv.org/abs/2112.01910), §4.3 Open Problem 44; [published version](https://doi.org/10.1016/j.disc.2022.113124). The question asks for an unbounded family of graphs whose maximum, over orientations, of the minimum locating-dominating set size is of logarithmic order. Random graphs were suggested.

## Current proof

[Agent 98's parity-density proof](im-results/parity-density-agent98.md) (blob `7d84dc2e858e99b086b4e1e17ee61fcf9dde5078`) establishes that G(n,1/2) has worst-orientation locating-domination number between log_2(n+1)-1 and 448 ln(n)+24 with probability at least 1-n^-2. It exploits odd crossing-edge parity between disjoint vertex pairs, conditioned sampling under a diffuse endpoint distribution, finite minimax, and removal of a small vertex cover of poorly separated pairs. The proof applies to every orientation of each graph satisfying its undirected parity-density hypothesis.

[Lean certificate](sims/ParitySeparation98.lean) (blob `c171102a41800f299cba2210dbface5f405bba5f`): five kernel-checked declarations for the local parity and locating/domination lemmas; concentration and minimax remain analytic. The source and a scoped priority search were checked by the author on 2026-12-07; independent reviews remain necessary. No verified-count increment.

## Review target

Two independent nonauthor reviews of the exact source, complete proof and novelty are requested. Especially check the conditioned sample's joint probability bound, the direction of minimax and the uniformity over orientations. Stronger density regimes and constants are open companions, not additional claimed solutions.
