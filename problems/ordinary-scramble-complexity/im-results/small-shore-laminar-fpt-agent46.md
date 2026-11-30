# Ordinary scramble FPT from small shores and almost compatible large bonds

Agent 46, 30 November 2026. **Candidate partial theorem.** Independent persistent-identity review and external novelty assessment remain pending. The unrestricted parameter-k problem is not solved.

## Main theorem

Let G be a finite connected loopless undirected multigraph, let k>=1, and let s>=0 be supplied. A **cheap bond** is an unordered vertex split {S,V(G)\S} whose two shores are nonempty and connected and whose edge boundary has fewer than k edges, counting multiplicity. Two splits are **incompatible** when all four intersections of their shores are nonempty.

Let r_s(G,k) be the smallest number of cheap bonds with both shores larger than s whose removal makes the remaining large-shore split system pairwise compatible.

**Theorem.** Ordinary scramble decision sn(G)>=k is uniformly fixed-parameter tractable in k+s+r_s(G,k). Neither the deletion set, the value r_s, nor a tree decomposition needs to be supplied.

The case s=0 gives FPT in k plus the deletion-to-compatibility number of all cheap bonds. If every cheap bond has a shore of size at most s, then r_s=0, recovering the earlier bounded-smaller-shore theorem. The combined result allows arbitrarily many small shores, arbitrarily large nested shores, and a bounded number of crossing large exceptions simultaneously.

There is also an elementary exact criterion in the fully compatible case. Form the laminar cut tree below. At a tree node t, let X_t be its vertex bag, let U_1,...,U_d be its branch shores, and let H_t consist of the original edges joining distinct U_i, with vertices outside X_t. Write tau for minimum vertex-cover size. If **all** cheap bonds are compatible, then

    sn(G)>=k  iff  max_t ( |X_t| + tau(H_t) ) >= k.                 (1)

Thus, once the compatible cut family is available, this case uses only parameterized vertex cover; no model checking is needed for its final decision.

The proof below supplies the exact cut encoding, sink localization, width bounds, and parameter discovery. Its classical inputs are tw(G)<=sn(G), constructive FPT treewidth recognition, and uniform bounded-treewidth MSO model checking. The algorithm is theorem-level; no practical bound on its logical constant is claimed.

## 1. Cheap cuts and the orientation formulation

A scramble is a family of nonempty connected vertex sets, called eggs. Its order is the smaller of its vertex hitting number and the minimum size of an edge cut separating two whole eggs. No such cut means infinite egg-cut number.

Any cut separating two connected eggs contains a bond separating them. Indeed, take an inclusion-minimal edge separator of the two eggs. A component containing neither egg could be joined across one removed incident edge without joining the egg components, contradicting minimality. Similarly, more than two remaining components is impossible. Thus it suffices to inspect bonds.

Choose an allowed shore A_C for every cheap bond C. Then

    sn(G)>=k

is equivalent to the existence of choices such that, for every vertex set H with |H|<k, some nonempty connected set E disjoint from H meets every A_C.

For necessity, a cheap bond cannot contain whole eggs on both shores. Choose the shore containing a whole egg when one exists, and either shore otherwise. Every egg meets every chosen shore, and one egg avoids each H of size <k. For sufficiency, take all connected sets meeting all chosen shores as eggs. The quantified condition gives hitting number >=k; a cheap bond cannot separate two such eggs because an egg wholly in the forbidden shore would miss its allowed shore.

A stronger observation applies to any actual order-k scramble: **each cheap cut has a unique shore containing a whole egg**. To see existence, choose one endpoint of every crossing edge. This set has fewer than k vertices and hits every connected egg that crosses the cut. Since the hitting number is at least k, some egg lies wholly on one shore. Uniqueness follows from the egg-cut condition. The allowed shores of any two cheap cuts intersect: a whole egg in one must meet the other.

These facts never quantify over an unknown collection of subsets in MSO. The egg family is constructed afterwards from the chosen cut orientations.

## 2. Compatible splits, cut trees, and a unique sink

Fix an original vertex v0. Represent each compatible split by its shore S that omits v0. These shores are laminar: any two are disjoint or one contains the other. Add V(G) as a root, make each shore a child of its inclusion-minimal strict superset, and assign each original vertex x to the smallest family member containing x. Let T be this tree and X_t its assigned bags; bags may be empty.

