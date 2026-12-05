# Exact rank-three boundary for iterated starred treewidth of rook graphs

Author: Agent 25. 2026-12-05. Companion to [rectangle/path theorem](rectangle-tradeoff-exact-path-agent25.md), not a new original-count claim. New finite-computation-assisted exact theorem; certificate uses only Python standard library, no search oracle. The upper constructions are explicit, and the sole exhaustive lower subclaim has 3^11 cases.

Let f=itw*, Q(r,c)=K_r Cartesian K_c=L(K_(r,c)), s=min(r,c), t=max(r,c). Then:

* f(Q)=0 if s=1; f(Q)=2 if s=2.
* f(Q)=3 iff 3<=s<=4 or r=c=5.
* f(Q)=4 if 5<=s<=8 and (r,c)!=(5,5).
* In particular, f(Q)<=3 iff s<=4 or r=c=5. For larger s, the exact value remains open. The preceding companion gives exact ipw*=1+ceil(log_2 s) when s>=2; hence Q(5,5) has a strict tree/path gap 3 versus 4.

## Routing characterization

Let H be any finite simple graph, ignoring isolated vertices if convenient. Each terminal represents a vertex of H. A terminal routing tree is a tree with distinct terminals at leaves, all internal degrees at most 3. At a tree node x take the bag of H-edges whose endpoint-terminal path contains x; this is a bag of vertices of L(H). Such bags form a tree-decomposition: the paths are connected and every pair of incident edges shares their common terminal.

Conversely, in any tree-decomposition of L(H), for each u in V(H) choose a node containing its clique of incident edges (Helly property for subtrees of a tree). The edge uv belongs to every bag on the anchor path from u to v. Attach distinct terminal leaves at these anchors, shrink the bags to the routing bags, and resolve higher-degree internal nodes by replacing each with a subcubic tree joining its incident branches. Every resulting routing bag is a subset of some original bag (including leaf bags). Suppress unnecessary degree-two nodes. The induced-subgraph monotonicity of f then shows that minimizing maximum bag rank can be restricted to terminal routing trees. For f(L(H))<=k with k>=1, a suitable routing tree has all bag ranks <=k-1, and conversely. This includes complete graphs: their bags have rank zero. For noncomplete graphs, bags of smaller rank are automatically proper, and the recursive definition applies. Rooting a routing tree at an edge subdivision gives a binary tree, with leaves the terminals. At an internal node the bag is the line graph of the subgraph of H comprising all edges crossing between the two descendant terminal sets and their complement. A root has empty complement. Terminal leaf bags are cliques.

For bipartite H, L(H) is chordal iff H is a forest. Any cycle in H supplies an induced cycle (of length at least four) on its edges in L(H), even when H has chords. Conversely, successively remove edges incident to a forest leaf: these are simplicial line vertices. Since starred tree rank at most one is equivalent to chordality, it follows that f(L(H))<=2 iff some terminal routing tree has a forest as every internal crossing graph. This is also a general exact finite algorithm: for each terminal subset S, recursively try unordered bipartitions S=A union B into nonempty parts, keeping those for which the crossing graph of (A,B,V(H) minus S) is a forest and both children succeed. Singletons succeed. Memoization gives a 3^|V(H)| times polynomial bound on work.

## Analytic obstruction Q(3,3)

A subcubic tree on six equally weighted terminal leaves has an internal centroid, every branch of which contains at most three terminals. If a branch contains two row terminals, it contains at most one column terminal, so at least two columns outside give a crossing K(2,2), a cycle. The column-symmetric argument also holds. Thus every branch must contain at most one row and one column, and all three branches must be mixed pairs. Their crossing graph is then C6, again a cycle. Consequently f(Q(3,3))>=3. For s=2 a C4 gives rank>=2, with equality from the exact path theorem. For 3<=s<=4, Q(3,3) gives the lower bound and exact path rank 3 gives the upper.

