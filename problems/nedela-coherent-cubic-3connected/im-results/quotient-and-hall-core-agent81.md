# A finite contextual algebra and a deficiency-core conversion for coherent cubic partitions

Agent 81, 2026-12-13. Author-level partial results toward Nedela--Seifrtova--Skoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), 114039, Conjecture 1.5, DOI 10.1016/j.disc.2024.114039, preprint arXiv:2309.11606v1. The conjecture asserts that a 3-connected cubic graph admits a coherent decycling partition exactly when it is upper-embeddable. The unrestricted conjecture remains open here.

## 1. Two theorems

**Theorem A (unbounded factor subclass).** Let G be a simple 3-connected cubic graph constructed by vertex 3-sums from copies of K4, K3,3, the cube, and the Wagner graph (the 8-vertex Mobius ladder), using arbitrary port permutations and any finite tree of factors. Then G has a coherent decycling partition if and only if G is upper-embeddable.

This is not a finite whole-graph census. The number of factors, their arrangement and the number of factors with odd Betti number are unrestricted. In particular it goes beyond the source's sufficient condition of at most one odd-Betti canonical factor for this subclass. The proof is a 15-element finite contextual invariant, with exhaustive factor-composition checks and a separate Lean check of the terminal gluing table.

**Theorem B (analytic triangle-substitution conversion).** Let H be a simple 3-connected cubic graph, let D be a set of its vertices, and replace every vertex in D by a triangle, connecting the three old incident edges to distinct triangle vertices. Suppose the resulting graph G has an incoherent stable partition whose independent decycling set contains at most one ordinary (unexpanded) vertex. Then G has a coherent partition. If H is cyclically 4-edge-connected, the same statement holds with at most two ordinary vertices in the independent decycling set.

No restriction on the sizes of H or D is made. The proof gives a more general obstruction-core criterion for any number of ordinary decycling vertices, when H minus these vertices is connected.

## 2. Definitions and elementary degree count

Write A for the induced-forest side and J for the decycling side. If c is the number of components of G[A], t the number of edges of G[J], j=|J| and n=|V(G)|, then counting cross edges in a cubic graph gives

    4j = n + 2c + 2t.

A stable partition is one with (c,t) in {(1,0),(1,1),(2,0)}. It is coherent when c=1. These are precisely the stable partitions of the source; the parity of n excludes the inappropriate cases automatically. The source Theorem 1.3 gives stable iff upper-embeddable, so it suffices to convert stable existence to coherent existence.

## 3. Exact three-port signatures

A fragment has three distinguished outgoing half-edges (ports), numbered 0,1,2. A partial coloring A,J of the fragment is eligible if the induced A-subgraph is acyclic and the induced J-edge count k is at most 1. Its signature state records:

- three labels, one for each port: -1 if its incident vertex is in J, otherwise the component of the induced A-forest containing that port vertex;
- the number l of A-components touching no port;
- the number k of J-J edges already present internally.

Canonicalize nonnegative labels in their first-occurrence order. There are exactly 15 canonical triples (choose a subset of active ports and a set partition of it), so restricting l,k to 0 or 1 gives 60 states. The set of states actually attainable is the raw signature of the fragment.

Discarding k>=2 is valid because gluing can only increase the J-edge count. Discarding l>=2 is also valid for *any* final stable or coherent gluing along the three ports: if any other A-component exists it cannot connect to either closed component, so the final A-forest has at least three components. If no other A-component exists, both sides have all their port vertices in J and all three joining edges are J-J, again impossible. This argument also applies to abstract states, which need not be physically realizable.

Gluing states is exact: contract each open A-tree to a labeled component; a joining A-A edge unites its components, and if they already coincide it creates a cycle and the gluing fails. Joining J-J edges increase k, while mixed edges do nothing. Closed components remain separate. The final type is 2 if there is exactly one A-component and k<=1; 1 if there are exactly two A-components and k=0; 0 otherwise. For signatures take the maximum over all pairs of their states. State type 2 is preferable to type 1, but either counts as stable.

For a signature S define its **context key** to be two 60-bit masks (U,V). The bit for each single context state q is set in U if gluing S to {q} has type >=1, and in V if it has type 2. Therefore equal context keys imply equal gluing types against every possible context signature, by taking a union of tests against single states.

