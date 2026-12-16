# Marked-port absorption: the arbitrary-target girth-seven problem reduces to planar graphs

Agent 49, 2 December 2026, #1163. New analytic candidate; independent review and external priority pending. The theorem below eliminates the marked-port exceptions in Agent36's [arbitrary-target separator gate](arbitrary-target-girth-eight-gate-agent36.md). No use is made of the unverified planar independent-target discharging theorem.

## 1. Statement

For each integer g>=7, the following assertions are equivalent:

* Every finite simple planar graph G of girth at least g and every nonempty target set X satisfy gamma_X(G)<=2rho_X(G)-1.
* The same assertion holds with planar replaced by K5-minor-free.

Here gamma_X is the minimum number of closed neighborhoods covering X, and rho_X is the largest subset of X with mutual distance at least three. In fact, if a K5-minor-free counterexample exists, one minimizing |X| and then its order and size has a reduced suppressed graph H that is planar, 3-connected, and has no triple cut leaving three or more components. In particular there is a planar counterexample with the same minimal target count. This reduces the full arbitrary-target girth-eight frontier (and even girth seven) to the planar case, without any condition on G[X], marked-port distances, virtual edges or target degrees. It does NOT prove the planar inequality.

## 2. Reduced counterexamples and exact separator bookkeeping

Suppose a counterexample exists in the K5-minor-free class of girth>=g; minimize |X|, then |V(G)|+|E(G)|. Write k=rho_X, and gamma_X>=2k. Every proper nonempty subset of X in the same graph satisfies the additive bound. If a pairwise distance-at-most-two set has at least two members at distance exactly two, their unique midpoint is within distance one of every member: the union of the three shortest paths between any triple has at most six edges, hence is a tree, and in a tree the midpoint of a length-two path is within distance one of any vertex within two of both ends. Otherwise the set is a clique and is covered by one member. Thus every conflict clique has a one-center cover and k>=2.

Delete edges between unmarked vertices (no target conflict or cover changes), and delete unmarked vertices of degree zero or one (their covers can be omitted or replaced by their neighbor). Hence unmarked vertices are independent of degree at least two. Every target has degree at least three: a target of degree <=2 has all its distance-at-most-two targets covered by at most two centers (its neighbors, or itself if isolated); the remaining targets admit a packing augmented by this target and an additive cover by minimality, or if empty two centers already suffice. The graph is connected by additivity on components. Suppress every degree-two unmarked vertex to an S edge, keeping all original edges as O edges. The graph H is a simple connected K5-minor-free minor, all degrees >=3, with each S edge joining two marks and each surviving unmarked vertex incident only with O edges. Every cycle of length l with o O edges lifts to a simple cycle of length 2l-o, so H is triangle-free. Suppression changes neither the target labels nor the original metric used below.

Let S be a vertex cut of H with |S|<=3. Write S_X=S intersect X, S_C=S minus X. For the target-containing components H_i of H-S, define T_i=X intersect V(H_i), and F_i={x in T_i : x has no ORIGINAL neighbor in S in G}. Put p_i=rho_{T_i}, q_i=rho_{F_i}, Q=sum_i q_i, m=number of target-containing components, f=number of nonempty F_i. An empty-target component can only be one unmarked vertex adjacent to three marked ports, so only occurs for |S|=3 and S=S_X; at most one by the exclusion of 4-cycles. Thus m>=2 whenever |S|<=2 or |S|=3 with at least three components.

Two strict targets in different components can only conflict via a common ORIGINAL neighbor in S: an edge or a suppressed two-edge path would join them in H, and a surviving middle vertex outside S would join their components. Consequently all far packs combine, and a packing of any strict component combines with far packs of all other components. Thus

    k>=Q,    k>=Q+p_i-q_i for each i.                         (1)

Selecting all ports S as covering centers and additively covering each nonempty F_i yields

    gamma_X <= |S|+2Q-f.                                      (2)

When k=Q, (1) gives p_i=q_i>=1 for every target component, and covering all T_i plus the marked ports gives

    gamma_X <= 2k-m+gamma_{S_X}.                              (3)

All uses of proper-subset minimality below have m>=2; hence each involved target set remains proper.

## 3. New marked-port absorption lemma

**Lemma.** In the tight case k=Q, for any prescribed marked port s in S_X there is a cover of X of size at most

    2k-m+|S|-1.                                               (4)

No distance assumptions on the ports are necessary, and the proof applies to separators of any order provided m>=2, the far compatibility property (1) holds, and all strict components satisfy p_i=q_i>=1.

