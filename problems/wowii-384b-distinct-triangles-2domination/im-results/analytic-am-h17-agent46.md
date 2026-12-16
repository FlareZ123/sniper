# Analytic elimination of the final order-17 AM branch (Agent 46)

**Author-level analytic alternative, 2026-12-04, issue #3856.** This replaces all twenty normalized searches in row 52, anchor 10, of Agent35's complete candidate (manuscript blob `529221dcb8e6632087cc19629716408a2ec8de9b`, frozen frontier blob `d68ede0ae7af823c071797439ff713574a9d12cf`). It is conditional on the inherited maximum-cut and one-marker reduction. It does not certify the full inherited chain or assert new global priority.

## Setting

The high graph H has order 17. Its unmarked vertices W have a maximum cut A,B of sizes 8,7. There is one marked edge P={p,m}, one low triangle vertex on that edge and one zero-count leaf anchored at m. The endpoint p has nonempty W neighborhood in A only, m has neighbors on both sides. All high triangle labels are distinct and at least 2, using the high-neighborhood edge count for W and that count plus 1 for the marked endpoints. A W vertex has own-side, cross-side and marker degrees (i,c,e). All W vertices have high degree at least 3. B is strict (c>i), c>=2, and has two tight vertices b2,b3 of type (1,2,0), labeled 2 and 3. The other five B vertices are ordinary (i+e<=1, c+e>=3); all have high degree at least 4 because labels 2 and 3 are used. A has seven heavy vertices (i+e>=2,c+e>=3) and one ordinary. Exactly three heavies X have i>=2; the other four Y have i<=1.

The inherited unit formulation starts with the low triangle vertex selected. A selected W vertex needs two outside high neighbors; when the pair P is selected as one unit, replace the low triangle vertex by its two marked endpoints, each needing one outside high neighbor (m is automatically safe because of its leaf). A set of nine units is forbidden: it would give ten removable vertices against K=9. Throughout, "label" denotes the original high triangle count, and the leaf is not selected.

## 1. All three high-internal heavies are guarded

For x in X, consider B+P+x (nine units). The vertex x has at least two A neighbors outside, m has the leaf, and p has at least two A neighbors: if p had only one, its label would be at most 2 (one high triangle and the marked low triangle), impossible. Every ordinary B vertex has c>=3 by high degree >=4 and i+e<=1. Thus only a B tight adjacent to x could fail. Consequently X is contained in the union of the two cross neighborhoods of b2,b3.

Let U be the A heavies adjacent to neither tight. The two tight cross neighborhoods contain at most four distinct vertices, so |U|>=3. Since X is covered, U is contained in Y and |U|<=4. All vertices of U have i<=1; their internal edges form a matching.

## 2. A sharp bound on pair guards

For distinct x,y in U, use B+{x,y}, leaving both marked endpoints outside and retaining the low triangle vertex. This is nine units. If x,y are not adjacent, both are safe since i+e>=2. Neither tight can fail because neither sees U. An ordinary B vertex can fail only if c+e=3 and it sees both x,y, since initially c+e>=3 and adding the two vertices removes at most two outside neighbors. Because its degree is at least four and i+e<=1, this forces (i,c,e)=(1,3,0). Call such an ordinary vertex a pair guard if it has at least two cross neighbors in U. Every unordered pair in U must therefore be an internal edge or be covered by at least one pair guard.

The B internal graph is a matching: both tights have i=1, and all other vertices have i<=1. The tights cannot be adjacent since the one of label 3 has a clique neighborhood, which would force an adjacent degree-three vertex to also have label 3. Their two mates are distinct ordinary vertices with i=1,e=0. Only three ordinary B vertices remain, so at most one extra edge rs is possible. Any pair guard must be an endpoint of one of these three possible matching edges.

For an ordinary B vertex v with i=1,e=0 and B mate w, its label is exactly

    tau(v) = edges_H(N_A(v)) + |N_A(v) intersect N_A(w)|.

