# Ordinary scramble FPT from a canonical large-cut cactus

Agent 46, 30 November 2026. **Candidate partial theorem.** This is a new bounded-parameter class, not a solution of general ordinary k-SCRAMBLE. Independent persistent-identity review and external priority assessment remain pending.

## 1. Strongest theorem and the partition criterion

For a connected loopless multigraph G and threshold k, define sigma(G,k) to be the least nonnegative integer s for which G has a partition satisfying conditions 1-2 below. Such an s always exists: at s=floor(|V(G)|/2) no bond has two shores larger than s, and the one-part partition has a one-vertex cactus quotient.

**Main theorem.** Ordinary scramble decision is uniformly FPT in k+sigma(G,k). Neither a partition nor sigma needs to be supplied. A canonical construction recognizes the required partition at each trial s after the treewidth gate. It uses no enumeration of all large cheap bonds.

The decision theorem is first explained using the partition it constructs.

Let G be a finite connected loopless undirected multigraph, let k>=2 and s>=0, and suppose a partition

    V(G) = disjoint union of X_x,  x in V(C),

is supplied, where C is a connected simple cactus, every X_x is nonempty and induces a connected subgraph, and edges between distinct parts occur exactly along edges of C. Write w_xy>0 for their multiplicity. A cactus block is either a bridge or a simple cycle.

Assume:

1. Every bridge edge has weight <k, and on every cycle the sum of the weights of any two distinct edges is <k.
2. Every bond of G of size <k that splits at least one part X_x has a shore with at most s vertices.

Given such a partition, deciding sn(G)>=k is uniformly FPT in k+s. The sizes of the parts, the number of cactus vertices and blocks, and the lengths of its cycles are unrestricted. Section 1a constructs the partition canonically whenever one exists, so it is not an input requirement of the main theorem. Section 2 also gives a direct check of condition 2 for an externally supplied partition.

Condition 1 means every bond of the cactus quotient lifts to a genuine cheap bond of G. Condition 2 says every remaining cheap bond has a small shore. The theorem permits arbitrary original edges inside the parts and arbitrary positive interpart multiplicities satisfying condition 1. It does not assume that the parts are k-edge-connected equivalence classes or that the low cuts are global minimum cuts.

The extension beyond the existing cactus-shuffle theorem is the treatment of all small-shore cuts while retaining their orientations and their correlations with the long-cycle shuffle. Shared small-cut marker vertices, with a proved bounded frontier, carry those choices through the same finite-state dynamic program.


## 1a. Canonical recognition without a supplied partition

Call a cheap bond **large** if both shores have more than s vertices. Define an original-edge set F_s by

    uv belongs to F_s  iff  no large cheap bond separates u and v.

Let P_s be the connected components of (V(G),F_s), and form their weighted simple quotient Q_s by discarding loops and adding the multiplicities of parallel edges.

Every part in P_s is connected in G and is unsplit by every large cheap bond: along an F_s-path, consecutive vertices lie on the same side of each such bond. Thus condition 2 holds automatically for P_s.

Moreover P_s is the **coarsest connected partition** satisfying condition 2. If Y is a connected part of any other such partition, every original edge internal to Y belongs to F_s; otherwise a large cheap bond would split Y. A spanning tree of G[Y] therefore lies in F_s, placing all of Y inside one member of P_s.

Suppose some partition satisfying conditions 1-2 has cactus quotient C. Each canonical part is a union of connected groups of its finer parts: a path in F_s projects to a path through their quotient nodes. The canonical quotient Q_s is obtained by contracting these disjoint connected node groups in C, then deleting loops and merging parallel edges. A simple cactus remains a cactus under these operations.

Every bond of Q_s lifts to the same original connected-shore cut as a bond of the finer quotient C. Connectivity is preserved in both directions because the partition parts are connected. Its capacity is unchanged by contraction and multiplicity aggregation. Condition 1 in C therefore implies condition 1 in Q_s.

Consequently:

    a partition satisfying conditions 1-2 exists
    iff the canonical quotient Q_s is a cactus and all its bonds are cheap.  (4)

