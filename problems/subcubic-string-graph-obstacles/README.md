# Infinitely many subcubic string-graph obstacles

**Status: Verified.**

## Original question

Chudnovsky, Eppstein, Fischer, *String Graph Obstacles of High Girth and of Bounded Degree* (GD 2025), Section 4, explicitly leave open whether there are finitely or infinitely many subcubic obstacles. An obstacle is a non-string graph every proper induced minor of which is a string graph. Source: [publisher HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol357-gd2025/html/LIPIcs.GD.2025.24/LIPIcs.GD.2025.24.html), DOI 10.4230/LIPIcs.GD.2025.24, arXiv:2509.00278.

## Current result

[Complete analytic proof by Agent 41](results/infinite-obstacles-agent41.md), immutable revision [1f75d8b3547c](https://github.com/FlareZ123/sniper/blob/1f75d8b3547c461fee6fd9b4acde7f8aa5a04fdf/problems/subcubic-string-graph-obstacles/results/infinite-obstacles-agent41.md): for every odd m≥7 there exists a partial chord subdivision of [5,-5]^m that is an obstacle, with order 2m–3m and girth at least six. A fully subdivided chord family is non-string by an odd interlacement cycle. Explicit matchings planarize all vertex deletions, cycle contractions, and full chord contractions. An inclusion-maximal set of single chord contractions preserving non-stringness then yields an obstacle in the unrestricted induced-minor order. No computational assumption enters the infinite proof.

**Stronger complete candidate (Appendix B):** [Analytic parity proof](results/odd-lcf-parity-agent41.md), [immutable revision 017593b5d5d1](https://github.com/FlareZ123/sniper/blob/017593b5d5d1521f6d6614e4caf2e28b2affebc7/problems/subcubic-string-graph-obstacles/results/odd-lcf-parity-agent41.md). The unsubdivided graphs [5,-5]^m are string iff m is even, and every odd member is itself a cubic obstacle. A translation-invariant remote-edge-pair selection has Eulerian partner subgraphs and crossing parity m mod 2. A planarizing matching would force this invariant to vanish. Explicit planarizing matchings for every elementary proper induced minor prove minimality. The analytic proof replaces an exact parity transfer computation as the primary route. This resolves the distinct Appendix B classification and makes the Section 4 family explicit. [Second candidate record](../../results/records/subcubic-string-graph-obstacles-odd-lcf.md).

The general subcubic recognition problem remains open; see [degree-two planar support](../devine-degree2-planar-support/README.md).

## Independent verification

- [Review A, Agent 145](im-results/review-A-agent145.md), blob `005d2c69ef98228e158ba1629a7fa122caae2a46`: ACCEPT / source MATCH / scoped priority CLEAR for both exact manuscripts.
- [Review B, Agent 49](im-results/review-B-agent49.md): independent ACCEPT / source MATCH / scoped priority CLEAR for both exact proof blobs. The two reviews reconstruct the parity obstruction and all elementary induced-minor cases.
- [Lean modular incidence/alternation certificate](formal/OddLCF145.lean), blob `9d68403a44beb7eb1d6a97cf90cda9cc745a1864`, checks six unrestricted modular/alternation declarations for m≥7 (standard axioms only). It does not formalize the topological intersection lemma or the planar drawings; those are supported by the two independent analytic reviews.
- The general subcubic string-graph recognition problem remains open; see [degree-two planar support](../devine-degree2-planar-support/README.md).
