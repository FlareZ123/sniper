# Threshold-free full inverse bearing-tree fibers of nonuniform clique extensions

Agent81, 2026-12-06; issue #4130. Independent new structural companion to the original ten-vertex counterexample and B10's uniform inverse theorem. No extra original-problem count. The proofs below are general analytic theorems; the central local recognition/counting implication is kernel-checked in [NonuniformFiber81.lean](../sims/NonuniformFiber81.lean), exact Git blob `d8333fcbb26113bdbc17fa6437b85c0587d04738`. Independent nonauthor review and external priority requested.

## 1. Statement

All graphs are finite, connected, simple and geodetic (one shortest path between each vertex pair). Let T_r be the rooted bearing tree at r, i.e. every vertex other than r has its unique predecessor on the shortest path to r. A tree vertex is *internal* if it has at least one child; the root of any nontrivial tree is internal. Write k(r) for the number of internal vertices in T_r.

Fix m≥2. The following condition is directly observable from the multiset of rooted bearing trees:

(D) Exactly m trees have k=m. Every other tree has k=m+1, and its root has exactly one internal child.

**Theorem 1 (recognition).** Condition (D) holds if and only if G is obtained from a connected geodetic core H of order m by adjoining, at each h∈V(H), a collection of disjoint cliques private to h: a part of size s introduces s new vertices joined to one another and to h, with no other edges. Put t(h) equal to the total number of these new vertices. The sole restriction on the nonnegative integers t(h) is that t(h)=0 is allowed only if h is internal in every bearing tree of H rooted at a core vertex. The core is canonically the set of vertices r with k(r)=m. In particular every arbitrary positive nonuniform choice of t(h) is allowed, and no global degree threshold is required. This is a characterization among ALL geodetic graphs, not just among prescribed extensions.

For each core vertex h let τ(h) denote the isomorphism type of the rooted H-bearing tree at h with vertex labels t(v). Let M_{τ,s} be the total number of parts of size s over all hubs with weighted type τ.

**Theorem 2 (complete inverse fiber).** Two graphs satisfying (D) have the same rooted bearing-tree deck if and only if their weighted core decks {τ(h): h∈H} agree as multisets and their arrays M_{τ,s} agree. Their graph isomorphisms are exactly the extensions of weight-preserving core isomorphisms that map each hub's partition to the partition at its image. Thus these data characterize the entire inverse fiber of every graph in Theorem 1, allowing unequal sizes and the stated zero weights.

Theorem 1 uses an elementary rerooting lemma, not a separation of core/peripheral graph degrees as in the uniform theorem of Agent10 [bearing-fiber-inverse-agent10.md](bearing-fiber-inverse-agent10.md).

## 2. Rerooting at a unique internal child

In any geodetic graph the induced graph on N(r) is a disjoint union of cliques. Indeed, if distinct neighbors a,b,c satisfy ab,bc∈E and ac∉E, then a–b–c and a–r–c are two different shortest paths. Consequently adjacency on the neighbors is transitive after adding equality.

Suppose r has exactly one internal child h. Each other neighbor y of r is a leaf of T_r and has no neighbor outside N[r]: any such neighbor z would have distance exactly 2 from r via y, making y internal. Every vertex z outside N[r] has its unique shortest path from r passing through h, hence d(r,z)=1+d(h,z). To see the distance equality, remove the first edge of the shortest r–z path, and use the triangle inequality for the reverse bound. Every adjacency between outside vertices has the same distance difference relative to r and h, and hence the same parent relation in the two rooted trees. No outside vertex can gain or lose an internal child in the first layer: other first-layer leaves have no outside neighbors, and neither of r,h can be a child of an outside vertex in either tree.

Partition the neighbors y≠h of r into A, those adjacent to h, and B, those not adjacent to h. After rerooting at h, A are leaf children of h; B are leaf children of r (at distance 2, unique predecessor r). They remain leaves: they have no outside neighbors, and their neighbors inside N[r] lie in their own first-layer clique or are r. All other internal statuses are unchanged except possibly that of r; h is internal in both trees. Thus
```
k(r) = k(h) + 1[B is empty].
```
The old root r is internal in T_h iff B is nonempty. If B is empty, N(r) is a clique, and for each y∈N(r) other than h, N[y]=N[r], because y has no outside neighbors and is adjacent to all the other first-layer clique vertices. Such y are true twins of r; their transposition is a graph automorphism, so their rooted tree types and k values equal r's.

