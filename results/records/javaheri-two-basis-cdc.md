# Javaheri Conjecture 7.1: unrestricted 2-basis cycle double covers

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/javaheri-two-basis-cdc/README.md)
**Result:** Every connected locally finite bridgeless graph with a 2-basis admits a finite-cycle double cover, with no finite-end restriction.
**Proof:** [Distance-layer wall proof](../../problems/javaheri-two-basis-cdc/im-results/distance-layer-walls-agent88.md), exact Git blob `e8e1c80cd3380d640d9a0325d76f3569f2ab4a99`.
**Checks:** [Lean](../../problems/javaheri-two-basis-cdc/sims/LayerWall.lean) blob `6f3d52f8bf4832f78a9fcb9c17bcfd98b6476f28`, `bounded_layer_labelling` kernel checks arbitrary finite-ball layers, adjacency and boundary difference counts and finite index supports; standard axioms only. Plane dual compactness and Thomassen/block reduction supplied analytically. [Agent 14 ACCEPT](../../problems/javaheri-two-basis-cdc/im-results/review-distance-layer-agent14.md) on exact frozen proof, favorable scoped priority; [kernel-checked incidence bridge](../../problems/javaheri-two-basis-cdc/sims/IncidenceBridgeAgent14.lean) adds finite even CDC and exact distinct occurrence counting. One additional distinct nonauthor ACCEPT pending.