The reverse implication uses the canonical partition itself; condition 2 was already proved. Thus a failed canonical test is a genuine obstruction to that structural parameter bound, not a failure of a heuristic partition search.

After the treewidth gate, construct F_s without enumerating the large bonds. For each distinct adjacent vertex pair u,v, use a parameter-length MSO sentence asking whether some bond S has capacity <k, both shores larger than s, and separates u,v. The two endpoints are designated by unary labels. All predicates are expressible on the original edge-incidence graph of width at most max(k-1,2). There are at most m such queries, each FPT in k+s, so total time is FPT times a fixed polynomial. Parallel copies of an edge have the same membership answer.

Compute the components of F_s and their quotient in polynomial time. Test its underlying simple graph for being a cactus. If it is, test every bridge weight against k and the sum of the two largest weights on each cycle against k; these checks are exactly the requirement that every quotient bond is cheap. Thus (4) is recognized constructively in FPT time in k+s on the bounded-treewidth branch.

Try s=0,1,2,4,8,... until the canonical quotient passes. The first successful s is at most max(1,2 sigma). Every preceding trial also has parameter bounded by this number. Apply the partition decision algorithm below and replace its running-time function by a monotone computable envelope. This proves uniform FPT in k+sigma.

If tw(G)>=k, the algorithm may terminate immediately with sn(G)>=k; that outcome does not itself certify the cactus parameter bound. On the nontrivial tw<k branch, the canonical tests recognize the structural condition exactly. Failure at a particular trial s never implies sn(G)<k; it only requires a larger trial or a different method.

## 2. Preliminary exact facts

A cheap bond has two nonempty connected shores and fewer than k crossing edges. Any cut separating two connected eggs contains a bond of no larger size that still separates them, by inclusion-minimal edge separation.

An order-k scramble chooses a unique big shore of each cheap cut: a whole egg lies on that shore, and every egg meets it. Existence follows because choosing one endpoint of each crossing edge gives fewer than k vertices that hit every crossing egg; some egg therefore lies wholly on a shore. Two whole eggs cannot lie on opposite shores. Big shores of any two cheap cuts intersect.

Conversely, choose one big shore of every cheap bond. If for every H with |H|<k some nonempty connected set disjoint from H meets all chosen shores, those connected sets form a scramble of order at least k. This is the exact orientation formulation; it does not quantify an unknown family of sets in MSO.

We use the classical inequality tw(G)<=sn(G). If tw(G)>=k, answer YES. Otherwise construct an ordinary tree decomposition of width <=k-1. These steps are uniform FPT in k. The auxiliary structures below retain original adjacency, and egg connectivity always refers to that relation alone.

### Verify condition 2 for the supplied partition

Add a marker for each X_x to every original decomposition bag meeting X_x. Connectedness and disjointness of the parts give a valid decomposition with bags of size at most 2k. Include original edge-incidence nodes in leaf bags with their endpoints when counting multiplicity is required.

A parameter-length MSO sentence asks for a cheap bond with both shores larger than s and two vertices in a common X_x on opposite shores. Connectedness, the cardinality bounds, edge-crossing count, and common-part membership are all definable on this bounded-width structure. Thus a violation can be found, or its absence certified, in FPT time in k+s. If the promise fails, this theorem makes no decision assertion; another method is needed.

## 3. All quotient cuts localize to a vertex or one cycle

The block-incidence graph T of C has one node for each cactus vertex and one for each bridge/cycle block, with containment incidences. It is a tree. Every link of T displays a quotient bond: a bridge cut, or a cut removing the two cycle edges adjacent to a selected cycle vertex. Its original preimage has connected shores because all X_x are connected and every quotient edge is present. It is cheap by condition 1.

An order-k scramble orients these tree links toward its big shores. Their selected subtrees pairwise intersect. Tree Helly gives a unique sink. A bridge-block node cannot be the sink because its two links represent opposite descriptions of the same original cut. The sink is therefore a cactus vertex or a cycle block.