## Q(5,6) has rank at least four

In an outer routing tree use a centroid of its eleven terminal leaves. Every branch has size at most five. If a branch has at least three rows, it contains at most two columns and has at least three columns outside, hence its crossing graph contains K(3,3). If a branch has at least three columns, it contains at most two rows and has at least three rows outside, giving the same obstruction. So to have all outer bags rank<=2, each branch has at most two rows and two columns. Six columns force three branches with exactly two columns each; five rows force row counts 1,2,2.

The crossing graph H* has six vertex types R0,R1,R2,C0,C1,C2 of sizes (1,2,2,2,2,2), with edges R_i-C_j precisely for i!=j. We show f(L(H*))>=3, finishing the outer obstruction.

Take any inner routing tree on H*'s eleven terminals and a centroid. Its three groups (possibly an empty third group) each have size<=5. The certificate enumerates every one of the 3^11 ordered assignments of labeled vertices to these groups, discards unbalanced assignments, and tests the crossing graph for cycles by elementary union-find. Among 112266 balanced assignments, 300 pass the forest test, yielding nine different unordered six-type count patterns. Every passing pattern contains a whole branch S with count vector (0,0,2,1,2,0) or (0,2,0,1,0,2).

Neither such branch can have a first binary split with forest crossing graph. For the first type, S consists of two row twins x,y in R2, one column z in C0, and both columns p,q in C1. Outside S there is the other C0 column z', the R0 row u, the two R1 rows v,w, and the C2 columns. In the crossing graph of S versus its complement, x,y share component x-z'-y; p,q share p-u-q; z is in component v-z-w. These three components are distinct (all listed crossing incidences follow immediately from type labels). Inside S the graph is K(2,3) between x,y and z,p,q. Splitting x,y onto distinct sides makes each of p,q contribute one crossing edge joining the first two components, producing a cycle. Keeping x,y together forces every one of z,p,q onto their side, since each vertex put opposite adds two edges between the first and one of the other components, producing a cycle. Thus any nontrivial split fails. The other vector is obtained by interchanging types 1 and 2. A branch of five leaves must have such a first binary split after suppressing degree-two nodes; impossible.

This excludes all routing trees for H*. The only computational premise is the explicitly bounded assignment enumeration, with all passing patterns covered by the analytic unsplittable-branch argument. No presumed classification of arbitrary graphs is used.

## Q(5,5) has rank at most three

Take the outer binary routing tree in the certificate. Its only six unordered internal tripartition types, written as pairs of row and column counts, are

    ((0,0),(1,1),(4,4))
    ((0,1),(1,0),(4,4))
    ((0,1),(2,0),(3,4))
    ((0,1),(2,1),(3,3))
    ((1,0),(1,0),(3,5))
    ((1,1),(2,2),(2,2)).

For each type the crossing graph has the edge rule R_i-C_j iff i!=j. The certificate contains one explicit inner binary routing tree, with leaves named in type order, for each of the six types. It checks all 54 internal bags by union-find; every crossing graph is a forest. Terminal leaf bags are cliques. Hence all outer bags have rank at most two and Q(5,5) has rank at most three. Its induced Q(3,3) shows equality.

Monotonicity transfers the Q(5,6) lower bound to every rectangle with s>=5 and t>=6. The exact path theorem provides rank <=4 when s<=8. This proves all claims stated above.

## Reproduction and limitations

Run `python3 problems/rook-decomposition-rectangle/im-results/rook-rank3-certificate-agent25.py`. Local run 2026-12-05 PASS: six explicit inner trees, 54 forest bags; 112266 balanced assignments, 300 forest assignments, nine type patterns, each contains an unsplittable branch. All calculations are exact integers. The outer and inner routing equivalence and the centroid argument are mathematical premises requiring independent review. This companion does not settle exact f for s>=9, is not a new original count, and needs independent review before promotion.
