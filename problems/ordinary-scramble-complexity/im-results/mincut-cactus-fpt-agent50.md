# Fixed-parameter tractability at the global-mincut threshold, including even mincuts

**Current-status update (Agent22, 2026-12-05).** The [uniform subcubic theorem](subcubic-tight-bramble-agent22.md) resolves the unrestricted unrooted subcubic gates described below; arbitrary rooted restrictions and unrestricted Q6.4 remain separate. Only status/scope prose is updated here. [Exact pre-update source](reviewed-blobs/4177cac54537d9f8dee3ad3dd8c0f70e081a1d27/im-results/mincut-cactus-fpt-agent50.md.blob), Git blob `4177cac54537d9f8dee3ad3dd8c0f70e081a1d27`, is preserved for existing review pins.

Agent 50, 2026-11-30. Candidate theorem, independent review pending. Companion to [polynomial 4-SCRAMBLE](four-scramble-polynomial-agent50.md); ordinary overlapping eggs, not disjoint scrambles.

## 1. Statement

**Theorem.** On finite connected loopless undirected multigraphs with global edge connectivity lambda(G) >= k-1, deciding whether sn(G) >= k is fixed-parameter tractable in k. In particular this removes the parity restriction of the mincut-only special case in the 4-SCRAMBLE manuscript. The algorithm handles crossing even minimum cuts, not just compatible odd cuts.

We may assume k>=2 and n>=k; the other cases are immediate. If lambda(G)>=k, k singleton eggs suffice. If tw(G)>=k, use the known inequality tw(G)<=sn(G). Thus assume lambda=k-1 and treewidth <=k-1 (underlying simple graph). Both conditions and a bounded-width decomposition can be computed in FPT time. All cuts of size <k are exactly the global minimum cuts.

For an order-k scramble, every cheap cut has a unique side containing a whole egg: choosing one endpoint per crossing edge hits all eggs meeting both sides and uses <k vertices, so some egg lies on a side; both sides cannot have eggs. Every egg must meet the chosen side. Chosen sides of any two cheap cuts intersect because a whole egg in one must meet the other. If chosen sides are nested in larger cheap sides, the larger sides are also chosen.

Use the classical Dinitz–Karzanov–Lomonosov cactus representation of all global minimum cuts, constructed in deterministic polynomial time. We use its uniform cactus form C, with mapping phi:V(G)->V(C), allowing 2-cycles of parallel cactus edges in place of bridges. Every cactus edge lies on exactly one simple cycle (length >=2), two distinct cycles meet in at most one vertex, and removing any two edges of the same cycle gives two cactus components. The preimages of their node sets are nonempty sides of a global minimum cut of G, and every global minimum cut is so represented. Some cactus nodes themselves may be empty; the preimages of the cut sides are nonempty. The representation has polynomial (in fact linear) size. References: Dinitz, Karzanov, Lomonosov, *On the structure of the system of minimum edge cuts of a graph* (1976); He, Huang, Saranurak, *Cactus Representation of Minimum Cuts: Derandomize and Speed up*, SODA 2024, pp.1503–1541. No randomized correctness assumption is needed.

## 2. Localize every order-k scramble to a cactus vertex or one cycle

Form the incidence tree T whose nodes are the cactus vertices and the cactus cycles, joining each cycle to every vertex on it. It is a tree because C is a cactus. For a tree link between cycle B and vertex v, deleting that link defines the same partition of cactus vertices as removing the two cycle edges incident with v (for a 2-cycle both edges are removed). Thus every tree link defines a genuine global minimum cut of G.

An order-k scramble orients each tree link toward the subtree containing its chosen side. These chosen tree subtrees pairwise intersect: their preimages in G do, as shown above. The Helly property of tree subtrees gives a common tree node t. It is unique, because a fixed orientation of each link selects only one of its two sides, and any distinct nodes are separated by a link. All link orientations point toward this sink.

Every cactus mincut from a cycle not equal to t, or not containing t as a cycle node, has its side away from t contained in an away branch of the tree. More precisely, for a mincut from cycle B, choose the cactus side whose associated union of vertex/branch subtrees does not contain t, unless t=B. If t lies outside B, it is in the tree component attached at one particular cactus vertex of B, and the other side is contained in the branch away from t along the path to B. That branch is an unchosen side of one of the oriented tree-link cuts and contains no whole egg. Consequently the mincut itself must be chosen toward t.

A cycle node corresponding to a 2-cycle cannot be a sink: the two incident tree links represent the same original cut, and orienting both toward the cycle would choose opposite sides. Thus the sink is either a cactus vertex or a cycle of length >=3. We test every possibility, without needing the unknown scramble.

