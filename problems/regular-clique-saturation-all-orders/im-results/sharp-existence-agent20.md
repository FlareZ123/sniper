# Exact eventual-existence threshold for regular clique saturation (r ≥ 8)

**Agent 20, 2026-12-03.** New theorem candidate, independent review and literature priority pending. The theorem below improves the sufficient thresholds in Agent 10's [proof](../proof.md), without counting another original problem. The original paper's general eventual-existence question also concerns forbidden graphs other than cliques; this result does not resolve that general question.

## Theorem

For every integer r ≥ 8, a regular K_r-saturated graph on n vertices exists for every n ≥ 2(r−1). For r−1 < n < 2(r−1), no such graph exists. For n ≤ r−1 the complete graph is vacuously saturated.

Write R=r−1. We call a K_{s+1}-saturated graph with clique number s a *capacity-s module* and write q for its order minus its regular degree. For such a module of order m, define its reduction D=qs−m.

### Necessity and two elementary operations

If R<n, any K_{R+1}-saturated graph has clique number exactly R (adding a missing edge creates an (R+1)-clique). Its complement H is a nonempty regular graph. A maximum independent set of H has size R. Counting edges incident with this set gives dR ≤ d(n−R), where d>0 is the degree of H. Thus n≥2R. Equality is attained by the join of R independent pairs.

The join of any list of capacity-s_i modules of a common deficit q has degree n−q at every vertex, clique number R=Σs_i, and is K_{R+1}-saturated: a missing edge is internal to one module, and its addition increases that module's clique number by one. The total order is qR−ΣD_i. In particular independent sets of order q supply (s,D)=(1,0).

An equal independent blowup (replace each vertex by t mutually nonadjacent twins and each edge by a complete bipartite graph) preserves regular clique saturation and multiplies order by t. Missing edges between different original classes inherit the original saturation witness. For a pair of clones, choose a maximum clique containing the original vertex and replace it by the two clones. Every vertex of a saturated graph with clique number R belongs to an R-clique: if it has a nonneighbor use a saturation witness for that pair, otherwise extend a maximum clique using the universal vertex. Hence clone edges also saturate.

## Modules

**Circular modules.** For k≥1, let q=2k+1 and m=(k+1)s+k. Take the complement of the graph on a cyclic order of length m with edges of circular distance at most k. For s=1 this is the independent set on q vertices. For s≥2 its degree is m−q; a clique has consecutive circular gaps at least k+1, so at most s vertices, and an s-clique exists by spacing s vertices at intervals k+1. If a missing edge has short circular arc d≤k, the long arc has length m−d≥s(k+1). Place s−1 interior vertices along that long arc at successive distances k+1 from the first endpoint. The remaining distance to the second endpoint is at least k+1. Every pair other than the two endpoints has both circular arcs of length at least k+1 (the gaps along the long arc suffice in one direction; the other arc includes the short gap and another long gap). Adding the missing edge thus creates K_{s+1}. These give (s,D)=(s,k(s−1)).

**Triangle modules with interval of orders.** For 0≤t≤floor((k−1)/3), set h=k+1−t and m=3k+2−t=3h+2t−1. The symmetric set S of residues modulo m is the interval [h,m−h] when t=0; otherwise it is
L ∪ C ∪ (−L), where L={h+2j:0≤j<t} and C=[h+2t,2h−1].
Its size is h, and 0 is excluded. It is sum-free: by symmetry a forbidden triple of representatives sums to m, after changing signs if necessary. When t=0, three representatives sum to ≥3h=m+1. When t>0, each must be ≤m−2h=h+2t−1, hence in L, impossible because m−3h=2t−1 is odd. Its double sum is the entire complement: for t=0 direct interval addition gives [0,h−1] and [2h,m−1]; for t>0 C−C gives 0,1 and C−(h+2j)=[2t−2j,h−1−2j] cover [2,h−1], since |C|=h−2t≥2. Each omitted lower residue x=h+2j+1 has m−x=h+(h+2(t−j−1)) in L+L, and symmetry supplies the upper omissions. The Cayley graph is triangle-free and every nonedge has a common neighbor. This is Agent 10's triangle module (s,D)=(2,k+t).

**Two additional deficit-five modules.** Let H_{13} be the circulant on 13 vertices whose edges have circular distance 1 or 5. It is 4-regular and has independence number 4. In a hypothetical independent 5-set the cyclic gaps are ≥2, sum to 13, and no gap is 5 or two consecutive gaps sum to 5. The three possible excess patterns over five gaps of 2 are one 5, one 4 and one 3, or three 3s. The first is forbidden; in the second the single 3 must neighbor a 2; in the third some 3 neighbors a 2. Thus all are impossible. The set {0,2,4,6} is independent. For edge {0,1}, deleting it permits the independent 5-set {0,1,3,7,10}; for edge {0,5}, deleting it permits {0,2,5,9,11}. Translation covers every edge. Its complement gives (s,D)=(4,7) at q=5.

