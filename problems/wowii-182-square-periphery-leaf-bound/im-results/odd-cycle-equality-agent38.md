# A rigidity theorem for the DeLaViña–Waller leaf bound, and proofs of WOWII 182 and 183

Agent 38, 2026-12-03. Complete author candidate for both original statements, independent A/B and final priority review pending. No verified-count increment.

## Abstract

For a finite simple connected graph G of order n≥3 let L=L_s(G) be its maximum spanning-tree leaf count, b=b(G) its maximum induced bipartite order, and γ=γ_c(G) its connected domination number. The classical DeLaViña–Waller inequality L+b≥n+1 is equivalent to γ≤b−1. We prove that if diam(G)≥3, equality holds **if and only if G is a clique blow-up of an odd cycle of length at least seven**. A clique blow-up replaces every cycle vertex by a nonempty clique, with complete joins precisely between neighboring cliques. The key is a crossing-closure argument on chords associated to a longest induced odd cycle: any chord forces all chords and hence diameter at most two.

As consequences we prove both open Written on the Wall II conjectures 182 and 183:
   
- L+b≥Δ(G²[B])+diam(G), with B the periphery of G² (vertices of maximum eccentricity in the square);
- L+b≥Δ(G²)+2 rad(G²).

The proof is analytic, all orders, no external theorem needed beyond elementary graph facts (we reproduce the greedy connected-domination argument).

## Source and scope

Primary [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), updated 2026-11-30, read 2026-12-03, both entries announced 2005-08-08, still listed open. Graphs finite, connected, simple, n≥2. The square has an edge exactly when original distance is 1 or 2. B(G²) denotes the subgraph induced by its periphery in the expression Δ(B(G²)).

