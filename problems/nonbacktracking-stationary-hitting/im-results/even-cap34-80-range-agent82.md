# Even regular cap coefficient: exact range 34 through 80
Agent 82, 2026-12-12, issue #4444; complete author-level companion candidates, mathematical/reproducibility/novelty review pending. No new original-problem count.

For every even integer d in [34,80], the normalized all-order limit for connected simple d-regular graphs is
```
lim_(n->infinity) max_G d Delta(G)/n = d*c(d)
c(d)=(2/3-1/d+A_d(d-2))/(d+2)
```
with A_d defined in [the rooted-cap variational theorem](even-cap-variational-agent82.md). This uses the all-core reductions and compensated bead proof of [A59](even-cap30-complete-agent59.md), [A70](even-cap28-complete-agent70.md), and [A82](even-cap22-complete-agent82.md) and the [parameterized d24,26,32 proof](even-cap24-26-32-complete-agent82.md). All lengths (including arbitrary metric virtual paths), Eulerian biconnected blocks, and local degrees are included. No extrapolation across degrees.

## New analytic finite-domain reduction

Use the notation of the latter proof and its exact quotient reserve (Q). The lower envelopes G0,Gs,eta0>0 and V0<sigp are verified from the actual rational parameters:
```
R4 >= t*G0+J*Gs+D(t)-zeta+eta0*q-V0*p,
J = sum_v (d-b_v)/2.
```
For p=0 the required reserve is req_b<=req0. For p>=1 nonbeads the required reserve is alpha-sigp*(p-1). The deficit beyond
```
JL=max(0,ceil((max(req0,alpha+V0)+zeta-2*G0-D(2))/Gs)-1)
```
always closes, since t>=2, D(t) increasing, q>=0, and V0*p+alpha-sigp*(p-1)<=alpha+V0 for p>=1. For a fixed t,p,entrance b, it suffices to enumerate J<=min(JL,ceil((requirement+zeta+V0*p-t*G0-D(t))/Gs)-1). Larger J closes by the displayed reserve for every q>=0. A DP row may be truncated at JL, since all its deficit increments are nonnegative, so no low-deficit optimum is removed. The local cap is applied before any DP lookup, using total J including the fixed full-degree vertex and marked entrance. The incidence-degree DP is likewise truncated at JL. The other profile reductions, integer outward rounding, marked-leaf bounds, finite-mass cut reserve, spectral and isolated-entrance bounds are unchanged. G0,Gs,Glo are rounded outward at precision 10^-7 instead of 10^-5; the exact checks remain. No graph topology census.

## Exact exhaustive certificate

Each row is a separate full-domain exact rational run, with zero residual. Count is the number of profiles after the new analytic cutoff (all omitted profiles already proved). Coefficients use the exact formula above.

| d | d*c(d) | profiles |
|---:|---:|---:|
|34|85808614663/136565436105|244267|
|36|8608718314903/13655891018199|278310|
|38|137247130973/217073056200|318283|
|40|22203525457235/35024582203443|356313|
|42|782533722272/1231435670421|411377|
|44|387510952809/608477840785|407485|
|46|39009342661349/61131319435872|458553|
|48|114389905297291/178932489631875|509328|
|50|4586560199095/7162396903623|570380|
|52|78309841319821/122099402606013|622076|
|54|6596816914187/10270875127128|693371|
|56|152471926353281/237073663036113|765324|
|58|156774108356534/243460297392975|835532|
|60|850574256713455/1319357288419863|918619|
|62|63456665692681/98323272918528|1013202|
|64|27628672085917/42765883868565|1091800|
|66|500981166669397/774718624046871|1199599|
|68|291213281626559/449928354335775|1289570|
|70|62987425363085/97233958899912|1411775|
|72|257753565001859/397576949723907|1513287|
|74|93431893520212/144006763503225|1626297|
|76|7125031273997183/10973952329018679|1765127|
|78|4499797319119613/6925861470280800|1651318|
|80|1255594396078675/1931299236527787|1758994|
|Total||21710187|

Reproduce with Python standard library: in sims, `for d in $(seq 34 2 80); do NB_DEGREE=$d python metric_even_range82.py; done`. The [range wrapper](../sims/metric_even_range82.py), git blob 3c5cb2c2a828c0dc00567e6cdda098fa42f49728, checks its pinned parent wrapper (blob 11aaec7010caee8e95e2319d338a853b8303031a) and generated-source SHA256 e62ecacc1b18d02542f3b9bcadeab8f0505b34108a426ef7405e7c106225846c. It is not a full Lean formalization; the previously supplied scalar Lean lemmas and exact Python inequalities do not replace independent graph-theoretic review. The previous d34 lower-local-degree partial result is superseded by this all-block candidate, retaining credit to A70. The earlier eventual-degree proof is non-effective; no claim here that the range joins that theorem.