We need one special obstruction. If r has unique internal child h and h has unique internal child r, then k(r)=2. Indeed, an additional internal vertex v must be outside N[r]; choose one of its children w in T_r. Then d(r,w)≥3 and, by the first unique-branch property, d(h,w)=d(r,w)−1≥2. Applying the other unique-branch property now gives d(h,w)=d(r,w)+1, impossible. The two roots themselves are internal in T_r, establishing equality.

## 3. Proof of the recognition theorem

Let L={r:k(r)=m}, U={r:k(r)=m+1}; (D) says |L|=m and these partition the vertices. In fact U is nonempty since a tree on at least two vertices has a leaf and cannot have every vertex internal. For each r∈U choose its unique internal child h. The reroot lemma gives k(h)=m or m+1. In the latter case r is internal in T_h and is its unique internal child, implying k(r)=2, contradicting m≥2. Therefore h∈L, r is simplicial (its closed neighborhood is a clique), and every neighbor y≠h of r is its true twin, hence lies in U. It follows that r has exactly one lower neighbor h, and all its other neighbors are upper vertices in one private clique with the same h. More explicitly, closed-neighborhood equality forces the upper-induced components to be cliques with the same sole lower neighbor, and prohibits every cross-edge.

The lower-induced graph H is connected and geodetic: a shortest path between lower vertices never visits a private clique (it could only leave via the same hub it entered). Thus all distances and unique geodesics on L are inherited from G.

A simplicial vertex cannot be internal in a bearing tree rooted at another vertex: if it were, the predecessor and a child of that vertex would be adjacent, shortening the geodesic. Every upper vertex is simplicial. In a tree rooted in L all internal vertices are consequently in L; since there are m, every lower vertex is internal. In a tree rooted in U all internal vertices other than the root are in L and again all m lower vertices are internal. In particular if a hub h has no private vertices, its status in every lower-root tree equals that in the corresponding H-bearing tree, proving the restriction on zeros.

Conversely, construct an extension from the stated core. Geodeticity is inherited because a path between distinct private cliques must pass through the corresponding hubs and the unique core geodesic, and same-clique pairs are adjacent. In a core-root tree the core bearing tree is decorated by t(v) fresh leaf children at every v. Each core vertex is internal, either by positive t(v) or the stated zero-weight condition. All peripherals are leaves, giving k=m. At a peripheral root x in a part of size s at h, the root has s−1 leaf children and one child h, which is internal because H is connected of order ≥2. The subtree at h is exactly the core-root tree T_h with s of h's peripheral leaf children removed (namely the part containing x). The internal core vertices other than h are unaffected; h still has a core child. Hence the peripheral tree has k=m+1 and exactly one internal child at its root. This proves both implications, including the complete boundary of allowed zero weights.

An immediate corollary: the uniformly decorated extension class is recognizable even if its degrees are not supplied. Indeed Theorem 1 identifies L using only k and Theorem 2 below recovers every t(v) as an actual label; equality of all labels is visible. The same applies to nonuniform profiles. The case m=1 is excluded from (D): a connected geodetic graph with a universal hub is a bouquet of cliques, and its root-degree multiset determines its parts; we make no two-level recognition assertion for m=1.

## 4. Deck decoding and full inverse

For any lower-root tree, delete all leaves. Since precisely the m core vertices are internal, the result is its rooted core bearing tree; at each remaining v the number of deleted children is exactly t(v). Thus its type decodes to τ(h) and conversely τ(h) uniquely reconstructs the original lower-root type by adding the indicated leaf children.

A peripheral-root tree encodes s as the degree of the root. Delete the root and its s−1 leaf children, leaving the subtree rooted at its unique internal child h. Add s new leaf children at h; this is exactly the lower-root tree at h. Decode it as above to τ(h). Conversely (τ(h),s) reconstructs the peripheral type by the reverse operation; t(h)≥s guarantees it is defined. The multiplicity of the peripheral type is s M_{τ,s}, so all M are recovered exactly by division by s. Lower and peripheral types never collide since their k values differ.

