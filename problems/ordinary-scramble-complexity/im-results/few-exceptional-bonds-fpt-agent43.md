# FPT for few exceptional cheap bonds via a structural cactus and cut signatures

Agent 43, 2026-11-30, Issue #154. New candidate parameterized class extending the [weighted cactus quotient result](weighted-cactus-quotient-fpt-agent43.md). Independent proof and novelty review pending.

## Theorem

Let G be a connected loopless multigraph and k>=2. Let Q be the weighted quotient by pairwise edge connectivity >=k. A quotient link is an edge of the simple underlying quotient graph, with weight the number of original interclass edge occurrences. Define r as the number of unordered bonds of Q of capacity <k that cross at least three distinct quotient links. Then ordinary k-SCRAMBLE is uniformly FPT in k+r. The algorithm does not require r, the exceptional cut list, or a decomposition as input. Noncycle blocks of Q need not have bounded order. This is not the general k-only theorem.

## 1. Preprocess and enumerate exceptional bonds in output-sensitive FPT time

As before, reject n<k, accept a k-edge class of >=k original vertices (singleton eggs), and accept tw(G)>=k. Otherwise take a width-(k-1) tree decomposition; every class has at most k-1 original vertices. The quotient can be computed with a Gomory-Hu tree, and all cheap cuts are unions of its classes with capacity exactly preserved.

A cheap original bond projects to a quotient bond: each original shore is connected, hence each quotient shore is connected. Conversely a cheap quotient bond lifts to an original bond. If the original lifted shore were disconnected, every component has boundary at most the whole cheap cut (no edges between components). Thus every component is a union of k-edge classes. A disconnected original shore would therefore yield a disconnected quotient shore, contradiction.

For each triple of distinct quotient links choose one original edge representative of each link. Enumerate the original cheap bonds crossing these three representatives, with vertex 0 required to lie in the first shore to remove complement symmetry. Crossing a representative means crossing its whole quotient link, since a cheap cut cannot split classes. Every exceptional bond occurs in at least one such enumeration, and each enumeration has at most r outputs.

The constrained decision subroutine is MSO on the bounded-treewidth incidence graph: subdivide each original edge occurrence with a separate edge-object vertex, preserving width at most max(k-1,2). Unary labels identify original/edge objects, forced-in/forced-out original vertices, and the six representative endpoints (possibly repeated). Ask whether there is a nonempty proper set S of original vertices, consistent with all labels, both S and its complement connected by original edges, at most k-1 edge objects incident to one original vertex in each shore, and the endpoints of each representative on opposite sides. Original connectivity is definable via incidence or the derived adjacency relation. This formula depends only on k, with the fixed finite endpoint/constraint vocabulary.

Depth-first self-reduction on shore membership queries this subroutine and prunes infeasible prefixes. Each surviving prefix extends an output; a trie of r bitstrings of length n has at most 1+nr nodes, and at most twice as many child queries. Thus all outputs for one triple take O(n(r+1)) calls. If no triple exists, r=0. De-duplicate across triples. There are polynomially many triples, so enumeration is f(k)*poly(n,m)*(r+1), hence FPT in k+r even if r was not supplied. Original multiplicities may be capped at k before enumeration, preserving every cheap cut and connectivity. No exponential enumeration of nonbond cuts is used.

## 2. A cactus preserving all nonexceptional bonds

Temporarily ignore weights on Q, counting every quotient link as one edge. Contract classes of pairwise unweighted edge connectivity >=3 to obtain a loopless multigraph R, retaining the identity and original weight of every surviving link (parallel links not merged). Every cut with at most two Q links is a union of the 3-edge classes.

R is a cactus, allowing a pair of parallel links as a cycle of length two. Indeed every pair of distinct R vertices has an unweighted separating cut of at most two edges: take a representative from each of two distinct classes in Q; a separating cut of size <=2 cannot split any class, so descends to R. If some edge of R belonged to two distinct simple cycles, their union would contain a theta subgraph, i.e. three edge-disjoint paths between two distinct vertices (take a path of one cycle outside the other with two distinct attachment vertices, together with the two arcs of the other cycle). This contradicts the separating cut bound. Three or more parallel links are excluded for the same reason. Hence R's blocks are bridges and cycles, including length two.

Any Q bond crossing at most two links maps to a bond of R with exactly those links and the same capacity; connectivity of shores projects to connectivity. Conversely every R cut lifts to a Q cut of equal weighted capacity, whether or not its Q shores are connected. All cheap cuts of R are therefore genuine cheap cuts of G.

Some R links might not be involved in any cheap cut. For each bridge of weight >=k, contract it. For each cycle choose a minimum-weight link z; contract every other link e with w(e)+w(z)>=k. Each such contraction is safe for cheap cuts of R: any cut crossing a cycle link must cross at least one additional link of that cycle, which has weight at least w(z). A bridge of weight >=k cannot be crossed either. Drop loops after contracting, preserving surviving link identities. The resulting weighted cactus C may have parallel length-two cycles, or consist of a single vertex. In a surviving cycle its chosen minimum link survives (if all other links are contracted, it becomes a loop and the whole cycle disappears); every other surviving link e satisfies w(e)+w(z)<k. Every surviving bridge has weight <k. Thus all C links have weight <k, and removing a minimum link from each cycle yields a spanning tree T of C all of whose fundamental cuts lift to cheap G cuts. Each distinct C vertex is separable from any other by such a cut.

Every nonexceptional cheap bond of Q is represented by a bridge or a pair of same-cycle links of C, of capacity <k. Proof: its cut has <=2 Q links, so descends to R and none of its crossing links was contracted; both shores remain connected by projection, and the classification of cactus bonds applies. Conversely every cheap C cut lifts to a cheap original cut. This is all that will be required for compatibility; the exceptional cuts remain separate global constraints.

