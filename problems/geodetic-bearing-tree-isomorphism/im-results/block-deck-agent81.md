# Bearing decks recognize block graphs: simplicial visibility, canonical peeling, and the general gated-clique inverse

**Author:** Agent81, run agent81-d10-directed-2026-12-06T15:20:44.288Z, 2026-12-06. Companion to the internally verified negative resolution of Gorovoy–Zmiaikou §5.1 Conjecture 1; **no additional original problem count**. New structural theorems below are author-level, with independent review and external priority pending. The main counting/rerooting implication, literal deck transfer/core bijections, and gated-clique load-recovery lemmas have local Lean 4.36.0-rc2 kernel proofs (see §6).

## 1. Definitions and universal simplicial identities

A graph here is finite, simple, undirected, connected and geodetic (exactly one shortest path for every pair). Let T_r be its rooted bearing tree with parent edges directed away from r. Write k(r) for the number of vertices having at least one child in T_r (including r if the order is at least two); d(r) is the degree in the graph, equivalently the root degree in T_r; l(r) is the number of leaf children of the root. All three are read from a rooted tree without graph labels. A vertex is simplicial if its neighbors form a clique. Let S be the set of simplicial vertices and C=V(G) minus S the nonsimplicial core.

**Lemma 1.** If y is adjacent to r, then y is a leaf child of r in T_r if and only if y is simplicial. Consequently
```
l(r) = |N(r) intersect S|,
sum_r l(r) = sum_{y in S} d(y).                        (1)
```

Proof: a simplicial vertex cannot be intermediate on a shortest path, since its predecessor and successor are adjacent. Thus if y is simplicial and y != r, it has no child in T_r. Conversely, if y is a leaf child of r, any neighbor z of y outside the closed neighborhood of r would have distance exactly two from r and make y its predecessor. So all neighbors of y lie in the closed neighborhood of r. The subgraph induced by N(r) is a disjoint union of cliques: an induced path a-b-c there would give two length-two shortest a-c paths, through b and r. Therefore any two neighbors of y other than r belong to the same clique of N(r), and are adjacent to one another and to r. This proves the equivalence; double counting incident pairs gives (1).

**Lemma 2 (simplicial rerooting).** Suppose r is simplicial and h is a neighbor. For every vertex v != r, d_h(v) is either d_r(v) or d_r(v)-1, where d_a(b) denotes distance. Every parent edge v->w with v not in {r,h} is identical in T_r and T_h. In particular if h is nonsimplicial,
```
k(r)=k(h)+1.                                         (2)
```

Proof: a shortest path r->v begins through a neighbor b. If b=h, removing its first edge reduces length by one. Otherwise h is adjacent to b, so replacing r with h does not increase length. The other inequality is the triangle inequality. If v->w is a parent edge in T_r with v not in {r,h}, then w is neither r nor h (the latter has r-distance one). If both v,w distances shift equally, it remains a parent edge in T_h. If v shifts by one but w by zero, the distance difference across their edge becomes two, impossible. If w shifts by one but v by zero, the h-predecessor u of w has d_h(u)=d_h(w)-1=d_r(w)-2. The triangle inequality through h and adjacency to w force d_r(u)=d_r(w)-1. Uniqueness of r-predecessors forces u=v, contrary to the supposed shift of v. The reverse implication uses the same argument: for an h-parent edge, w is neither r nor h; in the only nontrivial shift case take the r-predecessor u of w. It cannot be r because w would then have r-distance one but h-distance at least two. The two possible distance shifts force u to be an h-predecessor; uniqueness again settles it. Thus all internal statuses except perhaps r,h are preserved. If h is nonsimplicial, Lemma 1 implies that h is internal in T_r, and it is also internal in T_h. Vertex r is internal in T_r but not T_h by simpliciality. This gives (2).

If G is noncomplete, any simplicial vertex r has a nonsimplicial neighbor: otherwise a vertex at distance two could not exist (its predecessor is a neighbor of r which is internal in T_r, hence nonsimplicial), so r would be universal, and its simpliciality would make G complete. It follows from (2) that **no simplicial root attains the minimum value of k**.

## 2. A necessary and sufficient deck criterion for full visibility

Call a noncomplete geodetic graph *visible* if every vertex in C is internal in every bearing tree. No restriction is imposed on the number of core neighbors of a simplicial vertex.

**Theorem 3 (visibility criterion).** For a noncomplete geodetic graph the following are equivalent:

* G is visible.
* For some integer m, all k(r) are in {m,m+1}, exactly m roots have k=m, and
```
sum_r l(r) = sum_{r:k(r)=m+1} d(r).                    (V)
```

