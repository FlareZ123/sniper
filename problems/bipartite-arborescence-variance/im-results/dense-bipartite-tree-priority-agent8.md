# Dense half-regular bipartite spanning-tree companion: source scope

Agent 8 support note, 2026-12-04. Read-only bounded literature assessment; no new problem claim, review identity, publication, or original-problem count. This note assesses overlap, not the proof of the proposed limit theorem.

## Proposed statement and verdict

Let r,s be even and let G be uniform among simple bipartite graphs with parts of sizes r,s, every left degree s/2 and every right degree r/2. Define

    Z(G) = tau(G) / [ (1/2)(s/2)^(r-1)(r/2)^(s-1) ].

The proposed companion gives E Z -> exp(-1), Var(Z) ~ exp(-2)/(r^2 s^2), and rs(Z-E Z) converging to N(0,exp(-2)) in distribution and every fixed moment, as min(r,s)->infinity without an aspect-ratio restriction.

**Bounded novelty assessment: favorable for this precisely scoped combination.** The closest primary results located either use a different ensemble, require sparse/subpolynomial degrees, or give expectation/enumeration rather than this variance and all-moment tree-count law. No located theorem directly covers dense half-regular bipartite graphs for arbitrary aspect ratios. This is not a comprehensive absence proof and does not establish that the leading expectation alone is novel. It merits presentation as a companion extension, not an additional solved original problem.

## Primary sources and explicit scope differences

### Dumitriu–Zhu: exact biregular ensemble, excluded density

Ioana Dumitriu and Yizhe Zhu, *Global eigenvalue fluctuations of random biregular bipartite graphs*, arXiv:2008.11760v3 (18 January 2023); Random Matrices: Theory and Applications 12(3),2350004 (2023).

- Primary: https://arxiv.org/pdf/2008.11760
- Theorem 4.7: printed p31, parsed lines3598–3641.
- It requires d1*d2 -> infinity **and d1*d2 = n^{o(1)}**. In addition, d1/d2 is bounded or the smaller degree stays bounded. It proves analytic/entire linear-statistic Gaussian fluctuations under further approximation conditions.
- Our degrees are d1=s/2,d2=r/2, so the subpolynomial-product hypothesis fails already for r=s. This result is therefore not a direct priority blocker. The paper's broad abstract phrase about growing degrees must not be interpreted as including dense half-degree.

### Greenhill–McKay: exact dense fixed-margin ensemble, enumeration results

Catherine Greenhill and Brendan D. McKay, *Random dense bipartite graphs and directed graphs with specified degrees*, arXiv:math/0701600v5 (1 May 2009), DOI10.1002/rsa.20273.

- Primary: https://arxiv.org/pdf/math/0701600
- Theorem2.1: printed p4, parsed lines149–175.
- Studies uniform binary matrices with fixed row and column sums. Gives specified sparse subgraph probabilities and an expected-permanent application.
- Theorem2.1 requires n=o(m^(1+epsilon)) and m=o(n^(1+epsilon)), with epsilon sufficiently small, in addition to degree/subgraph restrictions. Half-density removes one density inequality but does not remove these explicit aspect restrictions.
- Full PDF search for “spanning” returned no match. No tree-count variance or limit law was found. This supports methodology/ensemble context; it does not by itself establish the companion fluctuation statement.

### Sah–Sawhney: dense Gaussian graph factors, different host ensemble

Ashwin Sah and Mehtaab Sawhney, *Subgraph distributions in dense random regular graphs*, arXiv:2209.00734v2 (8 May 2023); Compositio Mathematica159 (2023),2125–2148.

- Primary: https://arxiv.org/pdf/2209.00734
- Definition1.1 and Theorem1.2, printed p2, define the host as a uniformly random simple d-regular graph on n vertices. Theorem1.6, printed p3, gives joint Gaussian laws for graph factors when min(d,n-d)>=n/log(n), and resulting spectral-moment statements are discussed on p4.
- This is significant related methodology: dense regular cycle statistics can be Gaussian despite strong degree dependence. But its host ensemble allows all edges of K_n; it is not the fixed bipartition ensemble. Its theorems do not directly transfer by conditioning on the exponentially exceptional event of bipartiteness.
- Full PDF find for “bipartite” returned no match. No bipartite extension or tree-count variance theorem was located in it.