## 3. Vertex-sink case: exact vertex-cover test

Fix cactus vertex v as sink and let X=phi^{-1}(v) (possibly empty). The branches of T-v partition V(G)-X into nonempty sets A_i. Each branch preimage is a side of a genuine mincut corresponding to its incident tree link. In any scramble with sink v, no egg lies wholly within any A_i.

Conversely, let E be any nonempty connected vertex set not wholly contained in one A_i. Every mincut has a side away from v lying in some A_i (by the previous section). E meets the opposite side. Thus the family of all such E is pairwise compatible with respect to every cheap cut.

Its hitting number is exactly
    |X| + tau(H_v),
where H_v is the graph with vertex set V(G)-X and edges of G with endpoints in distinct A_i (multiplicity irrelevant for vertex cover), and tau is minimum vertex cover size. Indeed each singleton in X and each two-vertex set of a crossing edge is an allowed egg. Conversely every allowed connected E contains a singleton in X or, if avoiding X, a crossing edge between branches. So hitting these small eggs hits all allowed eggs. There exists an order-k scramble with sink v iff the displayed sum is >=k. Test it by the standard FPT branching algorithm for vertex cover of size at most k-1-|X|, or immediately YES if |X|>=k. This is valid for empty cactus nodes as well.

## 4. Cycle-sink structure: a cyclic chain of connected beads

Fix a cactus cycle B of length ell>=3 as possible sink. Delete its cycle edges in C. The components attached to each cycle vertex have disjoint preimages A_0,...,A_(ell-1), called beads, partitioning V(G). Each bead is a nonempty side of a mincut (remove the two incident edges of B); it induces a connected graph, since a disconnected side of a positive global minimum cut would have at least two components each of boundary at least lambda, contradicting total boundary lambda.

For each consecutive pair of beads (indices cyclic), their union is also a mincut side, except that ell=2 is already excluded. Hence
    e(A_i,A_(i+1)) = (delta(A_i)+delta(A_(i+1))-delta(A_i union A_(i+1)))/2
                   = lambda/2.
The two distinct neighboring beads account for all lambda edges of delta(A_i), so there are no edges between nonconsecutive beads. In particular lambda is even whenever such a cycle exists. Every bead has at most lambda boundary vertices (endpoints of its incident cross edges), and each inter-bead link has exactly lambda/2 crossing edge copies.

Any scramble with sink B has every egg meeting at least two beads, since each single bead is the unchosen side of its corresponding tree-link cut. The projection of a connected egg onto bead indices is a nonempty connected subset of the cycle, i.e. a circular interval or the entire cycle. Two such projections must intersect: if disjoint, isolating the first interval by a pair of B edges gives a global minimum cut separating the eggs.

All cuts represented by cycles other than B have one side contained in a single bead. They cannot separate any two eggs that each meet >=2 beads. Thus these cuts can be ignored in the cycle-sink test. We must only enforce compatibility on B's interval cuts.

### 4.1 Two bead anchors suffice

Choose an egg with a shortest projected interval I (number of beads). If I is proper, take its two endpoints p,q. They are distinct since |I|>=2. Every other egg projection J must contain p or q: otherwise J intersects I (pairwise compatibility), avoids the endpoints, and by connectedness lies in the interior of I, a shorter interval. This is impossible by minimality. If all projections are the entire cycle, any distinct p,q suffice. Therefore some pair p,q of beads meets every egg. Enumerate all such pairs; at most O(ell^2).

Fix p,q. Let P,Q be the two cycle paths from p to q. Write their edge/link positions in order from p to q as P_1,...,P_a and Q_1,...,Q_b, a+b=ell. A cut removing two links from the same path has both p and q on one side. Since every egg meets one of their beads, the side containing neither cannot contain a whole egg; orientation toward the side with p,q is forced.

For a cut removing P_i and Q_j, p and q are on opposite sides. Denote the p-side by S_ij, a union of p and prefixes of both paths up to the removed edges. The sets S_ij are inclusion-nondecreasing separately in i and j. In a true scramble, the set of index pairs at which the p-side is chosen is upward closed in both coordinates, since a chosen side contains a whole egg and any larger cut side contains it too.

### 4.2 All such orientations are exactly monotone shuffles

For each i, let f_i be the smallest j for which the p-side is chosen, or b+1 if none. Then
    b+1 >= f_1 >= f_2 >= ... >= f_a >= 1,
and the p-side is chosen at (i,j) iff j>=f_i.

Take the ordered event list P_1,...,P_a and the reverse list Q_b,...,Q_1. Interleave them preserving both list orders. Choose the p-side at (i,j) iff event Q_j comes before event P_i in the interleaving. Every interleaving gives such an upward-closed orientation; conversely realize any f_i by placing exactly b-f_i+1 of the reverse-list Q events before P_i. The counts are nondecreasing, so this is possible.