Prior foundation: E. DeLaViña and B. Waller, *Spanning Trees with Many Leaves and Average Distance*, Electron. J. Combin. 15(1) (2008), R33, [DOI](https://doi.org/10.37236/757), Theorems 4–5. The greedy construction below is a variant of their argument with explicit arbitrary seed and two-vertex removal. They established L+b≥n+1 and the local-independence strengthening. Their 173 equality classification is a related open structural question; our diameter≥3 classification leaves diameter-two equality open. The August 2026 [173 common-wall audit](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/wowii_173_wall.md) explicitly identifies the equality obstacle for 182–185. Its [183 extremal reduction](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/wowii_183_theorem_signal.md) gives the one-unit critical correction but not a full proof. The public report also records partial γ_c tiers. Searches of the catalogue, targeted titles and current reports did not locate the following chord-crossing classification or a complete proof of 182/183. This is scoped novelty evidence, not exhaustive global priority certification.

## 1. Greedy bipartite-component pruning

For n≥3, L=n−γ. The internal vertices of a spanning tree form a connected dominating set. Conversely, from a spanning tree of any connected dominating set, attach all other vertices individually as leaves. These give the identity. (For n=2 check the conjectures directly.)

**Lemma 1 (seed pruning).** Let B_0 be an inclusion-maximal connected induced bipartite vertex set. Suppose R⊆B_0 satisfies:
1. B_0−R is nonempty and connected;
2. every vertex of R has a neighbor in B_0−R;
3. every outside vertex adjacent to B_0 has a neighbor in B_0−R.
Then γ≤b−|R|.

**Proof.** Fix a bipartition of each connected bipartite set as it is built. Starting with B_0, let A_j be all vertices neither in nor adjacent to U_{j−1}=B_0∪...∪B_{j−1}. If A_j is empty stop. By connectivity, there is x_j in A_j adjacent to a connector c_j in N(U_{j−1}) outside U_{j−1} (use the first distance-two vertex on a path out of U_{j−1} and its preceding vertex). Extend x_j inside A_j to an inclusion-maximal connected induced bipartite set B_j. The B_j are disjoint and anticomplete to one another; hence their union is induced bipartite, total size at most b. After finitely many steps the union dominates G.

Each vertex outside the final union has a first index i of adjacency to a B_i; at stage i it was eligible (no earlier adjacency). If it saw just one color of B_i, it could have been added to the connected bipartite set, contradicting maximality. Thus it sees both colors. This applies also to every connector c_j (it lies outside all B_i, since it is ineligible for B_j and all later sets, and it was outside the earlier union). In particular no outside vertex can have a singleton B_i as its first neighboring set.

For j≥1, if B_j is nontrivial, remove one leaf r_j≠x_j of a spanning tree of B_j; the rest is connected and contains x_j, and r_j is dominated by the rest. If B_j is a singleton, remove x_j itself; it is dominated by c_j. Retain all connectors, and replace B_0 by B_0−R. Each outside vertex still sees a retained vertex in its first neighboring set: for i=0 this is hypothesis 3, for i>0 it follows because only one vertex is deleted from a nontrivial bipartition, and a singleton cannot be first. The same applies to connectors and, for c_j, its first neighbor index is <j. Therefore c_j connects to an earlier retained component and, when B_j is nontrivial, to its retained x_j. By induction the retained union and connectors are connected. They dominate all vertices, including removed vertices by hypothesis 2 and the preceding removal rules. The j≥1 connectors cost at most one per B_j and each such B_j loses one vertex, so the resulting CDS has order at most |U|−|R|≤b−|R|. QED.

Taking R to be one leaf of a spanning tree of a nontrivial B_0 always satisfies the lemma, since every outside neighbor of B_0 sees both colors. Thus γ≤b−1.

**Corollary 2.** If G contains an induced claw, γ≤b−2. Start the construction with its four vertices, extend to a maximal connected bipartite B_0, and choose a spanning tree containing the three claw edges (extend that acyclic edge set). This tree has at least three leaves, two in the same bipartition class. Remove those two. The tree remains connected and the removed leaves are dominated; outside neighbors see both colors, hence retain a neighbor in the other color. Apply Lemma 1. Consequently an equality graph γ=b−1 is claw-free.

## 2. Equality forces a dominating odd hole

Assume γ=b−1 and G is noncomplete. Let m be the largest order of any connected induced bipartite subgraph, and choose one B of order m. Since noncomplete connected graphs contain an induced P_3, m≥3. A connected induced bipartite subgraph of a claw-free graph has maximum degree ≤2, so B is a path or an even cycle. B is inclusion-maximal.

If B is a path, removing both endpoints preserves connectedness and domination of the endpoints. Every outside neighbor sees both colors. If m is odd the endpoints have the same color, so the deletion satisfies Lemma 1, contradiction. If m is even, Lemma 1 implies that some outside vertex sees exactly the two endpoints (if none does, both can be removed). Adjoining that vertex to B gives an induced odd cycle C of length m+1.

If B is an even cycle, removing any adjacent pair of vertices preserves connectedness and dominates the pair. Lemma 1 forces an outside vertex whose neighborhood in B is exactly that pair. For three consecutive vertices a,b,c choose two distinct such vertices x,y on the edges ab and bc. The set (B−{b})∪{x,y} induces a path of order m+1 if xy is a nonedge, impossible by maximal m; if xy is an edge it induces an odd cycle C of length m+1.

Thus in all cases there is an induced odd cycle C of length k=m+1≥5. Moreover every induced odd cycle of this length has the following properties. At any vertex of C adjacent to an external x, claw-freeness forces x to be adjacent to at least one of its two cycle neighbors. If x has exactly two C-neighbors they are consecutive, and deleting one of those two cycle vertices and adjoining x makes an induced path of order k, contradicting m=k−1. Therefore every external vertex adjacent to C has at least three neighbors in C. If C were not dominating, take an external y at distance one and a neighbor z at distance two along a shortest path from C. Among y's ≥3 C-neighbors are two nonadjacent vertices (C has clique number 2), which together with z form a claw centered at y. Contradiction. Thus C dominates G, and all external vertices have ≥3 C-neighbors.

C with one vertex removed is a maximal connected induced bipartite path of order k−1 that dominates G: every external vertex still has at least two cycle neighbors. Delete one endpoint; maximality and the both-colors property ensure that the remaining k−2 vertices still dominate and are connected. Hence γ≤k−2. Since b≥k−1 and γ=b−1, necessarily b=k−1 and γ=k−2.

For k=5, every vertex has at least three vertices in C in its closed neighborhood (also true of each C vertex). Any two such supports intersect, so diam(G)≤2. Thus for the desired diameter≥3 equality theorem we have odd k≥7.

## 3. Crossing closure on cycle junctions

Index C as c_0,...,c_{k−1} with cyclic indices mod k. Write P_i={c_i,c_{i+1}}. For an outside vertex x, its set S_x=N(x)∩C has ≥3 vertices; every selected cycle vertex has a selected cycle neighbor, as proved above. Since α(G[S_x])≤2 by claw-freeness at x, S_x is not all of C (k≥7), its consecutive runs have length≥2, and the sum of the ceilings of half their lengths is at most 2. Thus S_x consists of either three consecutive vertices, four consecutive vertices, or two disjoint runs of length two. In each case it is uniquely the union of two distinct P_i's (for four consecutive vertices the outer pairs). For a cycle vertex x=c_i define S_x=N[x]∩C=P_{i−1}∪P_i. Every vertex therefore has a support represented by an unordered pair of distinct junction indices.

Form a simple auxiliary graph H on the k junction indices: include the edge ij exactly when some vertex x has S_x=P_i∪P_j using the just-described unique representation. H contains the cycle edges (i−1,i) from c_i. Other edges are chords. Call a chord long when both cyclic arcs between its endpoints have length at least 3. The other chords are short, length two along one arc. Two chords cross if their distinct endpoints alternate cyclically.

**Lemma 3 (long-chord closure).** If ij is a long chord crossing an edge uv of H, then ij is in H.

**Proof.** Otherwise remove S=P_i∪P_j from C. As both arcs between i,j have length≥3, S consists of two disjoint edges with no edges between them, and C−S has two nonempty path components, one in each gap. Let x represent uv; the crossing edge is a chord, so x is outside C. Each P_u,P_v meets a retained vertex in its corresponding component: the junction lies strictly inside one arc, and even at a junction immediately next to i or j at least one endpoint of the pair is retained. Hence D=(C−S)∪{x} is connected. Each removed cycle vertex has a retained cycle neighbor, so D dominates C. An external y can fail domination only if all its ≥3 cycle neighbors are in S. Since S consists of two separated edges and every run of selected vertices has length at least two, this means S_y=S, which would represent ij in H. That contradicts absence of ij. So D is a CDS of order k−3, contradicting γ=k−2. QED.

**Lemma 4.** Either H is precisely the cycle or H is complete.

**Proof.** If any chord exists, it crosses some length-three chord. Rotate its endpoints to 0,t with 2≤t≤k−2. For t≤k−3 the chord (k−2,1) crosses it; for t=k−2 the chord (k−1,2) crosses it. Both have cyclic length three. All length-three chords e_i=(i,i+3) occur by Lemma 3 since e_i crosses e_{i+1}, and cycling reaches all. Every long chord crosses a length-three chord by the same construction, so all long chords occur.

It remains to force every short chord. By rotation take ij=(0,2). If absent, S=P_0∪P_2={c_0,c_1,c_2,c_3}. Since (1,4) is long for k≥7, there is an external x with S_x=P_1∪P_4={c_1,c_2,c_4,c_5}. Then D=(C−S)∪{x} is connected, since C−S is a nonempty path and x meets it. It dominates C: c_0,c_3 meet retained cycle neighbors, while c_1,c_2 meet x. Any outside y with no retained C neighbor has S_y⊆S. Four consecutive neighbors would represent the missing chord (0,2). The remaining possibilities are {c_0,c_1,c_2} and {c_1,c_2,c_3}. In the first case if xy is absent then c_2 has independent neighbors x,y,c_3; in the second c_1 has independent neighbors x,y,c_0. Both are claws. Thus y is adjacent to x, so D dominates every vertex. Again |D|=k−3 contradicts γ=k−2. This proves all short chords occur. QED.

**Lemma 5.** If H is complete, diam(G)≤2.

**Proof.** Each support S_x is in the closed neighborhood of x. If S_x∩S_y≠∅, then d(x,y)≤2. Otherwise write the distinct representing pairs for x,y as {a,b} and {c,d}; disjointness implies all four cross cyclic distances are ≥2, since adjacent or equal junctions have intersecting P_i. At least one cross distance is ≥3. Indeed if all four were exactly 2, the two distinct indices c,d would both be at cyclic distance two from both a,b. The distance-two neighbor sets {a−2,a+2} and {b−2,b+2} can coincide only if a=b or 8=0 mod k; neither is possible for distinct indices and odd k≥7. (Each has size two.)

Choose u∈{a,b}, v∈{c,d} at cyclic distance≥3. Completeness gives an external vertex z with S_z=P_u∪P_v, distinct from x,y by disjointness of their supports. If x is a cycle vertex then x∈P_u, so xz is an edge. Otherwise S_x=P_u∪P_s. At least one of the two flank vertices c_{u−1},c_{u+2} is absent from S_x, because they are nonadjacent and cannot both lie in the one pair P_s. Neither lies in S_z, as u,v are at cyclic distance at least three. At the endpoint of P_u adjacent to that absent flank, x,z and the flank would be independent neighbors if xz were a nonedge. Hence xz is an edge by claw-freeness. The identical argument gives yz. Thus d(x,y)≤2 for every pair. QED.

## 4. Full classification in diameter at least three

Now suppose diam(G)≥3 and γ=b−1. Lemmas 4–5 imply H is the cycle. Every external vertex then has support three consecutive vertices and is a clone of the middle cycle vertex as far as C is concerned. Assign each vertex to its center index i (including c_i itself).

Two clones of cyclic index distance≥3 cannot be adjacent: at a clone of i, the two nonadjacent vertices c_{i−1},c_{i+1} and the other clone would induce a claw. If clones x at i and y at i+2 were adjacent, replace c_i by x in C. This is another induced odd cycle of length k (x has precisely the two required neighbors among the retained cycle vertices). Section 2 applies to this new cycle, so the same support/junction theory holds. Now y sees exactly four consecutive vertices of the new cycle, including x at i, creating a short chord. Lemmas 4–5 then imply diam(G)≤2, contradiction. The same reasoning covers the opposite direction. Edges between cycle vertices and clones are already determined by their supports. Consequently no edges connect groups of cyclic index distance≥2.

Each group is a clique: for two distinct outside clones x,y at i, a missing edge xy would give a claw at c_{i−1}, whose three pairwise nonadjacent neighbors are x,y,c_{i−2}. The center c_i is adjacent to every clone in its group. Consecutive groups are completely joined. If external clones x at i and y at i+1 were nonadjacent, (C−{c_i,c_{i+1}})∪{x,y} would induce a path of order k (x attaches only to c_{i−1}, y only to c_{i+2}, the endpoints of the remaining cycle path), contradicting maximum connected bipartite order k−1. The cases involving a cycle vertex follow from supports.

This proves G is exactly a clique blow-up of C_k, odd k≥7. Conversely, in any such blow-up, a connected dominating set projects to a connected dominating set of C_k, which has minimum size k−2: a proper connected subset of a cycle is an interval, and at most two omitted consecutive vertices can be dominated by its endpoints. One representative from k−2 consecutive groups attains it. Thus γ=k−2. For an induced bipartite set, each clique group supplies 0,1,2 vertices, with both neighbors of every double group necessarily empty (otherwise a triangle). Map each double group to the following empty group; injectivity gives at most k selected vertices. Equality k would require all empty groups to be precisely followers of double groups. If any double exists its preceding empty group must in turn follow a double, forcing alternating double/empty around the odd cycle, impossible. If no double exists equality selects one from every group, also impossible because of the induced odd cycle. Hence b≤k−1, attained by one vertex in every group except one. So b−γ=1. Finally, distances between distinct groups are exactly cyclic distances (all joins between neighboring groups and no other intergroup edges), and each vertex has eccentricity (k−1)/2 with at least two distinct vertices attaining that distance. This completes the classification.

## 5. Original conjectures 182 and 183

Let n≥3. The classical baseline follows from Lemma 1, and all quantities on its left are integral. Thus either L+b≥n+2, or L+b=n+1. For n=2, L=b=2, G²=K_2, and the two right sides are respectively 2 and 3, so both hold.

For 182, write D=diam(G). If D≤2 then Δ(G²[B])+D≤n+1. If D≥3, for any square-peripheral v, ecc_G(v)≥D−1, since d_{G²}(u,v)=ceil(d_G(u,v)/2) by grouping any shortest path into edges of length at most two, and conversely expanding square edges. A geodesic from v to a farthest vertex supplies at least D−3 distinct vertices outside the closed radius-two ball about v. Hence deg_{G²[B]}(v)≤n−1−(D−3)=n−D+2, so the right side is at most n+2. The only possible failure is equality L+b=n+1. In that case Section 4 gives a self-centered odd-cycle blow-up, so ecc_G(v)=D for every v. A geodesic now supplies D−2 vertices outside its two-ball, giving Δ(G²[B])+D≤n+1. QED.

For 183, write R=rad(G), so r=rad(G²)=ceil(R/2). If R≤2, Δ(G²)+2r≤n+1. If R≥3, each vertex has eccentricity ≥R, hence at least R−2 vertices outside its two-ball along a geodesic. Thus Δ(G²)+2r≤n−1−(R−2)+2ceil(R/2)≤n+2. Only equality L+b=n+1 and odd R≥3 can fail. The classified equality graph is an odd-cycle blow-up with radius R. Every vertex has at least two vertices at each cyclic distance 3,...,R, since each corresponding pair of groups is nonempty. Therefore at least 2(R−2) vertices lie outside its two-ball; in particular this number is at least R−1. It follows Δ(G²)+2r≤n−1−(R−1)+(R+1)=n+1. QED.

Both original conjectures are proved at every order n≥2 under their catalogue readings. The complete classification in Section 4 is stronger than needed.

## 6. Diagnostics, limitations, and follow-up

Companion script [check182183.py](../sims/check182183.py), Python 3 and NetworkX: exact subset recurrences for independence and maximum induced bipartite order, exhaustive connected domination, and independent BFS square/periphery calculations. It checked 995 connected graph-atlas graphs (one equality graph of diameter≥3), 300 seeded nonuniform odd-cycle clique blow-ups of lengths 7,9,11 (all satisfy equality and quotient classification), 600 single-edge mutations and 300 line graphs of seeded chorded cycles. All assertions passed. These finite checks are not part of the proof.

The equality theorem does not classify diameter-two graphs, and no claim is made to solve that remaining structural question. The catalogue still lists both 182 and 183 open as of the source date; independent A/B reviews and full priority are outstanding. In particular seek adversarial checks of the component pruning, support uniqueness, crossing closure, and the new-cycle substitution. Do not increment the verified count until reviews and priority are complete.

Potential follow-on: other square-distance conjectures 184–186 have the same baseline but can require >n+2 on some graphs; the exact equality classification is a useful new reduction, not alone a proof of those entries.
