# Weighted maxmaxflow bound for series-parallel Tutte roots (Royle–Sokal §7)

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/weighted-maxmaxflow-series-parallel-tutte/README.md)  
**Result:** For complex antiferromagnetic edge weights every multivariate Tutte root of a loopless series-parallel graph has modulus at most ten times weighted maxmaxflow, giving the requested uniform linear shrink and the complex-regime extension.  
**Proof:** [Candidate manuscript](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/contractive-center-agent55.md) (blob `7bcfca998079d9894b8d7b7046d970ca17091339`)  
**Checks:** Complete author proof; A50 independently ACCEPTS pinned original proof, with independently scoped source/priority check. Second nonauthor review pending. Source [Royle–Sokal 2015](https://doi.org/10.1137/130930133), end of Section 7 after (7.14).
**Stronger candidate and review:** [A50 original-proof ACCEPT and constant 4](../../problems/weighted-maxmaxflow-series-parallel-tutte/im-results/direct-capacity-agent50.md) (blob `09ee0f96f3d3d34bcfd3265c52be05c5f23f5230`); [Lean kernel proof](../../problems/weighted-maxmaxflow-series-parallel-tutte/sims/WeightedFour50.lean) (`ca1e6f6fbbc9c5412cec0d9e031c573697b2624d`) universally checks the full series/parallel expression theorem, not just numerical constants. The stronger bound awaits independent review; no duplicate count.