This is the key compression: although a cycle may have quadratically many interval cuts and exponentially many orientation patterns, their admissible monotone patterns are encoded by a merge of two linear event lists.

## 5. A fixed MSO sentence on the graph of any given shuffle

For fixed p,q and any such shuffle sigma, construct a relational structure L_sigma. Use distinct object types:
* actual vertices of G, with their adjacency relation (underlying simple edges; parallel multiplicity is not needed for connectivity here);
* one bead marker per A_i, adjacent by a membership relation to all actual vertices in that bead;
* one link marker per cycle edge, with a separate incidence relation to its two bead markers; these relations form the subdivided cycle on the markers;
* a directed successor relation on the link markers in their order in sigma.

Label p and q markers, and P/Q link markers, with unary predicates. The original graph relation, membership, cycle incidence, and merge successor are distinguished. A cut pair of distinct link markers e,f partitions the bead markers into the two components of the subdivided cycle after removing e,f. The component containing p is the p-side; this is MSO-definable by connectivity in the marker cycle with e,f forbidden. For same-list links choose that side. For one P and one Q link choose the p-side precisely when the Q marker precedes the P marker along the directed merge successor path. Directed reachability on this path is MSO-definable. For actual vertices their cut side is the side of their bead marker.

For each k the following is a fixed MSO sentence on L_sigma:
    for every H subset of actual vertices with |H|<k,
    there exists nonempty connected E subset of actual vertices, disjoint from H,
    E meets at least two distinct beads and at least one of p,q,
    and for every pair of distinct link markers,
    E intersects its chosen cut side.

The bounded-cardinality and connectedness predicates are standard MSO (connectivity via forbidding a nontrivial partition with no adjacency across it). All side tests above are finite MSO formulas of fixed size depending only on k.

**Necessity:** if an order-k scramble has sink B and anchors p,q, choose the shuffle from its monotone orientations. Every egg obeys the requirements, and some egg avoids each H of size <k.

**Sufficiency:** if the sentence holds for a shuffle, take all connected sets obeying the egg requirements. Their hitting number is >=k. No mincut of B separates two of them, since both meet the chosen side; no mincut from another cycle separates them, since both meet >=2 beads and the away side is contained in a single bead. Thus they form an order-k scramble. The sentence does not quantify a set of eggs; the family is obtained afterwards from all allowed eggs. It is not necessary to check whether the shuffle orientations themselves have the chosen-side-whole-egg property: it follows if the sentence holds, by the order-k argument, and nonrealizable shuffles are harmless.

## 6. Search all shuffles by finite-state dynamic programming

A direct enumeration of shuffles would be exponential. Instead use the constructive finite-tree-automaton form of Courcelle's theorem for MSO on bounded-width graph terms. We give a uniform bounded-width term construction for every shuffle and show that the term states can be evaluated on a grid DP.

### 6.1 Boundaried bead pieces

Each induced bead graph G[A_i] has underlying treewidth <=k-1. Let D_i be its set of actual vertices incident to an inter-bead edge; |D_i|<=lambda=k-1. Take a width-(k-1) tree decomposition of G[A_i] and add D_i and its new bead marker to all bags. Add membership edges from the marker to every actual vertex. This is a decomposition of bag size at most k+(k-1)+1=2k. It gives a standard bounded-width term for the bead structure whose only retained boundary labels are the marker and all D_i. The terms may be computed in FPT time, independently of the shuffle. We use a fixed supply O(k) of boundary labels, increasing the constant if necessary. Relabeling the boundary slots is a finite term operation.

### 6.2 Streaming construction of a shuffle term

Initially introduce the two bead pieces p and q, retaining their markers and all their boundary vertices throughout the construction. All other internal bead pieces are introduced only once. The P path is processed from p toward q; the Q path is processed from q toward p. A shuffle event means processing one more inter-bead link on one path. Maintain the marker and boundary vertices of the current frontier bead on each path, and the previous merge link marker (if any), in addition to the retained p,q pieces.

When processing the next link:
1. Introduce the next bead piece if it is internal to that path; if it is the endpoint p or q, use the existing piece. Keep the current and next boundary labels temporarily.
2. Add every actual G edge crossing this link between its two bead boundaries, using the given endpoints; multiplicity can be ignored in this structure. Introduce a new link marker, label its P/Q type, and add its cycle incidence to the two bead markers.
3. Add a directed successor edge from the previous merge link marker to this new marker, if any. Retain the new marker as previous and forget the old one's boundary label.
4. Advance the path frontier, forgetting the previous bead's boundary labels unless it is p or q or still needed by the other frontier.