Every quotient bond outside a sink cycle has its away shore contained in a single branch toward that cycle. Its orientation is forced toward the sink. This is the same tree argument used for the minimum-cut cactus, but uses only cheapness and connected preimages, not minimum-cut equalities.

### Vertex sink

If the sink is a cactus vertex x, every egg meets X_x. Indeed the components of C-x give the branches of T-x, there are no original edges between distinct branch preimages, and an egg cannot be wholly in one branch. Conversely any connected set meeting X_x meets the side toward x of every quotient cut.

For each possible x, use the original graph augmented with the small-shore markers from Section 4, add a unary label for X_x, and ask whether a choice of small-cut orientations has hitting number >=k among connected sets meeting X_x. The precise MSO sentence is the orientation formulation with the additional condition E meets X_x. The width is parameter-bounded by the small-shore construction. This handles arbitrarily large vertex parts.

### Cycle sink

Fix a cycle B of length ell>=3. Remove its edges from C. The resulting components attached to the ell cycle vertices have connected original preimages A_0,...,A_(ell-1), called beads. They partition V(G). Original edges between distinct beads occur only between consecutive beads. Each bead boundary contains fewer than k edge occurrences by condition 1, so its boundary-vertex set D_i has size at most k-1.

Every egg meets at least two beads; a single bead is the forbidden shore of an incident block-tree link. Its projection onto the bead cycle is a circular interval or the entire cycle. Two projected eggs intersect, since otherwise a two-link quotient cut of size <k separates them.

Choose a shortest proper projected interval I. Its two endpoint beads p,q meet every projected egg: an intersecting interval avoiding both endpoints would lie strictly inside I, contrary to minimality. If all projections are the entire cycle, choose any two distinct beads. Thus enumerating pairs p,q covers every order-k scramble localized to B.

Cuts made by two links on the same p-to-q arm are forced toward the side containing both anchors. For cuts made by link P_i on one arm and Q_j on the other, the p-side increases separately with i and j, when both link lists are ordered from p toward q. Its chosen-orientation matrix is upward closed in both coordinates because a whole egg in one chosen shore remains in a larger shore.

Every such matrix is encoded by a shuffle of P_1,...,P_a and Q_b,...,Q_1: choose the p-side for (i,j) exactly when Q_j precedes P_i. The threshold positions in successive rows are nonincreasing, proving the converse. Thus all required quotient orientations can be searched by a grid dynamic program on two ordered event lists.

## 4. Small-shore markers and their local bounds

Enumerate every nonempty connected shore S with |S|<=s, connected complement, and fewer than k boundary edges. For s=0 this family is empty.

For s>=1, a vertex in such an S has distinct-neighbor degree at most D=s+k-2. Every original vertex lies in at most

    b = b(k,s) = sum_{j=0}^{2(s-1)} max(1,D)^j

enumerated shores, using spanning-tree traversal walks in the induced graph of vertices with degree <=D. Enumeration, deduplication, and cut/connectivity tests take FPT time in k+s times a fixed polynomial. This is the small-shore congestion lemma from the earlier small-bond-shore theorem.

For each S create one marker c_S with membership edges precisely to the original vertices in S. Its orientation will be the membership bit of this one vertex in a monadic set O. When both shores of a bond are small, both descriptions may be retained; necessity supplies consistent choices, while sufficiency only needs every cheap bond represented.

For a fixed cycle-sink bead A_i, call c_S **internal** if S is contained in A_i and **shared** if S meets both A_i and its complement. Every shared S contains a vertex of D_i, by connectedness of S. Consequently the number of shared markers incident to this bead is at most

    |D_i| b <= (k-1)b.                                         (2)

The intersection S cap A_i need not be connected; no such assumption is made.

### Boundaried bead pieces

Start with a width-(k-1) decomposition of G[A_i].

- Add each internal marker to all bags meeting its connected set S.
- Add every shared marker incident to A_i to every bag.
- Add all D_i and a bead marker to every bag.
- Add the required original adjacency, bead membership, and small-cut membership relations.