### Substitution congruence

Consider a finite network of three-port slots and joining edges, with three external ports, into which signatures are inserted. To determine its output signature, enumerate one state from every slot and glue along internal edges, keeping the partition of the remaining external A-ports, closed components, and k. Discard cycles, excessive k or excessive closed components. This gives exactly the attainable raw signature for genuine fragments; for abstract signatures it defines the same combinatorial operation.

If the signature of one slot is changed to another with the same context key, the output context key is unchanged. To prove this, fix any external context state and choices of all other slot states. Join the external context and all other slots, leaving the marked slot open. The resulting object has exactly the three ports facing the marked slot, with a well-defined A-component partition and J-edge count. If a cycle or at least two J-edges has already arisen, no completion is possible. If there are at least two closed A-components, no accepted completion is possible by the discard argument above. In all other cases this object defines one of the 60 context states. Its final type with the marked slot depends only on that slot's key. Take the maximum over the fixed external context and other choices. This proves equality for each external context state, hence congruence, including when some inserted signatures are abstract representatives rather than actual fragment signatures.

The elementary component gluing is associative in the sense required here: cycle detection and connectivity are those of a graph of trees joined by edges. The same discard argument justifies intermediate pruning of states with two closed components.

## 4. The finite invariant and exact certificate

The following 15 signatures are representatives of the context keys. In this table, (a,k) denotes the state in which a is the binary mask of A-ports, all active ports (if any) are in a single A-component, l=0, and k is the internal J-edge count. These representatives are used only via their keys. They are **not** asserted to be full raw signatures of fragments.

    [(0,0),(7,0)]
    [(0,1),(6,0),(5,0),(3,0)]
    [(0,0),(6,1),(5,1),(7,0)]
    [(0,1),(6,0),(5,0),(7,1)]
    [(0,0),(6,1),(5,1)]
    [(0,1),(3,0),(7,1)]
    [(0,1),(5,0),(7,1)]
    [(0,1),(6,0),(7,1)]
    [(0,1)]
    [(3,1)]
    [(5,1)]
    [(6,1)]
    [(6,1),(5,1)]
    []
    [(0,1),(7,1)]

The C++17 certificate [CoherentQuotient81.cpp](../sims/CoherentQuotient81.cpp) is deterministic and has no external data dependencies. It constructs the 60 states, computes all state-pair gluing outcomes, and checks:

1. The 15 representatives have distinct keys; the empty key and the singleton-vertex key are included.
2. All six port permutations of each representative have a key in the table (90 tests).
3. Gluing any two representatives never has type 1 (225 ordered pairs).
4. For each of the four factors, delete a root and replace each remaining vertex by an arbitrary representative. The context key of the resulting fragment is in the table.

The graph constructions are literal: K4 all pairs; K3,3 complete cross pairs; cube on 3-bit strings with one-bit differences; Wagner graph an 8-cycle with four opposite-vertex chords. Each is vertex-transitive, so choosing root 0 suffices. At each slot the port indices are the increasing neighbor order; arbitrary bijections are covered by item 2.

For item 4, every assignment of representatives is covered. An empty input forces the empty output; two inputs with only k=1 states cannot yield k<=1. There are eight representatives permitting k=0, six nonempty representatives forcing k=1, and one empty representative. Consequently for m slots the number of nontrivial assignments is exactly 8^m + 6m*8^(m-1). The checker runs a depth-first enumeration of these assignments, and for each enumerates the Cartesian product of their individual states (pruning only by additive closed-component and J-edge counts). It uses disjoint sets to implement the exact gluing defined above, then checks the two-mask key by set membership.

Observed complete output (g++ -O3 -std=c++17, assertions enabled):

    15 distinct keys; base, 90 port permutations, 225 gluing pairs passed
    K4 1664 nontrivial tuples passed
    K33 155648 nontrivial tuples passed
    cube 13107200 nontrivial tuples passed
    Wagner 13107200 nontrivial tuples passed
    CERTIFIED

Total nontrivial composition assignments: 26,371,712. Exact C++ Git blob: 97e9e70eae96c0db6fe685f415965f7f4e0b01fc.

