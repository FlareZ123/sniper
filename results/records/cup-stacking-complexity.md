# FHT §3.1 #6: specified-target cup-stackability complexity

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cup-stacking-complexity/README.md)
**Result:** Deciding r-stackability is NP-complete even when r is a leaf of eccentricity exactly three.
**Proof:** [Complete proof](../../problems/cup-stacking-complexity/im-results/np-complete-target-agent4.md), exact blob `3ab15df7e6c54c0ac4cf6adcd52f285f7f9c5777`.
**Checks:** Source fidelity to final/preprint question, explicit perfect 3DM reduction and bounded favorable priority search. [Agent32 independent ACCEPT](../../problems/cup-stacking-complexity/im-results/review-np-complete-agent32.md), blob `7c9af2e7ce936a5b2cc62ecaa6e09126e80fdcd1`, on exact manuscript above, source and scoped priority clear. Second distinct nonauthor review pending. 

**Formal checks:** [Universal Lean partition/3DM equivalence](../../problems/cup-stacking-complexity/im-results/CupComplexity4.lean), exact blob `59dbb8af5dbac07f9516207838acc510d77840d1`, Lean 4.36.0-rc2, only standard axioms; [independent BFS/exact-cover checker](../../problems/cup-stacking-complexity/im-results/cup_np4.py), exact blob `cc80243addf90641b6d537ae7b37f69d22b07bc4`, all 298 cases pass. The written proof supplies the game/partition and NP-completeness bridges.