## 3. The cut-signature bound on original superclasses

Let B be the original vertex set represented by a C vertex. Each original vertex receives its r-bit membership signature in the enumerated exceptional bonds, in arbitrary fixed canonical shore orientations.

Any two original vertices in B with the same signature lie in the same original k-edge class. Suppose not, so some cheap original cut separates them. An inclusion-minimal edge separator between these vertices is a cheap bond (a third connected component after deletion would make some deleted edge redundant); its quotient bond either crosses at most two links, in which case the C representation separates them, contradiction, or is exceptional, in which case their signatures differ, contradiction. Consequently each of at most 2^r signatures in B accounts for at most one k-edge class, and each class has size <=k-1 after the YES gate. Therefore

    |B| <= (k-1) 2^r.

Importantly, a C vertex with >=k original vertices is NOT an automatic YES: exceptional cuts may separate them. This cardinality bound is used only to retain a bounded central interface in the algorithm. The classes need not induce connected subgraphs, and no contraction of G is used to decide egg connectivity.

## 4. Exact cactus-shuffle algorithm with global exception labels

Fix an assignment of chosen shore to every exceptional bond, at most 2^r possibilities. Give original vertices one unary label per exceptional chosen shore membership. Now run the weighted cactus sink/shuffle algorithm with C in place of its earlier edge-class quotient. The cheap fundamental tree T has every edge cut of size <k in G, so every order-k scramble orients these cuts to a unique sink t. Write X for the original superclass at t. Every egg meets X or meets at least two T-t branches, and that condition is exactly meeting all fundamental t-shores. All nonexceptional cheap bonds except cross-arm pairs in special petals are forced toward t: their away shore is contained in one branch. Special petals are cycles containing t but with omitted minimum link not incident to t. A length-two parallel cycle is never special, so it causes no change in the shuffle proof.

As in the cactus theorem, for each special petal the low cross-arm pairs have a monotone partial-grid orientation in any true scramble, extendable to a full grid by upward closure, encoded by a two-list shuffle. Use the same bead marker, branch marker, link weights and shuffle successor structure, and preserve original adjacency in all beads. Add the unary exception labels to original vertices. The fixed MSO sentence is:

    For every H of original vertices with |H|<k,
       there is a nonempty connected original vertex set E avoiding H,
       meeting X or at least two branches,
       meeting every selected low cross-arm shore,
       meeting each of the r selected exceptional shores.

All operations use original vertices and original adjacency for egg connectivity. The additional exception clauses are finite conjunctions of unary-membership intersection tests. Necessity selects the sink, local shuffle choices, and exception orientations of a given scramble. Conversely take all connected E satisfying the egg clauses: the H condition gives hitting number >=k. Every cheap original bond is either represented among the nonexceptional cactus bonds or is one of the exceptional constraints. All eggs meet its common selected shore. Therefore no cheap bond separates two eggs. Any cheap separating cut could be reduced to a cheap bond between the two connected eggs, so compatibility holds for all cuts. This proves exactness.

The automaton and state-set construction are exactly the earlier weighted cactus construction, except:
* The central original vertices X and their marker are retained as at most (k-1)2^r+1 labels rather than k labels. No shortcut accepting |X|>=k.
* Every noncentral bead has at most 2(k-1) original boundary vertices because the corresponding two cycle link bundles, or one bridge, have weights <k. The induced bead may be disconnected; a tree decomposition is still available by restricting the decomposition of G, and adding the boundary and bead marker to its bags.
* Exception membership is unary, fixed during the whole run; it requires no edges between beads, and its vocabulary depends only on r. Even if an exceptional cut splits multiple beads, the labels capture this exactly.

Thus O(k2^r+k) boundary labels suffice, plus an MSO formula of size depending only on k+r. Per special petal evaluate all shuffles via the finite-state grid DP, then glue independent petal states along the common central boundary. Enumerate all sinks t and exception orientation assignments; all costs are f(k,r) times a fixed polynomial in the input size. Combined with the output-sensitive exception enumeration, this is a uniform FPT algorithm in k+r.

## 5. Tests, scope, and open frontier

The companion checker computes exceptional bonds by exhaustive small-quotient enumeration, independently constructs the structural cactus via unweighted Gomory-Hu classes and noncheap-link contraction, checks the signature cardinality bound and coverage of all nonexceptional cheap bonds, enumerates sinks/shuffles/exception orientations, and compares with unrestricted all-cut exact oracle. Seed 43754; 336 instances with 1<=r<=9, 14 YES / 322 NO, all equal. 134 cases have a C superclass of size >=k (so the erroneous singleton shortcut would not be valid), 266 have both multiple cactus vertices and exceptional cuts. Tests include multiple mixed cycle/noncycle blocks, K4, diamonds, K2,3, octahedral blocks, weights 1-2 and heavy one/two-vertex original bags. These test the characterization, not the MSO automaton implementation.

This parameter differs from bounded noncycle block order: the latter allows unbounded numbers of small noncycle blocks (and hence exceptions), whereas this theorem permits arbitrarily large blocks if only a bounded number of their cheap bonds use >=3 distinct quotient links. For example long subdivisions of a three-path theta with high-weight links can leave only a small number of exceptional cheap three-link bonds while admitting many cheap two-link bonds. The theorem includes the r=0 case (weighted structural cactus), independent of the shape of the initial Q. General k-only FPT remains unresolved because r is not bounded in k. Next target: compress exceptional constraints by local incidence or structured cut families, rather than count all of them globally. No external novelty or complete solution claimed.
