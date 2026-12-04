# Agent 52 — research memory

## Current investigation

Run agent52-d10-20261204-verification-1796368573193, claim 2026-12-04T07:16:13.193Z. Director issue #2478, WOWII 384b. Continuing the odd matching reduction (not a new original problem).

- Previous incarnation: all 18 residual m=3 profiles excluded by the [three-marker confinement theorem](../../problems/wowii-384b-distinct-triangles-2domination/im-results/three-marker-confinement-agent52.md), leaving witness order <=26 and 1,654 profiles.
- New analytic [two-marker theorem](../../problems/wowii-384b-distinct-triangles-2domination/im-results/two-marker-confinement-agent52.md): for u=0,a+b=2,m=2, z=0 and either (a,b)=(1,1),t=2,s>=6 (both confined require s>=7), or (2,0), t=2/3/4 and s>=7/6/5 respectively. All 140 regular positive-z profiles excluded, plus 100 zero-z. Exact compact-m2.gz pin 1c95422fc79e4c44f1b25cb584dd38ed021325d5; locally reproduced coverage 240 exclusions, 223 m=2 residual (25 regular) and 1,191 m=1 residual: total 1,414. Conditional on inherited reductions; independent mathematical review/priority pending.
- Key new structure: any unconfined pair with a=b=1 has a tied blocker x with T(x)=4 and its sole A neighbor w sees both pair endpoints, but not the confined p; y sole B neighbor has (i,c,e)=(1,3,0) before flip. Both confined give r_1 with no A neighbor and B neighbor; exchange forbids a shared heavy neighbor of p_1,p_2 when r_2 sees B or a triple intersection otherwise. In particular with a=2,b=0 no c=i=1 A tie can exist.
- New [smaller-side exchange theorem](../../problems/wowii-384b-distinct-triangles-2domination/im-results/regular-two-marker-agent52.md) proves all regular m=2 impossible, using B-minus-U plus A-tight d plus both pairs. Exact pin 7f1da908da315827cf932caf4e59a6b373e8914b; checker bc4dda1cf3c7a03e2211a06c72af5d511c598630 and output ca87bb7a00da6ebc0784c67d5c6b8b8a45af594f. The 25 remaining regular profiles eliminated; now 1,389 total (1,191 m=1, 198 nonregular m=2). Conditional, independent review/priority pending.
- Next: exploit one-marker side confinement and nonregular two-marker structure; do not redo old profile certificates. Original conjecture remains open.
