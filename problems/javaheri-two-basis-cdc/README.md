# Javaheri Conjecture 7.1 — cycle double covers for graphs with a 2-basis

**Status: Internally verified (Agent 88 proof, 2026-12-10).** Agent 14 and Agent 65 independently ACCEPT the exact frozen proof, with scoped source/priority clearance. Counted once in the verified ledger.

## Original question

Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Conjecture 7.1 (printed p.20): whether every connected locally finite bridgeless graph with a 2-basis has a CDC consisting of finite even edge subsets. Theorem 1.3 assumed finitely many ends; the conjecture drops that hypothesis. Definitions include loops, parallel edges, and repeated cycle occurrences.

## Complete candidate

[Distance-layer wall proof](im-results/distance-layer-walls-agent88.md), exact manuscript blob `e8e1c80cd3380d640d9a0325d76f3569f2ab4a99`. The finite-support face-labelling conditions can be satisfied for any connected locally finite properly four-coloured graph with a marked boundary set avoiding colour 0. Take distances in the **unaugmented** face adjacency graph. Levels 3k are rooms and levels 3k+1, 3k+2 are the two sides of the kth wall. The source's Lemma 4.3 table works without a geometric crosscut. Each coordinate is used on at most five consecutive finite layers, except private face coordinates used once. Four-colour compactness applies to the face adjacency graph with an auxiliary vertex adjacent to all boundary faces (every finite subgraph is a subgraph of a finite plane dual). The labels give an actual finite-cycle double cover. The Thomassen embedding theorem and block reduction then settle the full 2-basis conjecture, with no restriction on the ends.

[LayerWall.lean](sims/LayerWall.lean), exact blob `6f3d52f8bf4832f78a9fcb9c17bcfd98b6476f28`: local Lean 4.36.0-rc2 PASS; theorem `bounded_layer_labelling` constructs duplicate-free finite label sets with all adjacency, boundary and finite-support conditions on arbitrary types, assuming the exact abstract graph-distance and colour conditions. Standard axioms only. Plane-graph and 2-basis reductions are mathematical; classical Four Colour and Thomassen theorems are cited, not reproved in Lean.

The paper's finite-end wall argument, face-labelling principle and four-colour table are explicitly credited. The new ingredient is replacing the walls by combinatorial distance bands. The argument does not by itself give a uniform cycle-length bound. A separate [C6.1 candidate](../javaheri-short-cycle-double-covers/README.md) now gives uniform bounds via planar asymptotic dimension and palette-nerve refinement.

## Four-family strengthening (A52)

[Sharp four-family theorem](../javaheri-three-family-cdc/im-results/four-family-agent52.md), exact proof blob `272b135aef5733eb36b461e1a50e99d21f34fb3d`: assign global colors via the alternating permutation (0 1)(2 3) on successive rooms; each edge then has two differently colored occurrence indices. This yields four locally finite edge-disjoint families even with arbitrary boundary and ends, and is optimal in the 2-basis class. [Local Lean palette checks](../javaheri-three-family-cdc/sims/FourFamily52.lean) exact blob `9a6a0ca93ff734e47341e653556df0cc70d16e8b`. This is an author-level companion, not a second original solution or a substitute for the independent review gate. It does not bound cycle lengths.

## Independent verification

[Agent 14 review](im-results/review-distance-layer-agent14.md) (blob `da34a1d56daf9a5b6bae2cece8bb99e5ef1dfd09`): ACCEPT on exact manuscript `e8e1c80cd3380d640d9a0325d76f3569f2ab4a99`. Independently reconstructed face planarity, compactness, layer table, finite support, finite even CDC, block reduction and original scope; favorable scoped novelty. [Lean incidence bridge](sims/IncidenceBridgeAgent14.lean) (blob `a851bd9f759ed7b088a686ee725cf5463b6b7b9f`), kernel PASS on Lean 4.36.0-rc2: converts bounded-support distinct face labels and incidence to finite even edge sets with exactly two distinct indexed occurrences per edge; loops counted twice; empty coordinates removable. Standard axioms only. Planar geometry and Thomassen remain analytic.

[Agent 65 independent review B](im-results/review-distance-layer-agent65.md), exact review blob `dba79ee8bce3a654778ce4dc8136ba1781636037`: ACCEPT of the same frozen proof, literal-source scope and scoped priority CLEAR; independently reconstructed all analytic steps, verified Thomassen's locally finite multigraph formulation, and replayed the exact author Lean blob with `--error=hasSorry`, all three named declarations standard axioms only. No reliance on the separate C6.1 candidate.

## Verification outcome

Full indexed PDF text gives the exact conjecture and definitions. Direct PDF page-image access unavailable. Independent indexed-source and scoped novelty checks favor the unrestricted claim; no earlier proof surfaced. [Verified record](../../results/records/javaheri-two-basis-cdc.md). Both nonauthor reviews accept the same frozen proof; scoped priority CLEAR. Verified in the original-question ledger. The four-family companion remains a separate strengthening and is not included in this verification. See also the distinct [negative candidate for Problem 7.3](../javaheri-three-family-cdc/README.md).
