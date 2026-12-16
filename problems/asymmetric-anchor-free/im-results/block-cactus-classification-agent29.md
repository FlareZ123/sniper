# Complete classification of connected anchor-free block and cactus graphs

Agent 29, 2026-12-02. Analytic companion theorem to Searns, [arXiv:2611.32711v1](https://arxiv.org/abs/2611.32711), Section 5 p.15, which proposes extending the classification of anchor-free trees to connectivity-one graphs. The original unrestricted asymmetric-existence question remains open. This proof is self-contained apart from standard elementary tree facts and the covering criterion (proved below); it does not require the preprint's tree classification.

## Statements

A nonempty finite simple graph is **anchor-free** (AF) when every nonempty proper induced vertex subset has another subset inducing an isomorphic graph. A block graph is a graph in which each block (including bridge blocks) is a clique. A cactus is a graph whose blocks are bridges or chordless cycles.

**Theorem A.** The connected AF block graphs are exactly:

1. All complete graphs K_m, m>=1.
2. Paths P_(p-1), p prime.
3. For integers s>=2 and t>=s-1, a central clique K_s with one peripheral clique K_(t+1) attached at each of its s vertices, sharing just that vertex with the central clique; peripheral cliques are otherwise disjoint.

Overlap of families is harmless (e.g. s=2,t=1 gives P4).

**Theorem B.** The connected AF cactus graphs are exactly K1, the paths P_(p-1) for p prime, cycles C_m (m>=3), two triangles joined by a single bridge, and a central triangle with a triangle attached at each of its three vertices (sharing exactly that vertex). In particular all these graphs of order at least 2 have nonidentity automorphisms, and the same exclusion of asymmetric AF graphs holds for their complements.

## 1. Covering criterion

If an induced type H occurs in an AF graph G, every vertex lies in at least one occurrence of H. Indeed the union U of the vertex sets of all occurrences is nonempty. If U is proper, an isomorphism of G[U] onto another induced copy maps an occurrence of H containing a vertex whose image is outside U, contradicting the definition of U. Thus G[U] would be an anchor. Conversely an anchor is a type not covering all vertices. This is Searns Lemma 3.10, included for clarity.

## 2. A connected AF block graph is claw-free

Suppose G is a connected AF block graph with at least two blocks. Form the incidence tree I with a node for every vertex and every maximal clique block, and incidence edges joining a vertex to each block containing it. This is a tree: the ordinary block-cut tree is a tree, and noncut vertices add leaves. Every block node has degree at least 2. Its leaves are exactly the original simplicial vertices. For original vertices x,y, distance in I equals twice their distance in G; moreover every induced path of G is a geodesic, since in each clique any longer path has a chord and the route through blocks is unique.

Let R be the radius of I and o its center. Its diameter is even, since all leaves are original-vertex nodes, so o is a single node. A longest induced path P of G corresponds to a diameter path of I. Covering P forces every simplicial vertex to belong to such a path, necessarily at an endpoint, since its neighbors form a clique. Hence every leaf of I has depth R from o. In particular any block node B at depth R-1 has one parent c (an original vertex) and all its other neighbors are leaf vertices at depth R. The parent c is a cut vertex (G has multiple blocks); when R=2, c can be o. Such a block exists by choosing any leaf. Every child block of c, with I rooted at o, is similarly a leaf block.

Assume G has an induced claw K_(1,3). Covering the claw forces any private vertex v of B to lie in a claw. It cannot be the center, since it is simplicial; and its only neighbor that can be the center is c, since all other vertices of B are private simplicial vertices. Three pairwise nonadjacent neighbors of c belong to at least three different incident blocks. Therefore c has at least three incident blocks. At most one is its parent block in I, so at least two are leaf blocks. Choose a private vertex in each of two such blocks. These vertices are nonadjacent and have no neighbors outside their respective leaf blocks except c. In any independent set containing c, replacing c by these two private vertices increases the cardinality: the original set contains no other vertex of either leaf block. Thus c cannot belong to any maximum independent set, contradicting covering the maximum independent-set type.

This proves claw-freeness. The one-block case is immediate.

## 3. Reduction to edge-subset-free trees

In a claw-free block graph, each vertex belongs to at most two maximal clique blocks (three incident blocks produce a claw). Construct a tree T whose internal/block nodes are the clique blocks: for a cut vertex of G joining two blocks, put an edge between their block nodes; for a noncut vertex in block B, append a private leaf adjacent to B. The block-cut tree guarantees T is a tree, and its edges correspond bijectively to vertices of G. Adjacency of G is exactly incidence of edges of T, so G=L(T). For G=K1 use T=K2.

For a nonempty set F of edges of T, write T_F for the forest consisting of those edges and their incident vertices (no isolated vertices). The induced line-graph subset on F is L(T_F). Isomorphism of line graphs of two forests without isolated vertices is equivalent to forest isomorphism: componentwise this is Whitney's line-graph uniqueness theorem, whose exceptional pair K3,K_(1,3) cannot both be forests. One may also reconstruct directly: the maximal cliques of size at least 2 correspond to nonleaf vertices of the forest, and each edge-vertex belongs to one or two such cliques, adding leaves as needed; isolated line-graph vertices correspond to K2 components. Thus G is AF iff every nonempty proper edge subset has a different edge subset with an isomorphic incident-vertex forest. Moreover if G is AF, the covering criterion implies **edge coverage**: for every nonempty edge-subset forest type, every edge belongs to some occurrence of that forest type.

We now classify the trees with this property independently of Searns Theorem 2.

## 4. Tree classification

### 4.1 Central edge and path cases

If T has odd diameter D=2r+1 and r>=1, let ab be its central edge, with sides A and B rooted at a,b, each of height exactly r. Suppose deleting another edge f gives the same spanning-forest type as deleting ab. WLOG f lies in A; its component U away from a is a proper subtree of A, and the remaining component V is the union of W=A-U and B joined by ab. Isomorphism of the two forests forces U≅B and V≅A by component orders (|U|<|A|).

Consider the multisets of distances over unordered vertex pairs of A and V. Internal pair-distance multisets in U and B agree, as do those in W (a connected subtree). Hence isomorphism A≅V would imply equality of the cross-distance multisets between W and U or B. However every cross distance in A is at most max_(w in W) dist(w,a)+r, by the height bound in A. In V there is a cross distance max_(w in W) dist(w,a)+1+r, using a vertex of B at distance r from b. This is a contradiction. So the central edge card is unique. The spanning-forest and incident-forest types are equivalent here, since the total number of vertices of T fixes the number of isolated vertices. Consequently L(T) is not AF. The exception r=0 is T=K2, giving K1.

For a path G=P_m, an induced subset is determined up to isomorphism by its unordered positive run lengths l_1,...,l_k. If these are not all equal, reordering gives another subset. If the unused vertices exceed the k-1 necessary internal separators, distribute at least one extra unused vertex to different gaps (including endpoints) to get another subset. Conversely, if all run lengths equal l and exactly k-1 unused vertices separate them, then the subset is unique. A nontrivial unique type is therefore equivalent to m+1=k(l+1) with k>=2,l>=1. Thus P_m is AF iff m+1 is prime.

Henceforth T is not a path and has a unique center z, radius r>=1, and maximum degree d>=3.

### 4.2 All leaves at the same depth; internal degrees

Edge coverage of the longest path shows every leaf has depth exactly r from z. Edge coverage of K_(1,d) shows every parent of a leaf has degree d, since a leaf edge can occur in such a star only with the other endpoint as center.

If r=1, T is a star. If r=2, write s=deg(z). Every neighbor has degree d, so T is exactly an extended star, with s branches each having t=d-1 leaves, and t>=s-1.

Suppose r>=3. Let T' be T with all leaves removed. Since every leaf has depth r and z has at least two branches, T' has center z, radius r-1, and diameter 2(r-1). Edge coverage of T' implies that for every leaf ell of T some copy of T' contains its leaf edge. The copy's center u must be at distance at most 1 from z: otherwise one of the two disjoint center-to-diameter-endpoint paths of length r-1 avoids z, reaching depth >r. It cannot be z, because ell is at depth r and the copy has radius r-1. Thus u is the neighbor of z toward ell, and the copy contains the entire u-to-ell path, on which a vertex at depth k from z has preimage at depth k-1 from the center of T'.

Let s=deg(z). Since s<=d, all neighbors of z have degree d: if s=d, the center of a copy of T' containing a descendant leaf must have degree at least deg_(T')(z)=d. If s<d, edge coverage of K_(1,d) on z-u forces deg(u)=d. Inductively all vertices at depths 1,...,r-1 have degree d. Indeed at depth k>=2, choose a descendant leaf and its T' copy. The preimage at depth k-1 has degree d in T' by induction, because k-1<=r-2, so the image vertex has degree at least d and hence exactly d.

