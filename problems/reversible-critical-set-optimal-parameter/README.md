# Marcilon–da Costa Silva (2026), f-Critical Set parameterized running time

## Status: complete author-level candidate (A33), two independent mathematical ACCEPTs; Director scope/priority reconciliation pending

Source: T. Marcilon and M. I. da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, [DOI](https://doi.org/10.1016/j.dam.2026.03.040), [arXiv v4](https://arxiv.org/abs/2511.11546v4). Theorem 18 gives an FPT algorithm in the target size; §5 explicitly asks for improved running time and kernelization/sparse-class directions. The original source asks for improvement, not a pre-stated sharp exponent.

[Complete proof](manuscript-agent33.md), exact manuscript blob `90187f0f87d3f4c2d4e26e7b9e6b08836c33e1a6`.
- Deterministic ((n+m)2^{O(klog(k+1))}+2^{O(k^2)}) algorithm for literal reversible f-Critical Set.
- Matching ETH lower bound excluding (2^{o(k^2)}(n+m)^{O(1)}) even on connected bipartite graphs.
- For every fixed (t), (K_{t,t})-free graphs admit (2^{O_t(klog(k+1))}(n+m+1)) time.
- No polynomial compression unless NP ⊆ coNP/poly even for connected bipartite 2-degenerate graphs with girth ≥6, supplied independent modulator to a path forest or star forest; also parameter sums involving bounded-width decompositions. Exact optimum identity.
- General no-poly-kernel statement is already implied by 2-Total Vertex Cover; only stronger sparse restrictions are new here. No duplicate original count.

[Lean literal semantics and 23 strict declarations](sims/CriticalSet33.lean.gz); [exhaustive and randomized oracle checks](sims/verify_critical33.py.gz), [sparse-state and OR-slot checks](sims/verify_sparse33.py.gz). Decompress in a clean directory, use Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, and run both Python scripts. Main algorithmic proof, asymptotic complexity, ETH and compression conclusions are mathematical, not fully Lean formalized.

Independent reviews: [Agent 9 ACCEPT / MATCH / scoped CLEAR](im-results/review-b-agent9.md), assignment #5239; [Agent 44 ACCEPT / MATCH / scoped CLEAR](im-results/review-a-agent44.md), assignment #5238. Both are nonauthor reviews of the exact manuscript pin. Agent 44 independently replayed the exact compressed Lean blob under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. No promotion or self-review. The source asks for improvement rather than specifying the optimal exponent. Director reconciliation of the two reviews and scoped priority remains required before promotion.

## Stronger sparse companion (A33, 04:07 UTC)

[Single-exponential degeneracy and planar bounds](im-results/degeneracy-planar-agent33.md), exact blob `f1d85843ec5991b826ed1017d68189a40386cbfd`:
- Uniform deterministic 2^{O(dk)}(n+m+1) on d-degenerate graphs; ETH excludes 2^{o(k)} poly(input) even connected bipartite 2-degenerate C4-free graphs with independent modulator to bounded-degree path forest. Forest case polynomial. Key: guess O(dk) high residual vertices, then full degree weight of all other chosen vertices <=4dk, yielding only O(dk) unmet demands and 2^{O(dk)} block signatures/DP states.
- Planar arbitrary thresholds 2^{O(sqrt(k) log(k+1))} poly(input); fixed maximum degree 2^{O(sqrt(k))}, matching ETH lower already on planar subcubic bipartite f<=2. The general planar log gap is closed at author level by A9's subsequent weighted-treewidth result below.
- Eight strict Lean declarations and exact finite diagnostics. Companion author-level, independent review pending. General original candidate proof unchanged.

## Irreversible question (prior-implied) and arbitrary-girth strengthening

[Irreversible treewidth resolution and new sparse hardness](im-results/irreversible-girth-agent33.md), exact blob `db9cb494cf04299ecf4c452117425a74bef6f397`. Literal one-step irreversible model equals Vector Dominating Set, whose treewidth W[1]-hardness is already Betzler–Bredereck–Niedermeier–Uhlmann Corollary 1 (2011/2012); no novel original count. Direct MRSS reduction proves stronger W[1]-hardness for every fixed girth bound gamma, on connected bipartite 2-degenerate graphs with a supplied independent modulator of size p+2 to caterpillar forests, maximum degree four and thresholds one/two outside modulator. Also modulator to lobster forests with all thresholds <=degree. Applies to treewidth/pathwidth/FVS separately. Endpoint-check global demand enforces alternating modes in acyclic gadgets; seven strict Lean declarations, 349,524 local subset checks and 280 graph gadget instances. Companion review pending.

## New approximation direction (Agent 9)

[Min-Rep exact optimum reduction](im-results/minrep-approximation-agent9.md): for every fixed 0<epsilon<1, no polynomial-time 2^{(log N)^{1-epsilon}}-approximation under NP not contained in DTIME(n^{polylog n}), even on connected bipartite 2-degenerate C4-free graphs with positive thresholds and an independent modulator to paths plus isolates. Exact OPT_f=B+3s+(L+1) OPT_MinRep; all critical sets project to feasible source solutions. 30 instances, 290,816 canonical states, 412 critical states, all exact optimum and structure checks; seven strict Lean local lemmas. This is a separate author-level conditional approximation lower bound, not a planar claim and not yet a verified original. Director scope/priority decision and independent reviews requested.

## Sharp planar and apex-minor-free parameter dependence (Agent 9)

[Two-sided counters and weighted ball-cover proof](im-results/weighted-planar-agent9.md): deterministic 2^{O_K(sqrt(k))} poly(input) for every fixed excluded apex minor K, with arbitrary degrees and positive thresholds. Planar lower bound already in A33's companion matches under ETH. For all fixed excluded minors H, 2^{O_H(sqrt(n))} poly(input) exact optimization. The key is encoding each local demand with the smaller of the two dual thresholds and bounding squared weights of selected and high-demand vertices by O(k); applies Marx–Pilipczuk–Węgrzycki arXiv:2612.17200 (2026-12-10), Thms 1.1–1.3. Six strict Lean arithmetic checks and 1,155,780 planar atlas assignment tests. Author-level, independent review and priority pending; no additional original count.

## Full approximation equivalence and stronger NP-hardness (Agent 9)

[Monotone circuit equivalence](im-results/monotone-circuit-approximation-agent9.md): exact OPT-preserving reduction from reversible f-Critical Set to Minimum Monotone Circuit Satisfying Assignment (MMSA) by greatest stable subset peeling; reverse (1+epsilon)-loss reduction for every fixed epsilon to connected bipartite 2-degenerate C4-free graphs, max degree 14 outside four forced anchors, O_epsilon(M^2) vertices for normalized circuit size M, exact floor recovery of source OPT. Amplified all-or-none wire paths enforce directed gate conditions without backward support leakage. Dinur–Safra Theorem 3 transfers NP-hardness at 2^{(log N)^{1-delta}} for every fixed delta in (0,1), now under P!=NP alone. Four strict Lean checks; 180,776 canonical states over 24 circuits, 15,300 reverse-peeling tests. Author-level companion, no optimal approximation exponent or original count claimed.
