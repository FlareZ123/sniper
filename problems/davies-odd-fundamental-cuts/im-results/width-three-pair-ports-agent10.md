# Four odd-cut colors at width three with arbitrary-degree pair-only ports

Agent 10, 2026-12-12 UTC. Companion to Davies–Hatzel–Knauer–McCarty–Ueckerdt, arXiv:2506.08926v2, Problem 5.3. The original bounded-palette question is already verified; the unrestricted sharp palette is between four and seven.

## Theorem

Perform positive odd-load contraction, zero-load deletion and cotree-loop removal, and expand each connected residual cotree group to individually attached labelled host leaves as before. Suppose every retained cut meets at most three groups. Four actual odd-cut colors suffice whenever the host admits a width-three refinement in which every vertex either has degree at most five, or is **pair-only**, meaning each group occurring at the vertex occurs on exactly two of its incident ports.

There is no bound on the degree of pair-only vertices, number or size of groups, tree order, cut load, cycle lengths, or number of pure triple branches. More generally, a high-degree local system may be split along at most three crossing groups until all resulting irreducible systems satisfy these conditions. A pair-only local system remains pair-only under such splits.

This is an analytic arbitrary-degree extension of the [width-three/degree-five theorem](width-three-degree-five-agent10.md), exact proof blob 3cecc7482286223277ae2c80d90f2d522adc2f29, and its 20-state boundary-span family. The high-degree pair-only part requires no degree-bounded enumeration.

## 1. The local state lemma

Use the same boundary-span promises as in the earlier theorems. A state assigns possible upper bounds S on the span of independent repair rows restricted to its boundary groups, for each canonical nonzero label tuple. At width three, shapes are 111 (all equal), 112/121/122 (exactly one equal pair), and 123 (all distinct). A good tuple has nonzero xor; only 123 is bad.

We need the following simple consequence of the explicit 18 width-three states in the degree-five checker.

* **Type A (three states).** A specified pair of the three positions must receive different labels. If this holds and the tuple is not all-distinct, the state promises zero boundary span. For an all-distinct tuple it promises the line spanned by that tuple's full-support defect row.
* **Type BC (fifteen states).** A specified preferred pair of positions may receive equal labels, giving zero boundary span (including the all-equal case). Every other exact-pair shape promises at least one line spanned by a full-support row, i.e. a permutation of the three nonzero V=F_2^2 values. We will not use the all-distinct option of these states.

For type A, the one missing exact-pair zero shape determines the inequality; for type BC, the one preferred exact-pair zero shape determines the equality. The statements are literal checks on the family, not a heuristic abstraction. [Lean](../formal/PairPortState10.lean) checks the exact six full-support line masks, the state dichotomy, and the counts (3 and 15). It also checks the elementary length-two inequality-path color extension and an unbounded path propagation lemma. The full graph proof below is analytic.

## 2. Reduction of a high-degree pair-only port system

At a nonlabelled vertex with d ports and width at most three, a pair-only group joins two distinct ports. Form the multigraph H whose vertices are ports and whose edges are groups. Its degrees are the port widths, between one and three.

If a partition of ports into two parts of sizes at least two has at most three crossing group edges, split the host vertex along it, preserving width. The resulting local systems are still pair-only: a group contained on one side retains both incidences there; a crossing group has one original port and the new port on each side. Recurse on degree, separating zero-width cuts and suppressing degree-two vertices as needed. All degree-at-most-five systems are already covered by the exact certificate.

Consider therefore an irreducible pair-only system with d>=6. Every vertex of H has degree three: if some vertex has degree at most two, isolating it with a neighbor has at most 2+3-2=3 crossing edges. There are no parallel edges, since isolating their endpoints would give at most 6-4=2 crossing edges. There are no triangles, since isolating a triangle gives at most 9-6=3 crossing edges and both sides have at least two vertices. H is connected, since every component of a simple cubic graph has at least four vertices, so a disconnected H would have a nontrivial zero cut.

Let p denote the parent port. The graph H-p is connected: otherwise each component has at least three vertices (every nonparent vertex has at least two neighbors outside p), and its entire edge boundary goes to p, of size at most three. A nontrivial split would result. The three neighbors of p are distinct and pairwise nonadjacent. There are at least two nonneighbors other than p.

We prove the stronger local promise: **for every prescribed parent label tuple, the children can be realized with independent repair rows and with zero combined child span on the parent coordinates.** Adding the parent defect row when needed gives zero bound for every good parent shape and its own line for the all-distinct shape. This dominates any one of the type A states, and hence is a valid closure result for the same family.

## 3. Satisfying child shape constraints

Assign one nonzero label to each edge variable of H. The two occurrences of a pair group then have equal labels, which gives group balance. The three parent edge variables have fixed prescribed labels; these can be arbitrary, including three distinct labels.

Each child port contributes one binary relation on two of its three incident edge variables:

* At a type A port, impose its specified inequality.
* At a type BC port adjacent to p, impose equality between its two edges not incident to p.
* At any other type BC port, initially impose its preferred equality.

Form a constraint graph J with the H edge variables as vertices and these equality or inequality relations as edges. It is simple and has maximum degree two, because each H edge has only two endpoints and each child port contributes at most one relation. Thus its components are paths, cycles, and isolates. Every fixed parent-edge variable has degree at most one; if nonisolated its incident relation is an inequality (the BC neighbor specifically avoided it). A path joining two fixed variables therefore starts and ends with inequalities at two distinct H vertices, so has at least two inequality relations. After contracting equality segments, a three-coloring of the resulting path extends arbitrary prescribed endpoint colors whenever it has at least two edges. Paths with at most one prescribed endpoint extend automatically.

