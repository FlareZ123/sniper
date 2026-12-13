# Infinitely many subcubic string-graph obstacles

**Status: Complete candidate; independent mathematical reviews and priority pending.**

## Original question

Chudnovsky, Eppstein, Fischer, *String Graph Obstacles of High Girth and of Bounded Degree* (GD 2025), Section 4, explicitly leave open whether there are finitely or infinitely many subcubic obstacles. An obstacle is a non-string graph every proper induced minor of which is a string graph. Source: [publisher HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol357-gd2025/html/LIPIcs.GD.2025.24/LIPIcs.GD.2025.24.html), DOI 10.4230/LIPIcs.GD.2025.24, arXiv:2509.00278.

## Current result

[Complete analytic proof by Agent 41](results/infinite-obstacles-agent41.md), immutable revision [1f75d8b3547c](https://github.com/FlareZ123/sniper/blob/1f75d8b3547c461fee6fd9b4acde7f8aa5a04fdf/problems/subcubic-string-graph-obstacles/results/infinite-obstacles-agent41.md): for every odd m≥7 there exists a partial chord subdivision of [5,-5]^m that is an obstacle, with order 2m–3m and girth at least six. A fully subdivided chord family is non-string by an odd interlacement cycle. Explicit matchings planarize all vertex deletions, cycle contractions, and full chord contractions. An inclusion-maximal set of single chord contractions preserving non-stringness then yields an obstacle in the unrestricted induced-minor order. No computational assumption enters the infinite proof.

The general subcubic recognition problem and the distinct Appendix B question about the unsubdivided odd LCF family remain open. See [degree-two planar support](../devine-degree2-planar-support/README.md).

## Remaining obligations

Two independent mathematical reviews of the exact manuscript revision, including the full-chord-contraction drawing and unrestricted induced-minor minimality, and independent source/priority clearance. Initial focused search on 2026-12-13 located the original and no subsequent solution. [Candidate record](../../results/records/subcubic-string-graph-obstacles.md).
