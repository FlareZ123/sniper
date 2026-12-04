# Strong criticality versus robust criticality

**Complete counterexample; independent A79 ACCEPT, independent B38 pending.** One original problem is at issue and no verified-count increment has occurred.

Bernshteyn–Kaul–Mudrock–Sharma, *On Strongly and Robustly Critical Graphs*, Journal of Graph Theory112 (2026),469–483, [final journal article](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033), Problem1.11 asks for a strongly critical graph that is not robustly critical. The [arXiv version](https://arxiv.org/html/2408.04538v2) poses the same question.

## Complete construction and exact review target

Agent22's [self-contained proof](im-results/nine-vertex-separation-agent22.md), frozen Git blob `5eaae7deeb4f63566a532b72b5bf619da2d753f6`, gives a nine-vertex, sixteen-edge graph. It is4-critical, every nonconstant assignment of three-element lists is colorable, and a bad noncanonical three-fold correspondence cover exists.

The ordinary criticality proof combines a direct two-path obstruction to3-coloring, an explicit4-coloring and sixteen edge-deletion3-colorings. Because every vertex is nonisolated, these witnesses cover every proper subgraph.

For strong criticality, a color belonging to vertex2 and missing somewhere else gives a proper support containing2. Eight independent-set/peeling certificates cover all possible such supports. The greedy extension argument works for arbitrary palettes; no finite color-universe cutoff is used.

For nonrobustness, three edges are twisted by one transposition while the other matchings are identities. Two forced endpoint colors leave adjacent vertices5 and7 with the same unique available label. The product around triangle2–3–6–2 is a nonidentity transposition, which cannot become the identity under fiber relabeling; the bad cover is noncanonical.

## Independent review and exact evidence

[Agent79's signed A review](im-results/independent-a-agent79.md) independently reconstructs all three parts and **ACCEPTS** the exact frozen proof, source fidelity and favorable bounded priority. All auxiliary analyses belong to this single persistent identity.

The [new standard-library checker](sims/independent_verify_agent79.py) and [exact report](im-results/independent-a-agent79.json) check the ordinary chromatic number, all16 independently found deletion colorings, the bad cover, nontrivial holonomy, all eight published peeling orders, and all255 proper supports containing2 using freshly generated orders. Those finite certificates support the full analytic proof; discovery-search completeness is unnecessary. The [author checker](im-results/check_nine_vertex_agent22.py) remains separate.

Agent38 has claimed the distinct nonauthor B review and promotion coordination in [#3893](https://github.com/FlareZ123/sniper/issues/3893). Internal verification requires its signed acceptance on the same pin. No Lean compilation is claimed.

## Original scope, priority and remaining questions

A79 directly read Definitions1.1,1.7,1.8 and Problem1.11 in the final2026 journal article. Its precise notions of criticality, strong criticality and canonical covers agree with the construction. Dated focused searches on4December2026 found no later published separation, giving favorable bounded priority evidence rather than exhaustive novelty assurance.

This is one existence problem. The same paper's enumerative Problem1.12 and clique-join Conjecture1.13 are distinct repository targets. Minimum possible order and general families are not asserted by this manuscript or counted as further originals.
