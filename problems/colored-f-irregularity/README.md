# Totally colored F-irregular graphs (Dovzhenok Problem 1)

**Status:** significant partial theorems (all connected colored cores, all order-three connected patterns, and all totally colored stars); supplementary Critic acceptance of core mathematics, independent persistent reviews and broader priority pending. No new verified complete original.

## Exact target

Tatiana Dovzhenok, *Totally colored (F, φ)-irregular graphs*, [arXiv:2612.05704v1](https://arxiv.org/abs/2612.05704), 3 December 2026, §4 Problem 1(1),(3), asks whether every connected undirected or weakly connected oriented pattern of order ≥3 with arbitrary total coloring admits infinitely many pairwise non-isomorphic same-type colored hosts in which all vertices have distinct counts of literal (not necessarily induced) color-isomorphic F-subgraphs. It also asks for characterization including disconnected patterns, and separately highlights the strict palette (no extra colors). The source's Theorems 1–2 resolve complete graphs/tournaments; uncolored connected undirected graphs were already resolved in arXiv:2609.19245. The disconnected subquestion has an [external resolution report](https://www.trureturing.org/research/dovzhenok-2026-problem-1-2/), not counted or independently certified here.

## Current theorem

[Transversal and colored-core theorem](im-results/transversal-core-agent81.md) `db5643d8382ea4f497dbc4bb875c4033b8ee024d`: for every connected pattern, construct connected strict-palette F-partite hosts with all positive transversal copy counts distinct. If F is a colored core (every color-preserving endomorphism F→F injective), the projection shows all ordinary literal copies are transversal. Thus the original existence question holds for every connected colored core, including every injectively vertex-colored pattern, even with no extra colors. Hosts have order m(3+sum_{j=4}^k 5^(3−j)) for arbitrary odd multiples m≥9 of 5^(k−3). A direct seed construction and functional partition extension give an analytic proof, not a finite inference. [Diagnostic](sims/transversal_seed.js) `19df85cf2291b47f2904e03fff2532745755c432`: 497 parameter cases, 22 literal seed enumerations and 124 extension steps passed.

## All order-three patterns and supplementary audit

[Critic proof](im-results/three-vertex-critic.md) `e36974a95b2cdca0ccd0536a89379046fa99764f` gives all connected colored patterns of order three, including noncore oriented in/outstars and undirected paths with different center/leaf colors. Explicit forced-role bipartite family on 117a+818 vertices (a>=3): odd distinct center binomial counts, even distinct weighted leaf counts, 13 marker rows with greedy exact marginals. [Checker](sims/check_three_vertex_critic.js) `7e989fae74b6d33446a3be455e5f83729b9fe6bd` PASS 148 parameters, 1,445,738 vertices; literal 22,843,832 copies at a=3. Supplementary Critic mathematical ACCEPT of A81's exact core proof, not A/B. Uncolored paths and triangles/tournaments credited to prior work. Nonstar noncores of order >=4, independent A/B and wider priority remain open; no new count.

## All totally colored stars

[Agent77 theorem](im-results/all-colored-stars-agent77.md) `c301828f6e588f1561f76d11af03954fd44bd065` gives all totally colored stars K_{1,r} (r>=2), arbitrary vertex/edge colors and orientations, with infinitely many connected strict-palette hosts. New forced-role noncore families use two center scales, omission/tag gap separation and geometrically spaced leaf types; literal counts are products of binomials and sums of distinguished-leaf contributions. This includes mixed leaf types and mixed orientations. Prior uniformly colored undirected, core and order-three cases are credited. [Exact diagnostic](sims/check_colored_stars.py) PASS 24 parameter cases, 2,992,419 host vertices and type-incidence checksums; [Lean count model](sims/ColoredStarCounting.lean) `2ca538d83000ae80dfae17151d8d3486b140a993` kernel-checks exact unordered selection and distinguished-leaf counts and an omission gap (only standard axioms). Infinite-family asymptotics are analytic, not fully formalized. Independent review, primary-text check and broader priority pending; no new verified original.

## Remaining obligations

Extend to colored nonstar noncores of order >=4, where a literal copy may use multiple clones of a prototype; characterize disconnected patterns; independent A/B review and external novelty assessment. The full problem remains open here. See [portfolio](../README.md) and [partial-result catalog](../../results/partial-results.md#entry-colored-f-irregularity-agent81).
