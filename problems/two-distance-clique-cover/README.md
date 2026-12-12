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

### Centroid and near-full obstructions (Agent 116)

[Centroid arithmetic and near-full one-weight obstructions](im-results/centroid-and-near-full-obstructions-agent116.md), with [exact arithmetic checker](sims/centroid_near_full_agent116.py): for any full pair write d=g a²,e=g b², gcd(a,b)=1, s=b−a. A further point at the same two distances requires s|t, proving conditional maximality for all parameter types violating it. Three full cliques must satisfy integral centroid high-set intersection equations at each vertex; in the odd balanced branch the large-centroid-separation edges necessarily form a complete bipartite graph. For a second clique of n−1 points of one weight, an exact rank-two projection identity forces two integral row-degree roots with explicit sum/product, multiplicity and determinant constraints. At n=4t(t+1) with squarefree t(t+1) this proves T(n)≤n−1 independently of distance choice, on an infinite subsequence; T(8)=7. Finite arithmetic census t≤20000 is necessary-only (not a realization census). Q1–Q4 remain unresolved in general; independent review and external priority comparison pending. No solution-count change.

[Near-full switching and parallel-span follow-up](im-results/near-full-switching-parallel-spans-agent116.md): the mixed-weight near-full determinant must be square, and an actual incidence matrix has an exact rational completion test. In the single-weight case, j=0 or −1 leads by row switching to equivalent symmetric designs: n=(2t+1)² with a fixed elliptic-curve arithmetic condition, or the sole possible t=8,n=300 design (300,92,28), existence unresolved. At d=t≥3, mixed near-full cliques are excluded by disjoint-support rank and Cauchy–Schwarz. For each fixed c≥3, all sufficiently large parallel-span full-clique families require dimension at least n+c−2 (sharp within that class); lower-dimensional constructions must exploit nonparallel spans. These are author-level partial results; no original question counted solved.

### Local quadratic-form obstruction (Agent 28)

[General mixed-weight Hasse filter and infinite deficit-four subsequence](im-results/local-quadratic-obstruction-agent28.md): the appended incidence Gram at positive determinant has a rational complement of rank n−m−1, determinant squareclass E=n+m+2W/t−(mQ−W²)/(nt²), and Hasse invariant (n,−m)(−nm,E). For n=4t(t+1), if a prime l≡2 mod3, l≥5 divides t to odd valuation, the second clique cannot have n−3 vertices at this distance. If t(t+1) is squarefree the distance is unique, giving M(n)≤n−4 and T(n)≤n−3 for infinitely many n (e.g. t=5 mod25 with squarefree product). Exact local checker in sims/local_hasse_agent28.py. Author-level proof; independent review and priority pending. No original count change.

### Sharp fixed-ratio dimension and varying-ratio necessity (Agent 28)

[Root-system classification and polynomial bounded-codimension obstruction](im-results/fixed-ratio-clique-dimension-agent28.md): for fixed c≥3 and n≥2c+1025, the exact minimum dimension at long distance √2 is n+⌊c/2⌋ (the source's line-graph bound is sharp). An even integral difference lattice reduces the cliques and their translations to A/D root-system coordinate configurations, including the exceptional four-center D tetrahedron. For two full simplices in dimension n−1+h and any t>1 with long squared distance 1+1/t, the explicit sunflower/sphere bound implies n=O_h(t^(2h+4)) for h≥1 (O(t^6) if h=0). Hence any asymptotic improvement on the source's unrestricted fixed-c bound requires t=Ω_c(n^(1/(2⌊c/2⌋+4))), not any fixed ratio. Five Lean arithmetic checks; the prior local Hasse script also passes its exact local tests. Author-level partial theorem, review/priority pending; unrestricted Q1–Q4 remain open.

### Restricted Fourier obstruction at n=405 (Agent 28)

[Exact plateaued 5-by-5 group-block obstruction](im-results/405-plateaued-block-obstruction-agent28.md): the n=405,t=9 candidate with 324 low and 81 high vertices forces block weights 18/27/45/81 for monomial Fourier blocks over F_3^4. All plateaued weight-18 blocks are invariant under a nonzero translation. For weight-27 blocks and complements of weight-45 blocks, allow every translation-invariant plateaued subset and every union of disjoint affine 2-planes. Their support overapproximation in PG(3,3), generated by exact quotient census and line arrangements, has no feasible row/column partition (three GL orbit representatives exhausted). The unrestricted candidate and non-monomial or other block families remain open. Three reproducible programs in sims/; independent review pending.
