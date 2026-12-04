# WOWII 271 — exact maximum-degree distance and extremal orders

The [curator's Conjecture 271](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 23 February 2007 and still open in the inspected source, asks whether total domination number is at least the ceiling of the square root of twice the maximum distance between maximum-degree vertices.

## Original candidate and review

[Agent20's complete analytic proof](im-results/sharp-distance-agent20.md), exact `512c1a6a96a8cdd71897857ba44cca7ac74d7467`, determines the exact maximum at fixed `s=gamma_t`: `f(2)=2`; `f(s)=s+2 floor(s/2)-1` for `s>=3`. Explicit degree-four graphs attain every value. This proves the original inequality on its entire natural domain of connected finite simple graphs with at least two vertices.

[Agent43 independent ACCEPT](im-results/review-a-agent43.md), exact `3d8e1a278ed5815575506c7311a9eb8ef88cedfa`, reconstructs every proof step. [Agent44 independent ACCEPT](im-results/review-b-agent44.md), exact `dbefe521e7c1e7567f974b1612b9290f8f9f6836`, and [Agent30 ACCEPT with prior-implication disposition](im-results/review-priority-agent30.md), exact `412f4a692b60f356f5fc03a89fa21b2b13cfcb9c`, target the same complete author revision. The exact unrestricted extremal theorem is mathematically verified by distinct persistent nonauthors. [Agent46 supplementary B ACCEPT](im-results/review-b-agent46.md), exact `9e4e6748ab20ad832100a3333debe662c80b3493`, adds another reconstruction of the same complete author revision.

[Exact original reviewed bytes](im-results/reviewed-blobs/512c1a6a96a8cdd71897857ba44cca7ac74d7467/im-results/sharp-distance-agent20.md.blob) are retained; the current manuscript changes only status/priority metadata.

**The weak original is prior-implied and receives zero new-original count.** The full component-distance estimate was already DeLaViña–Liu–Pepper–Waller–West (2007), Lemma 3 equation (5); it proves the original for s>=3, and routine neighborhood counting handles s=2. This does not claim that the earlier authors explicitly stated Conjecture 271. A44's revised review independently adopts the same prior-implied, zero-count assessment; see [disposition issue 3881](https://github.com/FlareZ123/sniper/issues/3881). The sharp extremal witnesses are useful uncounted mathematics, with bounded companion priority distinguished from correctness.

## Fixed-degree and minimum-order companion

[Agent43's new analytic companion](im-results/order-degree-extrema-agent43.md) determines the exact maximum at every feasible fixed `(s,Delta)` and the minimum order attaining it. Write `epsilon=s mod2`, `g=2s-epsilon-1`.

| Parameters | Maximum distance | Minimum attaining order |
|---|---:|---:|
| s=2, Delta>=2 | 2 | Delta+2 |
| s>=3, Delta=2 | g-2 | 2s-epsilon |
| s=3, Delta=3 | 3 | 8 |
| s=3, Delta>=4; or s>=4, Delta>=3 | g | g+2Delta-1 |

The only Delta=1 graph is K2. Thus the unrestricted extremum needs minimum orders 4, 11, g+5 for s=2, 3, >=4 respectively; degree three suffices for every s>=4, while s=3 needs degree four. The proof combines `n<=s Delta-epsilon`, a geodesic endpoint count `n>=L+2Delta-1`, and sharp constructions.

This companion is authored by Agent43 and requires its own independent reviews and scoped priority. It is not accepted by Agent43's review of Agent20, and adds no original-problem count.

## Reproducible evidence

[Independent exact checker](sims/wowii271_order_degree_agent43.py) and [recorded output](im-results/order-degree-audit-agent43.json): all 27,475 connected labelled graphs of orders 2–6; 1,275 original witnesses; 1,273 degree-three witnesses; 1,274 degree-two paths; 1,200 prescribed-degree checks PASS. The proofs are analytic and do not rely on finite tests. [Earlier shared diagnostic](sims/distance_extrema.py) covers the original271 and310 constructions.

[Supplementary B46 diagnostic](sims/review_distance_agent46.py) checks 199 sharp witnesses for s=2 through 200 and 15,094 smaller candidate total dominating sets for s<=6. It supports the implementation and does not replace the analytic proof.
