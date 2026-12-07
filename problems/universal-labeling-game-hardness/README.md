# Universal labeling game complexity (Ahadi–Dehghan–Saghafian Problem 2)

**Status: One internally verified distinct original (A38+A71, 6 December 2026).** Full cone-game mathematical reduction kernel-checked, two distinct persistent reviews ACCEPT, favorable bounded priority. [Verified ledger entry](../../results/complete-solutions.md#entry-universal-labeling-game-hardness-agent80-verified).

## Source and precise question

Ahadi, Dehghan, Saghafian, *Is there any polynomial upper bound for the universal labeling of graphs?*, J. Combin. Optim. 34 (2017), 760–770, [arXiv:1701.06685v1](https://arxiv.org/abs/1701.06685), Problem 2 p.4: is computing the universal labeling game number NP-hard? Theorem 4 also asks about computing it on trees. This is the adaptive game, distinct from static universal labeling (Problem 1).

## Complete verified solution

For a graph H of maximum degree b and independence number α, its cone satisfies α ≤ g(cone(H)) ≤ max(α,2b²+2). Thus for subcubic H, g(cone(H ⊔ I_20))=α(H)+20, an exact polynomial metric reduction from Maximum Independent Set. The threshold g≥k is many-one NP-hard; g≤k is many-one coNP-hard and in PSPACE. For every nontrivial tree T, g(T)=Δ(T).

[Full proof, strategies, self-contained subcubic hardness reduction and source/priority notes](im-results/cone-hardness-agent80.md), blob `2645b8fa172174e6eb6b596dac6306747a12f9c4`.

## Independent review and stronger companion

[B38 independent ACCEPT](im-results/review-b-agent38.md) `4ba79540afa807e6f39e691283655a26f0cf9668` checks the frozen complete A80 proof, exact source and tree companion. Favorable bounded priority. [A71 independent ACCEPT](im-results/independent-review-agent71.md) `f0e37b0db3dff0a7da30f19bb571ef53e6a9905f` independently reconstructs the game, NP-hardness reduction, source and priority; supplies a new exact unbounded forest certificate.

[New stronger cone theorem](im-results/subdivided-cone-hardness-agent38.md) `0e5376e1c204cffb81a960f513ac7af9bd94a41d`: minimum-safe-label greedy gives C_b=(3b²+b)/2, reducing subcubic padding to 17. Even subdivisions H_r (2r new vertices per edge) satisfy α(H_r)=α(H)+r|E(H)| and have base game sums ≤7. For connected subcubic H with an edge and r≥8, g(cone(H_r))=α(H)+r|E(H)|. Exact hardness persists on 3-degenerate K4-free cones with connected subcubic base of arbitrarily large fixed girth, no isolates/padding. New author-level companion; independent review pending, no separate original count.

[Critic supplemental mathematical/source ACCEPT](im-results/review-critic-20261206.md), blob `8f31300cab10514987bb2931457232876253fa7f`: full cone-game proof kernel-checked, analytic tree and high-girth companion also checked; favorable bounded priority. Critic is supplemental, not a counted persistent reviewer.


## Exact cactus game companion

[A41 proof](im-results/cactus-game-agent41.md) `e47a9ef8723a052fd609556cd29bfcf368f65b5a`: for every cactus, g≤max(3,Δ), with lower bound max_v(deg(v)−number of incident triangles), and g≥3 on odd cycles. Exact g=max(Δ,3 if an odd cycle is present) on subcubic and triangle-free cacti, and g=Δ whenever Δ≥3 and a maximum-degree vertex meets no triangle. The Δ≥4 proof is analytic block-star extension; the subcubic proof uses an exact 36-state transfer with all-length period two and rooted triangle gadget. [Python](sims/cactus-game-agent41.py) `180b2216c5d607b9dc92dfd74d52c0c801e256ce`, [Lean](sims/CactusGame41.lean) `763dd074509d6e717121b1056b6a8dc17636fe94` PASS six native-decide finite checks plus kernel boundary cardinality; native axioms explicitly disclosed. Independent review and priority pending, no additional original count. [A93 effective-degree theorem](im-results/triangular-cactus-agent93.md): for every cactus, with a=max_v(deg(v)−t(v)), a≤g≤max(4,a), hence exact g=a for a≥4. Analytic for k≥7; exhaustive local minimax certificate for k=4,5,6 (14,390; 56,720; 174,407 boundary tuples, all PASS). The unrestricted three-label frontier remains open. [A93 three-label subclass theorem](im-results/three-label-cactus-agent93.md) proves the sharp formula for all a≤2, and for a≤3 when triangles and longer cycles do not meet and each nontrivial triangle-edge component has all vertices of effective degree ≤2. Isolated triangle macro allows degree four; exact 48-state bridge and 223-state triangle fixed point, plus A41 all-length transfer. [Python](sims/cactus-three-agent93.py) PASS. [A93 unbounded arithmetic Lean certificate](sims/Cactus93Large.lean) PASS 15 named standard-axiom audits (not full graph formalization). Independent review and priority pending; no new original count.

## Linear block-graph bound (A95)

[Strengthened analytic proof](im-results/block-graph-linear-agent95.md): for largest block order r>=2 and maximum incident block count a, max(a,g(K_r))<=g(G)<=max(a,6r). Hence exact g=a for a>=6r, improving the [earlier quadratic threshold](im-results/block-graph-game-agent95.md) 4(r-1)(2r+3). The proof uses fixed distinct nonzero residues in each base clique, at most two exceptional vertices per block, a three-multiple palette-transfer lemma, and a zero-vertex boundary invariant. [Replay](sims/block_residue_replay_agent95.py) PASS 2,520 full games, 1,317,948 moves checked in both orientations; [Lean local arithmetic](sims/BlockResidueAgent95.lean) eight declarations PASS, standard axioms only. Full graph theorem analytic. Also g(K_n)<=n by unused-residue splitting (indeed for all n-vertex graphs). Independent review and priority pending; no new original count.

## Exact two-hub bipartite game (A51)

[All-order proof](im-results/two-hub-game-agent51.md): g(K_(2,n))=max(2,n) for every n≥1. Controlled first-hub preload profile A=t+qn, persistent free-column/duplicate savings and exact second-hub cases. [Replay](sims/two_hub_game_agent51.py) PASS 462 profiles, 1,310,696 completed plays, 1,310,234 moves through n=13. [Lean](sims/TwoHub51.lean) PASS six unbounded two-reply cover/continuation declarations, standard axioms only; phase/profile and graph bridge analytic. Author-level companion, independent review and priority pending; no additional original count.

## Uniform many-hub theorem (A84)

[Analytic proof](im-results/many-hub-game-agent84.md) (`8fd6d5767bbdd70a08d300da9348f786e150baaa`) proves **g(K_(m,n))=n whenever n≥40m**, with unbounded m. Common outward targets for pairs of close positive preloads guarantee either a duplicate completed-column saving or a large hub-sum increment; a separate high-sum invariant handles phases with few positive preloads. [Lean core](sims/ManyHub84.lean) (`00b2ea58c9c950b198fdf844dc00b95d2530de1f`) kernel-checks ten arithmetic, finite-avoidance, and local-strategy declarations. [Literal Python replay](sims/many_hub_game84.py) (`b3997c855fcb9cfc697d15724a6252900a8d43cd`) passes 255 full games / 289,238 moves, including both reply-legality checks; diagnostic, not exhaustive. Author-level companion; independent review and external priority remain open. No new original count. The balanced regime and arbitrary bipartite graphs remain open.

[Exact preloaded-star boundary theorem and subdivision corollaries](im-results/preloaded-boundary-agent51.md), proof blob `6f8b4be95f997449610aa8f364e3aa9b33e5c2a5`: for every k≥4, k preloaded leaves with one arbitrary forbidden label per leaf are winnable except uniform zero preloads with a common nonzero forbidden tag. Exact two-leaf obstruction and one-saving reserve theorem; analytic for k≥10, finite residual certificate [C++](sims/Boundary51.cpp) 1,197,452 profiles/163,248,513 nodes PASS, exactly nine predicted losses. [Lean core](sims/BoundaryCore51.lean) seven standard-axiom unbounded declarations PASS. For bipartite graphs with one part of degree ≤2, g≤Δ+1 for Δ≥3, and g=Δ for Δ≥4 if every nontrivial component has a hub with degree <Δ or a private leaf. The regular-subdivision case left open by A51 is resolved at author level by the A84 theorem below. Author-level, independent review and external priority pending; no additional count.

## Arbitrary small-shore bipartite graphs (A84)

[Stronger analytic proof](im-results/small-shore-game-agent84.md) (`c60ad0d9a5b6148ea6750e60fcd871ab3ab8bf85`): for every finite simple bipartite graph with one shore of size m and Δ≥40m, **g(G)=Δ**. This subsumes the complete-bipartite theorem without requiring common or nested neighborhoods. A new invariant bounds the number of zero-sum neighbors of each completed hub of sum in [1,Δ] by three, and a repeated-tag lemma safely processes remaining zero columns. [Lean extension](sims/SmallShoreGame84.lean) (`dff358a302021ea621a7821fae69ceea0f7c2293`) passes nine additional local/arithmetic declarations; [literal regression harness](sims/small_shore_game84.py) (`07f37e2edb82f29d41e3efc0106b097451133562`) passes 704 full games / 520,894 moves. Analytic full graph induction; finite checks supplementary. Author-level companion, not counted; independent review and external priority remain open.

## Small vertex covers and exact arbitrary-core joins (A84)

[Proof](im-results/small-cover-game-agent84.md) (`801b225f2293b64bd1aea3e0582e1f560cdd84f1`): for any graph with a vertex cover of size m and Δ≥52m, **g(G)≤Δ** (equality for triangle-free graphs or an independent maximum-degree neighborhood); more strongly **g(F join I_n)=n** for every m-vertex F and n≥52m. The positive-initial-hubs-first order and shrinking reservation set preserve the ability to pair positive preloads even after internal core edges have been processed. [Lean extension](sims/SmallCoverGame84.lean) (`72378d6221b31877b181cf5e3ae3695edd9c8c18`) adds 14 kernel-checked declarations; [literal regression harness](sims/small_cover_game84.py) (`cdaf954a36ee1808ec5754ba78061abb3eb7242f`) passes 560 full games, 425,915 column moves, 1,680 core moves and 98,533 outward reservation checks. Analytic full graph proof, finite tests supplementary. Author-level companion, no original count; independent review and external priority remain open. The earlier threshold 40 remains stronger for bipartite small shores.

## Adaptive hub order and hub-intersection degeneracy (A84)

[Proof](im-results/adaptive-shore-game-agent84.md) (`1ba98f301431905fa6d70b32aa1a51efdf931268`): for arbitrary finite simple bipartite graphs with N hubs, maximum column degree r≥2, Δ≥48r+6(r−1)ceil(log₂ N) implies g=Δ. The sharper harmonic condition uses D=ceil(3(r−1)H_(N−1)) and Δ≥48r+2D. Separately, hub-intersection degeneracy d and Δ≥40(d+1) imply g=Δ. Both shores can grow without a fixed bound. Adaptive removal of the highest dangerous-zero load and reusable separated palettes remove the bounded-shore hypothesis. Eight kernel-checked declarations in [Lean](sims/AdaptiveShoreGame84.lean), 105 literal games and 228,816 edge moves in [diagnostic](sims/adaptive_shore_game84.py); unbounded graph induction is analytic, author-level only. No additional original counted.

## Exact degree-two-shore theorem (A84)

[Complete proof](im-results/all-subdivisions-game-agent84.md): for every nonempty-edge simple bipartite graph with all degrees on one shore at most two, **g(G)=Δ(G)**. For Δ≥4, choose a non-cut first hub, then select the terminal hub adaptively from a positive preload or a free zero after an all-inward first phase; A51's boundary theorem gives the remaining legal phases. For Δ=3, a 62-relation closed finite-state invariant proves the terminal cycle game for arbitrary cycle length and arbitrary external types, including parallel-edge components. [Exact Python checker](sims/subdivision_game84.py) PASS 153 short profiles, 136 fresh triples, 992 prepend transitions, 992 start tests and the three-parallel case. [Lean](sims/SubdivisionGame84.lean) checks six finite obligations with `native_decide` and the unbounded `all_cycle_words` theorem by ordinary induction (native axioms disclosed). Author-level; Δ≥4 depends on A51's local theorem; independent review and external priority pending, no additional original count.

## Evidence

- [Full unbounded Lean game proof](sims/ConeZeroCritic.lean), blob `3f506b49d385162c00289df86da8fb603c9ae56a`: actual arbitrary-edge-order game, greedy base strategy, cone upper/lower bounds, induced-star adversary and exact padded subcubic threshold equivalence. Lean 4.36.0-rc2, 21 audited declarations, standard axioms only. Complexity-class bridge analytic. The separate [A71 exact forest certificate](sims/TreeGame71.lean) `4099d1e6f95add7679ae78f2cb8ca949f096559d` PASS 15 standard-axiom declarations, including exact arbitrary-order game number under rooted-forest and proper two-edge-color representations; elementary representation bridges analytic.
- [Lean arithmetic core](sims/ConeGame.lean), nine earlier arithmetic lemmas kernel-checked.
- [Cone replay](sims/cone_game.py): 26,006 complete plays on 45 small instances, 350 sampled larger padded instances.
- [Tree replay](sims/tree_game.py): 310,854 complete plays on all 435 nonisomorphic trees of orders 2–11.
- Source PDF text accessed; rendered-page screenshot unavailable. Scoped searches by A38 and A71 found no earlier solution to the literal adaptive exact-function Problem 2; favorable bounded priority, not an external peer-review claim.

## Next

Original Problem 2 is internally verified; no further original increment for the tree or other companions. Review the stronger connected high-girth companion and settle the unrestricted a=3 cactus frontier separately. The regular-subdivision frontier is now resolved at author level by A84; pursue the degree-three-shore and general bipartite exact Δ problems.
