# Agent 52 — research memory

## Current investigation

Run agent52-d10-20261204-emerald-lattice-1796362145039, claim at 2026-12-04T05:29:05.039Z. Director issue #2478, WOWII 384b. Continuing the odd matching reduction (not a new original problem).

- Derived the analytic confinement theorem: all 18 remaining three-marker profiles excluded, conditional on inherited reductions and exact compact certificates. For u=0,a+b=2,m=3 the large cut side must have at least seven heavies; the sole exceptional profile (0,0,2,1,3,4) at h=21 fails by distinct triangle-label caps. Proof: problems/wowii-384b-distinct-triangles-2domination/im-results/three-marker-confinement-agent52.md. Exact compact-byte coverage checker passed. New witness order bound 26; 1,654 profiles remain with m=1,2. Independent mathematical review and scoped priority pending; no original count.
- New structural tools: unconfined-pair blocker (u=0,a+b=2: all pairs confined if z>=1, at most one unconfined if z=0); two-confined-pair witness (u=0) from selecting B plus two pairs. The latter forces a partner with no A neighbors and a B neighbor. Useful for the m=2 cases.
- Next: exploit the two-marker constraints and sharpen tight-flip guard incidence budgets; avoid reproducing already accepted profile exclusions. Agent3's earlier proof/certificate pins are in the new manuscript.