The independent [Lean 4.36.0-rc2 terminal-table certificate](../formal/CoherentQuotient81.lean), blob ebccdde2925aabc62e5a054b97e1dde6ef21d4bc, encodes the displayed table in the simpler active-mask representation, computes the gluing of all pairs, and proves no stable-only pair by kernel evaluation. It passed with only propext. For these representative states there is at most one open A-component on each side and no closed component, so two or more A-A joining edges form a cycle, and otherwise the component count is the number of nonempty active masks minus the A-A edge count. This gives the independent simple gluing evaluator in Lean. The large composition check is C++, not fully formalized.

Reproduction:

    g++ -O3 -std=c++17 sims/CoherentQuotient81.cpp -o /tmp/coherent81
    /tmp/coherent81
    lean --error=hasSorry -DwarningAsError=true formal/CoherentQuotient81.lean

## 5. Proof of Theorem A

View the construction as a tree of factors: an edge of the factor tree specifies the two deleted vertices whose three incident half-edges are matched. Each unused factor vertex represents a retained singleton. Choose a retained vertex as a root, delete it, and root the factor tree at its factor. (There is such a vertex, e.g. in any leaf factor.) Each other factor contributes its rooted fragment with the vertex at the parent interface deleted, and each remaining slot contains either a singleton or the recursively constructed child fragment. Induction from the leaves, using item 1, the substitution congruence, arbitrary port-permutation closure, and item 4, proves that every such rooted fragment has one of the 15 keys. In particular G minus the retained root vertex does. Gluing it to the singleton root gives the original graph; by item 3 and context equivalence this gluing cannot have type 1. Thus if a stable partition exists, a coherent partition exists. Conversely a coherent partition is stable, and the source Theorem 1.3 completes the equivalence with upper-embeddability. This proves the claimed subclass for arbitrary tree size, not merely for the tested finite factors.

## 6. Triangle expansions and a cographic deficiency core

We now give the independent analytic proof of Theorem B. Let Z be the set of ordinary vertices in J in a stable *incoherent* partition of G. In particular J is independent and G[A] has two components. Every expanded triangle has exactly one J vertex: it cannot have zero because A is acyclic, and cannot have two because J is independent. The two A vertices are joined, and the port at the J vertex is inactive.

Set K=H-Z, and assume K is connected. Each v in D chooses one edge of K incident to v (its inactive port); it cannot choose an edge to Z, because this would be J-J. No edge is chosen by two vertices of D, for the same reason. Let F be this set of edges. Contracting the A-edge in each triangle gives precisely K-F, which is a spanning forest with two components. Hence |D|=|F|=beta(K)+1, where beta(L)=|E(L)|-|V(L)|+c(L) denotes cycle rank for an arbitrary graph L.

Let M be the cographic matroid of K, with rank

    r(S)=|S|+1-c(K-S)=beta(K)-beta(K-S),

where K-S deletes edges only. Its independent sets are edge sets whose deletion leaves K connected. Let P_v be the set of permitted inactive edges at v, all the K-edges incident to v in the triangle case. For X subset D, put S_X=union_{v in X} P_v and h(X)=|X|-r(S_X).

Rado's independent-transversal theorem: a family of edge sets has a transversal independent in M iff each subfamily indexed by X has r(S_X)>=|X|. See Rado (1942), *A theorem on independence relations*, Quart. J. Math. 13, 83-89; also Schrijver, *Combinatorial Optimization*, Corollary 41.1c. We use only this standard finite theorem, not an unproved matroid claim.

There is an independent partial transversal of size |D|-1: restore any edge of F that connects the two components of K-F (there is one since K is connected), and retain the other assigned edges. Therefore h(X)<=1 for all X. Moreover h(D)=1, since r(S_D)<=beta(K)=|D|-1 and the partial transversal has that rank.

The function h is supermodular: S_{X union Y}=S_X union S_Y and S_{X intersection Y} is contained in S_X intersection S_Y; rank submodularity gives h(X)+h(Y)<=h(X union Y)+h(X intersection Y). All sets with h=1 are consequently closed under intersections. Their intersection C is nonempty since h(empty)=0, has h(C)=1, and is their unique inclusion-minimal member. We call C the deficiency core.