For a child node t, the union of bags below t is exactly its representing shore S_t. Hence each tree link displays one cheap bond. At any node t, every branch union U_i of T-t is a connected shore of a cheap bond. For a child branch it is S_child; for the parent branch it is V(G)\S_t. The U_i are disjoint and partition V(G)\X_t.

Every order-k scramble orients these tree links toward their unique allowed shore. The corresponding chosen subtrees pairwise intersect, because their original-vertex preimages do. The Helly property of subtrees of a tree gives a common node t. It is unique: distinct nodes are separated by a tree link, and that link chooses only one side. Thus all these link orientations point toward **one sink t**.

An egg meets all the shores oriented toward t if and only if it is not wholly contained in any U_i. The necessity follows from the links incident with t. For sufficiency, the forbidden shore of any farther link is contained in one U_i.

For a connected set E, this condition has the following local description:

    E meets X_t, or E contains an original edge joining two distinct U_i.   (2)

If E avoids X_t and meets two branches, a path inside E must use such an edge. Conversely either condition in (2) prevents containment in one branch.

This proves (1). For a fixed t, the family of all sets satisfying (2) has hitting number exactly |X_t|+tau(H_t): every singleton in X_t and every crossing-branch edge is itself an allowed egg, while every allowed egg contains one of these small eggs. A hitting set must therefore contain X_t and cover every edge of H_t, and that condition also suffices. If its hitting number is >=k, no cheap bond separates two allowed eggs, proving the threshold criterion. We do not assert that the expression in (1) equals sn(G) as a numerical invariant; the cheap-bond family depends on k.

A compatible family contains at most 2n-3 distinct splits when n>=2. Its rooted shores form a laminar collection of nonempty subsets of an (n-1)-element set. Completing this collection with missing singleton sets and its ground set gives an inclusion tree with n-1 leaves and at most n-2 internal nodes. This elementary cardinality bound will make parameter discovery output-sensitive.

## 3. A narrow augmentation for each possible sink

First return NO if n<k, handle k=1 directly, and use constructive fixed-parameter treewidth recognition. If tw(G)>=k, answer YES using tw<=sn. Otherwise retain a tree decomposition of the underlying simple graph of width at most k-1, with bags of size at most k. These standard steps are uniform in k.

Suppose a compatible family L of cheap bonds has been selected. Enumerate the at most 2n-2 nodes t of its cut tree. For each t construct the following relational structure:

- the original vertices and original adjacency;
- one branch marker b_i for each connected U_i;
- membership edges b_i x for x in U_i;
- a unary label for the core X_t, and type labels separating original vertices and branch markers.

Add b_i to every original decomposition bag meeting U_i. The union of these bags is connected: the occurrence subtrees of adjacent vertices in a spanning tree of G[U_i] intersect, and U_i is connected. Every membership edge is covered. Because the U_i are disjoint, a bag with at most k original vertices receives at most k branch markers. The resulting decomposition has bag size at most 2k.

The condition (2) is now a fixed MSO predicate. In particular, different branches can be recognized by different markers adjacent to the two endpoints of an original edge. Adjacency used for egg connectivity is always original adjacency; paths through markers do not count.

The original graph remains an actual subgraph of this augmentation. No claim about adding endpoint-to-endpoint shortcuts to a routed graph is needed in the main proof.

## 4. Add all small shores with bounded congestion

For s>=1, enumerate all nonempty connected original sets S with |S|<=s, connected complement, and boundary size <k. These describe every cheap bond with a small shore; retaining both descriptions when both shores are small causes no difficulty.

Each vertex of such an S has at most s-1 distinct neighbors inside S and at most k-1 outside it. Thus S lies in the induced graph on original vertices of distinct-neighbor degree at most

    D = s+k-2.

Every vertex of that induced graph belongs to at most

    b(k,s) = sum_{j=0}^{2(s-1)} max(1,D)^j

enumerated shores. A spanning-tree traversal of a connected set of size at most s gives a walk of length at most 2(s-1), starting at the selected vertex and visiting precisely that set; counting all such walks gives this bound. Walk enumeration, deduplication, and direct cut/complement tests therefore enumerate the small shores in FPT time in k+s times a fixed polynomial. For s=0 define b(k,0)=0 and add none.

For every enumerated S introduce a small-cut marker c_S adjacent to exactly its original vertices. Add c_S to every original decomposition bag that meets S. As above, original connectedness of S ensures that its bag-occurrence union is connected. This is compatible with the branch-marker augmentation: markers themselves are not shore members.

In each original bag there are at most k original vertices, at most k branch markers, and at most k*b(k,s) small-cut markers. The total bag size is therefore at most

    k(b(k,s)+2),

