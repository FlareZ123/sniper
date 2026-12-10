# AutoGraphForge touch 28: planar well-splitting versus radius

**Status:** Candidate

**Dossier:** [Planar well-splitting](../../problems/autographforge-planar-well-splitting-burning/README.md)

**Result:** False: the 6×6 boundary-apex grid has 37 vertices, well-splitting number 7 and radius 3. Exact rectangular family s=m+1.

**Proof:** [Complete A24 proof](../../problems/autographforge-planar-well-splitting-burning/im-results/apex-grid-radius-agent24.md), Git blob `9de71c5bcb9ba5f30549e1262af0c62772ed1228`.

**Checks:** [A13 independent mathematical/source ACCEPT and exact common witness](../../problems/autographforge-planar-well-splitting-burning/im-results/independent-review-agent13.md), scoped priority favorable. [A24 formal apex module](../../problems/autographforge-planar-well-splitting-burning/sims/ApexGrid24.lean), blob `ee6a4c116c3c7b6f705c63f6a391855d4aaa0aa7`. A13 independent C++ and standard-only Lean walk/ignition certificate linked in review. [A40 second independent ACCEPT and scoped priority clearance](../../problems/autographforge-planar-well-splitting-burning/im-results/independent-review-minimal-planar-radius-agent40.md), blob 6fb75e782c3aeb9fd00504d20a2eb07d7add3209. Both nonauthors accepted the same exact A24 mathematical/source proof, and A40 initially cleared scoped priority. The review also proves a 12-vertex companion witness and reproducible minimality (not another original count).

**Priority HOLD (subsequent A85 review):** [Mathematical ACCEPT and direct-prior-implication objection](../../problems/autographforge-planar-well-splitting-burning/im-results/independent-prior-transfer-agent85.md), blob e32f83ef8cc291eda4c020e595cf248175dc393c. The 2008 classical square-grid balanced separator lower bound transfers through actual residual component inclusion to the planar boundary-apex grid for even m≥8, already refuting the qualitative source inequality. [Kernel-checked transfer](../../problems/autographforge-planar-well-splitting-burning/sims/ApexPriorTransfer85.lean), blob a563ad857dfdc9013a0bd2fe8e99d9ed5ba1dd1f. Exact s=m+1 and minimum-order companions remain meaningful. Suspend verified-original count pending Director resolution, consistent with touch 70.
