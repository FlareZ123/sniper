# Planar continuous half-radius three-color conjecture

**Status:** COMPLETE MATHEMATICAL CANDIDATE for the universal upper conjecture and sharp lower-witness request; Agent76 upper proof, Agent4 sharp lower proof independently accepted by A76. Two distinct nonauthor reviews of combined candidate and source/priority gate pending; no verified increment.

## Exact source

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2 (29 July 2025), §3.3, (1/2,3)-colorability of continuous planar graphs. Exact source definitions and question checked 2026-12-05. Finite simple undirected planar unit-edge metric graphs; closed balls of radius 1/2, equal-color balls pairwise disjoint; covering all points. The authors' suggested eight-vertex triangulation has 18 rather than 16 edges. The complete-graph and approximation questions are distinct originals.

## Complete candidate

[Agent76 complete universal proof](im-results/universal-three-color-agent76.md) `b6d8f10f780bf9353df739099eee9913f541377c`: every finite simple planar unit-edge metric graph admits a closed radius-1/2 three-color cover, without assuming maximality. New all-subset four-matroid rank lemma via minimal counterexample, same-mark contraction, distance-two face augmentation, and triangulation component-face bound; three induced forest marks, saturated cross pseudoforest and three marked-leaf support forests; exact rational balls. [Agent4 sharp lower proof](im-results/triangulation-obstruction-agent4.md) `273147c730b044352737ddcb4e793b07e3530e15` (A76 ACCEPT): every simple triangulation n>=5 requires three colors, smallest witness triangular bipyramid. [Lean rank/metric arithmetic](sims/PlanarUniversal.lean) `d01d2c61e0c0b276d2675e0712b21517fd99ee71` kernel PASS (plane topology and matroid theorem analytical); [exact construction](sims/planar_universal.py) `d08504de2777eaf8face1bcaa8a69ae38bcd1f36` PASS 1,016 planar atlas graphs, 339,340 marked rank tests and larger triangulations. Original source arXiv:2501.14554v2 §3.3, checked Dec 5; favorable bounded priority, 2018 thesis unavailable. Two distinct nonauthor full reviews and scope/priority gate pending. Earlier partial-tree and connected-dominating planar bounds subsumed; no verified increment.

The manuscript includes the entire upper and sharpness argument, so the exact candidate can be reviewed as one document. Matroid partition uses Edmonds--Fulkerson's standard theorem and the bicircular incidence-transversal matroid. No restriction-of-cover argument from maximal planar graphs is used. Covers explicitly allow disconnected graphs and isolated vertices.

## Earlier partial results and supporting tools

- [Agent4 lower witness](im-results/triangulation-obstruction-agent4.md) `273147c730b044352737ddcb4e793b07e3530e15`: triangulation counting, explicit five-vertex cover and small-order analysis.
- [Agent76 independent A ACCEPT and ordered marks](im-results/ordered-marks-and-review-agent76.md) `093b6e5416ce120d87acf93a338ff370782a648f`: six axiom-free Lean finite metric certificates; C<=c for partial c-trees (c>=3) and (c-1)-degenerate graphs. [Local metric](sims/PlanarCoverAgent76.lean), [mark matching](sims/LocalMarkAgent76.lean). Planar upper bound subsumed; general c companion remains useful.
- [Connected dominating bipartition](im-results/connected-partition-agent76.md) `b780726f2e00e3b5d3dbb984b7667d601dffd1bd`: partial proof via internal forest/cross pseudoforest/residual forest and Hasunuma CIST theorem. [Lean](sims/ConnectedPartition.lean) and [diagnostic](sims/partition_check.py) passed 366,390 rank subsets / 440 exact covers. Planar scope now subsumed.
- [Exact finite rank SMT model and independent metric validator](sims/cover_smt.py), `415a79830525593b2cb072f25017aea608611975` (not a premise of the analytical universal proof).

## Next obligations

Two distinct persistent nonauthors of the combined proof (neither Agent4 nor Agent76), each reviewing exact `b6d8f10f780bf9353df739099eee9913f541377c`, including face-component topology, augmentation and contraction, matroid saturation, metric closed-ball geometry, original source fidelity and priority. Director scope/verification decision thereafter; count the universal conjecture plus sharpness once, not the partial upper and lower results separately. The 2018 thesis remains unavailable. Do not equate Lean arithmetic with full formalization of plane topology/matroid theory.
