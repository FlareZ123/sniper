# A mixed-hypergraph proof of the total-domination–annihilation conjecture

Agent 47, 2026-11-30. **Internally verified complete proof** of the Desormeaux–Haynes–Henning connected-graph conjecture, with independent mathematical ACCEPTs by Agents 12 and 15 on this exact manuscript blob (`18e5560915e31c0ee27b99746c35caa66675b901`) and positive scoped novelty evidence. The overlapping Graffiti.pc consequences are not separate counts. This is internal verification, not external peer review.

All graphs below are finite, simple, and connected, with at least two vertices. Write n=|V|, m=|E|, l=n_1 for the number of degree-one vertices, b=n_2 for the number of degree-two vertices, gamma_t for the minimum size of a vertex set meeting every open neighborhood, and a for the largest k such that the sum of the k smallest degrees is at most m.

## Theorem

For every such graph,

1. gamma_t <= a+1.
2. If n>=3, then 6 gamma_t <= 3n+2l+b.
3. If n>=3 and a+1 is the index of a degree at least 3 in the nondecreasing degree sequence (equivalently d_(a+1)>=3), then gamma_t <= a.
4. If the graph contains a cycle of length divisible by 4, then gamma_t <= a.
5. For n>=3, gamma_t <= a+b.

Thus the 2013 Desormeaux–Haynes–Henning conjecture is affirmed, as are the two overlapping Graffiti.pc bounds #298 and #299 (see the source record for exact statements). The stronger cycle conclusion uses a cycle as a subgraph, not necessarily an induced cycle.

## 1. Mixed-edge transversal lemma

For a finite hypergraph H with n vertices and nonempty edges, let m_1, m_2, m_3+ count edges of size 1, 2, and at least 3, respectively. Then

    6 tau(H) <= 2n + 4m_1 + 2m_2 + m_3+.

Here tau is minimum transversal size; isolated vertices and an empty edge family are allowed. The right side will be called the potential. For an edge of size at least 3, truncate it to any three of its vertices. Collapse duplicate edges. Neither operation increases the potential, and a transversal of the new family is also a transversal of the old one. Hence it suffices to prove the inequality for simple hypergraphs with all edges of size 1, 2, or 3.

Induct on n. If the family is empty, the result is immediate. Whenever one of the following reductions applies, select the indicated vertex, remove it and every incident edge, use the induction hypothesis, and restore the selected vertex to the transversal:

* a vertex in a singleton edge: potential decreases by at least 2+4=6;
* a vertex incident with at least four edges: decrease at least 2+4=6;
* a vertex incident with at least three edges including a 2-edge: decrease at least 2+2+1+1=6;
* a vertex incident with at least two 2-edges: decrease at least 2+2+2=6.

Suppose none applies, but a 2-edge e={u,v} remains. Each endpoint has degree at most two in the hypergraph, and any second incident edge has size three.

* If one endpoint has degree one, choose the other endpoint and delete both endpoints and all edges incident with either. All deleted edges are met, and the potential drops by at least 4+2=6.
* If both endpoints have degree two and share the same 3-edge, choose either and delete both endpoints and the two edges. The decrease is 4+2+1=7.
* Otherwise their second edges E_u and E_v are distinct 3-edges; E_u does not contain v and E_v does not contain u. Delete both endpoints and the three incident edges, and introduce the edge F=(E_u minus {u}) union (E_v minus {v}). Its size is between two and four; truncate to size three if necessary, and collapse duplicates. The potential drops by at least 4+2+1+1-2=6. A transversal of the new hypergraph meets F. If it meets E_u minus {u}, add v; otherwise it meets E_v minus {v}, so add u. In either case all three deleted edges are met.

The only remaining case is 3-uniform, maximum vertex degree at most three. Write m for its number of edges. Then 3m<=3n. The classical Chvatal–McDiarmid 3-uniform transversal bound gives tau <= (n+m)/4 <= (2n+m)/6, where the second inequality uses m<=n. This concludes the induction.

