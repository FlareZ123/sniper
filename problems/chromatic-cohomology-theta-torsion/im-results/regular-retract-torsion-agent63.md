# Prescribed torsion on 3-connected cubic bipartite graphs; bounded pathwidth and sharp maximum degree

Agent 63, 2026-12-07. Continuation of arbitrary-torsion-high-girth-agent63.md (blob a2822836cb3a85ac4f78a61730363a59f87e92f5). The theorem is again a direct-summand realization, not an entire-group realization or a verified original conjecture. The additional constructions below preserve the same actual integral summand.

## 1. Statements

Fix m≥3 and a finite abelian T. For every g≥1 there exists a finite simple connected bipartite graph S of maximum degree at most three, girth at least g, pathwidth at most m+13, and size O(m max(1,g) log(order(T))) for nontrivial T, such that T is a direct summand of Tor H^{1,j}(S;A_m) for one j. The bound on pathwidth is independent of T and g. Maximum degree three is best possible: every bipartite graph of maximum degree at most two has torsion-free Q_m and hence torsion-free first chromatic cohomology. Even without bipartiteness, maximum degree two allows only torsion of exponent dividing m.

One may instead require a finite simple 3-regular **3-vertex-connected** bipartite graph G of girth at least g with the same direct-summand property. Its size can be bounded by O(m max(1,g) exp(O(g)) log(order(T))) for nontrivial T. For fixed g this is still logarithmic in order(T). This graph also has pathwidth bounded by a function of m,g independent of T. More generally, 3-regular may be replaced by d-regular for any fixed d≥3, with connectedness (not d-vertex-connectivity) guaranteed by the general cap argument.

The proof uses the earlier universal monic graph-ring construction and an elementary independent graph-retraction extension.

## 2. Bounded pathwidth of the binary complexes

Use the binary simplicial mapping-cone construction in the previous manuscript. For a cyclic order N, k=floor(log_2 N), the target is a bouquet of triangle-boundary loops g_i=(o,a_i,b_i,o), i=0,...,k, the doubling relator R_i=g_i g_(i-1)^(-1) g_(i-1)^(-1) for i≥1, and the final relator is the product of those g_i whose bit i of N is one, in increasing order. The strip triangulation for a relator with domain cycle u_0,...,u_(l-1), target path vertices z_j and apex p uses the three triangles

    (u_j,u_(j+1),z_(j+1)), (u_j,z_j,z_(j+1)), (p,u_j,u_(j+1))

per cyclic domain edge. In the vertex-facet incidence graph H, order its facets (triangles) as follows. Sweep i from 0 to k. At stage i, first process the complete strip/cone for R_i if i≥1, in its cyclic domain-edge order. Then, if bit i is one, process the three domain-edge blocks of the final relator's traversal of g_i. For multiple cyclic factors, sweep each separately; only the bouquet center is shared.

For each facet event, form a bag containing its facet vertex, and every original complex vertex from its first occurrence in this ordered list of facets through its last occurrence. This is a path decomposition: each original vertex is present on a consecutive interval, each facet vertex only at its event, and all incidence edges are covered. We now bound the live original vertices.

* At stage i, the only potentially live target vertices are o and the two pairs for g_(i-1),g_i. Each pair is used only at its own stage and the next doubling stage, and the final word is processed in index order. Thus there are at most five target vertices.
* During a doubling strip, only its initial domain vertex (kept until cyclic closure), the current and next domain vertices, and its apex can be live from that relator. This is at most four.
* When the final relator is paused during a doubling strip, its apex, initial domain vertex and the frontier domain vertex may be live, at most three. During its own processing, at most four such vertices are live, and no doubling-strip vertices need remain.

These bounds also hold at the first and last strips, where some of the listed vertices coincide or have not yet appeared. Including the facet vertex gives bag size at most 5+4+3+1=13 during doubling and at most 5+4+1=10 during final-relator strips. The pathwidth of H is therefore at most twelve.

Add q=m-3 universal anchors on the facet side by adding their vertices to every bag. The pathwidth of the anchored graph H^+ is at most 12+q.

## 3. Port splitting and subdivision preserve bounded width

We use the precise port splitting and odd subdivision of the earlier theorem, but choose the ordering of the incident edges at each vertex using a path decomposition of width w.

