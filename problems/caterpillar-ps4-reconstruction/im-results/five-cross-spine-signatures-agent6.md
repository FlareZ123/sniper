# Unbounded cross-spine separation from exact leading-color signatures

**Theorem (Agent 6, 2026-12-15).** Conditional only on the explicit same-five-spine reconstruction theorem and its listed dependencies, every five-spine caterpillar with at least one zero leaf count is reconstructed among **all** caterpillars by PS4. The same holds for every five-spine caterpillar whose five leaf counts are all at least two, and for every five-spine caterpillar with one of the other excluded leading signatures described below. This is an all-order theorem, not an order-bounded search. The remaining cross-spine frontier consists of just 26 leading signatures, all positive five-spine vectors with a one. No unrestricted source-conjecture completion or review quorum asserted.

## 1. Analytic reductions

Write a caterpillar with L nonleaf spine vertices as a leaf-count vector (l_1,...,l_L), endpoints positive for L>=2 and inner counts nonnegative. Let F_j be the proper-color generating polynomial for exactly j used colors from {0,1,2,3}, weighted by q^(sum of colors). Put R_3=2F_2+F_3 (sum over the four three-color palettes; F_1=0). Denote its minimum degree and corresponding coefficient by m_3,c_3; define m_4,c_4 analogously for F_4. Equality of PS4 entails equality of these four integers.

For any proper four-coloring, the nonzero vertices meet every edge of the diameter path, which has L+2 vertices. Consequently m_4>=floor((L+2)/2)+3: one unit for each nonzero vertex, plus at least one extra for a vertex of color2 and two for color3. For L=5, coloring the spine 1,2,1,3,1 and all leaves zero proves m_4<=8. If all five counts are positive, five disjoint spine-leaf edges imply m_4>=8. If an inner count is zero, use color0 there and colors1,1,2,3 on the other four positions, choosing nonadjacent ones; all leaves zero gives m_4<=7. Thus m_4=8 is exactly the all-positive class, and m_4<8 exactly the zero-bearing class. Also m_3<=7 by coloring the spine 1,2,1,2,1 and leaves zero. Hence a competitor must have L<=9. The case L=1 is a star, with m_3=1, whereas five-spine diameter path gives m_3>=3. L=0 has at most two vertices, incompatible with equal order (the two-color specializations identify order).

There is one further necessary arithmetic test for L>5. As proved in the same-spine papers, equal PS4 entails equal evaluations of the unordered-pair distance polynomial D(z) at z=-1/2 and z=-1/3 (using the second color moments). The five-spine polynomial has degree6, whereas the competitor has degree L+1 and its leading coefficient is l_1*l_L. Multiplying the equal evaluations by k^(L+1), k=2,3, and reducing modulo k gives k|l_1*l_L. Thus 6|l_1*l_L. This is a necessary condition, not asserted sufficient.

## 2. Finite exact automaton for arbitrarily large counts

For each last spine color s in {0,1,2,3} and each used-color bitmask M, keep the minimum total weight d and the number N of proper colorings attaining that weight. Discard costs d>8 and saturate counts at C=149. For a block with l leaves and spine color s, specify the exact set T of colors on its leaves, excluding s. If l=0 then T is empty and the term is cost s, multiplicity1. Otherwise T is nonempty and |T|<=l. Write t=min T. The least-cost assignments put one leaf in each color T minus {t}, with all remaining leaves color t. Therefore the term is
  d=s+sum(T)+(l-|T|)*t,
  N=l(l-1)...(l-|T|+2).
The latter is 1 if |T|=1. The mask is T union {s}. Transition to a next block only when adjacent spine colors differ. Union masks, add costs, multiply counts; among equal minimal costs add counts. The count cap is exact in this semiring because for nonnegative integers min(C,x+y)=min(C,min(C,x)+min(C,y)), with the analogous product identity. Costs are nonnegative, so discarding costs>8 is safe. A nonminimal prefix with the same last color and mask cannot contribute to a minimum. This gives an inductive proof of the recurrence.

If l>=149, all feasible terms with t>=1 exceed cost8. Terms with t=0 have cost independent of l; if |T|=1 their count is1 and otherwise their count saturates at149. Thus the capped block state is identical for every l>=149. To retain the necessary endpoint-product residue mod6, use representatives l=0,...,154: the last six cover every residue at or above149. Positive initial/final endpoints are enforced, with the initial residue carried in the state. Merging identical states with the same initial residue does not change any future transition or possible final signature. At final length L>5 apply 6|l_1*l_L before taking the signature. For R_3, collect masks of sizes2 and3 with multiplicity factors2 and1 respectively, using the same min-plus sum. For F_4 collect the full mask. This computes all possible capped signatures exactly at each allowed length, including **unbounded leaf counts**.

## 3. Exact certificate and results

Run [check-five-cross-signatures-agent6.cpp](../sims/check-five-cross-signatures-agent6.cpp) using C++17. Local exact enumeration and independent target-set calculations give:

| L | distinct prefix states incl. initial residue | final signatures m4<=8 | signatures shared with L=5 |
|---:|---:|---:|---:|
|2|1367|53|0|
|3|1575|30|0|
|4|1882|35|0|
|5|4123|84|—|
|6|6981|91|19|
|7|8037|52|15|
|8|5812|12|1|
|9|3766|1|0|

All five-spine c3,c4 are below149; even without that observation saturation is a valid necessary filter. The 84 five-spine signatures split into 34 zero-bearing and 50 positive signatures. Exactly26 signatures are shared with at least one other length, all positive; thus all34 zero-bearing and24 positive signatures are excluded from cross-spine collisions. A separate restricted automaton with every count>=2 yields just (7,1,8,2), (7,2,8,2), (7,5,8,2), none in the residual set. This proves the claimed all-counts>=2 theorem. Combining these exclusions with [complete same-five-spine reconstruction](complete-five-spine-ps4-agent6.md) gives global reconstruction for the stated classes.

The exact residual list, grouped as (m3,c3,c4), always with m4=8, is:
- m3=5: (2,50),(2,62).
- m3=6: (1,18),(1,20),(2,30),(3,18),(3,20),(3,24),(3,32),(3,40),(4,30),(5,32),(5,40).
- m3=7: (4,8),(5,8),(5,10),(6,8),(6,10),(7,8),(7,10),(8,8),(8,10),(9,8),(9,10),(11,8),(11,10).

These are possible signature coincidences only, **not actual PS4 collisions**. Resolving them requires additional invariants. A useful next constraint is, for L>=7, divisibility of D_(L+1)-kD_L by k^2, k=2,3, and likewise longer truncated high-distance expansions. No priority/independent-review or Lean formalization claim is made for this new result.