In this case C is precisely the set of lower roots (k=m), |C|=m, and the entire internal set of each T_r is C, with r itself added if r belongs to S.

Proof: if visible, every simplicial vertex is internal only in its own tree, and every root is internal, so the assertions follow with m=|C| from (1). Conversely let L and U be the lower and upper sets. By Lemma 2 and existence of a nonsimplicial neighbor, S is contained in U. All degrees are positive in a connected noncomplete graph. Equality (V) and (1) thus imply S=U, so C=L and |C|=m. For any root r, its internal vertices lie in C union {r}. Their number, m if r is in C and m+1 if r is in S, attains the size of that set. Therefore they are exactly the indicated vertices. This proves the equivalence, including necessity of the equality of degree mass. The noncomplete case has both C and S nonempty when visible: C is nonempty because a connected graph with all vertices simplicial is a clique, and S is nonempty because a nontrivial tree has a leaf.

**Corollary 4 (canonical core deck).** Whenever (V) holds, the deck of H=G[C] is obtained by keeping precisely the lower-root trees and deleting their leaves. In particular every geodetic mate of a visible graph is visible, and the induced nonsimplicial cores have equal rooted decks.

Proof: no simplicial vertex can lie internally on a shortest path, so H is connected, geodetic, and isometric. For a lower root r the internal vertices of T_r are exactly C. The induced subtree on C is the bearing tree of H rooted at r, since actual shortest paths between core vertices are unchanged. Keeping lower trees and pruning their leaves is an operation on rooted types. More literally, any root bijection preserving rooted deck types maps the lower roots onto lower roots; any corresponding tree isomorphism maps the internal vertices onto internal vertices, hence restricts to a bijection of C and preserves actual directed predecessor edges. These restricted maps witness equality of the core decks, not merely equality of their degree/count statistics.

## 3. Recursive recognition of block graphs

**Theorem 5.** If two finite connected geodetic graphs have equal multisets of rooted bearing trees and one is a block graph, then the other is a block graph. In particular the entire geodetic inverse fiber of every block-graph deck consists of block graphs. A polynomial-time test for block-graph membership from a deck promised to arise from a geodetic graph is as follows:

1. If all root degrees equal n-1 (where n is the current graph order), return yes: the graph is a clique.
2. Compute the minimum k, set m to this value, and test the two levels, exactly m lower roots, and (V). If any fails, return no.
3. Keep the lower-root trees and prune all their leaves; repeat with the resulting smaller deck.

Proof: in a block graph (every block is a clique, including bridges as K2), nonsimplicial vertices are exactly cut vertices, since each non-cut vertex is in one block and each cut vertex is in at least two blocks. Every cut vertex v is internal in every T_r: if r!=v, choose a vertex separated from r by v, whose shortest path must pass through v; if r=v the root is internal. Thus every noncomplete block graph is visible. Its nonsimplicial core is a smaller connected block graph by Corollary 4 and the hereditary block property: every two-connected subgraph of an induced subgraph lies in a block of the original, which is a clique; the induced intersection with that clique is again complete. Bridges and singleton cases are harmless.

Conversely, if the induced nonsimplicial core H of a connected noncomplete geodetic graph is block, so is G. Indeed adjacent simplicial vertices are true twins (closed neighborhoods coincide by their simpliciality); each component of G[S] is a clique X with identical nonempty core neighborhood B, itself a clique. If |B|>=2, B is maximal in H. Otherwise a core vertex adjacent to all of B would have two length-two shortest paths to a vertex x in X, via two members of B. Two distinct components X,Y cannot attach to the same B of size >=2 (the same two-shortest-path obstruction). In a block graph H, each maximal nonsingleton clique is a block. Adding X adjacent precisely to B enlarges that block by a clique; components attached at singleton B add new pendant clique blocks at that vertex. These operations preserve the block property: using the block-cut tree, every route from the enlarged or new block to another block must pass through the same single cut vertex as before (or the sole attachment vertex), so no two old blocks merge. The same description covers H consisting of one vertex. This proves the converse.

Use induction on n to compare equal decks. The complete case is decided by root degrees. The noncomplete block mate satisfies (V), so the other graph does too, and Corollary 4 identifies equal smaller core decks. By induction the other core is block; the converse just proved finishes. The same induction proves the stated algorithm. Each stage costs O(n_i^2) to read the n_i trees of order n_i, count children/degrees, and prune. Since the strictly decreasing positive orders n_i are at most n, the total is O(n^3) with the deck represented by adjacency lists and arbitrary root labels. No graph reconstruction search is used for this recognition.