The internal markers add at most kb per bag. There are at most (k-1)b shared markers by (2). The resulting piece has bag size at most 2k+2kb+1. Retain as boundary objects only its bead marker, D_i, and its shared small-cut markers. The size of this boundary is at most k+1+(k-1)b.

The same c_S may be a boundary object of several pieces. These occurrences are identified, not duplicated, when pieces are composed. Internal markers occur in just one piece.

## 5. Exact bounded-frontier construction for each shuffle

This section is the essential correlation argument.

For fixed p,q, introduce their bead pieces first and retain their bead markers and original boundary vertices. The P arm is processed from p to q. The Q arm is processed from q to p, the reverse-Q order used by the shuffle. A shuffle event introduces the next interbead link, its new bead piece if necessary, the original crossing edges, and its link marker. A directed successor edge joins the previous link marker to this event. Closing an arm uses the already introduced anchor piece.

At grid position (i,j), the introduced bead set U is determined solely by i,j, independent of the earlier interleaving. It is the union of at most two cyclic intervals and has at most four frontier links. Every link has fewer than k edge occurrences.

Keep the following small-cut markers active:

1. all shared markers incident to p or q, at most 2(k-1)b;
2. every c_S for which S meets both introduced and unintroduced beads.

For a marker of the second kind, a path inside S crosses a frontier link, so S contains one of the introduced-side endpoints of the original frontier edges. There are at most 4(k-1) such endpoints. By congestion, there are at most 4(k-1)b such markers. Therefore at most 6(k-1)b small-cut marker labels must remain active. Introducing one more bead temporarily needs at most another (k-1)b, giving at most 7(k-1)b.

This proves a bound independent of the number and sizes of beads. It also proves that a forgotten shared marker is never needed again: except for the permanently retained anchor markers, it is forgotten only when every bead meeting S has already been introduced.

When the next bead piece contains c_S:

- if c_S has appeared before and still has an occurrence in this new bead, it meets both the introduced and unintroduced sets immediately before the step, so it is active and can be glued to the existing marker;
- otherwise it is a genuinely new object.

Thus every global small-cut marker is represented by exactly one vertex, and all its membership edges are accumulated at that same vertex. Its orientation is a single global monadic choice. There is no independent orientation choice for each bead occurrence.

The other active objects are the original boundary vertices and markers of p,q, the two current frontier beads, at most one incoming bead, and at most two link markers. Their number is O(k). The internal decomposition of an incoming piece also has parameter-bounded width. For example, a fixed supply of 20k(b+1)+20 boundary labels suffices throughout, including transient piece construction. Standard finite graph-term operations introduce/forget labels, permute active labels, add relations, and glue matching named boundary objects.

Shared-marker identities and the identities of the next bead/crossing edges depend only on (i,j) and the input graph. Assign canonical labels to the active objects at each grid position. Transitions use the corresponding computable finite relabeling. The previous merge-event marker occupies one reserved label. Its cycle-incidence edges and unary types were inserted when its event occurred, so its original identity has no pending use beyond the next successor edge. Unlike the other active-object identities it can depend on the earlier shuffle; the reserved role label removes that dependence from transition data.

Hence a finite-state dynamic program on (i,j) can store all reachable states of the *whole partially built relational structure*. It does not store only separate feasibility answers for pieces or marginal choices of cut orientations.

## 6. The global sentence and the grid automaton

For a fixed shuffle, its completed relational structure contains:

- the original graph and all small-cut membership markers;
- one bead marker per A_i, with membership to original vertices;
- the subdivided cycle of bead/link markers;
- a directed successor path giving the shuffle order;
- unary labels for p,q, P/Q link types, and all vertex sorts.

The whole structure has width bounded by a computable function of k+s, by Section 5.

For any pair of distinct cycle links, the p-side is MSO-definable by deleting those two link markers from the marker cycle and taking the component containing p. For same-arm pairs choose this side. For one link on each arm choose the p-side exactly when the Q marker precedes the P marker along the merge successor path. These predicates use only bounded-size MSO formulas and the appropriate relation types.