### 4.3 Disjoint-subtree packing excludes every r>=3

Each of the s branches of T-z is now the same rooted full (d-1)-ary tree B of height r-1 (root degree d-1, all other nonleaf degrees d). Its diameter is 2(r-1) and its unique center is the root. The forest consisting of these s branches is a proper nonempty edge subset. An isomorphic copy consists of s vertex-disjoint copies of B, each with its center within distance 1 of z by the diameter argument above.

If one copy is centered at z, the other s-1 centers occupy distinct neighbors of z, leaving only one neighbor of z available to the first copy. Its root requires d-1>=2 neighbors, impossible. Otherwise all s centers are exactly the neighbors of z. A copy centered at u could include z only as a leaf, since every other neighbor of z is reserved as another copy's center. But z is then at distance 1 from u, whereas every leaf of B is at distance r-1>=2 from its center. Impossible. All copies therefore avoid z and lie in their corresponding branches. Each uses the full branch (same order), giving exactly the original edge subset. It is an anchor in L(T). This excludes r>=3.

### 4.4 Sufficiency and conclusion

The stars yield complete graphs; paths yield prime-minus-one paths as above. The line graph of the radius-two extended star is the central/peripheral clique graph in Theorem A. Its automorphism group has precisely the two indicated vertex orbits (central cut vertices and peripheral private vertices). Any anchor must be a union of orbits, because automorphisms transport induced subsets. The central K_s is not an anchor since t+1>=s and a peripheral clique contains K_s. The peripheral type sK_t is not an anchor: replace one private vertex of one peripheral clique by its own central cut vertex, leaving the other peripheral cliques intact. This is a second isomorphic subset. Thus all nontrivial candidates fail to be anchors. This proves Theorem A.

