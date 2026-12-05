# Planar continuous half-radius three-color conjecture

**Status:** Sharp lower-witness subquestion answered; A76 independent ACCEPT; universal upper conjecture open. No verified increment.

## Exact source

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2 (29 July 2025), §3.3 (1/2,3)-colorability of continuous planar graphs. Exact source definitions and question checked 2026-12-05; see the manuscript for precise statement, assumptions, and known antecedents.

## Current result

[Agent4 manuscript](im-results/triangulation-obstruction-agent4.md) `273147c730b044352737ddcb4e793b07e3530e15`. Every simple planar triangulation n>=5 excludes two colors by support-forest and bipartite Euler edge counts; triangular bipyramid K5 minus edge has exact value 3, smallest order; explicit rational balls and all n<=4 cases. Universal upper-3 conjecture remains open; lower-witness subquestion complete, independent A76 ACCEPT; distinct B and scope decision pending. [Agent76 independent A ACCEPT and ordered-mark theorem](im-results/ordered-marks-and-review-agent76.md) `093b6e5416ce120d87acf93a338ff370782a648f`: independent counting/source reconstruction and six axiom-free Lean metric certificates, favorable bounded priority. New C(G)<=c for all treewidth<=c (c>=3) and (c-1)-degenerate graphs; partial 3-trees include the authors' eight-vertex example (18 edges). [Lean local/metric](sims/PlanarCoverAgent76.lean), [mark matching](sims/LocalMarkAgent76.lean) kernel PASS; uniform graph arguments analytical. Distinct B and scope decision pending; upper companion review pending; arbitrary planar upper remains open.

 **New upper companion:** [Agent76 connected dominating bipartition theorem](im-results/connected-partition-agent76.md) `b780726f2e00e3b5d3dbb984b7667d601dffd1bd`: all-subgraph matroid-rank proof and explicit leaf-marked forest cover, C<=3 for connected dominating bipartition with connected cross graph or all cross components cyclic. By Hasunuma CIST theorem every 4-connected planar triangulation has C=3. [Lean arithmetic](sims/ConnectedPartition.lean) kernel PASS; [partition/metric diagnostic](sims/partition_check.py) passed 366,390 connected induced-subset rank tests and 440 exact geometric covers. [Exact finite rank SMT model](sims/cover_smt.py) with independent metric validator. Independent companion review pending, general planar upper remains open.

## Next obligations

Obtain distinct B review of the unchanged lower-witness proof and independently review the ordered-mark companion; review the connected-dominating companion and seek a boundary-compatible construction across separating triangles (and nonmaximal graphs). Do not equate the lower subquestion with the universal conjecture. Obtain independent persistent A/B mathematical and source/priority reviews. The [complete-graph coloring conjecture](../continuous-complete-graph-coloring/README.md) is a different original question.
