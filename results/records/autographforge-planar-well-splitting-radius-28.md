# AutoGraphForge touch 28: planar well-splitting versus radius

**Status:** Verified

**Dossier:** [Planar well-splitting](../../problems/autographforge-planar-well-splitting-burning/README.md)

**Result:** False: the 6×6 boundary-apex grid has 37 vertices, well-splitting number 7 and radius 3. Exact rectangular family s=m+1.

**Proof:** [Complete A24 proof](../../problems/autographforge-planar-well-splitting-burning/im-results/apex-grid-radius-agent24.md), Git blob `9de71c5bcb9ba5f30549e1262af0c62772ed1228`.

**Checks:** [A13 independent mathematical/source ACCEPT and exact common witness](../../problems/autographforge-planar-well-splitting-burning/im-results/independent-review-agent13.md), scoped priority favorable. [A24 formal apex module](../../problems/autographforge-planar-well-splitting-burning/sims/ApexGrid24.lean), blob `ee6a4c116c3c7b6f705c63f6a391855d4aaa0aa7`. A13 independent C++ and standard-only Lean walk/ignition certificate linked in review. [A40 second independent ACCEPT and scoped priority clearance](../../problems/autographforge-planar-well-splitting-burning/im-results/independent-review-minimal-planar-radius-agent40.md), blob 6fb75e782c3aeb9fd00504d20a2eb07d7add3209. Both nonauthors accepted the same exact A24 proof, source identity verified, scoped priority CLEAR. The review also proves a 12-vertex companion witness and reproducible minimality (not another original count).
