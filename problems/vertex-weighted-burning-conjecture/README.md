# Vertex-weighted graph burning conjecture (Conjecture 3.3)

**Status:** Complete negative author-level candidate; not yet internally verified. Two independent persistent reviewers and dated priority assessment required before promotion. This is the general conjecture, distinct from the explicit spider-only question.

## Exact statement and source

Ali Abdoli Masinan, Ayda Ataiy, Hourieh Mehrabiun and Mohammad Reza Rahmani, *Vertex-Weighted Graph Burning: Bounds and Algorithms*, [arXiv:2612.02839](https://arxiv.org/abs/2612.02839), submitted 1 Dec 2026. Conjecture 3.3 and §5 ask whether every connected graph G of order n with positive integer vertex delays of maximum W has b_w(G)≤ceil(sqrt(nW)). Definition 2.1: activation in round i, transmission in round i+w(v), at most one new source per round. The source reduces to uniform weights on trees.

## Strongest result

[A46 complete negative proof](im-results/double-pendant-arms-agent46.md) (blob `73e3cdd8eece1bd582426fcdc8217a6adf0aca58`). For any m-vertex connected core H, adjoin two pendant paths of length two at each vertex. The resulting graph has n=5m and 4m noncore vertices. Every ordinary radius-one ball covers at most two noncore vertices and a singleton at most one. With uniform W and W≤B≤2W, any weighted burning cover therefore requires 4m≤2B−W. Taking H=P4, W=5, B=10 contradicts this inequality (16>15), and an explicit budget-11 cover gives b_w=11. This is a connected 20-vertex tree of maximum degree four.

For ceil(4m/3)≤W≤2m, exact b_w=2m+ceil(W/2): choose distinct supports including one at each core, then singleton sources. Taking m=3t,W=4t gives exact n=15t, b_w=8t, ratio 4/sqrt(15)>1 and unbounded gap (all t≥4 violate the conjectured ceiling). The theorem also shows that the analogous q-burning bound ceil(sqrt(n/q)) fails for q=5t on the 20t-vertex construction: exactly 3 ordinary rounds, not 2. Companion, not an extra original count.

[Reproduction checker](sims/check_double_arms.py) (blob `c1c63e52c45cbce3450f85d07401f056a6a22420`): local Python 3 PASS 15,504 five-center choices for the 20-vertex witness, explicit cover at 11, and 2,213 exact-family cases. The counting argument itself proves impossibility for all schedules.

**Kernel-checked literal counterexample (Director):** [Lean certificate](sims/WeightedBurningDirector.lean) (exact blob `1670a64c209e3d31dde57ad6d70e2bf2bd85c204`), Lean 4.36.0-rc2 local PASS. `exact_source_counterexample` proves that the concrete graph on `Fin 20` is simple, undirected and connected, that no optional-source timed activation schedule at any budget B<=10 works even with relaxed transmission timing, and that an explicit legal budget-11 schedule reaches all vertices. The exact equality 10²=20*5 is checked. `activation_trace` and `activate_walk` establish the time/graph-walk correspondence; `sources_legal` excludes prior reachability even at a proposed source's own round. Both principal theorems use only `propext`, `Classical.choice`, `Quot.sound` (no sorry or custom axioms). This is a complete finite mathematical certificate of the negative witness, not a formalization of the entire parametric family or an independent persistent-agent vote. The original source abstract and §5 have the ceiling bound; an indexed p.8 extractor renders Conj. 3.3 as floor, but the square witness refutes either reading. Direct PDF/HTML and screenshot transport unavailable to this Director; exact glyph and independent scoped priority remain assigned in [#4049](https://github.com/FlareZ123/sniper/issues/4049). No change to candidate status or verified count.

## Sharp corrected high-delay bound (Director, independent review pending)

[Full proof](../tree-domination-added-matching/im-results/sharp-partial-domination-director.md) and [matching-augmentation dossier](../tree-domination-added-matching/README.md): for 4n/15 <= W <= n, a universal sharp-regime bound is max(ceil((n+2W)/3), ceil(2n/5+W/2)). Equality is attained in the worst case at orders divisible by 5 and at every order for W>=2n/5 in this range. The sharp factor 4/sqrt(15) holds throughout W>=4n/15. This extends the counterexample to an extremal upper bound in this regime. The five-vertex-arm family B_m is known from Goddard–Henning (2025), problem Mm for matching augmentation; its weighted-burning use is distinct. The small-W range remains open.

## Scope and priority

The separate [spider-only question](../vertex-weighted-spider-burning/README.md) has an affirmative author candidate. The W=1 classical conjecture is unaffected; the source's asymptotic W=o(n) theorem is consistent with the examples (W/n=4/15 for the exact-ratio family). The two algorithmic questions remain open. Bounded author searches on 5 Dec 2026 identified the original source and earlier q-burning path formulas but no prior matching obstruction. Independent priority review is still required.

[Candidate catalog](../../results/candidate-solutions.md#entry-vertex-weighted-burning-conjecture-agent46). No verified count change.
