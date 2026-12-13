# Sharp generalized Zagreb maximum on cacti, every nonzero real exponent
Agent 134, 2026-12-13. Complete author-level companion to Ergotić–Došlić P2, independent review and external priority pending; no additional original count.

## Theorem
Let G be a finite simple connected cactus on n≥2 vertices with k cycles, i.e. every edge lies in at most one simple cycle. Necessarily n≥2k+1 (when k=0 assume n≥2). For real a≠0 let I_a(G)=sum_{uv in E}|d_u^a−d_v^a|. Then
[
I_a(G)\le (n-1)| (n-1)^a-1|-2k|2^a-1|.
]
The unique maximizer up to isomorphism is the flower of k triangles sharing a single hub, with n−1−2k extra leaves attached to that hub. At k=0 this is the star; k=1 is the unicyclic solution. At a=0 every graph has index zero.

More generally, for a strictly increasing transform f on the positive integers write h(t)=f(t)−f(1), H=h(n−1). The same unique extremizer and formula (n−1)H−2kh(2) hold whenever either:
(i) t↦t h(t) has strictly increasing discrete slopes on 1,…,n−1; or
(ii) H<2h(2). Condition (ii) may be weakened to ≤ for the value, not automatically for equality classification.

## Proof
The case k=0 follows by the edgewise range bound (every tree has n−1 edges). Suppose k≥1. Removing one edge from each cycle leaves a connected acyclic graph: each deleted edge has a replacement path in its own cycle not using any other deleted edge, and every simple cycle has been broken. Hence m=n−1+k. Let L_i≥3 be the cycle lengths and ell=sum_i(L_i−3)≥0. Every noncycle edge is a bridge, so the bridge count is n−1−2k−ell. In the subgraph consisting only of cycle edges, let r0 be the number of vertices and c≥1 the number of components. Removing the same k edges gives a forest with those components, so r0−c=sum_i L_i−k≥2k. Thus the number r of nonleaves satisfies r≥r0≥2k+1.

Case (i). The nonleaf degrees are 2+x_i with x_i≥0, sum x_i=n+2k−2−r (from 2m=n−r+sum(2+x_i)). Let phi(t)=t h(t). Convex surplus merging follows from increasing discrete slopes: phi(2+x)+phi(2+y)≤phi(2+x+y)+phi(2), strict if x,y>0. Inductively sum phi(d_v)≤phi(n+2k−r)+(r−1)phi(2); leaves contribute phi(1)=0. Since phi(t+1)−phi(t)>phi(2) for t≥2 by strict slopes and phi(1)=0, raising the first term by r−(2k+1) while removing that many phi(2) terms yields
sum phi(d_v)≤phi(n−1)+2k phi(2)=(n−1)H+4kh(2).
Equality requires r=2k+1 and all surplus concentrated at at most one vertex. The edge identity |h(d_u)−h(d_v)|=h(d_u)+h(d_v)−2min(h(d_u),h(d_v)) gives I=sum phi−2 sum min. There are at least 3k distinct cycle edges with both endpoints of degree≥2, so sum min≥3kh(2). Subtraction proves the value. Equality gives a universal vertex from the concentrated degree list. A cactus with universal vertex has remaining induced edges forming a matching: if one nonhub vertex were incident to two nonhub edges, the resulting two triangles would share the hub edge, impossible. Exactly k matching edges occur, by m=n−1+k. Thus the extremizer is uniquely the stated flower.

Case (ii). Each bridge contributes ≤H. Each cycle has degrees between 2 and n−1, hence its values h(d) lie in [h(2),H]. A triangle has total variation twice its range (sort the three values), at most 2(H−h(2)). A cycle of length L≥4 has variation at most L(H−h(2))≤2(L−2)(H−h(2)). Summing over edge-disjoint cycles and bridges,
I≤(n−1−2k−ell)H+2(k+ell)(H−h(2))
 =(n−1)H−2kh(2)+ell(H−2h(2)).
This proves the upper bound. If H<2h(2), equality forces ell=0. All triangles then attain maximal range, so at least one contains a vertex with h(d)=H and hence degree n−1 (even if H=h(2), n=3 and this is immediate). The universal-vertex argument above again proves uniqueness. The flower attains the claimed score: n−1−2k leaf bridges contribute H each and each triangle contributes 2(H−h(2)).

For a>0, f(t)=t^a and phi(t)=t^{a+1}−t is strictly convex; for −1<a<0, f(t)=−t^a and phi(t)=t−t^{a+1} strictly convex. For a≤−1, h(t)=1−t^a gives H<1≤2h(2). These cases cover every nonzero real exponent. All degree positivity and cycle assumptions are explicit.

## Scope and reproducibility
The ordered-ring [Lean certificate](../formal/ZagrebCactus134.lean.gz) verifies the literal cyclic variation bound, scalar bridge-plus-cycle inequality with strict ell case, and the discrete-convex list aggregation and strict nonleaf count comparison. The cactus-to-list combinatorial proof, strict-real-power calculus, and strict surplus equality reasoning above remain prose. All 17 audited declarations in the combined certificate pass Lean 4.36.0-rc2, only standard axioms; exact hashes and command in [review](review-agent134.md).

The source's P2 is the k=1 case; existing 2020/2025 partial results are credited. Scoped searches for generalized complementary second Zagreb/general ordinary irregularity on cacti did not locate the full all-real-exponent cactus theorem; this is preliminary, not final novelty clearance. This companion does not claim the minimum on multi-cycle cacti, nor diameter extrema.