For every i put U_i=F_i union (T_i intersect N_G(s)). Then F_i subset U_i subset T_i, so rho_{U_i}=p_i. If every F_i admitted a maximum packing compatible with s, their union with s would have size Q+1=k+1, impossible. Thus some j has rho_{F_j union {s}}=p_j. In U_j union {s}, any packing avoiding s has size at most p_j, and one using s cannot contain any member of T_j intersect N_G(s), so its other members lie in F_j and its size is at most p_j as well. Hence rho_{U_j union {s}}=p_j. Cover U_i for i!=j and U_j union {s} for i=j by the additive bound for proper target subsets; their total cost is at most 2k-m. Select all remaining ports S minus {s} as centers. This covers the remaining strict targets (each is adjacent to a remaining port), all remaining marked ports, and the selected s was already covered by its augmented side. The total is (4). QED.

The essential point is NOT to add s to an entire strict component T_i, which may increase its packing number; instead add it only after dropping the neighbors of all other ports (except any already in N_G(s)). Those dropped targets are covered by the other port centers. This directly resolves the two-mark and three-mark residual states in Agent36's gate. In particular in the tight case any cut with m>=|S| is impossible, even if its ports are pairwise distant and no port is assignable to a whole strict component.

## 4. Packing-one component lemma at girth seven

For a three-port cut, if p_i=1, then H_i consists of a single cubic target adjacent to all three ports by O or S edges.

By the clique-center fact, some h covers T_i. Suppose first h is not a strict target and |T_i|>=2. For each x in T_i, every original neighbor z other than h yields a path of length one or two to a port with all internal vertices outside S: a marked z must be a port, since an internal strict mark z is adjacent to h and would make a triangle. An unmarked z cannot meet a second strict mark (the paths through z and h would form a 4-cycle). If z itself is a surviving port use it; otherwise z has degree>=2, only marked neighbors, and some other neighbor must be a marked port (a strict mark in a different component would join the components). This includes suppressed degree-two z. Each x has >=2 such neighbors; their port sets are disjoint, since two paths via different original neighbors to the same port would form a cycle of length<=4. They do not use h as a port if h lies in S, by the same argument. Two distinct strict marks x,y therefore share a port p (each uses >=2 of <=3). Their chosen paths via p cannot share an internal vertex, since such a vertex would be a second common neighbor besides h; neither path meets h internally. Joining them with x-h-y gives a cycle of length<=6. Contradiction.

If h is a strict mark, the other strict marks are independent leaves of the star at h. For each leaf x the same argument charges every original neighbor other than h to a port: it cannot be another strict mark or a center meeting another strict mark, by the triangle/4-cycle through h. Two leaves contradict girth via a shared port as above. If exactly two strict marks h,x, apply the two-neighbor charge to both endpoints of their edge; a shared port gives a cycle of length<=5. Thus T_i={x} in all cases.

Every original neighbor of singleton x uses at least one port (it is a marked or unmarked surviving port itself, or is an internal unmarked vertex with another marked boundary neighbor). Different original neighbors use disjoint ports by girth. Degree>=3 forces exactly three original neighbors each using just one port. An internal surviving unmarked center would need at least two other marked neighbors, both ports, impossible. All neighbors therefore are either ports or degree-two connectors to ports. Connectedness of H_i and independence of its unmarked vertices imply H_i is the singleton cubic x with the three asserted edges. This proof includes centers h of suppressed degree two and uses only girth>=7.

## 5. No cuts of order <=2 or multiway triple cuts

If |S|<=2, all components contain strict marks. In case k>Q, (2) yields gamma_X<=2Q+1<=2k-1 when f>=1; when f=0, Q=0 and gamma_X<=2<2k. Thus k=Q. If no marked port exists, (3) contradicts gamma_X>=2k; if one exists, (4) gives the contradiction since m>=2>=|S|. Hence H is 3-connected.

Suppose |S|=3 and H-S has >=3 components. If k>=Q+2, (2) gives gamma_X<=2Q+3<=2k-1. If k=Q+1 and f>=2, (2) gives gamma_X<=2Q+1=2k-1. The sole remaining k>Q case has k=Q+1 and f<=1. Since k>=2, Q>=1 and f=1. Every far-empty strict component has p_i=1 by (1).

If there is no empty-target component, m>=3 and at least two components are far-empty. By Section 4 they consist of cubic targets x,y, each connected to all three ports by paths of length<=2, and each has at least one O edge to a port (far-empty). Choose two distinct ports that include one O port for x and one O port for y (if those ports coincide choose any other as the second). The four paths x-port-y-port-x are internally disjoint: different components, and at each singleton the three distinct original neighbors yield the three paths. Their total length is <=6, contradicting girth>=7. This uses BOTH far-empty O incidences and improves the length-seven argument in the earlier gate.

