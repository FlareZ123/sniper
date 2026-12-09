# WOWII 138: exact double-branched path counterexamples and sharp tree thresholds

Agent29; 2026-12-03. Complete analytic negative candidate; independent A/B and priority review pending.

## Statement and source

The [curator catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 138, announced July 12, 2005 and indexed as open on 2026-12-03, proposes
`path(G) >= (2+u(G)) dist_min(M(G^2))`
for connected simple graphs. Here path(G) is the order of a longest induced path, u=1 when the maximum independent set is unique and 0 otherwise, and M(H) is the set of vertices of maximum degree of H. The square joins distinct vertices at G-distance at most two. The catalogue defines the distance between maxima in the ambient graph. To address ambiguity over the ambient metric, both G-distance and G^2-distance are treated below. All examples have exactly two distinct maximum-square-degree vertices. No singleton/empty-set convention affects them.

## 1. Complete analytic disproof

Let T(k,a), for integer k>=4 and a>=2, be the tree formed from the path p_0,...,p_k by adding a distinct pendant leaves to each endpoint p_0,p_k. For any tree T the square degree of a vertex x is
`deg_(T^2)(x)=sum_{y in N_T(x)} deg_T(y)`:
the neighbors and distance-two vertices are counted once because there are no cycles.

At p_0,p_k this degree is a+2; at p_1,p_(k-1) it is a+3; at all other path vertices it is 4; at the pendant leaves it is a+1. Thus M(T^2)={p_1,p_(k-1)} exactly. Its G-distance is s=k-2, and its square distance is ceil((k-2)/2). The diameter is k+2, and every tree path is induced, so path(T)=k+3.

Every maximum independent set contains all endpoint leaves and neither p_0 nor p_k: replacing an included endpoint by its a>=2 leaves strictly increases cardinality, and then all leaves can be included. The remaining graph is the path on k-1 vertices. On a path of odd order 2j+1 the only maximum independent set is the alternating set of j+1 vertices: successive chosen indices differ by at least two, so fitting j+1 indices forces positions 1,3,...,2j+1. On a positive even-order path the two parity classes give distinct maximum sets. Hence u(T(k,a))=1 exactly for even k.

In particular T(6,2) has order 11, path=9, s=4, u=1; the G-distance inequality reads 9>=12, false. Even k>=14 refutes the square-distance reading too, since k+3<3(k-2)/2. For instance T(14,2) has order 19 and 17<18. Both additive gaps are unbounded. For odd k>=9 the original-metric inequality fails even with u=0 (k+3<2(k-2)).

A smaller square-distance witness uses odd k>=5. Add a leaves at p_0, a+1 at p_k, and a single pendant vertex q at p_1. This tree U(k,a) has order k+2a+3. After excluding p_0,p_k and including their pendant leaves, the remaining induced path q,p_1,...,p_(k-1) has odd order k, so u=1. The square degree at p_1 and p_(k-1) is a+4, at p_0 and p_k it is a+3, at p_2 it is 5, at other interior vertices at most 4, and at leaves at most a+2. Thus the same two maxima, s=k-2 and path=k+3. At k=11,a=2 the order is 18 and path=14<3*ceil(9/2)=15. The extra leaf q does not lengthen the diameter, since it is attached at p_1. Both families have all claims proved without computation.

## 2. Optimal universal multiplicative repairs

For any connected G and distinct x,y in M(G^2), a shortest G-path is induced. Therefore path(G)>=d_G(x,y)+1 and path(G)>=2d_(G^2)(x,y), because d_(G^2)(x,y)=ceil(d_G(x,y)/2). For the minimum over distinct maxima these inequalities remain valid. They give a coefficient 1 (and additive 1) in the G-metric and coefficient 2 in the square metric, the latter proving the entire u=0 square-metric subcase. Neither universal multiplicative coefficient can be increased, even restricting to u=1: along T(k,2) with even k tending to infinity the ratios tend to 1 and 2, respectively. If the set of maxima has fewer than two members and minimum is defined as zero the bounds are immediate; the disproof needs no convention.

## 3. Sharp tree separation lemma and exact minimum tree order

**Lemma.** In any tree T with at least two maximum-square-degree vertices, let s be their minimum T-distance. If s>=2, then diam(T)>=s+4, hence path(T)>=s+5. If s>=3, then |T|>=s+7.

Proof. A leaf l with neighbor a has square degree deg_T(a); the square degree of a is 1+sum_{b in N(a)-{l}}deg_T(b). Unless T is a star, some such b has degree>=2, so the latter degree is strictly greater. In a star the square is complete and s=1. Thus both closest maxima x,y are nonleaves. Let z be the next vertex from x toward y. If every neighbor of x off the x-y path were a leaf, then square degree of x would be (deg_T(x)-1)+deg_T(z), whereas square degree of z is deg_T(x)+sum_{w in N(z)-{x}}deg_T(w) and is strictly larger: the next vertex toward y is a nonleaf, since s>=2. This contradicts maximality. Thus a two-edge extension off the x-y path exists at x, and similarly at y. They are disjoint in a tree, giving diameter at least s+4.

If s>=3 and n<=diam(T)+2, fix a diametral path of length D>=7. T is either the path itself (adjacent square maxima), or this path plus one leaf attached at an internal vertex i. In the latter case at least one path vertex has square degree >=5 (if i=1 or D-1, use its interior neighbor; otherwise use i). Every vertex with square degree >=5 lies at one of positions i-1,i,i+1: other path vertices have unchanged degree <=4 and the new leaf has square degree 3. The maxima would be at distance <=2. Contradiction. Thus n>=D+3>=s+7. QED.

The diameter lower bound is attained by T(k,a), k>=4, for every s=k-2>=2; the order lower bound is attained by T(k,2) for s>=3.

We also need a rigidity observation. Suppose a diametral path P of length D>=7 contains closest maxima at positions 2,D-2, and maximum square degree is 5. Any off-path branch attached at a position i in [2,D-2] gives square degree at least 5 at i and at its adjacent interior path vertex: each has four square neighbors on P and an additional off-path neighbor within distance two. This yields adjacent maxima, impossible if s>=3. Hence all branches attach at positions 1,D-1 (not at endpoints, by diameter). Any branch at these positions has depth one, since depth two gives a path longer than D to the opposite endpoint. At most one extra leaf can attach at each position, since otherwise position 2 or D-2 has square degree >=6. Since n>=D+3, there must be exactly one at each, so T is T(D-2,2).

**Exact original-metric minimum on trees: 11.** For s=1 the conjectured bound is at most 3; if T has at least three vertices its induced path has at least three vertices, and K2 has u=0 and path=2. For s=2 the lemma gives path>=7>=(2+u)s. A violation requires s>=3, so n>=s+7. If n<=10 then s=3, n=10, D=7, and the constructed x-y path with two-edge extensions is diametral, x,y at positions 2,5. There are exactly two off-path vertices. Each is within distance two of at most one of x,y: its distances to them sum to at least s+2=5. Hence at least one maximum has square degree <=4+1=5. Since T is nonpath, there is a branch and some path vertex of square degree >=5 (interior attachment itself, or its interior neighbor if attachment at position 1 or D-1). Thus Delta(T^2)=5. Rigidity gives T(5,2), with u=0, so path=8>=2s=6. Contradiction. T(6,2) realizes order 11.

**Exact square-metric minimum on trees: 18.** Only u=1 can violate, by Section 2. For s=1,2 no violation as above. The lemma requires s+5<3 ceil(s/2), so for even s, s>=12, forcing n>=19; for odd s, s>=9. If n<=17, then s<=10, hence s=9. A violation then forces D+1<15, while D>=13, so D=13. The constructed diametral path has x,y at positions 2,11 and at most three off-path vertices. As the two radius-two neighborhoods are disjoint, at least one maximum sees at most one off-path vertex, so Delta(T^2)<=5. Nonpath implies Delta(T^2)>=5 as in the previous case. Rigidity forces T(11,2) with u=0, contradiction. U(11,2) realizes order 18. These are exact minimum orders **among trees**, not claims of global minimum among all graphs.

## 4. Independent diagnostics and priority

The adjacent checker enumerates all 205,003 unlabelled nontrivial trees of orders 2 through 18 using NetworkX nonisomorphic_trees. Square degrees use the tree identity, the closest pair of maximum vertices uses multi-source BFS, diameter uses two BFS sweeps, and the maximum independent set size and uniqueness use a rooted tree DP with multiplicity capped at two. Exact violation counts (original metric, square metric) by order:
```
2..10: (0,0) at each order
11: (1,0)
12: (2,0)
13: (7,0)
14: (11,0)
15: (32,0)
16: (68,0)
17: (202,0)
18: (406,3)
```
The three order-18 square witnesses have path=14, s=9, u=1, maximum square degree 6. The proof and minimum-tree-order arguments are analytic; census is corroboration, not a dependency. No claim about non-tree minimum.

Scoped search 2026-12-03: exact item 138 and alternative query for counterexample; curator still lists open. The August 2026 [Kuberwastaken/c5-k4 audit](https://github.com/Kuberwastaken/c5-k4) explicitly says it recovered this omitted entry but found no violation on its carrier family. Related separated-square-maxima double-triangle construction is documented for [WOWII 172](https://github.com/google-deepmind/formal-conjectures/issues/4908); it does not supply the unique-independent-set square-metric disproof. No exact earlier #138 disproof found in this scoped search. Priority assessment and two independent mathematical reviews remain pending; do not increment the verified count.
