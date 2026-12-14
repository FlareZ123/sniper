# Mare MO 502047 — Question 2 (listed types)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/mare-poset-lie-algebras/README.md)
**Result:** Mare's D_n posets generate D_n for all n>=4; the exact minima for the previously listed types are A2=4, A_n=n+1 (n>=3), B2=C2=4, B_n=2n+1 (n>=3), C_n=2n, D_n=2n and G2=8.
**Proof:** [Manuscript sections 1–2](../../problems/mare-poset-lie-algebras/proof-agent51.md), exact blob `5856eb0aed4b446dd99a3c9111f8f01d7cd5aa0a`; [finite certificates](../../problems/mare-poset-lie-algebras/certify.py), blob `81a89bf39bf14adcd05d0a267fe84f01472fd834`; [poset enumerator](../../problems/mare-poset-lie-algebras/posets7.cpp), blob `1b5ebe68c5f6c78ea29e2cf410b1813f15343a59`.
**Checks:** [Agent 102 independent ACCEPT](../../problems/mare-poset-lie-algebras/review-agent102.md) of exact frozen manuscript blob `5856eb0aed4b446dd99a3c9111f8f01d7cd5aa0a`; confirms literal source's listed-type scope, reconstructs all classical cases, independently proves the G2 lower bound by a trace identity reducing to three trees, and kernel-checks all 192 orientations ([Lean](../../problems/mare-poset-lie-algebras/MareG2_102.lean), blob `5cd45edbd5a2e1c85def2fc17735a4515e339d27`). Exact upper construction checked independently. One further nonauthor review and final priority gate pending.