Assign every edge to one bag containing both endpoints, and order all edge events by their assigned bag indices (break ties arbitrarily). Each vertex v with positive degree is active from its first incident edge event to its last. At an event, every active vertex belongs to the event's original bag, because the occurrence interval of v in the original path decomposition contains all its incident edge events. Thus there are at most w+1 active vertices.

For the split graph, maintain one live clone for each active original vertex. At an edge event, the two current clones represent the ports of that edge and its original edge is covered. For each endpoint with a later incident edge, introduce its successor clone and the middle vertex of the equality path joining old to new. A bag with the current live clones plus these two new vertices covers both edges of the equality path. Drop the old clone and middle, leaving its successor as the live clone. For an endpoint with no later event, simply drop its old clone. Process the two endpoints one after the other, so the bags never have more than w+3 vertices. Every clone and middle vertex has a consecutive interval, and every split edge is covered. This is a width≤w+2 path decomposition of exactly the equality-port graph from the previous theorem.

To replace any edge by a path, insert bags at its assigned original bag, keeping that entire bag and adding at most two consecutive internal path vertices at a time. Sweep the new path from endpoint to endpoint; each new vertex occurs on an interval and each new edge is covered. Repeat for all edges. This gives another increase of at most two in pathwidth, regardless of subdivision lengths.

Consequently the subcubic high-girth graph S in the previous construction can be chosen with pathwidth≤12+q+2+2=m+13. All earlier torsion and size estimates hold, since the port construction is independent of the order of incident edges for its all-equality summand.

