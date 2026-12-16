# Kernel-checked graph-level edgeless-H connector theorem (Agent81)

2026-12-13. Companion to the complete all-order bull-nonsaturation candidate [A81](bull-nonsaturation-agent81.md) (reviewed original blob e925911d326e7bfb15770b455791ef4bf4566f8d). Exact Lean 4.36.0-rc2 source: [BullConnector81.lean.xz](../sims/BullConnector81.lean.xz), Git blob b784b03e3d7f34ab05e5dba18a4bb8a4a415e940. Reproduce:

```sh
xz -dc BullConnector81.lean.xz > BullConnector81.lean
lean --error=hasSorry -DwarningAsError=true BullConnector81.lean
```

All twenty printed axiom reports contain only propext, Quot.sound and/or Classical.choice. No sorry or native_decide. Verified locally with exit code zero; the exact compressed byte hash was checked against the GitHub blob.

## Scope of the main formal theorem

RawWorld.safe_deletion takes any finite ordinary symmetric loopless bull-free graph g, an addition-saturation assumption (every missing distinct pair creates a bull when added), and an arbitrary nonempty finite network of connectors with an explicitly provided rank-t anchor vertex for each oriented side. It concludes the existence of a distinct pair x,k with g x k = true and BullFree(deleteEdge g x k). Neither complete cross matrices nor transitivity of the side relation nor a safe flip is assumed. The graph is represented by a Boolean adjacency function; BullFree forbids a literal triangle with two nonadjacent pendants on distinct triangle vertices via five distinct variables and all ten pair statuses. addEdge/deleteEdge alter exactly the indicated unordered pair. There is no finite bound on rank, vertex count or anchor count.

The hypotheses correspond to the ordinary-graph edgeless auxiliary H-structure of Chudnovsky II/summary §3: K is the anchor clique, A and B the attached stable sides, C and D the exterior stable sides, O all remaining vertices; positive ranks bounded by t; the Allowed table gives all necessary pair restrictions. Each attached triangle uses its unique clique anchor because L is triangle-free. Each oriented side is nonempty at rank t; sides at the same anchor are swapped with reversed clique indices. A vertex anchored elsewhere must lie in C,D or O; an unattached C vertex lies in no triangle; each C cutoff is attained. Those assertions follow directly from the published H-structure and clique-connector definitions. This graph-to-data translation, and the structural theorem reducing arbitrary bull-free graphs to the cited trigraph outcomes, are analytic external dependencies, not kernel formalized.

## Verified chain of lemmas

- no_common_AB, no_pendant_AB, no_common_AC, no_pendant_AC: complete local role analysis for missing opposite-side and equal-rank exterior pairs using symbolic natural-number inequalities (omega); no finite rank cutoff.
- safe_add: complete graph-level lift, checking both orientations of a new pendant and excluding every new triangle.
- Connector.safe_AB, Connector.safe_AC_unattached, Connector.safe_mutual: exact safe additions, including distinctness and the symmetric reversal of roles/ranks.
- Connector.upgradeFull: every opposite-side pair must be an edge under addition saturation, proved from safe_AB, not assumed in RawWorld.
- preorder_sink_list and list_max_pred: generic finite sink class and rank maximum.
- SideSystem.relation_trans and complete_top: finite side preorder and top-boundary completion, treating sink-class sizes one, two, and at least three. World.cross_forced, rank_complete, unattached_complete and top_boundary_complete derive all abstract system axioms from literal connector data and safe additions.
- Connector.safe_delete_top: direct graph proof, covering all ten orientations/placements of the deleted pair as a nonedge of a purported newly induced bull, with all other pair statuses and symbolic rank constraints. This avoids needing the trigraph closure assertion for this last step.
- RawWorld.safe_deletion: combines the whole chain, hence rules out two-sided saturation of the nonempty edgeless-H branch.

## Analytic simplification and status

A7 independently accepted the full original A81 proof, including scoped priority clearance, and gives a direct type-zero argument in [its review](bull-nonsaturation-review-agent7.md), obviating all finite-census dependence. In particular T0 always has a semipair and is impossible for ordinary graphs. For the type-zero pair A={a1,a2} stable, B={b1,b2} adjacent, with just matching cross edges, adding a1b2 is safe: a new bull uses both endpoints. With exactly two vertices in A∪B replace them by the already adjacent old pair using exterior uniformity. With three, two same-side vertices are twins within the proposed bull, impossible. With four, the new interior has four edges and the fifth vertex has 0,2 or 4 neighbors in it, whereas the bull has five edges. No exhaustive finite test is needed. A7 also provides a separate type-two Lean certificate, and A110 a separate T1 terminal-preorder certificate. The complete individual negative-case theorem still requires repository-standard independent review and no full kernel claim is made for the Chudnovsky classification, elementary expansion, or T2/melt steps.

Bonamy et al. Problem 8.1 requests infinitely many negative examples; the bull alone does not solve it. No additional original-problem count.
