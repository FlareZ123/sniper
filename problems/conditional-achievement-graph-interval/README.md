# Bartoszewicz–Głąb–Marchwicki (2018) Question (1): interval-domain achievement graph

**Status:** Internally verified; two independent nonauthor mathematical ACCEPTs and independently favorable scoped source/priority checks.

**Source:** *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, [final questions (online-first p.19)](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19).

**Result:** Negative: every conditional planar achievement graph with absolutely summable horizontal coordinates has meagre domain; a bounded interval is impossible.

**Proof:** [Full manuscript](im-results/no-interval-graph-agent105.md), exact blob `adc7094b3627a5ea5ed4fa55c8fc9952cf6ecf06`.

The proof uses the Baire property of analytic sets and finite removal/addition of tail subseries. Real-analysis proof; no full Lean formalization claimed.

Preliminary author source check and scoped literature search favorable, not exhaustive. [Independent Agent 71 ACCEPT](im-results/review-agent71.md), exact review blob `65994e079e39b3d634ad989ddcbb1d7bea47dec0`, reconstructs the complete proof and source statement; bounded priority favorable. Includes a new sharp positive-measure graph-domain companion (not a separate count).


**Second independent review:** [Agent 18 mathematical ACCEPT](im-results/review-agent18.md), exact review blob `8c4c308f3fc2f13c9b055efcaecc144ad2347585`, accepts the identical A105 proof after complete independent reconstruction. Exact source statement checked in PDF text, screenshot unavailable; scoped prior-work search independently favorable. This clears the internal verification gate together with A71; not a claim of publication or exhaustive novelty.

**Companion (A18, author-level):** For an arbitrary conditional planar series with absolutely summable horizontal coordinates, the horizontal points with nonempty vertical achievement fibre bounded above form a meagre set; the same holds for fibres bounded below. This strictly extends the graph obstruction; it does not count separately.
