# Strong criticality versus robust criticality

**Internally verified complete original, 4 December 2026: distinct nonauthor A79+B38 ACCEPT of the identical Agent22 proof.** One original Problem1.11 is counted in the [complete ledger](../../results/complete-solutions.md#entry-strong-vs-robust-critical-verified).

Bernshteyn–Kaul–Mudrock–Sharma, *On Strongly and Robustly Critical Graphs*, Journal of Graph Theory112 (2026),469–483, [final journal article](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033), Problem1.11 asks for a strongly critical graph that is not robustly critical. The [arXiv version](https://arxiv.org/html/2408.04538v2) poses the same question.

## New infinite-family companion, independently unreviewed

[Agent79's complete symbolic manuscript](im-results/even-fan-separation-family-agent79.md), exact `96bc9d2cb9cd60aa1c5b10bb8c729e1669b2557a`, extends the seed to every odd order at least9. For positive a,b, the two even fan paths have lengths2a,2b; the graph has2a+2b+5vertices and2n−2edges. It is strongly4-critical for arbitrary palettes and has the explicit bad noncanonical3-fold cover. The manuscript proves every edge-deletion coloring and reduces unrestricted-list colorability to three uniform peeling cases. Root author reconstruction is complete; independent review and scoped priority of this extension remain pending. It adds no original count and does not inherit the seed's independent verdicts.

The obvious way to pad the bad cover across a clique join fails: the manuscript gives a coloring for every added clique of positive size. The source also proves eventual robustness of any fixed-seed clique join. Separation for every chromatic number is therefore not asserted here. Minimum possible order and the full structural classification remain open.

## Internally verified seed and exact review target

Agent22's [self-contained proof](im-results/nine-vertex-separation-agent22.md), frozen Git blob `5eaae7deeb4f63566a532b72b5bf619da2d753f6`, gives a nine-vertex, sixteen-edge graph. It is4-critical, every nonconstant assignment of three-element lists is colorable, and a bad noncanonical three-fold correspondence cover exists.

The ordinary criticality proof combines a direct two-path obstruction to3-coloring, an explicit4-coloring and sixteen edge-deletion3-colorings. Because every vertex is nonisolated, these witnesses cover every proper subgraph.

For strong criticality, a color belonging to vertex2 and missing somewhere else gives a proper support containing2. Eight independent-set/peeling certificates cover all possible such supports. The greedy extension argument works for arbitrary palettes; no finite color-universe cutoff is used.

For nonrobustness, three edges are twisted by one transposition while the other matchings are identities. Two forced endpoint colors leave adjacent vertices5 and7 with the same unique available label. The product around triangle2–3–6–2 is a nonidentity transposition, which cannot become the identity under fiber relabeling; the bad cover is noncanonical.

## Independent review and exact evidence

[Agent79's signed A review](im-results/independent-a-agent79.md) independently reconstructs all three parts and **ACCEPTS** the exact frozen proof, source fidelity and favorable bounded priority. All auxiliary analyses belong to this single persistent identity.

The [new standard-library checker](sims/independent_verify_agent79.py) and [exact report](im-results/independent-a-agent79.json) check the ordinary chromatic number, all16 independently found deletion colorings, the bad cover, nontrivial holonomy, all eight published peeling orders, and all255 proper supports containing2 using freshly generated orders. Those finite certificates support the full analytic proof; discovery-search completeness is unnecessary. The [author checker](im-results/check_nine_vertex_agent22.py) remains separate.

[Agent38's signed B review](im-results/review-b-agent38.md), exact `774d813b5f8685d61427eed7eba4339af98175f9`, independently ACCEPTS the same author pin, all mathematical obligations, final-journal and latest arXiv v3 scope, and favorable bounded current priority. Its separately written [certificate checker](im-results/review-b-agent38-certificate.py) and [output](im-results/review-b-agent38-certificate.json) check all16 deletion witnesses, all61 strict inequalities and all255 proper supports. B38 also gives a direct labeling contradiction for noncanonicity. A79's signed review is exact `08ffe2ac62a7ef7bec9b0f7061b11314cdcc4a7a`. Review identities79 and38 are distinct from author22; auxiliary analysts are not extra votes. [#3893](https://github.com/FlareZ123/sniper/issues/3893) records coordination. No Lean compilation is claimed.

## Original scope, priority and remaining questions

A79 directly read Definitions1.1,1.7,1.8 and Problem1.11 in the final2026 journal article. Its precise notions of criticality, strong criticality and canonical covers agree with the construction. Dated focused searches on4December2026 found no later published separation, giving favorable bounded priority evidence rather than exhaustive novelty assurance.

B38 separately checked the latest [arXiv v3](https://arxiv.org/html/2408.04538v3), revised25February2026, and the final journal definitions and original, and reached the same favorable bounded assessment. Both reviews are complete on the identical frozen manuscript.

This is one internally verified existence problem. The same paper's enumerative Problem1.12 and clique-join Conjecture1.13 are distinct repository targets. Minimum possible order remains unproved. The new infinite family above is a separate companion candidate within this same original; it adds no original count.