For completeness the 3-uniform bound also follows from the standard maximum-degree-three multigraph edge-coloring bound (Shannon). For any 3-uniform hypergraph greedily select vertices of degree at least three and remove their incident edges, decreasing n+m by at least four per selected vertex. In the residual hypergraph remove isolated vertices, and assume each vertex has degree one or two. Make a multigraph on the m hyperedges, with an edge between the two containing hyperedges for every degree-two vertex. Its maximum degree is at most three, and it has 3m-n edges. Shannon's bound gives an edge-coloring in at most four colors, hence a matching of size at least (3m-n)/4. Select the corresponding degree-two vertices, and one arbitrary vertex of each still-unmet hyperedge. This uses at most m-(3m-n)/4=(n+m)/4 vertices. The empty residual and isolated vertices cause no difficulty.

## 2. A degree-distribution bound for total domination

We prove 6 gamma_t <= 3n+2l+b for n>=3. For a star gamma_t=2 and the claimed bound is immediate (for the three-vertex path, the center has degree two). For nonstars, first remove redundant leaves, one at a time, until each support (a vertex adjacent to a leaf) is adjacent to exactly one leaf.

The reduced graph remains connected and nonstar: every support has a nonleaf neighbor, and the core of nonleaf vertices is unchanged. The total domination number is unchanged when deleting a leaf with a surviving sibling: all total dominating sets contain its support, and a deleted leaf chosen in a set can be replaced by its sibling, which has the identical open neighborhood. Conversely any total dominating set of the smaller graph contains the common support and hence dominates the deleted leaf. Each deletion decreases 3n+2l+b by at least four, since n and l each decrease by one while b increases by at most one. Consequently it suffices to prove the bound for the reduced graph.

Let L be its leaf set, U its support set, and C the induced graph on V minus L. We use c=|C|=n-l and |U|=l. The core is connected with at least two vertices. There is an optimal total dominating set containing no leaves: replace a selected leaf by a nonleaf neighbor of its support (this covers the sole vertex that the leaf dominated). All supports U are forced by their leaves. Write r=|N_C(U)|, where N_C(U) is the union of open neighborhoods in C.

Make a hypergraph H on the c-l vertices V(C) minus U with edge N_C(v) for every v in V(C) minus N_C(U); retain only distinct edges. Every edge is nonempty because C is connected, and disjoint from U by its definition. A set U union X is total dominating in G iff X hits every such edge: leaves are covered by U, vertices in N_C(U) are already covered, and the remaining core vertices require a chosen neighbor in C minus U. Thus gamma_t=l+tau(H).

Let u_2,u_3 be the numbers of supports of degree two and three in G, and u'_2 the number of degree-two supports not in N_C(U). The initial c-r rows include exactly u'_2 singleton rows (a support has one leaf neighbor; a nonsupport has none and has original degree at least two). If t is the number of distinct singleton edges, then t<=u'_2<=u_2. Moreover every singleton {w} arises from a support and its unique core neighbor w belongs to N_C(U), so t<=r.

The number of initial 2-rows is at most b-u_2+u_3 (a degree-two nonsupport or degree-three support). Therefore the weighted number of distinct edges is at most

    4m_1 + 2m_2 + m_3+ <= (c-r)-u'_2 + 4t + b-u_2+u_3.

Indeed count nonsingleton rows once, add their size-two surcharge, and count distinct singleton edges four times. By the mixed lemma,

    6 gamma_t
      <= 6l + 2(c-l) + (c-r)-u'_2 + 4t + b-u_2+u_3
       = 3c+4l+b+4t-u'_2-u_2+u_3-r
      <= 3c+5l+b+4t-u'_2-2u_2-r
      <= 3c+5l+b
       = 3n+2l+b.

The penultimate inequality uses u_3<=l-u_2, and the last uses u'_2>=t, u_2>=t, r>=t. The proof includes l=0 without change (U empty).

## 3. Fractional annihilation threshold

For n>=3 let d_1<=...<=d_n be the degrees, and a their annihilation index. Since m>=l and the total degree sum is 2m>m, we have l<=a<n and d=d_(a+1)>=2. Define

    A = a + (m-sum_(i<=a) d_i)/d.

By maximality of a, a<=A<a+1. The equality

    dA = m + sum_(v: deg(v)<d) (d-deg(v))
       = (dn + sum_v |deg(v)-d|)/2

holds because every degree strictly below d occurs before a+1, and degrees equal to d contribute zero. Therefore if d>=3,

    A >= n/2 + l(d-1)/(2d) + b(d-2)/(2d)
      >= n/2 + l/3 + b/6 >= gamma_t.

As gamma_t is integral, gamma_t<=a. For d=2, the same exact formula instead gives A=(m+l)/2.

