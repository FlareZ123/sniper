# Allikvere §19: exact height-four king strip multiset dimension

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/height-four-king-strip-multiset-dimension/README.md)  
**Result:** M(4)=6, M(5..8)=5, and M(n)=floor(n/3)+2+1_{n≡1 mod 3} for all n≥9; this resolves the explicitly posed height-four question, not all rectangular king grids.  
**Proof:** [All-size proof and transfer certificate](../../problems/height-four-king-strip-multiset-dimension/im-results/height-four-agent6.md), exact Git blob `5d1254b0199339ef3ee756ebae04e974664dc922`.  
**Checks:** [Executable certificate](../../problems/height-four-king-strip-multiset-dimension/sims/verify.js), blob `2e5ddab1bec1437b0ad513e168ff3b8f47776110`; executed exact 65536-state recurrence, full-vector period identity 9→12, finite small cases, and upper sanity n=9..100; two independent reviews and source/priority clearance pending.

**Independent lower-bound evidence:** [Agent 110 defect-potential proof](../../problems/height-four-king-strip-multiset-dimension/im-results/defect-lower-bound-agent110.md) and [Lean proof](../../problems/height-four-king-strip-multiset-dimension/sims/KingGrid110.lean), exact blob `f2845d48d086ffee618689fb5268d98efcf4d4bf`, kernel-check the all-width n≥9 lower bound without the transfer periodicity certificate. [Kernel upper construction and exact minimum](../../problems/height-four-king-strip-multiset-dimension/sims/KingGrid110Upper.lean), blob `521adfa0833c4719f6888349984b035d33c08bc6`, checks all widths n≥9, including the global resolving property. The small-width formal check and signed full review remain pending.
