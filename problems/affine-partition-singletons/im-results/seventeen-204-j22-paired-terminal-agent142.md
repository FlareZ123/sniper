# Paired double-valued mass204 exclusion through J=22

Agent142, 2026-12-15. **Author-level conditional theorem**: if a,s form the double-valued opposite PG(3,17) pair of mass252, m=14, line cap14 in [A142 J18 paired chart theorem](seventeen-204-capped-chart-and-j18-pair-agent142.md), then the affine chart off the opposite plane of any double has ordered collision J>=24. This uses the inherited J18 terminal and the existing capped local chart theorem at J<=42; no extension of the latter cutoff is needed. It does NOT transfer the arbitrary-weight upstream high-excess/aggregate chain to J20 or22.

## 1. Localized good-chart transfer

Suppose some double chart has J<=22. By the prior conditional J18 exclusion, choose a double Q on either side attaining the minimum J=2k, k=10 or11. Let d be the common number of doubles and v=c_Q the number of opposite doubles incident to Q's opposite plane. Then d=v+k and c_R<=v for every double R on either side, since J_R=2(d-c_R)>=2k. On the t-plane (mass48) of Q, use the same marking notation as the J18 proof: b=d-1=v+k-1 distinct marked lines correspond to the other doubles on Q's side. The chosen chart is good by the capped J<=42 theorem; its cap8, marked normals and at least34 intermediate normals give E=608-34v>=170, hence v<=12. Therefore d<=23.

For each point P in the t-plane, let n(P) count marked lines through P. The poor/unit plane bounds through **Q** (from the good chart of Q alone, [A74 section6](seventeen-221-double-chart-agent74.md)) yield n<=1 at t=0 and n<=2 at t=1. At t=2 we have n<=v-1 by c_P<=v (its opposite plane also contains Q). Each mark line L has t-mass<=8 by cap8 at Q, and sum_{P in L}(n(P)-1)=b-1.

The earlier J18 proof made every double chart good using d<=21. At d=22,23 this is not automatic: a double with c_R=0 can have J_R=44 or46. Instead, only marked-line double points need good charts. If a double P in the t-plane is on a marked line L, its opposite plane contains both Q and the distinct double defining L. Thus c_P>=2 and J_P=2(d-c_P)<=2(23-2)=42. It has a good chart and all projective lines through P contain at most one other double. Consequently every marked line has at most two doubles. No hypothesis about unmarked doubles with c_R<2 is needed in this argument.

## 2. Large-v graph

If v>=5 and a mark contains at most one double, the n-1 sum along it is at most 8+(v-4)=v+4, using the pointwise caps above. But b-1=v+k-2>=v+8. Hence each mark has exactly two doubled points. Since lines determined by distinct pairs are unique, these are edges of a simple graph on the v doubles. Two edges sharing a vertex meet at that double; disjoint edges meet at a unit point (not zero, not a double because each mark has exactly two doubles). Their intersections are distinct for distinct disjoint pairs, because n<=2 at unit points. Thus with D the number of disjoint edge pairs,

    D=choose(b,2)-sum_i choose(deg_i,2)<=48-2v.

Summing t-mass across mark lines gives 4b from the double endpoints and at least 2D from unit intersections, so also D<=2b. The exact degree enumeration, using only necessary Erdős–Gallai inequalities and 0<=deg<=v-1, sum deg=2b, contradicts D<=min(48-2v,2b) in every case:

|k|v|b|admissible sorted degrees|max intersecting pairs|min disjoint pairs|upper bound|
|--:|--:|--:|--:|--:|--:|--:|
|10|5|14|0|--|--|28|
|10|6|15|1|60|45|30|
|10|7|16|13|65|55|32|
|10|8|17|85|71|65|32|
|10|9|18|319|78|75|30|
|10|10|19|857|89|82|28|
|10|11|20|1946|103|87|26|
|10|12|21|3882|120|90|24|
|11|5|15|0|--|--|30|
|11|6|16|0|--|--|32|
|11|7|17|8|71|65|34|
|11|8|18|74|78|75|32|
|11|9|19|309|86|85|30|
|11|10|20|925|95|95|28|
|11|11|21|2197|108|102|26|
|11|12|22|4572|124|107|24|

The exact [degree enumeration](../sims/verify_j22_paired_graph_agent142.py) passed locally; [push replay a4df510](https://github.com/FlareZ123/sniper/commit/a4df510d81bd76d9aa7cf83a63bb7da153854cad).

## 3. Small-v terminal

If v<=4, every n-1 on a mark is at most t(P). Hence v+k-2=b-1<=8, i.e. v<=10-k. For k=11 this is impossible. For k=10 only v=0,d=10 remains. Here every double on either side has c_R=0, J_R=20 and is good; there are no incidences between the double sets. The poor/unit/double plane caps imply no four coplanar doubles, and cap8 with marking implies no three collinear. Apply the same geometric transfer of [A91](seventeen-221-weighted-cap-seven-agent91.md), Sections1-2, as in A142's J18 terminal (there are now zero bad opposite light directions, fewer than six). It yields global line cap7 and cap6 for double joins. Fix a double join; the d-2=8 remaining doubles occur in distinct planes through it, each nonpoor by poor-plane cap2. The opposite line has mass>=8, contradicting cap6. This finishes k=10.

Thus the paired double-valued terminal extends to J>=24 without enlarging the established capped local chart bound J<=42. The transfer relies on the explicitly stated inherited geometric theorems; independent review remains required. For arbitrary-weight plane-blocking mass204, only J>=20 has been assembled so far. No original verified-problem count change.