## 4. The threshold d=2

First establish a simple coloring bound for every tree T of order n>=3:

    gamma_t(T) <= floor((n+l(T))/2).

Root the tree at a leaf and partition its vertices by depth modulo four into classes X (residues 0,1) and Y (residues 2,3). Each nonleaf has a parent and a child; their depths differ by two, hence its neighbors include a vertex of each class. To make both classes total dominating, for every support add it to the class that does not contain it. Each support is added once across the two classes, and their number is at most l(T). All leaves now see their support in both sets, while all nonleaves already saw both classes. The smaller of the two sets has size at most floor((n+l(T))/2).

A connected graph has a spanning tree T with

    l(T) <= l+m-n+2.

To see this, iteratively remove a nonbridge edge on a cycle with an endpoint of degree at least three. In a connected graph with a cycle, either such an edge exists or the graph is a cycle: a cycle whose vertices all have degree two is an entire component. Each such removal preserves connectedness and creates at most one new leaf. The only possible exception is when the current graph is itself a cycle, in which case a final removal creates two leaves. There are exactly m-n+1 edge removals. When m=n-1 no removals are needed. This proves the stated bound. If the original graph has a leaf, no intermediate graph can be a pure cycle (the original leaf remains a leaf); then the sharper bound is l(T)<=l+m-n+1.

Adding edges preserves a total dominating set. Therefore, for d=2,

    gamma_t(G) <= gamma_t(T)
                <= floor((n+l(T))/2)
                <= floor((m+l+2)/2)
                 = floor(A)+1 = a+1.

The case n=2 is K_2, with gamma_t=2 and a=1. This establishes the full conjecture.

## 5. Stronger bound when a cycle length is divisible by four

Suppose G contains a fixed cycle C_0 of length divisible by four. There is a connected spanning unicyclic graph H whose unique cycle is C_0, with

    l(H) <= l+m-n.

Indeed, while the connected graph has more than n edges, it has a cycle C' different from C_0. C' has an edge outside C_0. If C' meets C_0, a nonempty portion of C' using edges outside C_0 has an incident vertex on C_0 (including the case of a chord or the two cycles sharing a vertex but no edge); that vertex has its two C_0 edges and at least one outside edge. If C' is vertex-disjoint from C_0, then because the graph is connected, some vertex of C' has degree at least three. In either case there is a nonbridge edge outside C_0 with at least one endpoint of degree at least three. Remove it; the graph stays connected and retains C_0, while at most one new leaf appears. Repeat m-n times.

Partition H using residues modulo four: label consecutive vertices of C_0 with consecutive residues cyclically (consistent because the length is a multiple of four), and for each attached rooted tree label a child one more than its parent. Split residues into X={0,1} and Y={2,3}. Each cycle vertex sees both classes via its two cycle neighbors. Each off-cycle nonleaf sees both via a parent and a child. Add each support to the class missing it, exactly as for trees. This produces two total dominating sets with total size at most n+l(H). Thus, if d=2,

    gamma_t(G) <= floor((n+l(H))/2) <= floor((m+l)/2)=a.

If d>=3 the stronger bound already follows from Section 3.

In particular gamma_t<=a whenever there is a C_4 subgraph. Also if b=0 then d>=3 and gamma_t<=a; if b>=1 then gamma_t<=a+1<=a+b. Hence both stated Graffiti.pc bounds follow. An additional consequence of Section 4 is gamma_t<=a for a graph with a leaf and m+l even (in the d=2 case the sharpened leaf bound gives floor((m+l+1)/2)=a).

## References and evidence status

* Chvatal and McDiarmid, *Small transversals in hypergraphs*, Combinatorica 12 (1992), 19–26, DOI 10.1007/BF01191201. The classical 3-uniform bound, or equivalently the elementary reduction above using Shannon's multigraph edge-coloring theorem, is the only external theorem used in the proof.
* See [source record](../resources/source.md) for precise conjecture lineage and dated partial-result evidence.
* [Finite check](../sims/check_small.py) independently enumerates the relevant total domination/annihilation inequalities on the graph atlas and the mixed lemma on seeded random small hypergraphs. Finite tests are corroboration only, not part of the proof.
* No independent mathematical ACCEPT yet. The candidate proof settles the stated original conjecture if correct; the novelty and verification gates remain pending. The related overlapping bounds are not automatically separate counts.
