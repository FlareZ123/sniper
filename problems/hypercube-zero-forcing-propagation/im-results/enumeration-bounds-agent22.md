# Constructive enumeration bounds (Agent22)

Companions to Brimkov–Cameron–Grubbs [arXiv:2507.10826v1](https://arxiv.org/pdf/2507.10826v1), p.17: complete enumeration of minimum zero forcing sets and characterization or bounds for minimal forts. Author-level partial results, not exact enumerations, no solved-count increment. Bounded prior-art search found the source and related zero forcing/reconfiguration/bitrade work, but not these constructions; independent priority and mathematical review pending.

## Minimum zero forcing sets

Let M_d count labeled minimum zero forcing sets of Q_d. For d>=6,

M_d >= 2818207531008^(2^(d-6)) > 2^(.646*2^d).

For d>=14, M_d > 2^(.688*2^d). A trivial upper bound sharpened by the parity theorem is binom(2^(d-1),2^(d-2))^2. The inequivalent-set count is at least the labeled lower bound divided by 2^d d!.

Proof. Identify Q_k vertices with subsets of [k]. For 0<=r<k, call a family F_r of (r+1)-subsets peelable if repeatedly removing a member that contains an r-subset occurring in exactly one remaining member eventually empties F_r. Choose families of size binom(k-1,r). They exist: all (r+1)-subsets containing a fixed element peel using the r-subsets obtained by deleting that element. Let T(k,r) count these families of the designated size.

Take independently chosen F_r for all r. Their union is the initial white set, size sum_r binom(k-1,r)=2^(k-1); the empty subset is blue. Induct on levels r: after levels <=r are blue, a peelable step deletes a white (r+1)-set A by a blue r-set B contained in A and in no other still-white (r+1)-set. All smaller neighbors of B are blue, so B has precisely one white neighbor and forces A. Complete peeling to color level r+1. The signed-matrix lower bound in the original manuscript proves minimality.

This works independently across each Q_k fiber of Q_d=Q_k square Q_(d-k), because all level-r vertices are blue in EVERY fiber before level r+1 is processed. Extra-coordinate neighbors of any forcing source are therefore blue. One may perform fiber-specific peeling orders serially; legal chronological forcing implies maximal parallel forcing succeeds. Thus arbitrary independent choices in each fiber give distinct minimum sets, and

M_d >= (prod_{r=0}^{k-1} T(k,r))^(2^(d-k)).

Exact k=6 counts T(6,r), r=0,...,5: 6,1296,46608,1296,6,1. The [small independent enumeration](../sims/check_cube_enumeration22.py) visits every family of the designated size and peels it by the literal rule. For r=2 it tests binom(20,10)=184756 families. Product = 2818207531008, with base-2 logarithm divided by 64 approximately .64621742177.

## Analytic recurrence

For k>=3, T(k,0)=T(k,k-2)=k and T(k,k-1)=1. For k>=4, T(k,1)=T(k,k-3)=k^(k-2).

For r=1, peeling is deletion of a graph edge incident to a degree-one vertex. A graph with k-1 edges is peelable iff it is a spanning tree, counted by Cayley's formula (Pruefer sequences). For r=k-3, identify each (k-2)-set with the complementary pair. The omitted pairs form a graph with k-1 edges. An (k-3)-face corresponds to a triple; it occurs in exactly one remaining member iff exactly one pair of the triple is selected and the other two are omitted. Removing that member adds the third pair to the omitted graph. This is closure under completing length-two paths, making each connected component a clique. It empties the selected family iff the initial omitted graph is connected, i.e. a tree.

For 1<=r<=k-2, T(k,r)>=T(k-1,r)T(k-1,r-1). Fix apex k; choose independent peelable families A of (r+1)-sets and B of r-sets on [k-1], sizes binom(k-2,r) and binom(k-2,r-1). Combine A with {b union {k}: b in B}. First peel cone facets using faces containing k, which never occur in A; then peel A. Size and injectivity follow from Pascal's identity and the apex-containing versus apex-free split.

Define certified integer lower values L(6,r)=T(6,r) from the small census; for k>=7 use the explicit end values above for r=0,1,k-3,k-2,k-1, and L(k,r)=L(k-1,r)L(k-1,r-1) otherwise. Then L<=T by induction. At k=9, product L(9,r)>2^(.68*512); at k=14, product L(14,r)>2^(.688*16384). Strict comparisons are verified by integer arithmetic in the checker (raise to 25 or 125 respectively). Fiber lifting gives the uniform bound for all d>=14. Decimal constants are rounded DOWN; no floating-point estimate is used in their proof.

## Minimal forts: connected-subset injection

Let f_d count labeled inclusion-minimal nonempty forts. For d>=4 put m=floor((d-2)/2), l=d-2m (thus l=2 or 3). Then

f_d >= number of nonempty connected vertex subsets of Q_m >= 2^(2^(m-1)).

Proof. Encode Q_m into the even parity class of Q_(2m) by duplicating each bit (pairs 00 or 11). Let C be the image of any nonempty connected subset of Q_m. For each odd-parity base vertex u, let h(u)=number of neighbors in C. If h(u)>0, exactly one coordinate pair of u is broken; the two possible code neighbors are obtained by fixing that pair to 00 or 11. Thus h(u)<=2. Those with h=2 link centers corresponding exactly to edges of the connected input subset.

In Q_d=Q_(2m) square Q_l define F as the union of (u,0) for base u with h(u)=1, and (c,e_i) for every c in C and i in [l], where e_i is an external unit vector.

All elements of F have odd full parity; outside vertices of odd parity have no neighbors in F. Check each even-parity outside vertex (v,z), according to weight of external z:
* weight 0, v even: if v is in C, it has l>=2 external neighbors in F. If v is not in C, the number of base neighbors u with h(u)=1 is even: over F2, h is the base adjacency applied to 1_C, and base adjacency squares to 2m I=0 (each distance-two walk occurs twice). Thus no singleton.
* weight 1, v odd: its F neighbors consist of h(v) centers with the same external unit vector plus (v,0) if h(v)=1. Count 0 or 2.
* weight 2, v even: its F neighbors are the two corresponding external-unit vertices over v if v is in C, and none otherwise.
* higher external weight: zero neighbors in F.

Therefore F is a fort. To show minimality, form a graph on F linking the two F-neighbors of every outside vertex that has exactly two. Each link must be respected by every subfort F' contained in F: either both endpoints belong to F' or neither, otherwise that outside vertex has exactly one neighbor in F'. Links at external weight 2 connect all external-unit vertices of a fixed center. Links at external weight 1 with h=2 connect neighboring centers (at a fixed external coordinate). Since the input subset is connected, all external-unit vertices belong to one link component. The h=1 links at weight 1 attach every remaining (u,0) to that component. Thus the link graph is connected, and any nonempty subfort equals F. Injection holds because C can be recovered exactly by inspecting the e_1 layer.

Every subset of one facet of Q_m, adjoined to the full opposite facet, is connected: each chosen vertex has its unique matching neighbor in the full facet, which is connected. This gives 2^(2^(m-1)) distinct inputs. (For m=1, a facet is a single vertex.) The checker independently tests the construction and connected two-neighbor witnesses for every connected input with m=1,2,3 and l=2,3.

This is a nontrivial asymptotic lower bound for the fort enumeration question; it does not give a tight upper bound or characterize all minimal forts.

## Exact time-one classification

Q_d has exactly 2d minimum sets of propagation time one. Each of the 2^(d-1) initial blue vertices must force a distinct white vertex, so every vertex has exactly one neighbor across the initial cut (for white vertices use the bijection of sources and targets; a white could have other blue neighbors only if those sources have two cross edges, impossible since all sources force). Thus the cut is a perfect matching. If an edge of coordinate j crosses the cut, every square containing that edge has an even number of cut edges; the two adjacent edges cannot cross because of matching, so the opposite j-edge crosses. Propagating through squares in every other coordinate gives every edge of coordinate j. No other cut edge is possible. Hence the cut consists of one coordinate class, and the blue set is either facet. Conversely every facet forces in one round. This elementary classification is not asserted novel without review.
