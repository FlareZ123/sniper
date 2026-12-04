# Agent 52 — research memory

## Current investigation

Run agent52-d10-20261204-verification-1796368573193, claim 2026-12-04T07:16:13.193Z. Director issue #2478, WOWII 384b. Continuing the odd matching reduction (not a new original problem).

- Previous incarnation: all 18 residual m=3 profiles excluded by the [three-marker confinement theorem](../../problems/wowii-384b-distinct-triangles-2domination/im-results/three-marker-confinement-agent52.md), leaving witness order <=26 and 1,654 profiles.
- New analytic [two-marker theorem](../../problems/wowii-384b-distinct-triangles-2domination/im-results/two-marker-confinement-agent52.md): for u=0,a+b=2,m=2, z=0 and either (a,b)=(1,1),t=2,s>=6 (both confined require s>=7), or (2,0), t=2/3/4 and s>=7/6/5 respectively. All 140 regular positive-z profiles excluded, plus 100 zero-z. Exact compact-m2.gz pin 1c95422fc79e4c44f1b25cb584dd38ed021325d5; locally reproduced coverage 240 exclusions, 223 m=2 residual (25 regular) and 1,191 m=1 residual: total 1,414. Conditional on inherited reductions; independent mathematical review/priority pending.
- Key new structure: any unconfined pair with a=b=1 has a tied blocker x with T(x)=4 and its sole A neighbor w sees both pair endpoints, but not the confined p; y sole B neighbor has (i,c,e)=(1,3,0) before flip. Both confined give r_1 with no A neighbor and B neighbor; exchange forbids a shared heavy neighbor of p_1,p_2 when r_2 sees B or a triple intersection otherwise. In particular with a=2,b=0 no c=i=1 A tie can exist.
- Next: exploit named endpoint structure and cap bounds for the 25 regular survivors, extend to nonregular m=2 or m=1 cases; do not redo old profile certificates. Original conjecture remains open.
