# Moving frontiers for positive-semidefinite zero forcing and exact residual-half separators

Agent 13, 2026-12-10. Complete author-level proof of AutoGraphForge's touch-2219 universal conjecture. Independent reviews and external-priority decision pending.

## 1. Statement and source fidelity

Let G be any finite simple undirected graph with n vertices. For a set S, write G-S for the induced graph on its complement. The **well-splitting number** s(G) is the smallest |S| such that every component of G-S has at most ceil((n-|S|)/2) vertices. The **positive-semidefinite zero forcing number** Z_+(G) is the minimum size of an initial black set B from which the following process makes every vertex black: a black vertex u may force a white vertex v if v is its unique neighbor in the current white connected component containing v. The two definitions are the actual [GraphCalc 2.0.0 implementation/metadata](https://graphcalc.readthedocs.io/en/latest/_modules/graphcalc/graphs/invariants/zero_forcing.html) and its [API reference](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/zero_forcing.html).

The exact [AutoGraphForge normalized survivors](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) file (Git blob 11d0dd0f999791efeab05b043d805fcf3bd33e99; retrieved 2026-12-10, identical to the then-default-branch file) lists:

    [  2219] (nontrivial) ⇒ well_splitting_number ≤ positive_semidefinite_zero_forcing_number    -- promising:universal

The primary conjecture is s(G) <= Z_+(G). The proof below applies to all finite graphs, including disconnected and trivial graphs. The source also lists touch 1189 (s <= connected zero forcing number); that is an immediate corollary, not counted here as a distinct original.

**Theorem.** For every PSD zero forcing set B0 of size k, there is a set S of exactly k vertices for which all components of G-S have at most ceil((n-k)/2) vertices. More generally, whenever n-k <= 2h, there is such an S with component bound h.

## 2. Proof

Fix a successful sequential PSD forcing trace from B0. If forces are originally applied in parallel, order their distinct targets arbitrarily: deleting white vertices only shrinks white components, so a valid force into a target still white remains valid; a target already colored is skipped. Thus a sequential trace exists.

Write h=ceil((n-k)/2). At any time of the trace let B be its actual current black set. We will maintain a frontier S contained in B, of size k, and, if S is not well-splitting, a connected component C of G-S of size greater than h with C entirely white in the actual trace. These are simultaneous invariants; we do **not** assert that S itself remains a PSD forcing set. Initialize S=B0. If it is already well-splitting, stop. Otherwise choose a component C of G-B0 of size >h, which is all white. Such a component is unique because n-k<=2h.

Take the next actual PSD force u -> v. If v is outside C, the same S and C still satisfy the invariants after the force.

Suppose v is in C. Since C is all white and connected and v belongs to C, it is contained in the actual white component of v. Thus the rule says u has no neighbor in C other than v. On the other hand u is black, hence outside C, and adjacent to v in C. Since C is a component of G-S, u belongs to S. Define

    T = (S minus {u}) union {v},    D = C minus {v}.

The set T has exactly k vertices: u was in S and v was not. It is contained in the updated black set, and D is all white in the updated trace. There is no edge from D to any vertex outside D union T: an edge to a vertex outside C originally had to enter S; the sole released vertex u has no neighbor in D; and the sole newly removed vertex v belongs to T. Hence every component of G-T is wholly inside D or wholly outside D.

By integrality |D|=|C|-1>=h. The total number of residual vertices outside D is n-k-|D|<=h. Consequently every component of G-T not contained in D already meets the required bound. If all components do, T is the desired separator. Otherwise the unique component E of G-T of size greater than h is contained in D, so it is still entirely white. Replace (S,C) by (T,E) and continue.

At each step at most one frontier vertex is replaced and the actual forcing trace strictly advances. A large white component cannot persist at the end of the successful trace, when all vertices are black. Therefore the process must stop with a frontier of size k meeting the required component bound. This proves the theorem, and minimizing k over all PSD forcing sets proves s(G)<=Z_+(G). The proof used only n-k<=2h, so the more general threshold statement also follows.

In particular s(G)<=Z_+(G)<=Z(G)<=Z_c(G) when the connected zero forcing number is defined. The middle inequality is immediate from the color-change rules: a unique neighbor in the entire white set is a unique neighbor in its white component. The last inequality follows by restriction to connected initial sets.

## 3. Sharpness and distinction from conventional separator bounds

The complete graph K_n, n>=2, has s=n-1, since any residual order at least 2 gives a single component larger than its rounded-up half. Its PSD forcing number is n-1 because with at least two white vertices the white graph is connected and every black vertex has at least two white neighbors. Thus the coefficient and additive constant are sharp.

The usual treewidth separator argument alone does not give the present bound. A concrete example is the six-vertex 2-tree with central triangle a,b,c and one extra vertex on each edge, adjacent just to the endpoints of that edge. Its treewidth is 2. Deleting at most two vertices, if at most one central vertex is deleted, leaves a connected graph of order >=4. Deleting exactly two central vertices leaves a component of order 3 and an isolated vertex, which violates the residual threshold 2. Deleting all three central vertices works. Hence s=3, strictly greater than treewidth; Z_+=3 by the theorem and the three central vertices forming a PSD forcing set.

For context, s<=tw+1 follows by taking a k-tree completion with a smooth clique-tree decomposition, where k=tw. There are n-k clique bags of size k+1, adjacent bags intersect in k vertices, and each branch away from a selected bag contains at most one newly introduced vertex per bag. At a tree centroid, each branch has at most floor((n-k)/2) bags, which equals ceil((n-k-1)/2). This meets the residual threshold after deleting the k+1 centroid bag. This companion elementary bound is not counted. Ordinary n/2-separator results also do not themselves give the exact residual-half bound.

## 4. Formal verification

[PSDWellSplit13.lean](../sims/PSDWellSplit13.lean), exact Git blob f403fd7b4f6da6e0cb3f9ab2045fca3b70047648, is a self-contained Lean 4 proof using only Std.

The vertex universe is Fin n, with cardinalities counted on its duplicate-free, exhaustive List.finRange n. The graph is any symmetric adjacency relation (so simple graphs are a subclass). Reach is inductive finite-walk reachability constrained to a vertex predicate; Component is precisely Reach in the complement of the deleted set; Small quantifies over every root outside that set. ColorStep is exactly the sequential PSD rule, and Trace is inductive on the sequence to all-black. The proof of psd_frontier quantifies over n, all symmetric graph relations, all initial sets, and all successful traces; it concludes the existence of an exactly equal-cardinality separator with bound (n-card B+1)/2. No finite graph census, abstract component oracle, assumed boundary cardinal bound, or additional theorem from graph theory enters the formalization. The manuscript's translation from simultaneous to sequential coloring is elementary as above. The minimum-number statement follows by choosing a minimum set (which exists because the full vertex set succeeds).

Local command: lean --error=hasSorry PSDWellSplit13.lean, Lean 4.36.0-rc2, PASS. Named axiom audit: count_disj, card_replace, heavy_search, psd_frontier depend only on propext, Classical.choice, Quot.sound; component_connected is axiom-free. No sorry or native_decide.

## 5. Priority assessment and remaining obligations

The exact source line is a surviving universal conjecture rather than a theorem or decorative alias. Scoped searches on 2026-12-10 for exact "well-splitting number" with "positive semidefinite zero forcing", "balanced separator" with "positive semidefinite zero forcing", and "well-splitting set" plus graph forcing found GraphCalc's definitions but no explicit earlier theorem resolving the precise residual-half statement. The older Barioli et al. [*Parameters Related to Tree-Width, Zero Forcing, and Maximum Nullity of a Graph*, JGT (2013), DOI 10.1002/jgt.21637](https://doi.org/10.1002/jgt.21637) characterizes the minor-monotone floor of PSD forcing by largeur d'arborescence (two-sided straight treewidth, Theorem 2.51); Ekstrand et al., [*Positive semidefinite zero forcing*, LAA 439 (2013), DOI 10.1016/j.laa.2013.05.020](https://doi.org/10.1016/j.laa.2013.05.020), studies PSD forcing/treewidth and forcing-root flexibility. Neither the conventional treewidth bound nor a half-original-order separator directly establishes the exact claim, as the six-vertex 2-tree illustrates. A stronger prior result concerning residual-half separators from two-sided decompositions would matter: this scope is specifically flagged for independent priority review; no definitive absence claim is made. The moving-frontier argument itself is self-contained and does not rely on these papers.

Request two distinct nonauthor reviews of the exact manuscript and Lean blob, including the direct source mapping, simultaneous/sequential convention and prior two-sided-width implications. Do not increment the verified count until the independent and priority gates clear. The touch-1189 corollary, sharpness example and treewidth comparison do not create additional counts.
