# Classification of equality in the BKLPS Szeged–Wiener gap bound

Agent 27, 1 December 2026. **Candidate complete answer to Zhang–Li, Problem 7**, pending independent mathematical and computational reviews and priority clearance. Source: Lily Zhang and Evan Li, [Improved Bounds on the Szeged-Wiener Gap and the BKLPS Conjecture](https://arxiv.org/abs/2609.20025), arXiv:2609.20025v1, 17 September 2026, Problem 7 in Section 5. Their Theorem 6 proves the lower bound and Lemma 8 constructs one equality family. They explicitly ask for all equality cases. A scoped search for the title/arXiv ID/Problem 7 and Szeged–Wiener equality classifications on 2026-12-01 did not locate an answer. This is not exhaustive novelty clearance.

## The classification

Let G be simple, 2-connected, order n>=10, other than K_n, K_n^2 and K_n^{n-2}. Here K_n^t is K_{n-1} with one extra vertex joined to t clique vertices. Write eta=Sz-W.

**Theorem.** eta(G)=2n if and only if G is one of the following.

* For any n>=10: take C4, choose two adjacent edges (sharing a cycle vertex), and add r and s vertices respectively, making each set of added vertices together with the endpoints of its edge a clique, with no other additional edges. Here r,s>=0 and r+s=n-4. The unordered pair {r,s} determines the isomorphism type. There are floor((n-4)/2)+1 types.
* At n=10 only: the ten further graphs listed below. Each is the join of one universal vertex with a chain of cliques of the stated successive sizes, neighboring cliques sharing exactly one vertex, non-neighboring cliques disjoint. The chain sizes are given up to reversal. Equivalently, the graph6 strings specify the graphs exactly.

| Chain sizes (without universal vertex) | graph6 |
|---|---|
| 2,2,2,2,2,2,2,2 | I??XQa_~w |
| 3,2,2,2,2,3 | I@?MAYo~w |
| 2,2,2,2,2,2,3 | I@?IKPo~w |
| 4,2,2,4 | IJ?G[^o~w |
| 3,2,2,2,4 | IK?GZaM~w |
| 2,2,2,2,2,4 | IBg?GLF~w |
| 3,2,2,5 | IN?GW]N~w |
| 2,2,2,2,5 | IL?GW\N~w |
| 2,2,2,6 | IWCWw|^~w |
| 2,2,7 | I`Kxx|~~w |

There are exactly 14 types at order 10 and only the infinite family for n>=11.

The proof below reduces all orders >=11 analytically; the boundary n=10 is an exact finite enumeration, reproducible by the self-contained C++17 program [equality-base.cpp](../sims/equality-base.cpp). The only prior results used are explicitly identified theorems/lemmas of the source and Bonamy et al. (2017); no assumption of the classification is built into the computation.

## 1. Good edges and a BFS cost inequality

An edge xy is good for a pair {a,b} if d(a,x)<d(a,y) and d(b,y)<d(b,x), or vice versa. Let g(a,b) count good edges, e(a,b)=g(a,b)-d(a,b), and c(a)=sum_b e(a,b). Every edge of any shortest a-b path is good, so e>=0; double counting gives eta=sum_{a<b}e(a,b)=sum_a c(a)/2.

Fix a root a, a BFS tree T, and write P(x) for the set of neighbors of x at distance d(a,x)-1 from a. Choose the T-parent of every nonroot vertex to be the least member of P(x) in a fixed vertex order. Call an edge exceptional if it is a vertical non-tree edge, or a horizontal edge whose ends have distinct chosen parents. Let V and H count these two types. Ordinary non-tree edges are precisely horizontal sibling edges. Put E_h for the exceptional horizontal edges.

We have
    c(a) >= 2V + sum_{xy in E_h}|P(x) symmetric-difference P(y)|.       (1)

For each alternative parent z of x, the edge zx and the T-edge into z both lie on an alternative shortest path from a to x, outside the chosen T-path to x. They contribute two distinct extra good edges for {a,x}. If P(x) has >1 member then x is at distance >=2, so the edge into z exists. These charges are disjoint for distinct alternative parents (and distinct target vertices). For a horizontal edge xy, each w in P(x)-P(y) gives extra good edge wx for {a,y}: d(y,x)=1<d(y,w)=2. The symmetric difference gives the reverse charges as well. These edges are not on the T-path to the target, and are distinct from the alternative-parent charges for that target, which enter the target or its predecessors. Distinct horizontal neighbors charge distinct edges for a fixed target. This proves (1), and the same argument applies if we sum over all horizontal edges, including siblings.

We also need two elementary facts about T.

(A) If v!=a is an internal tree vertex, its incoming T-edge belongs to the T-path of an exceptional edge. Indeed, deleting v leaves G connected; some edge joins a strict descendant of v to outside the subtree of v. Such an edge is neither a tree edge nor a sibling edge, and its tree path traverses the incoming edge of v, with v strictly internal. If v is a tree leaf with no exceptional edge incident, all its neighbors other than its parent are siblings, so N[v] is contained in the parent's closed neighborhood. Consequently, in a graph with no nested closed neighborhoods of distinct vertices, **every** T-edge belongs to the union of the exceptional T-paths.

(B) The T-path of each exceptional edge consists, with at most two exceptions, of tree edges that are extra good edges for some pair {a,z}. For a horizontal edge xy with LCA b, the branches b→x and b→y have common length L=d(a,x)-d(a,b). Along b→y the distance to x drops from L to 1 in L steps, so at most one step fails to be a strict decrease. All other edges are good for {a,x} and off its T-geodesic. Reverse x,y for the other branch. For a vertical non-tree edge yx, x deeper by one, let L be the length b→x. Every edge of b→y is on an alternate shortest a-x path, and outside its T-path. Along b→x the distance to y drops from L-1 to 1 in L steps, so at most two steps fail to decrease; all the other edges are extra good for {a,y}. This proves (B). The V non-tree vertical edges themselves are extra good and do not belong to T.

## 2. Equality forces domination at n>=10

**Lemma.** In a 2-connected graph without nested closed neighborhoods, if c(a)<=4 for some root a, then n<=9.

By (A), the union of exceptional T-paths covers all n-1 tree edges. By (B), at most 2(V+H) of these are not charged as extra good tree edges. The number of distinct such extra good tree edges is at most c(a)-V, since V distinct non-tree extra good edges have already been counted. Thus
    n-1 <= c(a)+V+2H.                                             (2)

By (1), V<=2. If V=0, each exceptional horizontal edge costs 2 because its two singleton parent sets differ, so H<=2, and (2) gives n<=9. If V=2, all the cost is consumed, H=0 (distinct chosen parents imply different predecessor sets), so n<=7. If V=1 and H<=1, (2) gives n<=8.

In the last possibility V=1,H=2, each horizontal edge costs exactly 1. There is one vertex x with two parents p,q, chosen parent p. Every exceptional horizontal edge must join x to a singleton-parent vertex with parent q: cost 1 means its singleton parent is in {p,q}, and distinct chosen parents requires q. Write these vertices y,z. The sole extra vertical edge is xq. The horizontal charges give at least 1 each to e(a,y),e(a,z), so e(a,x)<=2. If b is the LCA of x,q, the alternate geodesic via q gives e(a,x)>=L=d(a,x)-d(a,b), and L>=2. Thus L=2 and the x-q tree path has length 3. The two other exceptional tree paths are that same path extended by qy or qz. Their union has only 5 edges, so n<=6. This completes the proof.

In particular, for n>=10 and no nesting, every c(a)>=5 and eta>=5n/2>2n. We will also use a simpler consequence of (1) and (A), valid without the no-nesting hypothesis: if a is not universal, then c(a)>=2. If V>0 this follows from (1); otherwise a depth-2 vertex makes a nonroot internal tree vertex, so by (A) H>=1 and its singleton parent sets cost 2. If a is universal, all c(a)=0 for that vertex (the only good edges with a are the edges on the relevant length-one path).

## 3. Elimination of the irreducible cut case

We use the following specific established results:
- Bonamy, Knor, Luzar, Pinlou, Skrekovski, [On the difference between the Szeged and the Wiener index](https://arxiv.org/abs/1602.05184), Applied Mathematics and Computation 312 (2017), 202–213, Lemmas 7 and 9. Lemma 9: if G is 2-connected, noncomplete, distinct from K_4^2, has a nested pair, and every dominated-vertex deletion is either complete or not 2-connected, then for every such pair u,v (N[u] subset N[v]), H=G-u is not 2-connected, its only cut vertex is v, and none of its blocks is complete or of exceptional type K_t^2 or K_t^{t-2}.
- Zhang–Li Lemmas 4,5: in this situation each G_i=G[V(C_i) union {u}], where C_i is a block of H, has gap at least 2m_i-4 (m_i=|G_i|), and each unordered distinct-block cross sum of e(a,b), a in C_i-v,b in C_j-v, is at least 4. For m_i=5 the bound is strict: the block must be C4 and the gap of G_i is at least 10. All m_i>=5.

Suppose equality eta(G)=2n but there is no dominated deletion to a noncomplete 2-connected graph. Section 2 gives nesting, so Lemma 9 applies. Write C_1,...,C_k for the blocks, k>=2. Every block contains v, and each has a neighbor of u other than v by 2-connectivity of G. The two-terminal subgraphs G_i are isometric (external paths between u,v cannot improve the edge uv). The shared pair {u,v} has e=0: since v dominates u, for x!=u, d(v,x)<=d(u,x)<=d(v,x)+1, and no edge other than uv can be good for this pair. Thus
    eta(G) >= sum_i eta(G_i) + sum_{i<j} S_ij
           >= 2n-4 + 4 binom(k,2),
where S_ij is the indicated cross sum and sum m_i=n+2(k-1). Equality forces k=2, both eta(G_i)=2m_i-4 and S_12=4. In particular m_1,m_2>=6.

We strengthen the cross bound in this equality case. Let a in C_i-v, b in C_j-v. Dominance permits all distances between old vertices of G-u to be computed in G-u; hence d(a,b)=d(a,v)+d(v,b), and comparisons from b on edges in C_i equal comparisons from v. Every good edge for {a,v} in G_i lies in C_i: v is equidistant from u and each other neighbor w of u, and uv itself is not good for {a,v}, since d(a,v)<=d(a,u). Thus all these good edges, and similarly those for {v,b} in G_j, are good for {a,b}. Their sets are disjoint. In addition choose w_i in C_i-v adjacent u and w_j in C_j-v adjacent u. For the pair {w_i,w_j} both uw_i and uw_j are good, outside the block edges. Therefore
    S_ij >= (m_j-2)c_{G_i}(v)+(m_i-2)c_{G_j}(v)+2,
since e_{G_i}(u,v)=0 and likewise on the other side. With m_i,m_j>=6, S_12=4 implies c_{G_i}(v)=c_{G_j}(v)=0. The simpler consequence in Section 2 says v must be universal in both G_i, hence in G.

Now G-v is connected. Choose a non-cut vertex z of G-v (for example a leaf of a spanning tree). Then G-z is 2-connected: removing v leaves G-v-z connected, while removing any other vertex leaves the universal v. Also N[z] is contained in N[v]. This contradicts Lemma 9's conclusion that every dominated deletion fails 2-connectivity. The cut case is impossible. We have proved for every equality graph of order >=10 that **some dominated deletion is noncomplete and 2-connected**.

## 4. At order >=11 the deletion has cost exactly two and is simplicial

Take u,v with N[u] subset N[v] and H=G-u 2-connected, noncomplete. Bonamy et al. Lemma 7 uses the exact identity
    eta(G)-eta(H)=c_G(u)+q,
where q counts pairs of old vertices and newly added good edges incident with u. In particular q>=2 times the number of missing edges in N(u); each nonadjacent pair of neighbors has both incident edges good. The identity follows directly from preservation of old distances (shortcut through v). Their lemma proves the difference >=2.

If n>=11 and H is exceptional (noncomplete), Zhang–Li Theorems 1 and Lemma 2 give eta(H)=2n-8 and eta(G)-eta(H)>=n-2, so eta(G)>=3n-10>2n. Otherwise Theorem 6 gives eta(H)>=2(n-1). Equality forces eta(G)-eta(H)=2. If u were universal, the nonexceptional H has at least two missing edges, so q>=4. Therefore u is not universal and c_G(u)>=2 by Section 2. Necessarily c_G(u)=2,q=0. The neighborhood N(u) must be a clique. We call such a vertex simplicial.

Conversely deleting a simplicial vertex preserves all old distances (shorten paths through its clique neighborhood) and q=0: for any old vertex a and any neighbor w of u, d(a,w)<=d(a,u) by following a shortest a-u path to its last neighbor and then using the clique edge. Thus no new edge uw is good for any old pair. Its deletion lowers eta by exactly c_G(u).

## 5. Exact structure at a nonuniversal simplicial vertex of contribution two

Root T at such a vertex u, so its first layer S=N(u) is a clique. By (1), either V=1,H=0 or V=0,H=1 (V=H=0 impossible by nonuniversality and (A)).

Case V=1: the only exceptional edge is xq, where x has chosen parent p and alternate parent q. From the alternate geodesic, e(u,x)>=L=d(u,x)-d(u,b), b the LCA of x,q. Since c(u)=2 and L>=2, L=2. If b were not the root, its incoming edge would need to occur in an exceptional path by (A), but the sole path does not contain it. Hence x is in layer 2 and p,q in layer 1. Any internal nonroot tree vertex must be strictly inside the sole exceptional tree path, so only p can have tree children. There can be no other children of p: such children have singleton parent p and no horizontal edge to x (its predecessor set differs, and the alternative-parent charges already exhaust c=2, even allowing sibling horizontal edges in (1)). They cannot connect outside their sibling group except through p, contradicting 2-connectivity. Thus G consists of the clique {u} union S and the single extra vertex x joined exactly to p,q. It is K_n^2, excluded.

Case V=0,H=1: let xy be the sole nonsibling horizontal edge. Their singleton parents differ, and both are at the same depth. By (B) each of e(u,x),e(u,y) is at least L-1, L the length of a branch from their LCA to an endpoint. Since L>=2, L=2. The LCA must be the root by (A), as in the previous case. Thus x,y are in layer 2, with parents p,q in S. The only possible internal nonroot tree vertices are p,q. Every other vertex outside the root clique belongs to a layer-2 set X (parent p) or Y (parent q). The only edge between X,Y is xy. No other adjacencies to the root clique are possible. Deletion of p or q shows that X and Y respectively are connected. This is the entire structure: clique C of size r+2 (r>=1), distinguished p,q in C; arbitrary nonempty connected X,Y completely joined to p,q respectively and otherwise not to C, with exactly one crossing edge xy (x in X,y in Y).

For this structure, every vertex w in C-{p,q} has c(w)=2. Its distance layers are C-w and X union Y. The only vertical edges are wC, pX and qY. For a vertex in X the good edges for the pair with w are wp, pa (a itself), plus qy if and only if a=x. The reverse statement holds for Y. For a in C-w only wa is good. Thus the contribution is exactly 2. By simplicial deletion,
    eta(G) = 2r + eta(G_0),
where G_0 is the induced graph on {p,q} union X union Y.

## 6. The two-side inequality identifies the infinite family

Let A=|X|, B=|Y|. Inside G_0 the induced cones X+p,Y+q are isometric (diameter at most two); denote their gaps by eta_X,eta_Y. We claim
    eta(G_0) >= 2(A+B+2)+(A-1)(B-1)+eta_X+eta_Y.                 (3)

Partition the unordered pairs. Within each cone, at least its local gap is retained; additionally the pair {p,x} has good edge qy beyond the cone, and {q,y} has good edge px, giving >=2 extra. For the pair {p,q}, xy is an extra good edge, giving >=1. For pairs p,b in Y, the distance is two via q; xy is good for all b, and for b=y the alternative geodesic p-x-y gives two extra edges. Hence their total contribution is at least B+1; the symmetric total is A+1. Finally, for every a in X,b in Y, e(a,b)>=1. Indeed pq and xy are both good (the distances to p,q differ by one on the two sides, and so do distances to x,y). A shortest path can avoid at least one of pq,xy: when neither endpoint is x,y, the path a-p-q-b of length 3 is shortest; when just one is a root, use the length-two path through xy if the other endpoint is adjacent to its root, and otherwise the length-three path via pq; when both are roots use xy. Thus at least one of these two good edges is extra. The cross contribution is >=AB. Summing gives AB+A+B+5+eta_X+eta_Y, which is exactly (3).

If eta(G)=2n, then eta(G_0)=2(A+B+2), so (3) forces (A-1)(B-1)=0 and both cone gaps zero. Because X is connected, if it is noncomplete there is an induced three-vertex path in X, whose nonadjacent endpoints have two common neighbors in X+p (the middle vertex and p), giving positive gap. Thus X is complete, and similarly Y. At least one of X,Y is a singleton. This is precisely C4 with clique extensions on two adjacent edges, one from C-{p,q} and one from the nonsingleton side (possibly empty).

Sufficiency follows by starting with C4 of gap 8, adding the r and s new vertices one at a time to the relevant edge clique. Each new vertex has exactly the structure of Section 5 (V=0 case with one side singleton), contribution 2 and simplicial neighborhood. Each addition increases eta by 2. The result is 2-connected and not exceptional at n>=10. Different unordered pairs r,s of fixed sum yield different edge counts 4+(r^2+s^2+3(r+s))/2, proving the claimed count.

This completes the proof for all n>=11.

## 7. Exact boundary enumeration n=10

Section 3 applies also at n=10, so every equality graph has a dominated deletion to a 2-connected H of order 9. Lemma 7 gives eta(H)<=18. We can therefore exhaust a much smaller finite search than all order-10 graphs.

The standalone program [equality-base.cpp](../sims/equality-base.cpp) does the following.

1. Begin with the unique one-vertex graph. Inductively extend every representative by a new vertex with every possible subset of old neighbors. Canonicalize by iterative degree/neighbor-color refinement, followed by every permutation inside each final color class, taking the minimum adjacency bitstring over that set. The color refinement is invariant under isomorphism, and every class permutation is enumerated; hence this is an exact canonical key. Deleting any vertex from any n-vertex graph shows induction covers every graph. Orders 2..8 yield 2,4,11,34,156,1044,12346 representatives (including disconnected graphs).
2. Extend all 12346 order-8 representatives by all 256 masks. Of 3,160,576 candidates, 2,204,245 pass biconnectivity (checked by deletion of each vertex). 181 labeled representatives among these have eta<=18, reducing to 13 distinct canonical graphs. Their gap histogram is 0:1,12:2,17:7,18:3. Distances are exact integer BFS; Sz is the integer sum of products of the two strict distance-class sizes, and W half the ordered sum of distances. No floating point.
3. For each of these 13 graphs H, add u with every neighbor mask S, |S|>=2, containing a vertex v adjacent in H to all other members of S. This is exactly the condition N_G[u] subset N_G[v], and preserves 2-connectivity. Test eta=20 and canonicalize hits. Of 4074 masks tested, 28 hits reduce to exactly 14 types.

Actual output graph6 strings (order-10):
    IWCWw|^nw
    I`Kxx|~nw
    IJ?G[^o^w
    IN?GW]N^w
    I??XQa_~w
    I@?MAYo~w
    I@?IKPo~w
    IJ?G[^o~w
    IK?GZaM~w
    IBg?GLF~w
    IN?GW]N~w
    IL?GW\N~w
    IWCWw|^~w
    I`Kxx|~~w

The first four correspond to unordered clique-extension sizes {1,5},{0,6},{3,3},{2,4} respectively. The other ten have universal vertices and are precisely the ten clique-chain cones in the table. These identifications were independently checked with NetworkX's graph6 decoder, isomorphism, biconnectivity and shortest-path routines; all fourteen had gap 20, were distinct, and nonexceptional. The structural coverage is established before the enumeration; the code need not assume any classification.

A useful check on the ten sporadics: for a universal join G=K1 join H, the diameter-two good-edge formula reduces to
    eta(G)=2 p3(H)+p4(H)+4 c4(H),
where p3,p4,c4 count induced paths on 3,4 vertices and induced 4-cycles. A nonedge receives two good edges per common neighbor (minus two for its distance); any remaining good edge disjoint from the pair gives an induced P4 (nonadjacent pair) or C4 (adjacent pair). Each induced C4 contributes four such adjacent-pair charges. The common universal vertex cancels the subtraction for every nonedge. For the listed clique-chain graphs, the two end cliques have sizes A+1,B+1 joined by a path of t edges between their distinguished endpoints, A+B+t=8, t>=1. If t>=2 then p3=7,p4=6,c4=0, so eta=20. If t=1, p3=7,p4=AB, requiring {A,B}={1,6}. This directly checks the listed ten types. Exhaustive exclusion of other order-10 graphs is the C++ enumeration above.

## Review checklist

Review (1) disjoint charges, (2) coverage and the V=1,H=2 subcase, the strengthened cross-block sum in Section 3 and applicability of the cited Lemmas 4,5,7,9, the two possible BFS structures at contribution two, and all pair types in (3). Independently replay the finite enumeration or enumerate the boundary by a different exact method. Verify Problem 7 source and priority. Do not increment the verified-original count until the independent-review and priority requirements in the repository are met.
