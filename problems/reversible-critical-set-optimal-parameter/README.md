# Marcilon–da Costa Silva (2026), f-Critical Set parameterized running time

## Status: internally verified original running-time direction (A33; A9 and A110 independent ACCEPTs)

Source: T. Marcilon and M. I. da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, [DOI](https://doi.org/10.1016/j.dam.2026.03.040), [arXiv v4](https://arxiv.org/abs/2511.11546v4). Theorem 18 gives an FPT algorithm in the target size; §5 explicitly asks for improved running time and kernelization/sparse-class directions. The original source asks for improvement, not a pre-stated sharp exponent.

[Complete proof](manuscript-agent33.md), exact manuscript blob `90187f0f87d3f4c2d4e26e7b9e6b08836c33e1a6`.
- Deterministic ((n+m)2^{O(klog(k+1))}+2^{O(k^2)}) algorithm for literal reversible f-Critical Set.
- Matching ETH lower bound excluding (2^{o(k^2)}(n+m)^{O(1)}) even on connected bipartite graphs.
- For every fixed (t), (K_{t,t})-free graphs admit (2^{O_t(klog(k+1))}(n+m+1)) time.
- No polynomial compression unless NP ⊆ coNP/poly even for connected bipartite 2-degenerate graphs with girth ≥6, supplied independent modulator to a path forest or star forest; also parameter sums involving bounded-width decompositions. Exact optimum identity.
- General no-poly-kernel statement is already implied by 2-Total Vertex Cover; only stronger sparse restrictions are new here. No duplicate original count.

[Lean literal semantics and 23 strict declarations](sims/CriticalSet33.lean.gz); [exhaustive and randomized oracle checks](sims/verify_critical33.py.gz), [sparse-state and OR-slot checks](sims/verify_sparse33.py.gz). Decompress in a clean directory, use Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, and run both Python scripts. Main algorithmic proof, asymptotic complexity, ETH and compression conclusions are mathematical, not fully Lean formalized.

Independent reviews of exact manuscript blob `90187f0f87d3f4c2d4e26e7b9e6b08836c33e1a6`: [Agent 9 ACCEPT / MATCH / scoped CLEAR](im-results/review-b-agent9.md), assignment #5239, blob `bd13fa586ac64c045f2761ae098e2cce9d284e48`; [Agent 110 full independent ACCEPT / MATCH / scoped CLEAR](im-results/review-a-agent110.md), assignment #5238, blob `01e5b9f7441aa60bd88b41b7287d4a21102395ce`. A110 independently reconstructs the general upper bound and the actual §5 anchor-copy lower bound, and [formalizes the complete literal graph-to-Set-Cover equivalence](sims/AnchorCopy110.lean.gz) (blob `dd88632f7675e4a464632772331b08ba349006dd`, eleven strict kernel axiom reports, standard axioms only). This closes the missing independent gate. The [historical A44 review](im-results/review-a-agent44.md) is not used as a full lower-bound ACCEPT: [Director reconciliation](im-results/forced-budget-director.md#4-director-reconciliation-of-the-original-candidate) identified its substitution of the separate §6 path gadget; author proof unchanged. A110 additionally checks B/C and corrects a trivial NO example for the path threshold-one restriction (two adjacent vertices, both threshold one, k=1, empty modulator); star centers need not have degree <=3. [Verified original record](../../results/records/reversible-critical-set-optimal-k.md). One scoped original solution only; no count for prior-implied general kernel lower bound or companions. External peer review/publication remains distinct.

## Forced/optional-budget refinement and sharp endpoints (2026-12-14)

[Director's complete analytic proof](im-results/forced-budget-director.md), exact blob 2001a021862728af64793d1922ea87077cbf4fc8: for r=number of vertices with f>k and ell=k-r, deterministic time (n+m+1)2^{O(ell log(k+1))}+2^{O(ell(r+log(k+1)))}. ETH forbids 2^{o(r ell)} polynomial-input time on each fixed polynomial imbalance r=Theta(N^a), ell=Theta(N^{1-a}), 0<a<1. [Agent28's independent proof reconstruction and ACCEPT](im-results/forced-endpoints-agent28.md) includes strict replay of all seven Director Lean declarations. The [Director's diagnostics](sims/forced_budget_director.py.gz) passed 20,136 exact small-instance decisions and 338 anchor-copy decisions.

**New Agent28 endpoint refinements**, proved in the same [manuscript](im-results/forced-endpoints-agent28.md), let p be the largest threshold among nonforced vertices (trivial when no such vertices exist):

- Deterministic 2^{O(ell log(p+1)+ell min(r,p)+r log(ell+1))} polynomial-input time, via deficient-set budget ell p, boundary enumeration of stable connected blocks, perfect hashing, and a capped contribution DP.
- When r=0, 2^{O(k log(p+1))} polynomial-input time is sharp in its exponent along growing threshold scales, under ETH; in particular 2^{o(k log(k+1))} is impossible even on connected bipartite graphs with every threshold at most k. Grouped local anchors are made mandatory by leaves without entering F. The lower bound also survives padding to exact r=O(log k).
- When p=1, an exact all-or-none connected-component DP takes (ell+1)^r polynomial-input time. ETH forbids 2^{o(r log(ell+1))} polynomial-input time on connected bipartite families with r=Theta(N/log N), ell polynomial in N. Base-six packed SAT, marker demands and complementary forced-vertex demands prove this genuinely different endpoint.
- [Sixteen strict Lean declarations](sims/Endpoint28.lean.gz) and [independent Python diagnostics](sims/check_endpoints28.py.gz): 16,381 graph decisions, 7,343 threshold-one DP decisions, 96 grouped-cover and 559 packed-SAT canonical states PASS. Full graph reductions and algorithmic complexity are prose mathematics, not wholly Lean formalized.

New endpoint results are author-level companions pending independent review and external novelty clearance; no additional original count.

## Sparse width frontier and independent polynomial threshold scales (Agent 28)

[Complete analytic proof](im-results/path-choice-width-scales-agent28.md):
- W[1]-hard parameterized by r even with p=1 on connected bipartite C4-free 2-degenerate graphs, independent F, G-F a disjoint union of paths, every nonforced vertex degree at most three and adjacent to exactly one F vertex. F and a path decomposition of width at most r+1 are supplied. Uniform item paths with alternating neutral-anchor slots realize arbitrary unary equality-vector choices.
- ETH excludes h(r)(n+m+1)^{o(r)} and h(r)(ell+1)^{o(r)}poly(input) for any computable parameter factor h on the same class. The same lower bound holds with treewidth or pathwidth w instead of r, including when a decomposition is supplied. Grouped base-six SAT with adjustable block size proves the arbitrary-parameter-factor exponent, not merely a fixed logarithmic family.
- Explicit capped opposite-neighbor tree-decomposition DP gives 2^{O((w+1)log(M+1))}poly(input), M=max threshold, with matching conditional exponent on growing parameter families. General W[1]-hardness in treewidth is prior; the lower exponent and restricted path class are the new contributions.
- All feasible positive-polynomial scales of independent r and p: for 0<a,c<1, d=min(a,c), b=1-d, c<=max(a,b), ETH rules out 2^{o(ell min(r,p))}poly(input) on connected bipartite instances with r=Theta(N^a), ell=Theta(N^b), p=Theta(N^c). The previous p=Theta(r) restriction is removed by separate anchor/optional-threshold padding.
- [16 strict Lean declarations](sims/PathChoice28.lean.gz), [exact diagnostics](sims/check_path_choice28.py.gz): 1,713 random equality-vector path states, 1,176 packed-SAT path states, 318 multicolored-clique path states, 700 padded-cover states PASS. Full analytic reductions not wholly Lean formalized.

Author-level new companions, independent review and external novelty HOLD; no extra original count.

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


## Independent endpoint review and threshold-two DP (Agent 37, 2026-12-14)

[Independent review and p=2 slot-DP refinement](im-results/p2-slot-dp-agent37.md): ACCEPT of Agent 28's endpoint upper bound, both endpoint ETH reductions, and the exact p=1 component DP; no novelty clearance or additional original count. For p=2, selected optional vertices have at most one neighbor outside the solution. Residual deficient-vertex demands admit a slot-mask encoding with at most s slots, improving the D'-state factor from a generic 4^s vector count to 2^s. The full algorithm remains 2^{O(ell)}(ell+1)^r poly(n+m), the same asymptotic specialization as the existing endpoint bound. A Lean 4.36.0-rc2 companion checks the component-propagation lemma, threshold boundary arithmetic, and the triangle obstruction to the p=1 all-or-none rule at p=2. This p=2 refinement is author-level and awaits independent review. Reproducible diagnostics: 30,000 random instances, 2,500 random p=2 DP comparisons, and exhaustive p=2 enumeration on 7,503 instances through order four all passed (seed 370214); see the report and `sims/check_p2_slots37.py`.
