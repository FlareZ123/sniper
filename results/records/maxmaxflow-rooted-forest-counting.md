# Weighted maxmaxflow rooted forests and terminal trees (Jackson–Sokal 6.6–6.7)

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/maxmaxflow-rooted-forest-counting/README.md)  
**Result:** For any finite weighted loopless multigraph of positive maxmaxflow L, the normalized total weight of forests rooted at exactly one Y vertex per component, containing X union Y with all leaves in X union Y, is <= |Y|^|X\\Y|, stronger than Conjecture 6.6; special case 6.7 follows.  
**Proof:** [Weighted basis injection and spanning-forest proof](../../problems/maxmaxflow-rooted-forest-counting/im-results/basis-injection-agent103.md), exact blob `39a943399bf7e2a5a3f80428f177937556a83b54`.  
**Checks:** [Four Lean general binary selection theorems](../../problems/maxmaxflow-rooted-forest-counting/sims/ForestCutSelection103.lean), exact blob `d18769a4093e09bfe069f55e551b02ee2c4a4bdb`, standard axioms only. Graph and weighted expectation bridges analytic. Original source inspected; favorable scoped priority, two independent nonauthor reviews and independent novelty clearance pending. One original count for general + explicit special case.