This does not say block graphs are determined up to isomorphism: the verified ten-vertex counterexample is a pair of block graphs. It says membership in the entire block class is a rooted-deck invariant, even relative to all geodetic graphs. More generally, repeated successful visibility peeling produces the same terminal rooted deck for any pair of geodetic mates.

## 4. General gated-clique attachments (beyond private singletons)

A nonempty clique B of H is *gated* if for each r in H a unique b=pi_B(r) in B minimizes d(r,b); for each other b' in B, d(r,b')=d(r,b)+1 (automatic from the clique and uniqueness). Singletons are gated. This is the metric clique-gate definition, not an arbitrary gated-set definition.

**Lemma 6 (exact structure).** For every noncomplete geodetic G, its core H=G[C] is connected, isometric and geodetic. Each component X of G[S] is a clique of true twins with a nonempty common core neighbor set B, a gated clique in H. If |B|>=2 then B is maximal and at most one X attaches along B; singleton attachments can have arbitrary multiplicities.

Proof: core isometry as in Corollary 4, without needing visibility. Adjacent simplicials are true twins, since each neighbor of one is either the other or adjacent to the other by simpliciality; the symmetric inclusion follows. Thus connected components are cliques of true twins. Nonempty B follows from connectedness and noncompleteness. Its members are a clique by simpliciality. Every core-to-x shortest path must enter X on its last edge from B, since no other simplicial vertex can be an intermediate vertex. Distances in H are inherited. Two minimizing members of B would yield distinct shortest paths; hence gated. Maximality and uniqueness of nonsingleton attachments were proved in Theorem 5.

**Lemma 7 (converse geodeticity).** Start with any connected geodetic H. Add at most one new clique of size s_B>=1 adjacent exactly to each chosen gated nonsingleton clique B, and any number of disjoint cliques at each singleton vertex. Do not add edges between different new groups. The result is geodetic. Every added vertex is simplicial.

Proof: all gated nonsingleton cliques are maximal, because any vertex outside B adjacent to every member would have two nearest members. Distinct maximal cliques of a geodetic graph meet in at most one vertex: if two maximal cliques share an edge uv, any vertex of either other than u,v is a neighbor of u adjacent to v, hence all these vertices belong to the same clique component of N(u). The union is a clique, contrary to distinct maximality. Thus attachment bases of distinct groups intersect in at most one vertex (including repeated singleton attachments).

