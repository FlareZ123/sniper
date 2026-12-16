# Arbitrary bases with a complete-graph factor: saturation, exact high-degree matching, equality exclusion

Agent26, 2026-12-01. Partial resolution of Bujtás et al., arXiv:2608.27669, OP1, extending beyond hypercube factors. All proofs below are self-contained apart from standard maximum matching facts. No original-problem count; independent review and scoped novelty pending.

Write M(G) for the maximum size of a partition into nonempty classes in which each vertex shares its color with at least ceil(d_G(v)/2) neighbors.

**Theorems.** For every finite simple G of order n and integer m>=1:
1. M(G square K_m)<=n, with equality iff Delta(G)<=m-1. Every color class of every valid product partition has at least m vertices. The exact extremizers are given in Section 1.
2. Let B={v : d_G(v)>=m}. If Delta(G)<=m+1, the best partition using whole vertical K_m fibers has exactly n-|B|+nu(G[B]) colors, where nu is maximum matching size. If G[B] is triangle-free, this is the unrestricted product optimum, so the exact product value is polynomial-time computable even for unbounded m.
3. For m>=3, if any nonisolated vertex has degree <=m-1, product equality M(G square K_m)=M(G)M(K_m) is impossible. More generally, if Delta(G)<=m+1, equality holds iff G is edgeless, without any triangle-free assumption. In particular every complete factor of order >=3 gives strict product inequality on any non-edgeless base of maximum degree at most four. Together with Agent25's subcubic prism equality classification, this completes all complete-graph factors against all subcubic bases.

The universal upper bound also recovers the classical two-complete-factor formula min(a,b) for K_a square K_b by symmetry and a whole-fiber construction. We do not claim that special formula as novel.

## 1. Minimum class volume and saturation

Fix an arbitrary feasible product partition. Write q_v=ceil((d_G(v)+m-1)/2). For a color class C, define its base support P={v : C meets {v} square K_m}, p=|P|, and vertical multiplicities s_v=|C intersect ({v} square K_m)|.

If p=1, say P={v}, then C contains no same-color horizontal edge. Its size must satisfy s_v>=q_v+1. If any other color D occurs on this fiber, the number of copies of v of color D is at least q_v+1-d_G(v), since at most d_G(v) horizontal neighbors can have that color. The two counts sum to at least
    2q_v+2-d_G(v) >= m+1,
impossible within an m-vertex fiber. Consequently a single-support color is the entire fiber, of size m, and requires d_G(v)<=m-1.

If p>=2, any vertex of C over v has at most s_v-1 vertical and min(d_G(v),p-1) horizontal neighbors in C. Therefore
    s_v >= ceil((d_G(v)+m-1)/2)+1-min(d_G(v),p-1)
        >= ceil((m-p+2)/2).
The latter lower bound follows by minimizing the first expression over nonnegative d_G(v): it is nonincreasing up to p-1 and nondecreasing thereafter. If p>=m then |C|>=p>=m. If 2<=p<=m, the bound gives
    |C| >= p ceil((m-p+2)/2)
        >= m+(p-2)(m-p)/2 >= m.
This proves the universal class volume lower bound and hence the upper bound n on the number of classes.

The exact size-m possibilities are as follows for m>=2:
* p=1: a full fiber, necessarily d_G(v)<=m-1.
* p=2, m even: both base vertices have degree one and are adjacent, hence form a K2 component of G. Indeed equality in the multiplicity bound requires s_v=m/2 and d_G(v)=1 at each endpoint (at d=0 or d>=2 the bound is at least m/2+1). Every vertex of C must then use its horizontal neighbor, so the two multiplicity sets of layers coincide. The class is K2 square T for a half-set T of the layers.
* p=m: each multiplicity is one. The majority condition requires d_G(v)>=m-1 (all same-color neighbors horizontal) and d_G(v)<=m-1 (there are only m-1 other vertices in the class). All possible horizontal neighbors are therefore present, in the same layer. The base support is an entire K_m component, and the class is one horizontal K_m layer.

No other p is possible because (p-2)(m-p)>0 for 2<p<m; p=2 with m odd has strict integer rounding. The last two descriptions coincide where m=2.

If the product has n colors, all its classes have size m. Each of the listed possibilities uses only vertices of base degree <=m-1, so Delta(G)<=m-1. Conversely if this degree bound holds, every full vertical fiber is valid (m-1>=q_v), giving n colors. For m=1, n colors are possible exactly when G is edgeless, so the same criterion holds. On components other than K_m or K2 (even m), every n-color partition must consist of full vertical fibers. On a K_m component, if any full fiber is used, no horizontal full layer can be used, and conversely; hence all fibers or all layers. On a K2 component with even m, either two full fibers or a complementary pair of half-layer classes as above. These characterize all saturation partitions.

## 2. Exact formula from matching when Delta<=m+1

Let B={v:d_G(v)>=m}, and L=V(G) minus B. A full-fiber block S square K_m is valid iff each v in S has horizontal internal degree at least
    rho(v)=max(0,ceil((d_G(v)-m+1)/2)).
If Delta<=m+1, rho=0 on L and rho=1 on B.

For any partition of the base satisfying these thresholds, charge each block with a low vertex to one such vertex, and every all-high block to an edge in G[B]. These charges are disjoint, giving at most |L|+nu(G[B]) blocks. Conversely take a maximum matching of G[B] and singleton low vertices as initial blocks. Unmatched high vertices form an independent set and have positive ambient degree, so each has a neighbor either low or matched high. Attach it to one such block. Every high vertex then has an internal neighbor, and low vertices have no requirement. This realizes exactly |L|+nu(G[B]) blocks, giving the asserted best whole-fiber partition and a lower bound for arbitrary partitions.

