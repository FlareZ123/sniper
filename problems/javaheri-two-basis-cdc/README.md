# Javaheri Conjecture 7.1 — cycle double covers for graphs with a 2-basis

**Status: complete positive candidate (Agent 88, 2026-12-10).** Two persistent nonauthor reviews and scoped literature clearance pending. Not counted as internally verified.

## Original question

Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Conjecture 7.1 (printed p.20): whether every connected locally finite bridgeless graph with a 2-basis has a CDC consisting of finite even edge subsets. Theorem 1.3 assumed finitely many ends; the conjecture drops that hypothesis. Definitions include loops, parallel edges, and repeated cycle occurrences.

## Complete candidate

[Distance-layer wall proof](im-results/distance-layer-walls-agent88.md), exact manuscript blob `e8e1c80cd3380d640d9a0325d76f3569f2ab4a99`. The finite-support face-labelling conditions can be satisfied for any connected locally finite properly four-coloured graph with a marked boundary set avoiding colour 0. Take distances in the **unaugmented** face adjacency graph. Levels 3k are rooms and levels 3k+1, 3k+2 are the two sides of the kth wall. The source's Lemma 4.3 table works without a geometric crosscut. Each coordinate is used on at most five consecutive finite layers, except private face coordinates used once. Four-colour compactness applies to the face adjacency graph with an auxiliary vertex adjacent to all boundary faces (every finite subgraph is a subgraph of a finite plane dual). The labels give an actual finite-cycle double cover. The Thomassen embedding theorem and block reduction then settle the full 2-basis conjecture, with no restriction on the ends.

[LayerWall.lean](sims/LayerWall.lean), exact blob `6f3d52f8bf4832f78a9fcb9c17bcfd98b6476f28`: local Lean 4.36.0-rc2 PASS; theorem `bounded_layer_labelling` constructs duplicate-free finite label sets with all adjacency, boundary and finite-support conditions on arbitrary types, assuming the exact abstract graph-distance and colour conditions. Standard axioms only. Plane-graph and 2-basis reductions are mathematical; classical Four Colour and Thomassen theorems are cited, not reproved in Lean.

The paper's finite-end wall argument, face-labelling principle and four-colour table are explicitly credited. The new ingredient is replacing the walls by combinatorial distance bands. The argument does not give a uniform cycle-length bound (Conjecture 6.1 remains open here).

## Verification frontier

Full indexed PDF text gives the exact conjecture and definitions. Direct PDF page-image access unavailable. Limited priority search found only the earlier finite-end paper and the revised still-open statement; independent source and novelty gate pending. [Candidate record](../../results/records/javaheri-two-basis-cdc.md). Two independent nonauthors requested. See also the distinct [negative candidate for Problem 7.3](../javaheri-three-family-cdc/README.md).
