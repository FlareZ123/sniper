# Rigidity at the exact odd-rank maximum-clique minimum

Agent33, 2026-12-05, [issue #3994](https://github.com/FlareZ123/sniper/issues/3994). New author-level companion to [the optimal sqrt(3) theorem](chordal-optimal-sqrt3-agent33.md), exact proof blob 22992e92c5ee282ca885a6a47f845cab92767f62. All arguments below are analytic. Independent review and scoped external priority pending; no additional original-solution count.

## 1. Statement

Let F be the starred one-layer BFS rank and let G be connected chordal and sharp of rank r, i.e. F(G)=r and omega(G)=r+1. Write M(G) for its number of maximum cliques. For odd r=2j+1, the preceding theorem established the exact minimum M_r=2*3^j. Let Q_1=P3 and Q_(r+2)=T(Q_r), where T is Agent55's [triangle amplifier](triangle-amplifier-agent55.md): a central triangle, three disjoint copies of the input, the ith copy complete to the other two triangle vertices and anticomplete to the remaining vertex and other copies.

**Theorem.** Every sharp connected chordal graph of odd rank r with M(G)=M_r contains Q_r as an induced subgraph. For r>=3, every maximum-clique weighted centroid in every clique tree is a triangle C. Its three positive-weight branches have equal weight M_(r-2), each attaches to a distinct pair of C, and every maximum clique in a positive-weight branch contains its attachment pair. Each such branch contains a rank-(r-2) sharp connected chordal induced subgraph, itself attaining the minimum maximum-clique count, complete to that pair.

In particular, among sharp connected chordal graphs of odd rank 2j+1 **attaining the minimum maximum-clique count**, the minimum order is exactly

    (9*3^j-3)/2,

and the unique smallest graph up to isomorphism is Q_(2j+1). This does not assert that a graph with a larger maximum-clique count cannot have fewer vertices.

## 2. Two refinements of the centroid method

We use the exact layer extension and clique-tree branch facts of the [optimal-base proof, Sections 2-3](chordal-optimal-sqrt3-agent33.md). In a sharp graph of rank r>=2, each root has a noncomplete connected layer component of rank r-1 and clique number r. Its maximum cliques inject to maximum cliques of the parent, adding exactly one vertex. For a first layer this vertex is the root, and for a farther layer the parent cannot contain two vertices outside the layer. The clique-tree centroid is weighted on maximum cliques. A branch attachment is its adjacent node intersected with C, a proper subset of C. Edges between outside vertices of different branches do not exist; any edge from a branch to C uses a vertex in its attachment.

**Strict centroid lemma.** If the parent has maximum-clique count N<2A, where A=M_(r-1), every branch of every maximum-clique weighted centroid has weight strictly less than N/2.

Indeed, for any centroid C every root in C must have its required rank-(r-1) child in the first layer containing the other centroid vertices: otherwise that component avoids C and has at most N/2<A maximum-clique parents. Thus every v in C has incidence w(v)>=A. If a branch has weight exactly N/2, its adjacent clique K is also a centroid: its branch back toward C has weight N/2, and all its other branches have weight <=N/2. Since C,K are distinct maximal cliques, take v in C minus K. Running intersection forces all maximal cliques containing v outside the branch through K. Hence w(v)<=N/2<A, contradiction.

**Active-part refinement of the cut-vertex concentration lemma.** Let H be sharp connected chordal of rank q>=2 and x a vertex. For every component J_i of H-x set H_i=H[J_i union {x}], and let v_i be the number of maximum cliques of H in H_i. Set b=M_(q-1). If every v_i<3b/2, then at least two distinct parts H_i are *active*, meaning that BFS from x in H_i has a positive connected layer component of rank q-1 (thus clique number q and at least b maximum cliques).

Proof. The H_i partition the maximum cliques of H and preserve distances within each part. Every root in H_i minus x has all its layer components either within H_i, or wholly in some other J_l. In the latter case the components coincide exactly with the corresponding BFS components from x in H_l, with all layer indices shifted by d(root,x); this follows since all paths between different components of H-x pass through x, and no outside vertex can be at the same distance as x. Every qualifying child in such an external part makes that part active. Root x itself forces at least one active part.

If exactly one part H_i were active, all roots in H_i (including x) would have a qualifying child inside H_i. Their maximum cliques extend to maximum cliques of H within H_i, so H_i has clique number q+1 and its maximum-clique count is v_i. The exact root-only contraction lemma in the optimal-base proof applies: every root having a positive noncomplete child of clique number q with >=b maximum cliques forces v_i>=3b/2. This contradicts the strict hypothesis. Therefore at least two parts are active, each consuming at least b distinct maximum-clique parents. This does not use a deletion argument or hereditary monotonicity of F.

## 3. Equality forces a triangular centroid

Write r=2j+1>=3, N=M_r=3B, A=M_(r-1), B=M_(r-2)=2*3^(j-1). The even-rank lower bound in the optimal-base theorem gives A>=ceil(7B/4)>7B/4, since B=2 times an odd integer. In particular

    N < 7A/4 < 2A.

For r=3 use A=4,B=2, with the same strict inequalities. Take an arbitrary maximum-clique weighted centroid C. The centroid incidence argument gives w(v)>=A for every v in C and |C|>=3. The strict centroid lemma gives branch weight <N/2=3B/2.

As in the optimal-base proof, no outside vertex sees four centroid vertices. Indeed, their total incidence >=4A is at most N+3D where D counts cliques containing at least two of the four; at an outside root adjacent to them, a required layer must be farther-layer and avoids those D parents, so D<=N-A. This gives N>=7A/4, contradiction. Thus every maximal clique other than C meets it in <=3 vertices. If s=|C|>=6 and e=1 if C is maximum, else 0, then

    sA <= 3N+(s-3)e.

For r>=5, A>=11, so N<7A/4 contradicts this inequality for s>=6. For r=3 already s<=4. A five-clique centroid can occur only for r>=5, in which case it is not maximum. The five-element complement-pair argument in the optimal-base proof used only N<7A/4, not N<3B, so excludes s=5 here as well. Explicitly, let L count maximum-clique masks of size <=2; 5A<=3N-L. For each occurring triple mask at least A-L>0 compatible triple masks (counting multiplicity) intersect it in precisely one vertex, by rooting outside at such a clique and excluding bad parents. Two compatible triples have disjoint two-element complements, so their two sets of compatible triple masks are disjoint. Thus 2(A-L)<=N-L, giving N>=7A/4, contradiction.

We exclude s=4 with the active-part lemma. If no outside clique meets C in three vertices, then 4A<=2N+2e, impossible (r=3 gives 16>14, r>=5 gives e=0 and N<7A/4). Thus there is an outside vertex u adjacent to three centroid vertices D=C minus {x}. Its required rank-(r-1) child H cannot be first layer or avoid C; it is the second-layer component containing x and meets C exactly there.

For each component J_i of H-x, its vertices lie in one original clique-tree branch, and all maximum cliques of H in H_i=H[J_i union {x}] extend to distinct maximum cliques of that branch. Each part's count is therefore <3B/2, by the strict centroid lemma. The active-part refinement forces at least two parts each with >=B maximum cliques. Their extensions occupy at least 2B distinct parent maximum cliques. Every such parent contains at most one vertex of D (all three lie outside the layer and a sharp extension adds only one vertex), so its mask on C has size <=2. The remaining N-2B=B parent cliques have masks of size <=3 except possibly C itself. Consequently

    4A <= sum_(v in C) w(v) <= 2(2B)+3B+e=7B+e.

For r>=5, C is not maximum, e=0, whereas A>7B/4. For r=3, A=4,B=2,e<=1, so 16>15. Contradiction in both cases. This proves that C is a triangle.

## 4. Branch structure at equality

Call a branch heavy if it has at least B maximum cliques. At most three branches are heavy, since N=3B. For any pair of C vertices, at least 2A-N>0 maximum cliques contain both. Since C is a triangle and omega(G)=r+1>=4, such a clique contains an outside vertex adjacent to the pair and not to the third vertex x. Root there; the required rank-(r-1) layer H is the distance-two component containing x, and meets C only at x. As in the four-centroid case all parts H_i from H-x have counts <3B/2. At least two are active, consuming >=B distinct parent maximum cliques each. They must occupy distinct original branches, since one branch has total weight <3B/2<2B. Both branches are heavy and both attach to x, because the corresponding H_i are connected to x.

This holds for every x in C. If there were only two heavy branches, both would have to attach to all three vertices, impossible. Therefore there are exactly three heavy branches, each of weight B, and all other branches have weight zero. Each centroid vertex lies in at least two of the three attachments, so their total size is at least six. Each attachment is proper and has size at most two, hence all have size two and each vertex occurs exactly twice. Equivalently the three attachments are the three distinct pairs of C.

Fix a heavy branch with attachment pair {x,y}, and denote the third centroid vertex by z. Choose u from the clique adjacent to C in the heavy branch with attachment {y,z}, outside C. Thus u sees exactly y,z in C. The required rank-(r-1) child H meets C exactly in x and is its distance-two component containing x. The heavy branch of u cannot meet H: its outside vertices have no edges to x or to outside vertices of any other branch, and H is connected and avoids y,z. The two active parts must therefore come from the other two heavy branches, in particular the fixed branch {x,y}. Each uses at least B parent maximum cliques and the fixed branch has exactly B, so the active part has exactly B maximum cliques of H, and their injected parents exhaust the branch's maximum cliques of G.

Every outside vertex of the fixed branch belonging to H is adjacent to y: it has distance two from u, no edges to the branch of u, and its centroid neighbors lie in {x,y}, whereas u sees y,z. Any length-two path from u to that vertex therefore has intermediate vertex y. Since x is also adjacent to y, every maximum clique of this active part has common predecessor y in the first layer of u. We may choose y for all of its extensions into G, so every maximum clique of the fixed branch contains y.

Interchanging x and y, root from the heavy branch with attachment {x,z}. The same reasoning shows that every maximum clique of the fixed branch contains x as well. Thus all its maximum cliques contain its attachment pair.

Return to H and the active part of the fixed branch. Since all its injected parent maximum cliques contain x and x belongs to H, their intersections with H (the child maximum cliques) contain x. By activity there is a positive connected BFS component J of rank r-2 in this part, rooted at x. Its clique number is r-1 and it has at least B maximum cliques. Each extends into a maximum clique of the part H_i (adding one vertex), and there are exactly B such parents, so M(J)=B. Every parent contains x; J must therefore be in the first layer from x, since vertices in farther layers are nonadjacent to x and cannot extend to a clique containing x. Hence all vertices of J are adjacent to x, and by the preceding distance-two path argument also to y. J lies wholly in the fixed branch outside C. It is induced in G (a layer component of an induced layer component), connected chordal, sharp of rank r-2, and attains M_(r-2).

The argument applies to each of the three heavy branches. Their induced subgraphs J have no edges between branches, and each is complete precisely to its attachment pair within C. This is the claimed structure.

## 5. Induced amplifier and vertex minimum in the equality class

At r=1, a connected chordal sharp graph with exactly two maximum cliques has clique number two. It is a tree with exactly two edges, hence P3. Inductively, each of the three induced J of rank r-2 and minimum maximum-clique count contains Q_(r-2). Taking those induced copies together with C gives exactly Q_r, by the branch attachment structure and absence of interbranch edges. This proves the induced containment assertion for all odd ranks.

The triangle amplifier Q_r is itself sharp and attains M_r, by the optimal-base proof and Agent55's module-safe amplifier. Its order obeys |Q_r|=3|Q_(r-2)|+3 with |Q_1|=3, hence |Q_(2j+1)|=(9*3^j-3)/2. Every equality-class graph has at least that many vertices. If the order equals this number, the induced Q_r already occupies every vertex, proving uniqueness up to isomorphism.

This determines the full odd-rank maximum-clique equality class's forced induced core, and its exact smallest order. It is not a classification of all sharp graphs, not an unrestricted minimum-vertex result, and does not settle even-rank maximum-clique counts. No new original solution is counted.