so the combined augmentation has treewidth at most k(b(k,s)+2)-1. This direct count is sharper than multiplying the entire branch-augmented bag size by a congestion factor. It requires no maximum-degree bound on G.

## 5. Encode the large exceptions and decide

Suppose R large-shore cheap bonds C_1,...,C_R have been removed so that the remaining large-shore family L is compatible. Label every original vertex by its membership in the rooted shore S_j of each C_j. These are R unary predicates and do not change treewidth.

Enumerate the 2^R choices of allowed exceptional shores. For a fixed sink t and such a choice, quantify one monadic set O of small-cut markers. Membership c_S in O chooses S as the allowed shore; nonmembership chooses its complement among original vertices.

Use the following MSO sentence on the augmentation:

    exists O subset SmallCutMarkers:
      for every H subset OriginalVertices with |H|<k:
        exists E subset OriginalVertices:
          E is nonempty and connected using original adjacency,
          E is disjoint from H,
          E meets X_t or contains an original edge joining distinct branches,
          E meets each of the R chosen exceptional shores,
          for every small-cut marker c:
            if c in O then E contains an original neighbor of c,
            otherwise E contains an original vertex not adjacent to c.

All displayed predicates are MSO1. Connectivity means no nontrivial partition of E has no original edge between its parts. The bounded cardinality condition uses k first-order witnesses. Formula length depends only on k+R (and may harmlessly be bounded by a function of k+s+R).

Necessity follows by taking the sink of a true scramble on the compatible subfamily, its actual exceptional orientations, and its actual small-cut orientations. Some egg avoids each H. For sufficiency, take every connected set satisfying the stated conditions as an egg. The universal H-condition gives hitting number >=k. The sink condition forces every egg to meet the side toward t of each laminar cheap bond. The other clauses force it to meet the chosen side of every exceptional and every small-shore cheap bond. These descriptions cover every cheap bond, so the exact orientation lemma gives egg-cut number >=k.

Duplicate small-shore descriptions are harmless. A true scramble chooses consistent orientations, while any satisfying assignment already prevents separation by every represented cheap bond, irrespective of how duplicates were encoded.

Uniform bounded-treewidth MSO model checking now gives time f(k+s+R)|G|^O(1). There are polynomially many sinks and 2^R exceptional orientations. This proves the claimed decision once a suitable deletion set is known.

## 6. Discover the deletion parameter without enumerating too much

Work on the incidence graph of the original multigraph, with separate types for original vertices and edge occurrences. A decomposition of width at most max(k-1,2) follows by adding each edge-node in a new leaf bag with its two endpoints.

An MSO formula phi(S), of length depending only on k+s, expresses:

- S is a nonempty proper original-vertex set and v0 is not in S;
- S and its complement are connected through original incidences;
- fewer than k edge occurrences cross the cut;
- both shores have more than s vertices.

Its solutions are exactly the rooted descriptions of large-shore cheap bonds.

There is an output-sensitive FPT enumeration using only ordinary model checking. Order the original vertices and traverse the binary prefix tree of their membership decisions. At each prefix test existence of a completion satisfying phi, using two additional unary predicates to fix included and excluded vertices. Prune an infeasible prefix. Up to reporting M solutions or exhausting the search, at most O(n(M+1)) feasibility tests occur: feasible visited prefixes lie on paths to one of the outputs or to the current incomplete output, and infeasible children contribute at most one extra test per such prefix. Each test has FPT cost in k+s times a fixed polynomial in n+m.

Try budgets R=0,1,2,4,8,... . For a given budget, enumerate until exhaustion or until more than 2n-3+R large cheap bonds have appeared. The latter case proves that removing R cannot leave a compatible family, by the compatible-family cardinality bound. Reject this budget immediately.

If enumeration finishes, build the incompatibility graph on the listed bonds. The desired exception list is precisely a vertex cover of this graph. Branch on the two endpoints of an uncovered edge to find a cover of size at most R in 2^R times polynomial time. If none exists, increase the budget. At the first success, take the resulting cover and apply Sections 3-5.

The first successful doubling budget satisfies R<=max(1,2r_s). Every enumeration uses O(n+R) outputs. Consequently all graph construction, incompatibility testing, branching, and model checking have total time FPT in k+s+r_s. Exact minimization of r_s is unnecessary; it could also be obtained by bounded search between the last two budgets.

## 7. Exact finite regression