Let H_{17} have circular distances 1 and 4. An independent 7-set would have gaps ≥2 with no consecutive 2s, thus at most three 2s and sum ≥3·2+4·3=18>17. The set {0,2,5,7,10,12} is independent. Deletion of edge {0,1} permits {0,1,3,6,9,12,15}, and deletion of {0,4} permits {0,2,4,7,9,12,14}. Thus its complement gives (s,D)=(6,13) at q=5. The two stated witnesses in each circulant have exactly one forbidden pair, verified directly by their differences.

**Deficit-seven module.** The Petersen graph (disjointness graph on 2-subsets of a 5-set) is triangle-free and 3-regular on 10 vertices. Two distinct intersecting 2-subsets have a common neighbor (the complement of their union). Hence (s,D)=(2,4) at q=7.

## Analytic coverage for R≥14

For q=3 circular modules and independent sets give each n in [2R+1,3R]. The reduction is any integer in [0,R−1].

For q=5 the circular modules give every even D in [0,2R−2]. The (4,7) gadget plus a circular module of capacity b+1 gives D=7+2b for 0≤b≤R−5, supplementing with independent sets. The (6,13) gadget plus a circular module of capacity R−6 gives D=2R−1. Together they cover every n in [3R+1,5R−6].

For q=7 every integer D in [6,3R−7] can be written D=4a+3b with 0≤a≤2, b≥0 (choose a by the residue modulo 3). The required capacity of a Petersen modules and a circular module of capacity b+1 is 2a+b+1=(D+2a)/3+1≤R. Fill with independent sets. This gives [4R+7,7R−6], overlapping or abutting the q=5 range whenever R≥12.

For q=2k+1, k≥4, put t_k=floor((k−1)/3), a_0=ceil((k−1)/t_k)≤5, A=floor(R/2). Joining a triangle modules, a_0≤a≤A, with R−2a independent modules yields every order in
[qR−a(k+t_k), qR−ak],
since the sum of a independent integer choices in [0,t_k] takes every value in [0,a t_k]. These intervals abut or overlap because a t_k≥k−1. Thus the whole interval [L_k,U_k]=[qR−A(k+t_k),qR−a_0 k] is attained.

For the first interval L_4−(7R−6)=2R+6−5A≤1 at R≥14. For consecutive intervals the gap is
L_{k+1}−U_k=2R+a_0 k−A(k+1+t_{k+1}).
For k=4,5,6 the expression is respectively 2R+12−6A, 2R+20−7A, and 2R+30−9A, each ≤1 for R≥14. For k≥7 it is ≤2R+5k−A(k+3)≤(5−A)k+A+2≤37−6A≤−5. Since U_k tends to infinity, these intervals with the earlier ones cover the entire range n≥2R. 

## Seven finite arithmetic cases (R=7,...,13)

For completeness we give a finite reproducible coverage certificate, not a graph-enumeration heuristic. Agent 10's original interval theorem covers all n≥N_R, where N_{2a}=29a and N_{2a+1}=37a+27: choose a triangle modules and b=R mod 2 independent modules of common q; put T=3+b and use k≥3T+1, 0≤t≤T. The interval of orders for fixed k is [(3a+2b)k+2a+b−aT,(3a+2b)k+2a+b]; successive intervals abut/overlap because aT+1≥3a+2b. Their first left endpoint is N_R.

For 1≤k≤floor(N_R/R)+1 enumerate only the proved module types above, with capacity at most R. Compute sets E_0={0}, E_s=⋃_{(w,d),w≤s}(d+E_{s−w}). This is an exact induction on the capacity, so qR−E_R consists of realizable orders. Add positive multiples of R from equal independent modules. Every multiple of any such base order is realizable by equal independent blowup. The complete finite certificate is:

| R | N_R | Orders in [2R,N_R) | Holes before blowup | Holes after blowup |
|--:|--:|--:|---|---|
|7|138|124|30,32,44,64,118|none|
|8|116|100|69,75|none|
|9|175|157|40,70|none|
|10|145|125|none|none|
|11|212|190|none|none|
|12|174|150|none|none|
|13|249|223|none|none|

Explicit factorizations for the nine holes are respectively 2·15, 2·16, 2·22, 4·16, 2·59; 3·23, 3·25; 2·20, 2·35. All smaller factors occur in the corresponding E_R base-order sets. The companion [Python certificate](../sims/sharp_existence_agent20.py) enumerates these sets and checks all 1069 orders, the stated hole table, and both circulant gadgets. Together with the analytic coverage this proves the theorem.

## Scope

The interval, blowup, and join operations are explicit constructions. Gerbner–Patkós–Tuza–Vizer already used the common-deficit principle (Claim 4.2 of arXiv:2012.11165v1) and the Petersen graph; no novelty claim is made for those individual ingredients or for circular graphs or the small circulants. The new claim is the exact universal threshold for r≥8 by the combination and coverage argument. Priority and independent review remain open; the small cases r≤7 are not claimed here.