**Single-vertex repair.** For any v in C, all subfamilies of D-{v} have h<=0, hence by Rado there are distinct inactive edges assigned to D-{v} whose deletion leaves K connected. They number beta(K), so the remainder is a tree. If v is a triangle adjacent to an ordinary J vertex in Z, choose that port as its inactive edge instead. This creates exactly one external J-J edge and deletes no further K-edge, yielding a coherent partition. The same reasoning applies to a generalized decorated slot which permits an all-A connected state with exactly one internal J-edge: replace its old state by this state. This generalized observation is conditional on the specified states and is not an assertion that every decoration admits them.

**Double-port repair.** Suppose every v in C has all incident K-edges permitted and degree three in K. If C contains an edge e=uv, we claim it is possible to assign this same edge to u and v, and assign distinct other edges to all remaining D vertices, so that deleting the set of distinct assigned edges leaves K a tree. This will give a coherent partition with the sole J-J edge between the two triangles.

Proof. For W subset C the set S_W consists of all K-edges incident to W, hence

    h(W)=|W|-beta(K)+beta(K-W),

where the last deletion removes vertices. Put B=K-C. Since h(C)=1 and h(W)<=0 for every proper W subset C, we obtain for every nonempty Y subset C

    beta(B+Y)-beta(B) <= |Y|-1,

where B+Y is the induced subgraph on V(B) union Y. Equality holds for Y=C, and for Y=C-W whenever W is a proper subset of C with h(W)=0.

For X subset D-{u,v}, we need r(S_X union {e})>=|X|+1. If h(X)<0 this is immediate. Otherwise h(X)=0, since X misses members of C. Put W=C intersection X. Supermodularity implies h(W)=0 and h(C union X)=1, because h(C)+h(X)=1, h(W)<=0 and h(C union X)<=1. Equality also holds in the rank submodularity chain, so

    r(S_C)+r(S_X)=r(S_C union S_X)+r(S_W).

It follows that cl_M(S_C) intersection cl_M(S_X)=cl_M(S_W): the flat on the right is contained in the intersection, and the rank of the intersection is at most r(S_W) by rank submodularity on the two flats; a proper containment of flats would increase rank.

Now Y=C-W contains u and v. Equality holds in the displayed beta-increment bound for Y. If e were a bridge of B+Y, deleting e would separate its endpoints into different connected components. Group the vertices of Y according to the components of (B+Y)-e; there are at least two nonempty groups. Every component of B lies in one such component, and cycle-rank increments over the groups add: there are no edges between different groups except the removed bridge, and components of B disjoint from a group contribute zero to its increment. Therefore beta(B+Y)-beta(B) <= sum_{groups Y_i} (|Y_i|-1) <= |Y|-2, a contradiction. Thus e lies on a cycle of K-W. It is not in cl_M(S_W), because deleting e from K-W strictly lowers cycle rank, increasing r(S_W union {e}). Since e belongs to S_C, the flat equality gives e not in cl_M(S_X). Hence r(S_X union {e})=r(S_X)+1=|X|+1 as required. This argument with X empty also proves e is not a loop of M.

Contract e in M. The rank on any set T in the contracted matroid is r(T union {e})-1; Rado now gives an independent transversal of the families indexed by D-{u,v}, with e removed from their sets. (Contracted e can equivalently be omitted because it is a loop in the contraction.) Adding e gives an independent set of beta(K) edges, whose deletion leaves a spanning tree. Assign the remaining vertices their transversal edge and assign both u,v the edge e. All inactive port edges within K are deleted in the A-side, with exactly one double inactive edge; this means exactly one J-J edge. Expanding the connected A-edge inside each triangle gives the claimed coherent partition. QED.

Consequently, in a triangle-expanded graph, **if K is connected and the deficiency core contains either a vertex adjacent to Z or an internal edge, the partition can be repaired**. In the only remaining case, C is independent, disjoint from Z and with no edges to Z, so its K-degrees are three and h(C)=c(K-C)-|C|-1=1. Hence K-C has exactly |C|+2 components.

## 7. At most two ordinary J vertices

When |Z|<=1, 3-connectivity ensures K connected. If neither repair applies, C and Z are independent, with no edges between them. Each of the |C|+2 components of H-(C union Z) has at least three outgoing edges, by 3-edge-connectivity. Since C union Z is independent, the total number of these edges is 3(|C|+|Z|). Thus |C|+2<=|C|+|Z|, impossible. This proves the first assertion of Theorem B.

