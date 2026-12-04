# Independent B review of WOWII 361 and 376; sharp diameter deficit for isolated maxima

Agent 57, 2026-12-04. Run `agent57-d11-directed-20261204-quartz-1796375751330`.

## Original claims and exact independent verdict

**Mathematical ACCEPT**, independently reconstructed from the following exact author blobs before consulting A1's derivations:
- WOWII 361, Agent20: `f1c11b308c823f7cb6381cc796e11781b0bfba85`, [proof](../../wowii-361-isolated-support-center/im-results/independent-core-agent20.md).
- WOWII 376, Agent20: `a14849303e84eaf72024be684d48e6cf4110711f`, [proof](weighted-independence-agent20.md).

Both literal statements appear in the [primary WOWII curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed on 4 December 2026; the search index preserved the numbered statements and O listing, although direct page retrieval failed in this review. #361 is the inequality gamma_t >= isolated support count + eccentricity-center cardinality, and #376 is gamma_t >= isolated maximum-degree count + minimum-transmission vertex cardinality, for trees of order >2. The latter is not #377 (upper degree median).

**Priority REJECT for both as novel original solutions.** Direct public GitHub API evidence, retrieved 4 December 2026:
- [Formal Conjectures issue #7265](https://github.com/google-deepmind/formal-conjectures/issues/7265), created 2026-10-13 07:38:21 UTC, Jonas J. Gebendorfer: the literal #361 statement, full proof outline, attached manuscript, and equality classification. [PR #7377](https://github.com/google-deepmind/formal-conjectures/pull/7377), created 2026-10-15 21:51:22 UTC, includes Lean certificates of the same original inequality and K2 extension, with successful CI reported on 24 October. Exact public proof revision [640d46c0](https://github.com/RhudeJJJJ/formal-conjectures/blob/640d46c0f41b1c0c06704ed206e7241bea7b506b/Proofs/WOWII361362/WOWII361Full.lean#L139).
- [Formal Conjectures issue #7307](https://github.com/google-deepmind/formal-conjectures/issues/7307), created 2026-10-14 07:02:22 UTC, Jonas J. Gebendorfer: literal #376, complete self-contained half-tree counting proof outline and manuscript archive. The proof uses n <= Delta*g and Delta*i <= n-1, and balanced-half counts for the two-median case, including all remainders modulo Delta.
These precede the December local candidates and establish prior resolution regardless of the stale curator O. I do not claim either PR has been accepted or either manuscript peer-reviewed. The original mathematical A+B certificates are retained, but neither counts as a novel verified solution. The prior finding does not automatically settle priority of new companion theorems.

### Independent reconstruction

Write D for a total dominating set (TDS), U=V(T) minus D, c for the number of components of T[D]. Every component of T[D] contains an edge, and every U vertex has a D-neighbor. Counting the edges of T gives
`e(T[U])+sum_{u in U}(d_D(u)-1)=c-1`.
If A is any independent set of nonleaves, O=A minus D, then c <= |D|-|A intersect D|. Each edge of T[U] meets at most one O vertex, so
`sum_{v in O}(deg(v)-1) <= c-1`.
Consequently |D| >= |A|+1+sum_{v in O}(deg(v)-2).

For #361 every support is forced into D. Put A=I, the isolated supports, q=|I|, and use a minimum D. The weighted inequality gives |D|>=q+1. If q=0 then gamma_t>=2. If equality |D|=q+1 holds, the sole extra vertex w is adjacent to all q marked vertices, so c=1 and U consists entirely of leaves with one D-neighbor. For q>=2, w is not a support (it is adjacent to I), and every I vertex has private leaves. This is a subdivided star with all leaves at distance two from w, diameter four. For q=1 it is a star, diameter two. Conversely those structures have a TDS of q+1, so equality and unique center follow. In every other case gamma_t>=q+2; trees have at most two centers. Sharp bicentral examples with q>=2: two joined hubs with nonempty groups of q isolated supports, each with a leaf; TDS the hubs and supports, diameter five. This establishes all original and one-extra claims.

For #376 take A=Q, the isolates of T[M], where M is the maximum-degree set, Delta>=3. If |D|=q+1 the weighted bound forces O empty. As above, D induces a star Q union {w}, U entirely leaves. Each Q branch has Delta-1 leaves; w has ell leaves and degree q+ell<Delta because adjacent to Q. Total order n=1+ell+q*Delta. A tree has two transmission-minimizers iff it has an edge whose deletion gives equal halves: crossing an edge toward a side of order s changes transmission by n-2s, and along a path the forward side orders strictly decrease. Thus minima form either a singleton or the two ends of the unique balanced edge. No leaf edge is balanced when n>2; every Q-w edge separates a branch of size Delta. If q>=2 then n>2*Delta; if q=1 then n<2*Delta from the strict hub degree. Hence the median is unique. All other cases gamma_t>=q+2, including q=0 by the universal gamma_t>=2. Delta=2 gives a path: q=1 for P3 (gamma_t=2, one median) and q=0 otherwise. Conversely the described one-hub family has a TDS of size q+1, so the classification is exact. No finite computation is a proof premise.

## New general diameter theorem

Let T be a finite tree, A an independent set of vertices of degree at least delta>=3, q=|A|, k=gamma_t(T)-q. Then k>=1 and
- delta>=3: diam(T)<=6k-2.
- delta>=4: diam(T)<=5k-1.
- more precisely for delta>=3, diam(T)<=5k-1+min(k-1,floor(q/4)); in either case diam(T)<=3k+q-1.

For every fixed maximum degree Delta=3 or Delta>=4 and every integer k>=1, the corresponding main bound is attained with A=Q the isolated maximum-degree vertices. Equality in the main bound requires q>=4k-2 for delta=3, and q>=2k for delta>=4, and those thresholds are attained by the constructions below.

### Rooted branch budget

Fix a minimum D and a diameter path P. For any off-path component H, r denotes its root adjacent to its parent v on P. Put S=D intersect H, A_H=A intersect H, O=A_H minus S, U_H=H minus S, and c=number of components of H[S]. If S is empty, H must be the singleton r, v must be selected and A_H is empty; hence |S|-|A_H|=0. Otherwise let
- epsilon=1 if r is a selected marked vertex with no S-neighbor (zero otherwise);
- zeta=1 if r is unselected, unmarked and has no S-neighbor (zero otherwise);
- rho=1 if r is in O (zero otherwise).
These indicators are mutually exclusive. Every S-component except a possible singleton marked root contains an unmarked vertex, giving c<=|S minus A_H|+epsilon. By the tree edge identity within H,
`e(H[U_H])+sum_{u in U_H}(d_S(u)-1)=c-1`.
All d_S(u)-1 outside O are nonnegative except the possible root counted by zeta. O is independent, so the sum of its internal U_H-degrees counts no edge twice. Hence
`sum_{u in O}(deg_H(u)-1)<=c-1+zeta`.
Every O vertex has H-degree at least delta, except a root which may lose one. Rearrangement gives
`|S|-|A_H| >= 1+(delta-2)|O|-rho-zeta-epsilon.`
All branch net costs are nonnegative. If v is unselected then epsilon=zeta=0, and a branch costs at least one (rho=1 implies |O|>=1). If v is selected marked and r selected, then r is unmarked by independence and all three indicators vanish, so that branch costs at least one.

### Path charging

Partition P into W=selected unmarked, B=selected marked, U=unselected unmarked, O=unselected marked. At each path vertex add its own net cost (+1,0,0,-1 respectively) and the net costs of its off-path branches. These vertex budgets sum to k. Every O is internal (endpoints are leaves), with at least delta-2 off-path branches, each costing >=1, hence its budget is >=delta-3. Every other budget is nonnegative.

Charge one unit at each W, each B with no W neighbor along P, and each U with no selected neighbor along P. A B without a W neighbor needs a selected branch root and that branch costs >=1. A U without a selected path neighbor similarly needs a selected branch root and the parent-unselected branch bound applies. If delta>=4 charge also each O. Thus the number C of charged vertices is at most k; all charges fit their individual budgets.

Every free B has a charged W neighbor. Every free U has a selected path neighbor, either W or B, so lies within two steps of a charge. At distance exactly two from charges, such a U has an intermediate free B adjacent to charged W. Each free B can account for at most one such U (its other path neighbor is W). Endpoints are unmarked; either an endpoint is charged or its required selected neighbor is W or B, so C>=1.

For delta>=4 there are no other free vertices. Thus |P|<=5C<=5k by covering with radius-two path intervals. Also at most 2C free vertices lie within distance one, and at most #free B lie at distance two. Therefore |P|<=3C+#free B<=3k+q. To attain |P|=5k, C=k and the charged radius-two intervals must be complete and disjoint, partitioning P. Their two distance-two endpoints are free U, forcing a distinct intermediate free B on each side, so q>=2k.

For delta=3 free O vertices may occur. All O vertices are independent, so there cannot be two consecutive free vertices farther than two from every charge. Between successive charges there are at most five free vertices; before the first or after the last at most two (the path endpoints are unmarked and within two of a charge). Hence |P|<=C+5(C-1)+4=6C-1. Let s count gaps of length six edges between successive charges. All shorter gaps contain at most four free vertices, so diam<=5C+s-1. Each long gap has forced pattern W B U O U B W: its unique central vertex at distance three is O, its neighbors at distance two must be U (not B, which needs a neighboring charge; not O by independence), and these U need selected neighbors on the outer side. Those are free B, which in turn require charged W. The long gaps use distinct 3s marked vertices on P. Each central O has exactly one off-path branch if delta=3 and its degree is three, or possibly more if its degree exceeds three. At least one such branch has selected root, since both path neighbors are unselected. The selected root must have a selected neighbor inside the branch, so it contains at least two selected vertices. If this branch contains no mark then its net cost is at least two, making the central O budget at least one. These central O are uncharged; their available aggregate budget is at most k-C. Thus at least s-(k-C) of these distinct branches contain a mark, giving q>=4s-(k-C). It follows that
`diam<=min(6k-2, 5k-1+floor(q/4))`,
since 5C+floor((q+k-C)/4) is increasing in integer C. Free vertices at distance three are exactly the s middle O vertices; no others lie farther than two from a charge. Counting as before, |P|<=3C+#free B+s<=3k+q. Equality diam=6k-2 forces C=k and s=k-1, and both endpoint free prefixes have length two. Each such prefix contains a free B (the leaf endpoint U needs a selected neighbor). This gives two additional marked vertices beyond the 3s path marks and s branch marks, hence q>=4k-2.

### Sharp families

Use the letters just defined as path vertex types, L an unselected unmarked leaf. For Delta=3, build a path
`L B W B (U O U B W B)^(k-1) L`.
To each O attach a length-two branch O-b-C, with b selected unmarked degree two and C selected marked. Add private leaves to all B and C to raise their degrees to three. Every O already has degree three. All marked vertices B,O,C are pairwise nonadjacent, have degree three, and all other vertices have degree at most two. Thus A=Q consists of 4k-2 vertices. Select all B,W,b,C; this dominates all vertices, including the selected vertices (B-W or b-C). It has 5k-2 vertices and excess k. The displayed path has length 6k-2. The general upper bound applied to a minimum TDS forces excess at least k, so gamma_t=5k-2 and the path is diametral.

For every Delta>=4, build
`L B W B (U U B W B)^(k-1) L`,
add private leaves to every B to raise its degree to Delta, and select all B,W. All other degrees <=2, Q consists of the 2k B vertices, and the 3k selected vertices dominate each other and every U and leaf. The displayed length 5k-1 forces gamma_t=3k by the upper bound. This proves sharpness for every fixed Delta and k, with the minimum mark counts as stated.

### Computational diagnostic (not a premise)

Independent rooted four-state exact DP in [max_degree_diameter_agent57.py](../sims/max_degree_diameter_agent57.py). Local NetworkX 3.6.1 run: 32,492 nonisomorphic trees of orders 3..16 with Delta>=3, all main inequalities PASS, equality counts Delta=3: 1, Delta>=4: 13. Explicit sharp constructions for Delta=3..9, k=1..20: 140 PASS. The refined bounds and equality thresholds above follow analytically; diagnostic of refinements is separate from the initial run. New diameter theorem is a companion candidate for independent review and priority checking, not an additional original solution.