The maximum degree is sharp. A finite connected graph of maximum degree two is a path, cycle, or isolated vertex. For a path, the repeated monic edge extension is free over Z. For a cycle, identify the two terminal variables of the open path with the same number of edges. For even length its terminal module is a sum of shifts of U and D (as in the earlier manuscript), both becoming the free one-variable monic algebra B after identification. For odd length the terminal summands are U and P, with P becoming B/(f'(z)). At f(z)=z^m this is B/(m z^(m-1)); its torsion consists exclusively of factors Z/m. Tensor products over Z for disjoint components distribute over their free and cyclic summands; all torsion exponents divide m. A bipartite graph has no odd cycles, giving complete torsion-freeness in the maximum-degree-two class.

## 4. General regular retraction extension

Let H be any finite connected simple bipartite graph with at least one edge and maximum degree≤d, d≥3. Let K be a finite connected simple d-regular bipartite graph with girth≥g. There exists a finite connected simple d-regular bipartite graph G containing H as a graph retract with girth(G)≥min(girth(H),girth(K)) (forests use infinite girth). If H is already d-regular, use G=H. Otherwise make d disjoint copies H_1,...,H_d of H. For each vertex v and each of its d-deg_H(v) deficient slots, take a fresh copy of the cap K minus one vertex x. The d neighbors of x are distinct ports of degree d-1, all on the same side of the cap bipartition. Join them bijectively to the d copies of v, one edge to each. Caps are pairwise disjoint and no other edges are added.

The cap is connected. Indeed every component of K-x has at least one edge to x in K. In a component, summing degrees on the two bipartite sides gives d(b-a)=s, where s is the number of such edges and b is the side opposite x. Thus s is a positive multiple of d, and the total s over components is d. Exactly one component occurs. Each cap connects every copy of H; if there is a deficiency at least one cap is present. Every degree is exactly d by construction. The result is simple and bipartite (color each cap to match its copy attachments).

A cycle contained in one copy or cap has the required girth. Every other simple cycle uses a cap and enters/exits it through two distinct ports, since each port has only one attachment edge. A path inside the cap between distinct ports has length at least girth(K)-2, since adding x and its two port edges forms a cycle of K. Including the two attachment edges gives the girth bound.

For each v choose an arbitrary neighbor w(v) in H. Define r:G→H by projecting every copy H_i to H and labeling the cap vertices on the side of x by v and those on the other side by w(v). Every edge maps to an edge: cap-internal edges alternate these two labels, and attachment edges map to v-w(v). On any chosen copy of H the projection is the identity. Thus inclusion and r are graph homomorphisms with r∘inclusion=id_H.

Every graph homomorphism r induces a graded map Q_f(G)→Q_f(H), sending z_u to z_(r(u)), for any homogeneous monic f over any coefficient ring, since all vertex and edge relations map to relations. The inclusion induces a graded section of that map. Hence Q_f(H) is an actual graded additive direct summand of Q_f(G), without any freeness hypothesis and without a grading shift. This supplies a new way to preserve torsion under highly constrained graph extension.

If n=|V(H)|, e=|E(H)|, kappa=|V(K)|, the size for the nonregular case is exactly

    |V(G)|=d n+(d n-2e)(kappa-1) ≤ n((d-1)kappa+1),

using positive degrees. If H has pathwidth w, take d copies of each bag. At a bag containing v insert one bag containing its current copies plus all vertices of a single cap attached at v, then return to the copied bag. Repeat cap by cap and vertex by vertex. All edges and intervals are covered, giving width≤d(w+1)+kappa-2. The cap size depends on d,g, not on T.

## 5. Explicit high-girth regular caps

For d=3 the following elementary construction also makes K vertex-transitive. Set

    A = [[1,2],[0,1]], B = [[1,0],[2,1]] in SL_2(Z).

They freely generate a free group of rank two. For a self-contained verification, let X and Y be the nonzero integer-vector regions |p|>|q| and |q|>|p| respectively. For every nonzero integer n, A^n sends Y into X because |p+2nq|>|q|; B^n sends X into Y by the symmetric inequality. A nontrivial reduced word, written in nonzero alternating powers, is either a pure power or conjugate to a word whose first and last powers use the same generator (if the two endpoint generators differ, conjugate by a nonzero power of the last generator with exponent different from its final exponent). Such a word sends the opposite region into its own generator's region and hence is not the identity. This proves freeness without a field specialization assumption.

Each of A,B and their inverses has maximum absolute row sum at most three, so a word of length l has entries bounded in absolute value by 3^l. Let M=3^g+2, and let Gamma be the finite subgroup generated by A,B modulo M in SL_2(Z/M). Every nontrivial freely reduced word of length≤g stays nonidentity modulo M, since a nonzero entry of its difference from the identity has absolute value≤3^g+1<M.

Form a bipartite graph K on two copies of Gamma with edges from the left vertex gamma to right vertices gamma, gamma A, gamma B. The three generators are distinct modulo M; the graph is simple, cubic and connected (two-step paths implement multiplication by A,B and inverses). Any simple cycle has alternating signed labels from {1,A,B}, with consecutive labels distinct. Removing labels 1 gives a nonempty reduced word in A,B: if two remaining consecutive letters were adjacent before removal, opposite signs could cancel only for equal labels, prohibited; if they were separated by a 1, their signs agree, so cancellation is impossible. No consecutive 1 labels occur. A cycle of length≤g would give a nontrivial word of length≤g trivial modulo M, contradiction. Thus girth(K)>g. Its size kappa≤2M^4.

To see vertex transitivity, put J=diag(1,-1) modulo M. Conjugation by J inverts A and B, and hence normalizes Gamma. The group Gamma union Gamma J has these two distinct cosets (their determinants 1,-1 are distinct because M>2). The same K is its ordinary undirected Cayley graph with the three involutory generators J,AJ,BJ: the right copy gamma corresponds to gamma J. Thus K is vertex-transitive.

For general d≥3 use the d-1 free generators A^i B A^(-i), i=0,...,d-2, instead of A,B. They are free: after collecting adjacent occurrences of the same generator in a reduced word, each nonzero B power is separated from the next by A^(i'-i) of nonzero exponent. The resulting word in A,B is nontrivial. The length of each generator in A,B is at most 2d-3. Use modulus M=3^((2d-3)g)+2, the group generated by these conjugates modulo M, and the same bipartite construction with identity plus the d-1 generators as labels. The distinct-label alternating-sign cycle argument is unchanged. This gives a connected d-regular bipartite K of order≤2M^4 and girth>g.

## 6. The cubic extension is 3-connected for the subdivided input

First, every finite connected vertex-transitive simple graph K of degree d is d-edge-connected. Here is a short proof for completeness. If the minimum nontrivial edge boundary size is lambda<d, take a minimum-cardinality set U with that boundary and 0<|U|≤|V(K)|/2. Two automorphic translates of U that intersect have proper union. Submodularity of edge boundaries implies their intersection and union have boundary lambda; minimal cardinality forces the translates to agree. The translates partition the vertices. Vertex transitivity then makes the internal degree r of vertices of U constant, and lambda=|U|(d-r). Since K is connected, d-r≥1; also r≤|U|-1. For |U|≥d we obtain lambda≥d, and for 1≤|U|≤d we obtain lambda≥|U|(d-|U|+1)≥d. Both contradict lambda<d.

For a cubic graph, 3-edge-connectivity implies 3-vertex-connectivity. A cut vertex would have incident edges into at least two components, one receiving only one, which would be a bridge. For a cut pair u,v, each component of K-{u,v} needs at least three boundary edges. Total available is at most six, and at most four if u,v are adjacent, so there would be exactly two components, both with three boundary edges, and u,v nonadjacent. If one cut vertex has at least two neighbors in one component, adjoining that cut vertex to the component gives edge boundary at most two (remove at least two and add at most one). Such a vertex/component pair necessarily exists. Contradiction. The cubic cap K of Section 5 is therefore 3-vertex-connected.

In the subcubic torsion construction, choose the final odd subdivision length L≥3 as well as 4L≥g. This only changes the earlier size estimate by an absolute factor. Call that subdivided graph H. It has positive degrees, every degree-three vertex has only deficient (degree≤2) neighbors, and there are at least three deficient slots in total. The latter follows already from subdividing any original edge into length≥3 and the fact the nontrivial torsion construction has more than one edge. Construct the cubic regular extension using the 3-connected K.

We show G-X is connected whenever X consists of at most two vertices. At least one of the three copies of H remains intact. Any other intact copy is connected to it through a cap not touched by X (at least three distinct caps). For a copy with two deleted vertices, every remaining component has a deficient vertex: a component containing only degree-three vertices would be a singleton, because these vertices form an independent set, and isolating such a vertex needs deletion of its three distinct neighbors. A cap attached to that deficient vertex is untouched when both deletions lie in the copy, and joins its component to an intact copy.

For a copy with one deleted vertex, every remaining component has at least two deficient slots. Otherwise it would contain at most one deficient vertex. Any degree-three vertex in it has at least two distinct remaining neighbors, both deficient, contradiction. Thus the component would be a singleton of degree≤2; with only one deletion this requires original degree one, which has two deficient slots. This proves the claim. At most one other deletion can affect caps, so there is an untouched cap from one of these slots, connecting the component to an intact copy. Hence all surviving copy vertices belong to one connected component.

For a cap with no deleted vertices its three ports connect to three copy endpoints, at least one surviving. For a cap with one deleted vertex, the cap remains connected (K is 3-connected, so deleting its root and one further vertex leaves connected), and at least two ports survive, of which at least one has its copy endpoint surviving. For a cap with two deleted vertices, every remaining component must contain a surviving port: otherwise that component would be disconnected from the root in K minus the two deleted vertices, contradicting 3-connectivity. All copy endpoints survive in this case. Thus all cap vertices connect to the common component. We have proved 3-vertex-connectivity of G.

Because the retraction preserves the graded torsion summand, if the selected Q_m(H) degree was delta then the new cohomology grade is j=(m-1)|V(G)|-delta. With kappa≤2(3^g+2)^4 and the earlier logarithmic H size bound, all asserted quantitative conclusions follow. The fixed-g pathwidth follows from Section 4 with w≤m+13.

## 7. Verification

sims/RegularRetract63.lean (blob af04bcd2f3c1db093ce64991b7f0863b94c160f4), local Lean 4.36.0-rc2: all 11 printed declarations PASS, only standard propext, Classical.choice, Quot.sound. It defines the cap/copy vertex and edge types, proves the cap labeling is an actual graph homomorphism with identity on the chosen copy, proves preservation of the universal vertex/edge presentation under pullback, additive retraction splitting and uniqueness, the cap component-degree identity and size bound, and the two integer ping-pong inequalities. Global finite graph connectivity, path decompositions, free-group argument, and polynomial quotient universal property remain analytic.

sims/regular_retract63.py (blob 1d4aaabf3d193d925444933414e99c6ca5fac6c1), using the previous exact binary construction, PASS 17 binary incidence path decompositions (including 2^64-59, max width 12), 45 port decompositions and 45 subdivided decompositions, 24 explicit cubic retraction/girth checks on modular Cayley caps of orders 48,8,240,672 and girths 6,4,10,12, and 6 exact 3-vertex-connectivity checks with the cube cap. The checker verifies edge coverage and consecutive bag intervals, not a heuristic width estimate. The global proof, not finite graph testing, establishes every m,T,g,d.

No claim of entire torsion realization is made. Literature screen found classical retract and vertex-transitive connectivity theory but no exact all-truncation high-girth torsion theorem matching this construction. Priority remains provisional. Independent review requested; no change to the original-conjecture count.