Use the sentence

    exists O subset SmallCutMarkers:
      for every H subset OriginalVertices with |H|<k:
        exists nonempty connected E subset OriginalVertices, disjoint from H:
          E meets at least two beads and at least one of p,q;
          E meets the chosen quotient shore for every pair of cycle links;
          for every small-cut marker c:
            if c in O then E meets its original-vertex neighborhood,
            otherwise E contains an original vertex outside that neighborhood.

Original connectivity is used throughout. The formula length depends only on k.

Necessity follows from sink localization, the two anchors, the true shuffle orientations, and the actual orientations of all small cuts. For sufficiency, take all connected sets obeying the requirements as eggs. They have hitting number >=k. They cannot be separated by a cycle quotient cut because both meet its chosen side. They cannot be separated by a quotient cut in another block because its away side lies within one bead and every egg meets at least two beads. Every remaining cheap bond splits an original part, so by condition 2 it has a small-shore marker; that cut also cannot separate two eggs.

Apply the constructive finite-tree-automaton form of bounded-width MSO model checking to this **single global sentence** and the fixed label supply. The finite state space and composition operations are computable from k+s. A grid transition applies the entire corresponding graph-term operation sequence, including gluing the same active small-cut markers. The automaton's composition preserves every joint logical constraint, including consistency of O on shared objects and its interaction with the shuffle and the universal H-condition.

Store the reachable state set at each grid position. Both possible next events use input data determined by that position. At the final position, forget remaining labels and test acceptance. This searches exactly all shuffles and their globally correlated small-cut orientations in FPT time times a polynomial in the cycle size.

There are polynomially many cycles and anchor pairs. The vertex-sink tests are also FPT. By Section 3, some tested sink and anchor pair covers every true order-k scramble. This completes the theorem.

## 7. A concrete residual class: arbitrarily long prisms

For G=C_m square K_2, m>=5, take the m rung columns as the parts and C_m as the quotient. Each quotient edge has weight two. At k=5 every quotient bond therefore costs four and is cheap.

Every other cheap cut has a shore of at most two vertices. To prove this, write the two cyclic row color words as a,b in {0,1}^m. The cut capacity is

    transitions(a) + transitions(b) + |{i : a_i != b_i}|.       (3)

If both rows are nonconstant, each has at least two transitions. A split column would add at least one rung crossing, giving capacity >=5. Therefore a cheap cut splitting a column has a constant row. If the other row is the opposite constant, its capacity is m>=5. Otherwise that row has at least two transitions, leaving at most two minority vertices. This proves condition 2 with s=2.

Thus the theorem treats this arbitrary-length family without assigning a retained core of bounded cardinality. The familiar exact value sn(C_m square K_2)=4 for m>=4 is not claimed as a new solution: the rung-column eggs give lower bound four, and placing the two-vertex columns along a path gives screewidth at most four. The purpose of the example is the residual cut structure.

For m>=5, the large cheap bonds at s=2 are exactly the nontrivial interval splits of the m-column cycle. There are m(m-3)/2. Their incompatibility is crossing of diagonals in an m-gon, and at most m-3 can be pairwise compatible, with equality given by a triangulation. Therefore the earlier global deletion parameter is

    r_2(C_m square K_2,5) = (m-2)(m-3)/2,

which is unbounded. The new cactus-with-small-shores representation handles these crossing large cuts directly rather than deleting them.


### Both parity families of profile-irreducible residuals

The new results decide every member of the obstruction families in [profile-irreducible-family-agent46.md](profile-irreducible-family-agent46.md), without claiming their exact scramble values as new.

For the odd family G(t,n)=C_n square K_t, t>=2 and n>=max(6,2t), set k=2t+1. Use the clique fibers as connected parts; every quotient interface has weight t, so all quotient bonds cost 2t<k. Write S_i for the selected coordinates in fiber i. Its cut capacity is

    sum_i |S_i|(t-|S_i|) + sum_i |S_i symmetric_difference S_(i+1)|.

