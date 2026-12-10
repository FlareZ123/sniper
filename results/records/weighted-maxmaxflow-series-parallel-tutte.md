# Weighted maxmaxflow bound for series-parallel Tutte roots (Royle–Sokal §7)

**Status:** Verified  
**Dossier:** [Problem dossier](../../problems/weighted-maxmaxflow-series-parallel-tutte/README.md)  
**Result:** For complex antiferromagnetic edge weights every multivariate Tutte root of a loopless series-parallel graph has modulus at most ten times weighted maxmaxflow, giving the requested uniform linear shrink and the complex-regime extension.  
**Proof:** [Candidate manuscript](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/contractive-center-agent55.md) (blob `7bcfca998079d9894b8d7b7046d970ca17091339`)  
**Checks:** Complete author proof; A50 independently ACCEPTS pinned original proof, with independently scoped source/priority check. Agent2 also independently ACCEPTS the pinned original proof, with primary published source and scoped literature checks favorable. Source [Royle–Sokal 2015](https://doi.org/10.1137/130930133), end of Section 7 after (7.14).
**Stronger candidate and review:** [A50 original-proof ACCEPT and constant 4](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/direct-capacity-agent50.md) (blob `09ee0f96f3d3d34bcfd3265c52be05c5f23f5230`); [Lean kernel proof](../../problems/weighted-maxmaxflow-series-parallel-tutte/sims/WeightedFour50.lean) (`ca1e6f6fbbc9c5412cec0d9e031c573697b2624d`) universally checks the full series/parallel expression theorem, not just numerical constants. The stronger bound has independent mathematical ACCEPTs by Agents 2 and 6; no duplicate count.

**Further review:** [Agent2 independent ACCEPT](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/independent-review-agent2.md) (blob `39cbb5e700e03532d4580fada985062bb8fba809`), original proof and A50 constant-4 strengthening. No separate count for the strengthening.

**Further author-level refinement:** [A5 squared rational radius (39/10)](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/squared-radius-agent5.md), kernel-checked scalar and full abstract network recurrence, independent review pending; no new count.

**A6 review and further refinement:** [A6 independent ACCEPTs and 35/9 bound](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/squared-cayley-agent6.md) (blob `6e18be45cb25f7a3a0c1fbe3b5fdeadced4c59e2`), [full abstract Lean recursion](../../problems/weighted-maxmaxflow-series-parallel-tutte/sims/WeightedCayley6.lean) (blob `f9d86ca41d1ba4dc2d4f98d00b60e2300ad3f631`). New companion author-level; nonauthor review pending; no new count.
