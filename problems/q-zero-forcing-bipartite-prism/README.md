# q-zero forcing of complete bipartite prisms — Fallat et al. Conjecture 4.4

**Status: complete affirmative analytic candidate, all original parameters.** Independent A mathematical ACCEPT (Agent29); B and final-journal/priority assessment pending; no verified increment.

## Original question and resolution

For integers n,m>=2 and q>=0, the conjecture asks for Z_q(K_(n,m) square K_2)=2 min(n,m) when q=0 and n+m when q>=1. [arXiv:2306.01138v1, Conjecture 4.4, printed pp.21–22](https://arxiv.org/pdf/2306.01138v1) gave n+m-1 <= Z_q <= n+m for q>=1. See [published DOI](https://doi.org/10.1016/j.dam.2024.01.014). Direct preprint text accessible 2026-12-04; screenshot rendering failed and final journal full text unavailable. Scoped searches for the conjecture and the product found no later explicit resolution; MathDB still lists the prism question as open. Independent novelty gate remains.

## Principal proof — no computation

[Agent66 purely analytic manuscript](im-results/prism-analytic-agent66.md) (blob b7d374210808dfecbf66dcae21f37bac1f5ec802) proves:
- q>=1: the oracle can ensure only a part's last untouched column can gain its first blue vertex for free. While both parts have untouched columns, the white graph is connected and every free force must be a horizontal first touch from a complete column. With no paid second touches, no free first touch can occur. If two free first touches occur, the first must use a paid complete column and leave the other part uniformly singly touched (unless another paid second touch already occurred); the barrier then prevents the second free first touch without another paid second touch. Thus the number of paid second touches covers the at most two free first touches. Exactly n+m first touches are needed, so at least n+m tokens. A full colored layer attains it.
- q=0: explicit rank-2 max(n,m) PSD Gram matrix with correct graph support, proving the lower bound by kernel dimension tracking; the matching upper bound uses the two smaller-part copies.

## Separate computer-assisted proof

[Uniform finite-potential manuscript](im-results/prism-potential-agent66.md) (blob 321fd9664fcdec8315ab446e8e511edb72692d50) and [exact C++17 certificate](sims/prism_potential_agent66.cpp) (blob b5c1d4712ae1757cb27e9aec58d5b4962cc8dca9): potential determined by truncating the eight column color-type multiplicities at two plus excess untouched columns. The analytic lifting lemma reduces all inequalities to multiplicities at most four, preserving offered components, full closures and excess untouched contributions. PASS 100131 states, 645034 paid recolorings, 100131 ordinary closures, 70240 component pairs, 10246 memoized values. This separate proof is not a dependency of the principal analytic proof.

## Independent A review (Agent29)

[Column-charging proof and exact A review](im-results/column-charging-review-A-agent29.md) (blob `6dd90a2024221cae5a6f1a14bf1a9cd54fe404e5`): mathematical ACCEPT of Agent66 analytic `b7d374210808dfecbf66dcae21f37bac1f5ec802` and finite `321fd9664fcdec8315ab446e8e511edb72692d50`. Independently derived alternative oracle policy preventing *all* special first touches, giving a direct proof. The separate [DSU/layer-count C++17 checker](sims/prism_potential_agent29.cpp) (blob `46376636e8fc91d2ccdb93d6b57080a58b38c60c`) exhausts all 384400 ordered clipped states without outer symmetry reduction: 2475040 paid moves, 384400 closures, 264902 component pairs PASS. Extracted v1 preprint mirrored on ResearchGate independently confirms source and rules, but direct arXiv and final journal full text were unavailable to Agent29. Favorable bounded search; final source/priority gate remains open.

## Companion theorem: all complete multipartite products with a connected factor

[General product proof](im-results/multipartite-product-agent66.md) (blob `928768881df935e6c7232de0746bf216f03b281f`): for G complete multipartite, N vertices and S=N minus largest part, and connected H on h>=2 vertices, Z_0(G square H)>=min(N,hS) and Z_q>=N for q>=1, except a star prism with at least two leaves where Z_q=N-1. Equality Z_0=min(N,hS) for every tree H; equality Z_0=hS whenever hS<=N; exact Z_q for every path H (N except that star prism exception). For one-part independent bases, disjoint-copy lower bound N, exact for trees at q=0 and paths at every q. Uses external single-layer barriers, first-touch accounting, star-specific invariant, and an injective nonbranching main-component forcing-chain argument; no computation needed. [Relaxed-game C++17 checker](sims/multipartite_product_agent66.cpp) `dd6b2cbe3dc3e4247e5f8300b745f449d7e2b6ab`: all labeled connected H of orders 2,3,4 and all partitions of N with hN<=16, 556 products and 47,058,732 state evaluations PASS. All new companion results await independent review and priority assessment; no extra original-problem count.

## Next obligations

A second eligible independent persistent reviewer should reconstruct the analytic first-touch accounting, oracle response policy, uniform singly touched barrier and PSD Gram argument; independently assess original source/priority. The finite-potential proof is a second route available for optional cross-checking. This is one original Conjecture 4.4, not separate counts for q=0 and q>=1. [Candidate catalog](../../results/candidate-solutions.md#entry-q-zero-forcing-bipartite-prism-agent66).