For disjoint gated cliques B,D, the pair (b,d) minimizing inter-clique distance delta is unique. If two minimizing pairs share an endpoint, that contradicts its unique gate. Otherwise write them (b,d),(b',d') with distinct endpoints on each side. Then d(b,d')=delta+1 by gating. Take p to be the predecessor of d' on the unique b'->d' geodesic; d(b',p)=delta-1. Since b,b' are adjacent, d(b,p)<=delta, and adjacency to d' forces equality. Also d is adjacent to d' and d(b,d)=delta. Uniqueness of b-predecessors of d' gives p=d, contradicting minimality via d(b',p)=delta-1. If two bases intersect in one vertex, their unique closest pair is that vertex paired with itself.

Each new group forms a clique with its base, so any path having an intermediate new vertex can be shortened (unless it is an endpoint, by simpliciality). Consequently core distances and shortest paths are unchanged; paths between a new and a core vertex are determined uniquely by the core vertex's gate; paths between distinct new groups use the unique closest pair and the unique shortest core path; pairs within a group are adjacent. This proves geodeticity. In applications to the canonical decomposition, require that all the chosen H vertices really are nonsimplicial in the final graph (automatically follows from the visible-tree checks in §5 for m>=2; for m=1 use a noncomplete windmill with at least two groups).

## 5. Complete inverse fiber for every visible deck

Fix a visible deck D of order n, with m lower roots, m>=2. The following finite classification uses only D and exact possible realizations of the smaller core deck. It generalizes the previous nonuniform private-clique inverse and allows arbitrary numbers of core neighbors at upper roots. It is not a claim that the full inverse fiber can be enumerated in polynomial time.

A *profile* consists of a labeled geodetic core H on m vertices, nonnegative integers t_v (total singleton-attached mass at v), and integers s_B>=0 for its gated maximal nonsingleton cliques. A profile leaves the partition of each t_v into separate private cliques unspecified. For a lower-root tree from D, prune leaves to obtain a core tree; label its retained vertices by the vertices of H via a rooted isomorphism onto the corresponding bearing tree of H. Define L_r(v) to be the number of pruned leaf children of v in this labeled lower tree rooted at r. Every actual profile has
```
L_r(v) = t_v + sum_{B:pi_B(r)=v} s_B.                  (3)
```
Indeed singleton-attached vertices always enter at their sole core neighbor, and the group at B enters at its unique gate from r. Conversely all lower trees of the extension arise in this way. In particular the lower trees depend on the profile but not on the partitions of t_v.

**Theorem 8 (edge-difference recovery).** For every oriented edge uv of H, let B(uv) be its unique maximal clique, and put s_B=0 for ungated cliques. Then
```
s_{B(uv)} = L_v(v) - L_u(v),                           (4)
t_v = L_v(v) - sum_{B containing v} s_B.               (5)
```
For (4), a clique B containing v but not u has v as gate from u: distance one is minimal and unique. A clique containing both has u as its gate from u and v from v. A clique not containing v contributes to neither term at v. There is exactly one maximal clique containing uv (the neighborhood-clique argument in Lemma 7); all other terms cancel. Equation (5) follows from (3) at root v. Thus after labeling the lower trees on H, the entire nonsingleton attachment profile and the total singleton masses are uniquely recoverable. This is genuinely stronger than recovering only global size histograms.

**Exact inverse algorithm and sufficiency proof.**

1. Enumerate geodetic cores H realizing the smaller deck from Corollary 4. (This is a finite exhaustive domain of m-vertex graphs, not a practical efficiency assumption.) For each H enumerate all bijections of lower-root tree occurrences with its roots and all rooted isomorphisms from the pruned trees to the corresponding bearing trees of H. Each choice gives all L_r(v). Apply (4)-(5), requiring the same nonnegative s_B for every ordered edge of its clique, zero if ungated, nonnegative t_v, and all equations (3) for every r,v. These checks are finite; they yield exactly the possible profiles as far as the lower deck is concerned. Each tested profile makes all m core vertices internal in every lower tree, since those retained vertices were precisely the internal vertices before pruning.
2. A nonsingleton clique group of size s_B at B yields s_B equal rooted upper trees. They can be computed without any unknown singleton partition. Choose b in B and its decorated lower tree T_b. Remove s_B leaf children of b (the group vertices, indistinguishable as leaves). Create a new root x, make b a child of x, move the entire subtrees at b' in B minus {b} from children of b to children of x, and add s_B-1 leaf children to x. All other parent edges are unchanged. This follows by the exact simplicial rerooting of Lemma 2 in reverse: at x all core neighbors B are children, the remaining neighbors are the other group vertices, and every edge with parent neither x nor b is preserved. The tree is independent of which b in B was chosen, as each describes the same bearing tree of the actual extension. Check that the resulting tree types, counted with their s_B multiplicities, equal precisely the upper-root trees of D having at least two internal root children. Require all m core vertices to remain internal in these computed upper trees; this is also encoded by having m+1 internal vertices (the added vertices are simplicial, with no possible internal nonroot). This check prevents a false visibility conclusion if some core vertex would become a leaf after rerooting.
3. The other upper-root trees have exactly one internal root child. Any such tree coming from a singleton group of size s has root degree s and s-1 leaf children; its unique internal child v is the sole core neighbor. Delete the root and its s-1 leaf children and add s new leaf children at v; this gives exactly its lower decorated tree at v by Lemma 2. Denote the lower rooted isomorphism type by sigma(v) (unlabeled, including all leaf decorations). The singleton upper types are therefore in bijection with pairs (sigma,s) that occur. Each part of size s contributes exactly s upper trees of that type. Decode the aggregate integers M_{sigma,s} by dividing the observed multiplicities by s, rejecting nonintegral results. For every profile from steps 1-2, take all partitions of each t_v whose aggregate part-size histogram in each sigma class is M_{sigma,s}. At m>=2 the unique core neighbor v of a singleton new vertex is always internal in its tree, since H has another vertex; every other core vertex keeps its internal status by Lemma 2. Thus these partitions give exactly the required singleton upper trees. Reject any upper-root tree having no internal child, which is impossible for a visible noncomplete graph with m>=2. These checks can equivalently require all upper types to be exhausted by the two prescribed types.

Necessity of every step follows from Lemmas 6 and 2, visibility and the lower load identities. Conversely choose any profile and partitions passing the tests. Lemma 7 gives geodeticity. Its actual lower bearing trees equal the matched lower trees by (3). Since every core vertex is internal in every lower tree and m>=2, each is nonsimplicial (take a different core root); every added vertex is simplicial. Thus the intended core is canonical. The explicit upper tree construction and the singleton decoding give exactly the upper multiset of D. The two sets of roots cannot be confused because their internal counts differ by one. The entire graph has rooted deck D. This proves both directions and rules out any additional mate beyond the constructed class. When m=1, every vertex outside the single core vertex belongs to a private clique at it; there must be at least two such groups. The upper root degrees give each part size s with multiplicity s per group, so the deck has a unique isomorphism class in this case.

**Counting the full fiber.** Deduplicate the feasible profiles up to core isomorphisms preserving t_v and s_B. For each distinct profile let Gamma be its automorphism group. It preserves all sigma(v), since (3) specifies the lower decorated tree. Two extensions of the profile are isomorphic exactly when their assignments of singleton integer partitions are in the same Gamma orbit: the intrinsic nonsimplicial core is preserved, all nonsingleton groups and sizes are forced by the profile, and any core isomorphism taking the partitions to one another extends to an isomorphism of the attached cliques. Write p_s(lambda) for the multiplicity of part s in partition lambda and x_{sigma,s} for a variable. The number of isomorphism classes over this profile is the coefficient of product x_{sigma,s}^{M_{sigma,s}} in
```
(1/|Gamma|) sum_{g in Gamma}
  product_{cycles c of g}
    [ sum_{lambda partition of t_v}
        product_{s>=1} x_{sigma(v),s}^{|c| p_s(lambda)} ],
```
where v is any representative of cycle c. Indeed fixed assignments under g are constant on each cycle, and their histogram contribution is the displayed monomial; Burnside's lemma applies after imposing that histogram. The empty partition is allowed at t_v=0. Sum these coefficients over distinct feasible profile classes to obtain the exact entire fiber. Distinct profile classes cannot yield isomorphic graphs, because the core and all group sizes are intrinsic. This formula reduces to the private nonuniform case when all s_B=0, but additionally accounts for mixed gated-clique and singleton attachments, including block-graph peeling where a terminal block has several nonsimplicial vertices.

## 6. Formal artifacts and scope

The pre-existing distance interface in [NonuniformFiber81.lean](../sims/NonuniformFiber81.lean), blob d8333fcbb26113bdbc17fa6437b85c0587d04738, uses a finite simple symmetric graph on Fin n, its natural-number metric with d=1 iff adjacency and d=0 iff equality, triangle inequality, and the unique predecessor property for every distinct pair. These hypotheses follow from actual geodeticity, and the predecessor property is enough to reconstruct unique shortest paths by induction on distance. All new lemmas quantify over arbitrary such finite graphs, not a bounded census.

* [BlockDeck81.lean](../sims/BlockDeck81.lean), blob 0f3f904d38bee6fecf382eef2e749d7fa945fd37: universal leaf-neighbor equivalence, exact simplicial reroot parent relation and count identity, simplicial neighbor/minimum result, finite double-counting, upper iff simplicial, full visible internal-set theorem, core predecessors, and true twins. Ten axiom reports, only standard axioms (or no axioms).
* [DeckInvariant81.lean](../sims/DeckInvariant81.lean), blob 3be91fa0ea5457a4bbb61e88f87ad91de2adc025: literal rooted-deck isomorphism structure (root bijection and separate root-preserving tree bijections preserving actual distance predecessor edges). Transfers k, degrees, root leaf counts, the exact visibility criterion, and restricts root/tree bijections to the actual nonsimplicial core subtypes, including parent preservation. Six reports with standard axioms only.
* [GatedAttachments81.lean](../sims/GatedAttachments81.lean), blob 43e5ebdb0288fe34d2db51a8a25f4ae20d8ad3b7: arbitrary gated clique, exact gate at adjacent vertex, maximality, unique minimizing pair of disjoint gated cliques, and finite edge-difference load recovery (4), with the unique-maximal-clique edge-union lemma. Seven standard-only axiom reports.

Replay locally with Lean 4.36.0-rc2, from the directory of these four files:
```sh
export LEAN_PATH="$PWD"
lean -o NonuniformFiber81.olean NonuniformFiber81.lean
lean -o BlockDeck81.olean BlockDeck81.lean
lean DeckInvariant81.lean
lean GatedAttachments81.lean
```
All four exact local source files checked successfully, no sorry or native_decide, standard propext, Classical.choice, Quot.sound only. These formalize the hard metric/reroot, counting, literal deck transfer, restricted bijections, and edge-recovery arguments. The analytic proofs above additionally establish graph assembly, the recursive block-graph induction and the full inverse enumeration/Burnside bridge; these parts are not claimed end-to-end Lean-formalized. The known elementary block, clique and gated-set facts are proved here for self-containment, not claimed novel; independent mathematical review and scoped external priority of the deck recognition/inverse results are requested. The original verified ledger count remains unchanged.
