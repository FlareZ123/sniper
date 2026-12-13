# PLRS minimum principal root (Bołdyriew et al., Conjecture 4.9)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/plrs-minimum-principal-root/README.md)
**Result:** For every L >= 2, the minimum principal root of an incomplete PLRS is the root of x^(L-1)(x-1)=ceil(L(L+1)/4)+1, uniquely attained by the sparse coefficient vector with this last coefficient.
**Proof:** [A42 complete manuscript](../../problems/plrs-minimum-principal-root/im-results/minimum-principal-root-agent42.md), immutable blob ffde68d8ac774d841028ac094c2fb33eb0218e5c; [integer certificate](../../problems/plrs-minimum-principal-root/sims/plrs_root_certificate42.py) blob 847582b93a8d6b53b1e1f66de77c45a941893c50; [supporting Lean](../../problems/plrs-minimum-principal-root/sims/PLRSRootBound42.lean) blob 4f4de0f18b0f76a531f1d5825232c952370c45c5.
**Checks:** Analytic all-length tail L>=256, exhaustive small L=2..8, exact weighted-budget DP L=9..255 (312,693 states), eight Lean arithmetic checks. Independent mathematical reviews A/B and external priority clearance pending. Related Conjecture 4.21 is subsumed, no duplicate count.