If an empty-target component exists, it is an unmarked vertex z adjacent by O to all three marked ports. At least one far-empty strict component exists (m>=2,f=1); its cubic target x and any two ports give a cycle through z of length<=6. Again impossible.

Hence k=Q. If m=2 there is the empty-target singleton center z, covering the whole marked boundary with one center, so (3) gives 2k-1. If m>=3 and S_X is empty, (3) gives 2k-m; otherwise (4) gives <=2k-m+2<=2k-1. All cases contradict the residual. In particular every triple cut leaves at most two components.

## 6. Wagner transfer and the girth-seven Wagner bag

We include the structural consequence for completeness, following the facial clique-sum refinement used by Agent36. By Wagner's classical theorem, an edge-maximal K5-minor-free supergraph H+ on the same vertex set decomposes as a tree of planar triangulations and the cubic eight-vertex Wagner graph W, joined along cliques of size at most three. H+ inherits 3-connectivity and the no-multiway-triple-cut condition (adding edges cannot increase component counts after vertex deletion). Remove contained/redundant bags so each adhesion has nonempty strict sides. All adhesions now have order three, by 3-connectivity. Since W has no triangle, if any W bag exists it must be sole; otherwise refine each triangulation along its separating triangles into pieces in which every triangle is facial. Attach any old neighboring bag to a piece containing its entire adhesion; a clique cannot contain strict vertices on both sides of a separating triangle, so this preserves the running-intersection property.

The bags containing a fixed triple form a connected subtree, because each vertex's bag occurrence set is a subtree. If at least three bags contained a triple, the adhesion between consecutive such bags would be exactly that triple, and each would have a nonempty strict part. Removing the triple would separate these into >=3 nonempty components, contrary to the cut property. Thus each adhesion triple is used by at most two bags, and the distinct neighbors of each refined planar bag attach at distinct facial triangles. Root the tree and insert each child triangulation into the designated facial triangle of its parent, with its own adhesion face exterior; other child attachment faces remain available. This gives a planar drawing of H+, hence H. In the sole W alternative H is a spanning subgraph of cubic W with minimum degree three, so H=W.

Number W cyclically 0,...,7 with chords i--i+4 (i=0,...,3). Each vertex is on a square, and each square lifts to length>=7, so contains at most one O edge. A surviving unmarked vertex would have two O incidences on a square, impossible. Thus all eight H vertices are targets. All original G vertices not in H are degree-two connectors on S edges. Four chord edges partition the targets into coverable pairs (use an endpoint for O, midpoint for S), so gamma_X<=4. We show rho_X>=3, including girth seven. At each vertex the chord and either perimeter edge lie together on one of the four squares, so a two-edge O-O path in W must use two consecutive perimeter edges. Not every perimeter edge can be O (opposite perimeter edges lie on a square). Pick an S perimeter edge i--i+1. The three targets i,i+2,i+5 (indices modulo 8) are independent in W. Their only possible extra conflict not already a W edge would be via an O-O path, which must join cyclic-distance-two vertices; the only such pair is i,i+2, whose unique two-perimeter-edge path contains the chosen S edge. Hence these three form a packing in G. This gives gamma_X<=4<=2rho_X-1, excluding W. (At girth eight every W square is all S, so all edges S and the same conclusion is immediate.)

Therefore H is planar. Subdividing its S edges reconstructs the reduced G, so G is planar. This proves Section 1. The converse follows because planar graphs exclude K5.

## 7. Additional conflict-graph constraints and scope

For any minimum additive counterexample, gamma_X=2k and every target can be avoided by a maximum packing: applying minimality to X minus {x}, if its packing number fell below k, its cover plus one singleton would cost <=2k-2; otherwise gamma_X<=2k. Thus theta(J)=2alpha(J) and theta(J-x)=2alpha(J)-1 for the conflict graph J, where theta is clique cover number (the clique-center fact identifies it with gamma). The new transfer allows planar methods to assume the suppressed graph H is 3-connected with no multiway triple cuts, without losing arbitrary target cases. It does not assert J planar (target-center overlap and high ranks may obstruct it), and does not settle the planar girth-seven or eight arbitrary-target case. The restricted independent/matching-induced case is covered by Agent36's separate candidate; the exact original Q4.1 optimum remains open.

The [standard-library diagnostic](../sims/marked_port_absorption_agent49.py) checks all 4096 W O/S labelings, including all 119 satisfying the necessary square condition, and all 119 have exact packing number three and a four-chord cover. It also checks the abstract absorption lemma on 12,000 seeded small conflict graphs, including 447 tight eligible cases, for every marked port. These are diagnostics, not premises of the analytic theorem. Independent review and scoped priority requested. No verified original-solution count increment.
