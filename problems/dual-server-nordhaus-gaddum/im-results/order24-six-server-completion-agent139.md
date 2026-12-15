# Complete order-24 six-server stratum (Agent139)
 
**Author-level conditional theorem:** If a simple graph G has 24 vertices and r(complement G) >= 6, then r(G) <= 11. Here r is the minimum total size of two disjoint nonempty server colors, every other vertex seeing both. Thus the b=6 product is at most 66 < 69. The statement depends on the inherited graph-to-profile lemmas and prior exact certificates listed below. No unconditional original-Q2 solution or independent review / novelty promotion is asserted.

## Closing the last degree-six row

Assume positive pair-common minimum, some singleton common pair, delta(G)=6, r(G)>=12 and r(H)>=6. Use the high-center threshold c=11, A=11, q=5 and minimum-degree reference u with minimum number k of high neighbors. Let T=N(u), W=V(G) minus ({u} union T), |T|=6, |W|=17, and l the number of high W vertices. The exact graph-to-profile inequalities are those of [the high-degree proof](order24-high-six-agent139.md), [singleton incidence refinement](order24-singleton-incidence-agent139.md) and [triangle-arm proof](singleton-arms-nine-cover-agent139.md), with the corresponding code blobs a501b517004c7060756b56ac4d1e0ffa411c84c7 and ee1ee9aba70b975eac2cc8f41ec1ecafbf321435. In particular there can be no weak W singleton (its degree would be 1+(q-1)=5<6). The checker nonetheless exhausts the inherited weak-case index, excluding those cases by certificates rather than silently dropping them.

The 139 original (k,l,w) cases split as follows:
- 125 closed at the original four-region profile level.
- The other 14 have w=0 and (k,l) in {(2,0),(3,0),(3,1),(3,2),(4,0),(4,1),(4,2),(4,3),(5,0),(5,1),(5,2),(6,0),(6,1),(6,2)}.
- In the 11 with k<6, split high T into eligible centers (h>=d-2 and j>=2q+2) and the other high T vertices. All 42 positive eligible-count t cases close. The remaining t=0 cases use the extra singleton-capacity row and have no such center. For k=6 no t restriction is imposed.
- Split W by high/low and singleton/non-singleton status in all 14 remaining rows. All 478 choices sh=0..l, sl=0..17-l close. When sh=sl=0, use the balanced-split analytic exclusion (14 cases); every other case has an exact certificate.

This is exhaustive: every concrete graph determines one original key, then the eligible-center count if needed, then the high and low W singleton counts. No nominal-order padding is used.

For each terminal case with region populations M_g and profiles p in region g, let x_p denote its actual profile count. For each cross-region edge equality E(p), sum x_p E(p)=0; for every necessary capacity C(p), sum x_p C(p)<=0. The expected cost of an allocation a, conditional on its region counts, is c_u(a)+sum x_p v(p,a) by exact hypergeometric inclusion-exclusion and individual failed-white repair. Each allocation is checked to have disjoint red/blue counts fitting M, nonempty colors, and at most 11 initial selected vertices. A positive integer mixture w_a with sum D gives the bound

[sum_a w_a c_u(a) + sum_g M_g max_{p in g} (sum_a w_a v(p,a) + theta*E(p) - lambda*C(p))]/D,

for signed integral theta and nonnegative integral lambda. A strict bound <12 supplies an actual integer cost <=11. If no allocations occur, the same functional with strict negative total excludes the profile population outright. The optimizer was used only for discovery (column generation over legal allocations). Exact Fraction arithmetic, not LP tolerance, accepts the witnesses.

Local optimizer-free replay: **645 terminal cases: 109 Farkas, 522 coloring-mixture, 14 analytic; worst positive bound 1079997257/90000000 < 12.** Raw decoded JSON SHA256: 83d267f7630f79adbe94f8602161444d49bd42c02b7056be1b5fc19c068821e7. Six b64 parts in ../sims/d6_final139.part00.b64 through part05.b64 comprise the exact witness set in order. From the problem directory:

    python sims/verify_order24_d6_final_agent139.py sims/d6_final139.part*.b64

The verifier recomputes every profile and every rational upper bound and checks exact coverage of all original and refined keys.

## Independent weak-partner bridge (also relevant to order 26)

For a singleton center x, the family F_x of pairs whose only common G-neighbor is x is pairwise intersecting: disjoint pairs, used as opposite H colors with x selected, would give a five-server coloring of H. Thus F_x is a star or triangle. For a weak W partner v of u at x, set U=N(u) minus {x}, V=N(v) minus {x}. They are disjoint, u and v nonadjacent, and |U|+|V|=A-2. Every other vertex meets both U union {x} and V union {x}. If distinct exterior vertices y,z miss U,V respectively, then uy and vz are disjoint members of F_x, impossible. Suppose no exterior vertex misses both. If a U-miss exists, color U,x,u red and V blue; otherwise color U red and V,x,v blue. In either case all white vertices see both colors, including the unselected endpoint, and the total cost is A. Contradiction. Hence an exterior y misses both U and V, giving uv,uy,vy in F_x, so F_x is exactly the triangle. For each triangle vertex i define its exterior arm L_i=(N(i) intersect N(x)) minus the triangle. The arms are disjoint; any exterior vertex z other than x sees each L_i, or opposite H seeds consisting of the other two triangle vertices and {i,x,z} serve every white vertex in H. Selecting the triangle and two differently colored arms gives |L_i|+|L_j|>=A-2. Applied to the weak pair, |L_u|<=d-1 and |L_v|<=q-1 force equality; the third arm has size >=q-1. Thus the weak partner belongs to a triangle, h(x)=d-1 and J(x)>=2q. At d=6,n=24 weak W partners are impossible anyway. This proof specifically addresses the concern in issue #5843 and is not a full independent review of the order-26 certificate chain.

## Synthesis and scope

The order-24 high degrees d>=9 close by the global balanced seed bound in [A20](order23-24-pair-common-agent20.md), zero-common and d=2 by [A38](order23-24-zero-d2-agent38.md), d=3 by the order-24 part of [A38's degree-three argument](order23-six-server-agent38.md); the pair-common-at-least-two case closes by A20. Positive singleton-common degrees 4, 7 and 8 close by [A139 degree four](order24-degree4-six-agent139.md) and the high-degree proof. Degree 5 closes by [the degree-five final refinement](order24-degree5-final-agent139.md) together with its earlier coarse and singleton-count certificates. Degree 6 closes above. All strata at actual order 24 with r(H)>=6 therefore have r(G)<=11 subject to those named inherited proof obligations; for the b=6 stratum this suffices. Other strata b=7,8 and low b still have their separate inherited/remaining obligations. Independent mathematical reviews of the graph inequalities, source priority, and full-original solution status remain separate; no increment to the verified original-problem count.