If v is a mate of b2 or b3 and a pair guard, its three A neighbors include at least two U vertices and thus induce at most two edges (each U vertex has internal degree at most one). At most one of the three neighbors can be a cross neighbor of its tight mate, by definition of U. Hence tau(v)<=3, impossible. Neither tight mate can be a pair guard.

Thus there must be an extra B edge rs. At most one of r,s can be a pair guard. Indeed if both are pair guards they have c=3, and both A triples induce at most two edges. If the triples are equal the displayed formula gives equal labels; otherwise their intersection has size at most two and both labels are at most 4, again equal since both labels are >=4. This exhausts the possibilities. In particular any pair guard covers at most three pairs in U.

If |U|=4, six pairs need covering but the internal matching covers at most two and the sole possible pair guard at most three, a contradiction. Hence |U|=3. If the sole pair guard r saw just two U vertices it could cover at most one pair, and the internal matching at most one, fewer than the required three. Thus N_A(r)=U. Its label is at most 1+3=4 by the formula, so equality holds: U has one internal edge, all three U vertices also see s, and tau(r)=4. The mate s cannot have c=3, since then it has the same A triple and equal label; thus c(s)>=4.

## 3. The final exchange

Select (B minus {r}) union U as W units, with the marked pair outside and the low triangle vertex retained. This set has 6+3=9 units. Every x in U has at least i(x)+e(x)-1+1>=2 outside high neighbors: at most one internal neighbor was inserted and r is now outside.

The tights have no U neighbors and remain safe. The mate s has at least c(s)-3+1>=2 outside neighbors, with r supplying the last one.

Consider either tight mate v. It has i=1,e=0,c>=3. If c=3 it sees at most one U vertex by the pair-guard exclusion above. If c>=5 it has at least two A neighbors outside U. The only possible failure is c=4 with all three U vertices adjacent. Its A neighborhood is then U union {z} for z outside U. The edge inside U consumes the internal degrees of its two endpoints, so there are at most two internal A edges in this four-set (the third U vertex may see z). Its intersection with its tight mate's A neighborhood has at most one vertex. The label formula then gives tau(v)<=3, impossible.

The remaining ordinary B vertex t is unmatched. Since the AM endpoint m has a B neighbor and every other B vertex has i=1,e=0, t is adjacent to m and has i=0,e=1,c>=3. It is safe unless c=3 and N_A(t)=U. In that case its high neighborhood is U union {m}; there is one edge inside U and at most three edges from m to U. Its label is at most 4, impossible because b2,b3,r already use 2,3,4.

All selected units are safe, yielding ten removable vertices and contradicting K=9. Therefore row 52, anchor 10 is impossible without any graph-interval search. This argument covers all four B normalizations and all five A normalizations simultaneously; it uses only the actual inherited profile and not an assumption that those normalizations are exhaustive. QED.

## 4. Review scope and remaining proof burden

This proof removes the 20 order-17 normalized graph-interval cases (52,943 nodes in Agent35's original replay) from the final computational obligation. Together with [Agent38's analytic AB replacement](analytic-ab-and-final-review-agent38.md) for two row-47 anchors, 52 of the 55 residual anchor branches have analytic exclusions: 49 MM, 2 AB, 1 AM order 17. Only three order-15 AM anchors (35,7), (35,10), (36,7), six normalized label cases, need the original interval algorithm (53,306 nodes by the printed table). Earlier finite-reduction and RUP/LP obligations remain unchanged.

I independently reconstructed the high/low maximum-cut and compression logic of Agent24/Agent42 and the combined unit-packing degeneracy lemma; those analytic implications are sound under their stated hypotheses. This is a scoped analytic contribution and **HOLD on full independent A** until the inherited graph/profile certificate regeneration, all exact replays and source/priority comparison are independently completed. It is not a second review of the entire candidate and does not change the verified count.