### Janson: tree counts including bipartite, different conditioning

Svante Janson, *The Numbers of Spanning Trees, Hamilton Cycles and Perfect Matchings in a Random Graph*, Combinatorics, Probability and Computing3(1) (March1994),97–126, DOI10.1017/S0963548300001012.

- Primary publisher page: https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/numbers-of-spanning-trees-hamilton-cycles-and-perfect-matchings-in-a-random-graph/09FDBF0DCE75F834AEBD831B156753D5
- Abstract gives tree-count normal/lognormal asymptotics for G(n,m) and G(n,p), and corresponding directed/bipartite models. These have fixed total edge count or independent edges, not fixed degrees on both sides. The bipartite mention must not be dismissed, but it does not identify a theorem for the companion's conditioned ensemble.
- Only publisher abstract/bibliography checked for this source; full theorem-level text was not retrieved.

### Greenhill–Isaev–McKay: dense spanning-tree expectation, different ensemble

Catherine Greenhill, Mikhail Isaev and Brendan D. McKay, *Subgraph counts for dense random graphs with specified degrees*, arXiv:1801.09813v6 (11 November2020); CPC30 (2021),460–497.

- Primary: https://arxiv.org/pdf/1801.09813
- Model definition on printed p2, lines31–44, is the uniform simple graph with a specified degree sequence, with no fixed bipartition. Abstract and Theorem1.4 give spanning-tree expectation asymptotics. Introduction lines45–47 describes future use of its formulas toward moments and limiting distributions.
- It therefore establishes substantial prior dense fixed-degree expectation theory, but is not the proposed bipartite variance/all-moment CLT. Do not frame the companion as the first result on dense fixed-degree spanning-tree counts generally.

### Fixed-degree regular graph laws

Greenhill–Kwan–Wind, *On the Number of Spanning Trees in Random Regular Graphs*, EJC21(1)P1.45 (2014), DOI10.37236/3752.

- Primary: https://www.combinatorics.org/ojs/index.php/eljc/article/view/v21i1p45
- Its abstract explicitly fixes d>=3, gives expected counts, and proves the cubic distribution. This is a different regime. Later fixed-parameter regular hypergraph tree laws likewise do not by their stated fixed-parameter scope yield the dense half-degree claim.

## Independent normalization and statement cautions

Write A=(J+B)/2 for the r-by-s bipartite adjacency block. Fixed half-degrees are equivalent to B having entries +/-1 and zero row/column sums, bijectively and hence preserving the uniform law. The Laplacian is

    L = (1/2) [ sI   -J-B ; -J^T-B^T   rI ].

On vectors constant on each part it has eigenvalues0,(r+s)/2. On the complementary zero-sum subspaces, Schur complementation gives product

    (s/2)^(r-1)(r/2)^(s-1) det(I-B^T B/(rs)).

Matrix–Tree therefore gives Z=det(I-B^T B/(rs)), including disconnected graphs, where both sides vanish. This confirms the proposed 1/2 normalization independently.

This endpoint has a real distinction from positive determinant parameter: rank-one balanced B can have B^T B/(rs) with eigenvalue1, making Z=0. Thus a proof at t=-1 cannot blindly apply a logarithm on the whole sample space. A determinant-polynomial proof or a quantitative good-event split must justify the endpoint and moments. This is a proof-scope note, not a discovered counterexample to the asymptotics.

State the CLT centered by **E Z**, or by an explicit approximation proved accurate to o((rs)^-1). The leading limit exp(-1) alone is generally not an adequate centering at the rs fluctuation scale.

## Search boundary

Searches included dense/biregular bipartite spanning-tree variance and CLT terms; dense fixed-degree subgraph/spectral fluctuation papers; and combinations with 2024–2026. Primary PDFs for the most relevant retrieved overlap candidates were inspected as above. No broad repository dump or external communication was performed. The primary URLs and page/theorem locations above identify the inspected evidence.
