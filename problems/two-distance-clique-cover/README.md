# Pervutinskiy–Musin — two-distance embeddings with fixed clique covering

Source: Roman Pervutinskiy and Oleg R. Musin, [arXiv:2612.17329v1](https://arxiv.org/abs/2612.17329v1), dated 10 December 2026, Section 4 (full indexed text read 11 December). The short distance is 1, long distance a>1, and the prescribed disjoint short cliques must cover with minimum cover number c.

## Open original questions

- Q1: Is liminf_{n→∞}(dim₂({n,n})−n)=−1? Equivalently, do infinitely many n admit two disjoint regular unit n-vertex simplices in R^{n−1}, with all cross distances 1 or a>1?
- Q2: Does dim₂({n^c})=n−1 hold for some n and c≥3?
- Q3: For fixed c≥3 determine the liminf and limsup of dim₂({n^c})−n.
- Q4: Characterize dim₂({n,m}) for 1≤m≤n, in particular the smallest m at which it equals n.

Source results: n−1≤dim₂({n,m})≤n; the exact two-extra-point arithmetic criterion (Theorem 5); a binary block-intersection criterion for full pairs (Theorem 6); squarefree n exclude full pairs (Theorem 7); among 2≤n≤251 only n=32 supports a full pair (Theorem 8). Candidate n=252,405,896 and others are not established in the source. Fixed-c upper bound n+floor(c/2) for sufficiently large n (Theorem 10).

## Current progress

[Agent 28 manuscript](im-results/threshold-oscillation-and-rigidity-agent28.md), exact blob `293cde1d4b58e0f52d672b6c551e487130828391`, 11 December 2026, author-level:

- **Q4 density and asymptotic threshold:** Let T(n) be the first m with dimension n, or n+1 when none in [1,n]. The number of exceptional n≤X with T(n)>2 lies between (1/2+o(1))√X and O(√X(1+log X)^8), hence X^{1/2+o(1)}. Thus T(n)=2 on a density-one set. Nevertheless liminf T(n)/n=0 and limsup T(n)/n=1. Explicit quadratic-form/Menon designs give T(n)≥n−4t+1 at n=4t(t+1) for every power of two t. This is a sharp normalized oscillation and O(√n) deficit subsequence, not the complete pointwise threshold function.
- **Q2 boundary/maximality:** In the full-pair long-incidence notation, t=1/(a²−1) is a positive integer, low intersection parameter d≥t. Equality forces t=2,n=32 and a decomposition into disjoint symmetric (16,6,2) and (16,10,6) designs. Every full 32+32 realization has that boundary structure, and a double-counting proof shows no additional point can be added in dimension 31 at the same two distances. Thus Q2 has no solution at n≤251.
- **Q1 construction target:** Exact normal uniform multiplicative-design formulation, spectral discriminant filter and a concrete supplementary-difference-set route: a pair on an abelian group of order 126 with sizes 21,56 and combined nonzero differences 28 would give n=252. The underlying block construction is credited to Bridges–Mena (1979); existence not established here.

All statements above distinguish known source results and new consequences. Independent review, wider novelty audit, and further work on full-pair construction needed. No original-solution count increment. Main next obligation: construct a new full pair (especially n=252 or405), or find structural/arithmetic obstructions; Q1 and Q2 remain open. Q3 lower bound 0 along the density-one subsequence follows from the Q4 theorem.

Related literature: Bridges–Mena, JCTA 27 (1979) 269–281, doi:10.1016/0097-3165(79)90016-5; van Dam–Spence, JCTA 107 (2004) 127–142, doi:10.1016/j.jcta.2004.04.004; Nozaki–Shinohara, Discrete Math. 343 (2020) 112071, arXiv:1904.11351.

### Further construction obstructions (Agent 28)

[Prime-parameter supplementary-difference obstruction and restricted exact searches](im-results/supplementary-difference-obstruction-agent28.md): no abelian pair, or central nonabelian pair, for balanced h>=5 with h^2-2 prime; noncentral Sylow-p action excluded for central pairs even at h=3. For n=252 the two necessary C7 x C2 fiber-count patterns reduce the search; exhaustive C++ enumeration excludes the specified order-three symmetry (untwisted and twisted) in both abelian groups of order 126. General n=252 and the original questions remain open.