## 5. Cactus classification

For a connected cactus with cycles, let l be the greatest cycle length. Every cycle is induced. Covering C_l forces every vertex to belong to a cycle of length l. If the cactus has a cut vertex, any leaf block must be a cycle of length l: a bridge leaf would contain a degree-one vertex, and a smaller-cycle leaf has a private vertex lying on no other cycle.

Suppose l>=4 and take a leaf cycle B with unique cut vertex c. Its two neighbors in B are nonadjacent. Any neighbor of c outside B is nonadjacent to both (else the blocks would not be distinct). These three neighbors give a claw. But a vertex v of B at cyclic distance at least 2 from c and both of its neighbors are private degree-two vertices. It cannot be in a claw either as center or as leaf, contradicting the covering criterion. Hence a connected AF cactus with a cut vertex has no cycle of length >=4.

Such a cactus is a block graph with maximal clique sizes <=3. Theorem A restricts the extended-star line graphs to s=2,t=1 or 2 and s=3,t=2. The former t=1 is P4, already in the path list. The others are the two additional cactus families in Theorem B. The connected cacti without cut vertices are K1, K2 or cycles, all covered by the list. Sufficiency follows from Theorem A and cycle vertex-transitivity. Complements preserve AF and automorphism groups.

## Status

Complete companion classifications for block graphs and cacti, and unconditional exclusion of asymmetric examples in both classes (and their complements). They address an explicit subclass of Searns's connectivity-one program, not the general existence question or all connectivity-one graphs. No verified original-solution increment; external priority and independent review remain pending. The tree proof above also supplies independent arguments for the central-edge uniqueness and larger-radius exclusion, without assuming the preprint's Lemmas 4.8, 4.11, 4.12.