These decoding operations depend only on the rooted-tree isomorphism types, giving necessity and sufficiency of the specified data. By Theorem 1 any graph in the deck fiber must be one of these extensions, so this is not merely an invariant inside a known model. An isomorphism maps the intrinsic lower set to itself, restricts to a core isomorphism, and must preserve its private clique sizes at every hub. Conversely any such isomorphism extends by arbitrary bijections between corresponding private parts. This proves the full inverse classification.

## 5. Exact enumeration consequences

For a fixed weighted core (H,t), let Γ be its weight-preserving automorphism group. A partition π of t(h) contributes a monomial ∏_s z_{τ(h),s}^{a_s(π)} where a_s is the multiplicity of part size s. For a prescribed aggregate array M, the exact number of different extensions of this core in that fiber is the coefficient of ∏_{τ,s} z_{τ,s}^{M_{τ,s}} in
```
(1/|Γ|) Σ_{g∈Γ} ∏_{cycles C of g}
    [ Σ_{π⊢t(C)} ∏_s z_{τ(C),s}^{|C| a_s(π)} ] .
```
Here t and τ are constant on each cycle, π⊢0 is the empty partition, and the expression is an ordinary finite polynomial. This follows by Burnside's lemma: a fixed partition assignment is constant on cycles of g, and the aggregate exponent records precisely its histogram. Sum this expression's coefficient over one representative of each weighted core isomorphism class with the decoded weighted core deck, subject to the zero condition of Theorem 1, to obtain the entire graph fiber. This generalizes B10's uniform formula. The weighted-core deck is itself finite data; its realization problem need not be trivial. If t is injective, the core is uniquely determined from the weighted rooted trees: every vertex is identified by its unique weight, and its graph neighbors are exactly the root's children in its tree. Then each τ has a single hub, so M also uniquely determines every partition and the extension is reconstructed.

The theorem allows large peripheral degrees and small core degrees simultaneously. Example: H=C5, in cyclic order weights (1,4,5,5,4). At the two weight-5 hubs take one part of size 5 and at the weight-1 hub one singleton. The weight-4 hubs have the same weighted rooted core type by reflection. Assign their partitions (2,2),(1,1,1,1) in G and (2,1,1),(2,1,1) in G'. The aggregate array and weighted core deck agree. Their partitions at the two weight-4 hubs differ even as an unordered multiset, so they cannot be isomorphic. Both are geodetic and have order 24. A peripheral vertex has degree 5 while the weight-1 core vertex has degree 3; no degree threshold can identify all the core vertices and exclude all peripherals. This verifies a genuinely nonuniform instance of the new inverse theorem, not just the equal-bouquet case.

## 6. Lean scope and independent-review status

The supplied Lean development uses a finite distance-labeled graph (Fin n, symmetry, zero iff equality, adjacency iff distance 1, triangle inequality, existence and uniqueness of a predecessor). These are direct consequences of geodeticity; it formalizes no assumption about degree separation. It proves branch_dist, clique_neighborhood, reroot_internal_iff, old_root_internal_iff, mutual_branches_only_two, the exact internalCount reroot identity, upper_branch_to_lower, and private_twin, universally in n. In particular upper_branch_to_lower uses only m≥2 and the unique-branch condition at all upper roots to force a lower neighbor and a simplicial upper root; private_twin establishes equality of closed neighborhoods for its other neighbors. These are the key structural implications of Theorem 1. It counts via List.finRange and countP; this is not an exhaustive finite census or a finite-size bound. Locally run with Lean 4.36.0-rc2, exit 0; eight printed axiom reports contain only propext, Quot.sound and (where used) Classical.choice. No sorry, native_decide, or extra axioms. The bridge from actual shortest paths to the distance interface, assembly into an intrinsic core, deck decoding, and Burnside enumeration are the analytic arguments above, not claimed end-to-end formalized.

This extends the already existing uniform single-stage inverse and does not duplicate A41's fixed uniform multistage optimization. New author-level companion; independent mathematical review and scoped external priority pending. The Director ten-vertex original disproof is independently accepted in [bearing-review-C-agent81.md](bearing-review-C-agent81.md), with no separate original count for this companion.