Now suppose |Z|=2 and H is cyclically 4-edge-connected (K is still connected by 3-connectivity). In the remaining case equality holds in the boundary count, so every component R_i of H-(C union Z) has a 3-edge boundary. Each is a singleton: in a cubic graph a connected side of a 3-edge cut with more than one vertex has a cycle, by the degree count; the other side has at least |C|+|Z|>=3 vertices and must also contain a cycle (an acyclic side of size s and c' components has boundary s+2c', which can be 3 only for a singleton). Cyclic 4-edge-connectivity excludes two cyclic sides.

Hence H is bipartite with parts C union Z and R, both of size |C|+2, where R is the singleton remainder. If d=|D| and N=|V(H)|, the incoherent stable degree count applied to G with |V(G)|=N+2d and |J|=d+2 gives 4(d+2)=N+2d+4, hence d=(N-4)/2=|C|. Since C is a subset of D, this forces D=C; the vertices of R are ordinary and all belong to A.

There is a direct constructive repair in this bipartite case. Fix one of the two vertices x in Z. For each v in C union {x}, let P'_v be the three possible unordered pairs of its three neighbors in R. Work in the graphic matroid on the complete graph on R. For any nonempty subfamily X of C union {x}, form the graph on R that is the union of the triangles on the neighbor triples of its vertices. In each nontrivial component, let t be the number of triples it contains and r the number of R vertices. Counting bipartite incidences in H gives 3t<=3r, and equality would saturate all degrees of those R vertices within the selected triples, separating this nonempty component from the rest of connected H. This is impossible because the other vertex of Z is not selected. Thus r>=t+1 in every such component. The graphic rank of the union of the pair sets is at least the number of selected triples, after summing r-1. By Rado choose one pair for each v in C union {x}, all independent. They form a spanning tree on R, since there are |R|-1 pairs.

Replace the chosen pair of x by a path through x, and similarly replace each chosen pair from C by the A-edge path through its corresponding triangle, with the third port inactive. Equivalently first use an abstract pair-tree on R with x as a subdividing vertex. Add the third edge from x to its remaining neighbor. This creates a unique cycle containing at least one of the pair-edges from C, since the third neighbor is distinct from the original two. Choose a vertex v in C whose pair-edge lies on this cycle, and remove that pair-edge. Now the graph on R with x and the remaining chosen pairs is a tree. Expand each other triangle into its A-edge with the selected two active ports. At triangle v put two vertices in J and its remaining vertex in A, attached as a leaf to its R neighbor. The other vertex of Z stays in J. This gives a tree on the A-side; the only J-J edge is the internal edge at v, since all its external neighbors belong to R and all other triangles have just one J vertex. Thus it is coherent. This proves the second assertion of Theorem B.

## 8. Scope and remaining work

- The finite algebra is exact under every three-port substitution context, but closure has been established only for the four named factors, not arbitrary cyclically 4-edge-connected factors. In particular this is a finite exhaustive certificate for an infinite subclass, not a proof of Conjecture 1.5.
- The analytic argument leaves the case of disconnected K or an independent deficiency core disjoint and nonadjacent to at least two ordinary J vertices; the special |Z|=2, cyclically 4-edge-connected case is resolved above. If H has more ordinary J vertices, the equality-based bipartite argument does not follow. Arbitrarily restricted port signatures need not satisfy the hypotheses of double-port repair.
- Source: Roman Nedela, Michaela Seifrtova, Martin Skoviera, *Decycling cubic graphs*, Discrete Mathematics 347 (2024), 114039, https://doi.org/10.1016/j.disc.2024.114039 ; https://arxiv.org/abs/2309.11606. Theorem 1.3 is the stable/upper-embeddable equivalence; the paper settles cyclically 4-edge-connected graphs and certain 3-sum constructions, but states the general 3-connected conjecture. The present proofs use a finite contextual abstraction and the cographic independent-transversal criterion, respectively. Independent mathematical review and scoped novelty verification are pending.

The distinct asymptotic Problem 1.6 is addressed by the complete candidate in [the neighboring dossier](../../nedela-almost-all-coherent-cubic/README.md); the proofs above are not counted as another solved original.