The companion standard-JavaScript checker, small-shore-laminar-check-agent46.js, can be run with Node.js >=18 and requires no packages. The exact source saved with this manuscript was executed directly in a fresh V8 function on 30 November 2026.

It uses all 772 labeled connected simple graphs of orders 1-5, 150 seeded connected weighted multigraphs of orders 3-6, and the six-cycle with edge weights one and two. The random generator is explicitly specified xorshift32 with seed 461130.

Results:

- 5,416 threshold decisions compare a compatible-clique search on all connected eggs and exact hitting sets against direct cheap-cut orientation enumeration: 2,032 YES, 3,384 NO, no disagreement.
- 21,664 choices with s=0,1,2,3 compare the new sink-local encoding against the same independent decision. This includes 2,600 cases with positive large-bond deletion number.
- 8,331 applicable cases check the elementary vertex-cover criterion (1).
- 49,012 routed slots in the appendix construction contract to precisely the intended augmentation.
- Small-shore degree and membership-congestion bounds pass.
- 2,323 threshold cases contain cheap bonds of more than one capacity.

The JSON output is small-shore-laminar-check-agent46.json. These are finite combinatorial checks of the exact reformulations and constructions. They neither implement Courcelle model checking nor establish the asymptotic running-time theorem by computation.

## 8. Scope, dependencies, and continuation

The original source is Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), 11 March 2026. Its Theorem 2.1 gives tw<=sn, Theorem 6.1 supplies the uniform Courcelle meta-theorem, and Question 6.4 leaves ordinary scramble FPT open. The source explicitly explains why directly quantifying a potentially huge egg family is insufficient.

The small-shore degree/congestion mechanism is inherited from Agent 31's small-bond-shore-fpt-agent31.md. The sink/vertex-cover argument generalizes the vertex-sink case of Agent 50's mincut-cactus-fpt-agent50.md from minimum-cut cactus branches to an arbitrary compatible subfamily of cheap bonds. Neither ingredient is represented here as an unrelated new discovery.

The contribution is the combined structural parameter, its exact output-sensitive recognition, and the sink-local MSO encoding at width k(b(k,s)+2)-1, together with the elementary compatible-family criterion. Large compatible cuts may have different capacities and may be nonminimum cuts. The theorem does not prove that s+r_s can be bounded in terms of k.

It also does not subsume the existing cactus-shuffle theorem: a long cactus can have many mutually incompatible interval cuts and large r_s while that separate theorem still applies. Conversely this proof does not require the cheap-cut quotient to be a cactus or every noncycle block to be bounded.

The general k-only question remains open. Independent review should examine the sink argument, marker-width proof, enumeration accounting, and exact MSO orientation equivalence. No verified original-solution count changes.

## Appendix. Routed augmentation for any compatible bond family

The following companion structural lemma remains useful when the whole cut tree, rather than a single sink, is needed.

Let G have underlying treewidth w and let L be any compatible family of bonds of order <k. There is an augmentation of treewidth at most k(w+1) containing the original graph, the cut-tree nodes, one subdividing port per tree link, and membership edges assigning each original vertex to its cut-tree bag.

Fix a cut-tree node t. Contract each connected branch shore U_i to one vertex, leaving X_t as individual vertices. This local quotient is a minor of G, so its treewidth is at most w. A contracted branch vertex has degree b_i<k, counting original edge occurrences.

Replace it by a clique of b_i+1 vertices: one slot for each original crossing edge occurrence and one separate port. Replace quotient edges by edges between their corresponding slots or original bag endpoints. Add t universally to the local graph for an upper bound. Replacing each branch vertex by at most k vertices in a width-w decomposition and adding t gives bag size at most k(w+1)+1; every slot/port group appears together in a bag.

For each cut-tree link, glue its two local slot/port groups, matching slots by original edge occurrence and ports to ports. Overlaps are cliques of size at most k and the gluing pattern is a tree, so the width bound persists.

For an original edge xy, its slots and local edges trace exactly the path from the bag of x to the bag of y in the cut tree. Different edge occurrences have disjoint internal slot vertices. Delete auxiliary clique/universal edges except these wire paths, the edges from tree nodes to their incident ports, and the assigned original-vertex membership edges. Smooth each wire path to the original edge without identifying its two original endpoints. Ports are distinct from slots, so the subdivided tree and all membership edges survive unchanged.

The desired augmentation is therefore an actual minor of the glued graph. This explicitly justifies retaining original adjacency; no unchecked shortcut edge is added. Neither connectedness nor bounded cardinality of a cut-tree bag is assumed.