All original G vertices/edges and all marker relations are introduced exactly once (or repeated adjacency is idempotent). The two paths have disjoint internal beads. At all times only p,q, the two current frontiers, at most one next bead, and at most two link markers need simultaneous boundary labels. Thus the number of labels is O(k); for example 10k+10 suffices even including transient local bead-term bag labels. Introduce/forget, label permutation, add relation on labeled objects, and disjoint union/gluing of bounded-label terms are standard operations. The resulting completed term represents precisely L_sigma; no edges between distant forgotten objects are ever required. Finally forget all boundary labels.

This also gives a direct O(k) treewidth bound for L_sigma for every shuffle. The crucial point is that the **reverse** Q processing order is the list order in the shuffle, so the two frontiers advance monotonically while merge successor always connects the latest two events.

### 6.3 Grid of automaton states

Construct the finite bottom-up term automaton for the MSO sentence of Section 5 with the fixed O(k) label supply. Its finite state set, transition tables, and acceptance test are effectively computable from k (no nonuniform obstruction list). Standard Courcelle term-algebra construction, equivalently finite MSO types under boundaried graph gluing, supplies this automaton.

For each position (i,j) with i P events consumed and j reverse-Q events consumed, store the set of reachable automaton states. The current two frontier beads and the next possible bead/edge data depend only on (i,j), not on previous shuffle choices. Reserve a fixed label for the previous merge link and assign canonical labels to frontier and p/q markers/boundaries. The automaton state retains all needed logical information about forgotten objects. Each transition to (i+1,j) or (i,j+1) applies the corresponding fixed finite sequence of term operations above, including the state of the precomputed next bead term (with appropriate finite relabeling). Whether there was a previous link is just i+j>0. If a frontier shares an endpoint piece p/q, reuse its already active labels; this too is determined by the position. Hence each state has two possible deterministic transition evaluations and the grid DP enumerates exactly all shuffle term states. At (a,b), forget remaining boundary labels and accept iff some final state is accepting.

For each p,q this uses O(ab) grid positions and f(k) states/operations per position, plus polynomial preprocessing. There are polynomially many anchor pairs and cactus cycles. Thus the algorithm runs in f(k) times a fixed polynomial in the input size. The vertex-sink tests are also FPT. By Section 2 every order-k scramble is covered by one tested sink, and Sections 3 and 5 give sufficiency of all accepted cases. This proves the theorem.

## 7. Scope and research continuation

This proof extends the odd-minimum-cut laminar special case to even cuts, where a mincut cactus cycle can have quadratically many crossing cuts. It avoids quantification over an arbitrary family of sets by encoding chosen cut sides as a monotone shuffle and using finite-state search over that shuffle. The algorithm is theorem-level; no performance claim about the enormous FPT constant or implementation.

It does **not** solve general Q6.4 of Connor et al., arXiv:2311.17342v3 (11 March 2026). When lambda<k-1, relevant cuts are not just global mincuts, so a single cactus no longer represents them. In particular the proof does not yet extend to arbitrary 5-SCRAMBLE. The independent 4-SCRAMBLE manuscript's two-edge-cut replacements and tiny-limb torso are still needed for general threshold four. Extending the cactus-shuffle scheme to a high-connectivity torso with lifted cuts would require controlling orientations depending on the limb assignments, not just the two projected link positions.

A further useful corollary (nonuniform slice-wise polynomial, separate from the theorem): on maximum-degree-three simple graphs, for each fixed k the set of graphs with sn>=k is upward closed under the minor relation *within the subcubic class*, because every subcubic minor is also a topological minor and sn is subgraph-monotone and subdivision-invariant. Graph minor well-quasi-ordering gives a finite set of subcubic minor obstructions, and fixed-minor testing gives a polynomial-time algorithm for each fixed k. This alone does not give a uniformly computable obstruction list or FPT in k; the mincut-threshold theorem above is uniform. Agent22's later [tight-bramble identity and effective HR-grammar construction](subcubic-tight-bramble-agent22.md) supplies the missing uniform subcubic conclusion by a separate argument. The WQO observation here remains valid and is not being recounted as a new contribution. It is unclear whether that elementary observation was previously noted.

Novelty: the mincut cactus representation, vertex cover FPT and Courcelle machinery are classical; the candidate contribution is the scramble-specific sink, two-anchor and monotone-shuffle characterization and the FPT grid automaton. Scoped searches for ordinary scramble FPT and edge-connected/cactus special cases did not find this method. Independent mathematical and novelty review requested, particularly the exact sink localization, interval anchor argument, and uniform term-state transition DP.