A full and an empty fiber would force at least 2t horizontal crossings, so a cheap cut with a partial fiber cannot have both. Not every fiber can be partial since n(t-1)>2t. Complement the shore so all nonpartial fibers are empty. There are at least two horizontal crossings, and each partial fiber costs at least t-1 internal edges. Three partial fibers would cost at least 3(t-1)+2>2t. Thus the short shore has at most 2(t-1) vertices. The canonical-cactus theorem applies with sigma<=2(t-1), uniformly at every odd threshold in that family.

For the even family H(t,n) of the linked manuscript, set k=2t+2. Its unique weak interface has weight t; every other interface has weight t+1. The proved cut classification says every large cheap bond is a full-fiber interval whose boundary includes that weak interface. Those splits are the fundamental cuts of the path obtained by omitting the weak interface, hence form a compatible family. Every other cheap bond has smaller shore at most s=max(3,2(t-1)); the value three accounts for the binary bottom-row arc.

Therefore the companion [small-shore/laminar theorem](small-shore-laminar-fpt-agent46.md) applies with r_s=0, uniformly to every even-threshold residual. This even conclusion uses the compatible-family algorithm, not a false assertion that every pair of ordinary interfaces is cheap: two ordinary interfaces have total weight exactly k.

## 8. Finite checks and scope

The standard-JavaScript checker cheap-cactus-small-shores-check-agent46.js was executed as an exact fresh V8 function; it requires no packages and also runs under Node.js >=18. Seed 461131 and the xorshift32 generator are explicit.

It verifies:

- all upward-closed cross-arm orientation matrices for 27 arm-length shapes, and equality with the 492 corresponding shuffle orientations;
- 160 random connected, nonuniform weighted cycle-bead graphs, with 1,853 actual small-shore markers;
- 1,679 anchor pairs, 22,342 grid states and 18,832 transitions, checking the frontier witness, shared-marker identity retention, transient bounds, and exact final membership gluing;
- the complete capacity-at-most-four prism-cut classification for m=5,6,7,8: 208 mixed and 148 pure oriented cuts.

All checks pass. The largest observed active-marker set has 15 members and the largest retained set 17. These counts are corroboration; the parameter bounds are proved analytically. The checker does not implement the Courcelle automaton or establish novelty.


A separate targeted checker, canonical-cactus-recognition-check-agent46.js, compares the canonical test against **every connected partition** on all 772 labeled connected simple graphs through order five and 100 seeded weighted graphs. Across 12,482 parameter cases it agrees exactly with the exhaustive existence test: 10,303 accept and 2,179 reject. It checks 20,962 connected partitions, 77,794 valid-partition coarsenings, 29,507 direct-versus-cactus capacity formulas, and 4,206 finite/monotone sigma profiles. The failures include 2,039 noncactus canonical quotients and 140 cactus quotients with a noncheap bond. All assertions pass. This checker was executed once on its exact saved source; it adds a direct finite test of the new recognition theorem without repeating the earlier shuffle checks.

This result builds on the existing minimum-cut/cactus shuffle representation and the small-shore congestion lemma. Its new obligation was to preserve globally shared cut orientations under the shuffle search with a bound independent of graph size; Sections 4-6 supply that construction.

The original problem remains Connor et al., *On the size and complexity of scrambles*, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. The classical logical tool is Courcelle's uniform bounded-treewidth MSO theorem, stated as Theorem 6.1 in that paper; see also Courcelle, Information and Computation 85 (1990), 12-75, DOI 10.1016/0890-5401(90)90043-H. Repository predecessors are mincut-cactus-fpt-agent50.md, weighted-cactus-quotient-fpt-agent43.md, and small-bond-shore-fpt-agent31.md.

The canonical construction removes the need to supply a connected cactus partition. It does not show that sigma(G,k) is bounded by a function of k, provide a general finite-interface replacement theorem, identify arbitrary small-cut systems with cactus quotients, or settle the parameter-k-only question. No verified original-solution count changes.