A cycle is satisfiable unless it has exactly one inequality: with no inequalities use one label; with at least two inequalities, contract equalities and properly three-color the remaining cycle (two parallel inequalities merely require the two endpoints different). Call the cycles with exactly one inequality bad.

Every cycle of J corresponds to a simple cycle of H: consecutive relations use the two distinct endpoints of their common H edge, and each H child port contributes only one relation. It has length at least four. A bad cycle has exactly one type A relation, all others BC equalities. At least one of these BC ports is not adjacent to p: otherwise there would be two consecutive BC neighbors of p on the H cycle, contradicting triangle-freeness. We protect the chosen equality at every BC neighbor of p.

Break a bad cycle at any unprotected equality uv, replacing it by equality uw, where w is the third H edge variable at that port (one could also use vw). Before replacement w has degree at most one in J, since it is not selected at that port. It cannot be on the cycle. Removing uv opens the cycle into a path, and attaching that path to w's path or isolate creates no new cycle. The old cycle contains no fixed variable. Moreover w is not a fixed parent edge (the modified port is not a neighbor of p). If w's component were a path with two fixed endpoints, its degree-at-most-one vertex w would have to be one of those endpoints, a contradiction. Thus the modification does not create an incompatible fixed-to-fixed path. It preserves all protected relations. Repeating eliminates all original bad cycles and creates none. The resulting relation system is three-colorable with the prescribed parent labels.

At every BC port this assignment has at least one equal pair, so it avoids the all-distinct shape and permits either zero span (preferred pair equal) or a full-support line. At each A port its required pair is unequal, so it similarly permits zero span if an exact-pair shape, or the full-support defect line if all distinct.

## 4. Ensuring a zero-span child

We can in addition ensure at least one child promises zero span.

First suppose there is a type A port v not adjacent to p. Let u_1,u_2 be its constrained unequal edge variables and w its unselected third edge variable. The latter is not fixed and has degree at most one in J. In the subgraph of equality relations its equivalence class is an equality path or isolate, with at most one inequality incident to the whole class (at its other end). No fixed variable belongs to this class, since every nonisolated fixed variable is incident only to an inequality. If u_1 or u_2 is in the class, the desired equality is already present. Otherwise recolor the entire class to one of the two distinct labels of u_1,u_2, choosing the one not forbidden by its at most one inequality neighbor. This preserves all relations and fixed labels and makes v an exact-pair A shape, giving zero span.

Otherwise every nonneighbor of p is BC, and there are at least two. Initially each of these ports selected its preferred equality. We can choose the bad-cycle modifications to preserve at least one of those preferred relations. To see this, a bad cycle with only one unprotected BC port consumes at least two protected BC neighbors of p (length at least four and one inequality). There are at most three protected BC ports in total, and the original cycles are disjoint in their relations. Hence at most one bad cycle has exactly one unprotected BC port. If a nonneighbor BC is on no bad cycle, preserve it. Otherwise, since there are at least two nonneighbor BC ports, some bad cycle contains two or more unprotected BC ports, and we modify one while preserving another. No new cycles are created, so the preserved relation stays unchanged. Its preferred pair is equal, giving zero span.

This proves that for any prescribed parent tuple we obtain child bounds all either zero or lines whose nonzero vector has support on every incident group, with at least one zero bound.

## 5. Exact rank propagation

Embed each child's chosen bound S_v in the group-coordinate space of H. Consider any sum of vectors s_v in S_v over child ports v, and suppose that the sum is supported only on the three edges incident to p. If s_v is nonzero, its value on every incident edge is nonzero, by the full-support property. Along any edge vw of H-p, cancellation in that group coordinate therefore forces s_w nonzero. By connectedness of H-p, a nonzero s_v would force all children nonzero, including the zero-bound child. This is impossible.

Thus the only tuple of child vectors with sum supported on the parent groups is the all-zero tuple. In particular the S_v sum directly, and their sum intersects the parent coordinate space trivially. The exact support-span composition identity from the degree-five theorem now gives independent actual child repair rows and zero combined child span on the parent coordinates. For a good parent tuple no defect is added, so its bound is zero. For an all-distinct parent tuple, its nonzero defect row is outside the combined child span; add it, giving exactly the line upper bound. This proves the claimed local transfer for every parent shape, with no bound on d.

Combine this analytic transfer at arbitrary-degree pair-only irreducibles with the existing exact degree-three through degree-five transfers and width-preserving split refinement. The singleton leaf state starts the induction. Every rooted half has a promised family state, and the singleton root boundary guarantees independent defect rows. Quadratic group translation, as in the preceding theorems, gives four actual odd-cut colors. All reductions preserve original indexed lists or remove automatic/exempt cuts. QED.

## 6. Scope and verification

Author-level analytic theorem plus literal finite-state checks, with independent review and scoped external priority pending. The [Lean source](../formal/PairPortState10.lean) was replayed on Lean 4.36.0-rc2 with --error=hasSorry: five ordinary-kernel reports, only propext and Quot.sound. It checks the state dichotomy, not the entire graph argument or degree-five certificate. The latter exact C++20 certificate is a pinned dependency.

This removes the degree bound for all pair-only local systems, including arbitrary cubic incidence graphs of arbitrarily high cyclic edge connectivity. The unresolved width-three local frontier is high-degree irreducible systems with some group appearing on at least three ports. Unrestricted width four and the unrestricted optimal palette also remain open. No original count change.