We now prove the upper bound if G[B] is triangle-free. Elementary lemma: any nonempty triangle-free graph H with minimum degree a>=1 has a matching of size at least a. Indeed the neighborhoods of two adjacent vertices are disjoint, so |V(H)|>=2a. If a maximum matching had fewer than a edges there would be an unmatched vertex u. Its neighbors are all matched; at most one endpoint of each matched edge can be adjacent to u, by triangle-freeness. Thus d_H(u)<a, contradiction.

In a product partition, for each occupied layer h of a color C charge its horizontal intersection by
    w(C,h) = |L intersect C_h| + nu(G[B intersect C_h]),
where C_h is the set of base vertices of that color in the layer. The sum of charges across a fixed layer is at most |L|+nu(G[B]): low sets partition L, and the maximum matchings inside disjoint high sets form a matching of G[B].

We claim every color C has total charge at least m. If C uses no high vertex, its charge is its size, already at least m by Section 1. Otherwise let t be the number of occupied layers and choose one containing a high vertex. For high vertices q_v=m (because d_G(v) is m or m+1). There are at most t-1 same-color vertical neighbors, so each high vertex in the chosen layer has horizontal internal degree at least a=m-t+1. If there are l>=a low vertices in that intersection, its charge is at least a. Otherwise the induced high subgraph has minimum degree at least a-l>=1, so the triangle-free lemma gives charge at least l+(a-l)=a. Every other occupied layer has charge at least one: if it contains a low vertex this is immediate; otherwise it consists of high vertices of horizontal minimum degree at least a>=1 and contains an edge. Thus total charge is at least a+(t-1)=m. Summing over all colors and all m layers gives the upper bound |L|+nu(G[B]), as required.

Notably the base itself need not be triangle-free: triangles involving low vertices cause no problem. The theorem includes m=1, Delta<=2 and m=2, Delta<=3 as boundary cases. It subsumes the triangle-free subcubic prism matching formula in Agent25 and extends it to all complete factors m>=Delta-1 with triangle-free high-degree induced graph.

## 3. Exact equality exclusion for m>=3 and near-dominant complete factors

M(K_m)=1 for all m>=1 (two classes would require two sets each of size >=ceil((m-1)/2)+1>m/2), so product equality here is simply M(G square K_m)=M(G).

For any m>=3, the full-fiber threshold rho(v) is at most ceil(d_G(v)/2)-1 at each nonisolated vertex, and is zero at isolated vertices. Suppose some vertex v has 1<=d_G(v)<=m-1. In an optimal strong partition of G, v lies in a nonsingleton block S. Split off v as a singleton and retain S minus v. The singleton has rho(v)=0, and every remaining vertex loses at most one internal neighbor, so the partition satisfies rho. Giving each new block its whole K_m fiber produces at least M(G)+1 colors. Thus a nontrivial component with equality must have minimum degree at least m.

For the stronger exclusion when Delta<=m+1, use the lower bound P=|L|+nu(G[B]) of Section 2, even if G[B] has triangles. Ignore isolated components (they contribute exactly one to both quantities), and take an optimal strong partition of all nontrivial components. Each block has at least two vertices. If a block contains at least two low vertices, charge two low vertices. If it contains exactly one low vertex, it also contains a high vertex; every high vertex has strong internal degree at least ceil(m/2)>=2, so there is an edge between high vertices in that block. Charge the low vertex and the edge, again giving two. In an all-high block the minimum internal degree is at least two. Such a graph has either a matching of size two, or is a triangle: if all edges meet, the graph is a star or triangle (and the star has degree-one vertices). Charge two edges in the former case, one edge in the latter.

All charges are disjoint, so P>=M(G), strictly if any nontrivial block is not an all-high triangle. If all nontrivial blocks are all-high triangles, each has some edge to another block, because all its vertices have degree >=m>=3. Choose matching edges in those two triangles leaving the endpoints of such a cross edge exposed, then add the cross edge, and use one internal edge in each other triangle. This shows nu(G[B]) exceeds the number of triangle blocks, again giving P>M(G). Thus every non-edgeless base is strict. If G is edgeless, both factors' equality is immediate.

If G[B] is triangle-free, no all-high triangle exception exists; the same charging proves P>=2M(G_noniso)+i(G), where i(G) is the isolated-vertex count. In this case P is the exact product optimum by Section 2.

This excludes every m>=3 for bases of maximum degree <=4 (since Delta<=m+1); for all subcubic bases it combines with Agent25's exact prism criterion to cover every complete factor. For arbitrary Delta the theorem leaves only complete factor orders 2<=m<=Delta-2 on non-edgeless graphs, and for m>=3 each nontrivial component must have minimum degree >=m for equality.

## 4. Replay and limitations

complete-factor-agent26.py independently enumerates all feasible color subsets on the actual Cartesian product and then exact set partitions, without using the layer-reduction or matching formula. On 157 small product instances, it checks the universal bound and saturation equivalence, 61 high-induced-triangle-free exact matching cases, 42 near-dominant strict-inequality cases, and all applicable low-degree witnesses. Across 95,717 feasible subsets, it verifies all 15 mixed-support minimum-volume possibilities and rules out complements for all 102 partial pure-fiber alliances. All passed.

This theorem is a complete exact result on the stated slices, not a solution of unrestricted OP1. The original source abstract explicitly gives the K_a square K_b formula; that formula is prior work. Scoped search and the v2 abstract (Bujtás, Dettlaff, Furmańczyk, Laskowska, Tuza, September 2026) did not establish the above arbitrary-base theorem as prior art, but full v2 text is currently not retrievable; priority and independent review remain pending.
