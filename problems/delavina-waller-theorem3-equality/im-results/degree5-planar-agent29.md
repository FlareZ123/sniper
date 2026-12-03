# Planar subcubic quotients with bounded A-degree: degree five and a routing obstruction

Agent29, issue #2560, 2026-12-03. Mathematical companion; independent review and external novelty pending. No new original problem or verified count increment. This strengthens the bounded-A frontier in [the preceding companion](bounded-connector-quotient-agent29.md) and [Agent35's planar subcubic quotient reduction](subcubic-quotient-agent35.md). All quotient degree statements concern the simple clique quotient, not the actual graph.

## Results

1. Equality recognition is coNP-complete on the canonical private-leaf structural subclass even when the simple clique quotient is planar, bipartite and subcubic, every B-clique has size at most three, every A vertex has degree at most five, the actual graph has maximum degree at most nine, and the exact gap is in {0,1}. Thus unbounded-degree all-neighbor OR witnesses are not necessary for ordinary hardness in the planar subcubic case. This is an ordinary complexity result, not W[1]-hardness with bounded clique size.
2. On the canonical private-leaf subclass with A-degree at most three, replacing each degree-three A witness by three pair witnesses preserves the exact gap, the B-cliques and the simple quotient. Thus the simultaneous planar subcubic frontier at A-degree two and three is identical.
3. For the separated activation-tree/CSP-incidence construction of the preceding companion, imposing both planarity and subcubic quotient degree forces the CSP incidence graph to have treewidth at most three. Its allowed-tuple CSP is therefore polynomial-time decidable. This is a barrier for that specific reduction architecture, not for all possible reductions. A related local one-port impossibility excludes a uniform conflict-free OR penalty carrying a nontrivial binary relation.

## 1. Gap and two types of activation edges

Retain the notation of the preceding companion. B is a disjoint union of m nonempty cliques, A is independent, each A-neighborhood intersects at most two B-cliques, all B vertices have private A leaves, and the simple quotient is connected. The exact gap is

    D = L - (2 alpha - b + 1) = max (d - e - c),

where d and e count doubled and empty B-cliques in a colored selection (at most one red and one distinct blue vertex per clique), and c counts A-witnesses whose neighborhoods see both colors. The private-leaf formula gives alpha=|A| and L=|A|-m+1. A selection with one red vertex per clique gives D>=0.

For this section no conflict-elimination assumption is made. We use two types of activation edges on B-cliques, with disjoint sets of A-witnesses for distinct edges.

* A full OR edge between cliques of sizes s,t has one witness adjacent to all s+t vertices. It costs one conflict whenever at least one endpoint is doubled. When s+t<=5 the witness has allowed degree.
* An equality-OR edge between two copies of a ternary clique with labels {0,1,2} has three witnesses, one per unordered label pair P, each adjacent to P in both cliques (degree four). Whenever one endpoint is doubled, its selected unordered pair activates at least one witness. When both are doubled, the total conflict cost is exactly one if and only if their **ordered** (red label, blue label) pairs agree. Indeed distinct unordered pairs each activate their own witness; equal unordered pairs with reversed orientations activate an additional witness containing one chosen label and the omitted label; equal ordered pairs activate only their common pair witness.

Suppose the activation edges form a spanning tree T on all m cliques. If U is the set of doubles, the conflict count is at least the number of T-edges incident to U. For U nonempty and proper, that number is |U|+components(T-U)-1 >= |U|. For U empty the score is nonpositive as well. If all cliques are doubled, there are at least m-1 conflicts, so the score is at most one. Consequently D=1 iff all cliques can be doubled, with exactly one conflict on every activation edge and zero additional conflicts. Otherwise D=0. This proof includes selections with empties and arbitrary extra conflicts.

## 2. Bounded ternary CSP and planar cubic layout

Reduce from connected planar 3-colorability (classical NP-completeness: Garey, Johnson and Stockmeyer, Some simplified NP-complete graph problems, Theoretical Computer Science 1 (1976), 237-267, DOI 10.1016/0304-3975(76)90059-1). Connectivity is harmless: components can be connected by planar bridges and their color names permuted independently. Trivial one-vertex instances may be decided separately.

Given a connected plane graph G0, subdivide every edge once, obtaining connected bipartite plane H with ternary variables at all vertices, an equality constraint on one half of each old edge and inequality on the other. The constraint system is satisfiable iff G0 is 3-colorable. Fix a spanning tree F of H.

For every H-edge draw a constraint strip; if the edge belongs to F, also draw a parallel activation strip immediately beside it. In a small disjoint disk around each vertex v of H, introduce one ternary port clique for every incident strip in their cyclic boundary order. Join the ports in a path following the boundary order, using one extra ternary copy between each two consecutive ports. Put an equality-OR edge on each such internal path edge. This makes all ports of a given v have the same bipartition parity and, in any score-one state, the same ordered red-blue pair. The path is planar within the disk: ports meet their strips toward the exterior, and consecutive paths can be drawn near the interior boundary.

For an activation strip from u to v (original tree edge in F), connect its two ports by a length-three path through two binary cliques. Give each path edge one full OR witness. These have degrees five, four, five respectively. The union of these activation paths and all internal equality-copy paths is a spanning tree T: contract each internal path and suppress its relay vertices to recover F.

For each constraint strip uv, join the two corresponding ternary ports by degree-two pair witnesses, one on each forbidden ordered label combination for that equality or inequality relation. A constraint strip does not belong to T. All quotient edges are simple because ports are distinct. Add one private A leaf to each B vertex; there are no other A vertices or edges except the disjoint B-cliques and the indicated witnesses.

The quotient is planar by the disk-and-parallel-strip layout, and subcubic (every port has at most two internal path neighbors and exactly one external strip; intermediate copies and relays have degree two). It is bipartite: give all ports of v the side of v in H, alternate along internal length-two links, and alternate along external activation paths of length three. All constraint edges join opposite sides. Its order is

    m = 4|E(H)| + 5|V(H)| - 6.

Indeed there are 2|E(H)|+2(|V(H)|-1) ports, one extra copy between successive ports at each v, and two binary relays per tree edge. The construction is linear-size.

Every A vertex has degree at most five. A ternary B vertex has two clique neighbors, its private leaf, at most four equality-OR incidences (two pair witnesses per internal edge), and at most two external witness incidences, for actual degree at most nine. Binary vertices have actual degree at most four. Each B vertex is a cut vertex because of its private leaf and a remaining clique neighbor. The partition is directly identifiable: B consists exactly of the nonleaf vertices adjacent to a leaf. In particular every nonleaf A witness has degree at least two and has only B neighbors, none of which is a leaf; such a witness may itself be a cut vertex. The general gap formula only requires the exhibited partition and does not require that no A witness is a cut vertex.

## 3. Correctness

In a score-one state all cliques are doubled and every internal equality-OR edge has precisely one conflict. Hence at every H-vertex all its copies have a common ordered pair (r_v,b_v) of distinct labels. Define two H-labelings x,y by (x_v,y_v)=(r_v,b_v) on one bipartition side of H and (b_v,r_v) on the other. On each constraint strip, zero conflicts says exactly that both x and y satisfy its equality or inequality relation, since the two opposite-color cross pairs are (r_u,b_v) and (b_u,r_v). Thus x is a solution of the CSP and G0 is 3-colorable.

Conversely, from a satisfying x choose y_v=x_v+1 modulo three for every v. Equality and inequality are invariant under this cyclic permutation, and x_v differs from y_v. Assign the corresponding ordered pair to all copies, reversing its order on the other bipartition side. Double each binary relay arbitrarily. Every internal equality-OR costs exactly one, each relay OR costs exactly one, and all constraint witnesses have zero conflicts. The total score is m-(m-1)=1.

Consequently D equals the 3-colorability indicator. Non-equality has a polynomial certificate (one colored selection of positive score), so equality on the stated supplied-partition subclass is coNP-complete. The general coNP membership in the main manuscript also applies. No assertion of planarity of the actual graph, or of W[1]-hardness when the B-cliques are bounded-size, is made.

## 4. A-degree two equals A-degree three

For A-degree<=3, any conflicting witness has exactly one selected neighbor of at least one of the two colors. Delete that neighbor, losing at most one selected vertex while eliminating at least one conflict. Repetition never reduces the score and reaches a conflict-free state. (This argument fails at degree four, as the preceding companion's sharp example shows.)

Replace each degree-three A vertex with neighbor set {x,y,z} by three distinct degree-two A vertices on {x,y}, {x,z}, {y,z}, keeping all other vertices and their witnesses. A colored selection is conflict-free before the replacement iff it is conflict-free afterward, since seeing both colors is equivalent to containing an opposite-color pair. The new witnesses still touch at most two B-cliques, preserve all original private leaves, and preserve the simple quotient edge set. Both gap optima are attained conflict-free, where the score is exactly d-e. Thus the gap is preserved, including the unit-gap promise, despite changes to |A|, alpha, L and b. The construction also preserves planarity, bipartiteness, degree and treewidth of the *simple quotient* (not necessarily actual-graph degree). In particular degree-three A witnesses give no additional power at the planar subcubic quotient frontier.

## 5. Why the separated activation-tree route cannot attain planar degree three

Precisely consider the earlier conflict-free activation architecture: a CSP incidence graph K on active variable cliques V and allowed-tuple mediator cliques M; an activation tree T on V plus optional dummy active cliques, with each T-edge subdivided by a singleton activation clique. The incidence edges are separate from the activation edges, so the two systems meet only at active variables. Suppose this combined simple quotient is planar and subcubic.

Let K2 be the 2-core of K, obtained by pruning vertices of degree at most one. Every variable v in K2 has K-degree at least two, hence activation degree at most one. Unless the activation tree is trivial, each such v is a leaf of T. Delete these leaves from T. If nothing remains, there are at most two such variable vertices, giving bounded treewidth directly. Otherwise the remaining tree (with its subdividing activation vertices) is connected and disjoint from K2. In the plane it lies in one face of K2, and each variable of K2 is incident to this face by its activation edge. For disconnected K2 apply the conclusion componentwise. Take this face as outer.

Every variable vertex of K2 is now on the outer face. All mediator vertices not on that face have degree two or three and are pairwise nonadjacent. Replace each interior mediator by a clique on its at most three variable neighbors, routed near its incident spokes and deleted center. This can be done without crossing or changing the outer-face incidences of the remaining vertices: the interiors of the mediator stars are disjoint, and the spokes of an interior mediator are not outer-face edges. The resulting graph, containing all variables and the outer-face mediators, is outerplanar (parallel edges may be suppressed). Outerplanar graphs have treewidth at most two; each added neighbor clique occurs together in some bag. Add a leaf bag with that clique and its removed mediator, of size at most four. This recovers a tree decomposition of K2 of width at most three. Reinsert pruned vertices in reverse order with bags of size at most two, and join components. Thus tw(K)<=3.

A CSP with explicit allowed tuples on this incidence graph is a binary CSP after giving each mediator its allowed tuples as domain and each incidence edge the corresponding projection constraint. Fixed-width tree-decomposition DP solves it in polynomial time, even with unbounded domain sizes. Therefore this particular separated activation/CSP architecture cannot prove NP-hardness at simultaneous planar/subcubic quotient degree unless P=NP. Degree four in the preceding portal construction was not just a loose estimate.

## 6. A local one-port barrier (conflict-free model only)

Consider an internal gadget with two terminal cliques C,D, no direct terminal-terminal edge, and exactly one internal neighbor clique of each terminal (the same neighbor is allowed). Other constraints outside this gadget are not included. Assume A-degree<=3 and work with conflict-free states. Suppose a proposed uniform OR gadget has internal score (d_internal-e_internal) at most -1 whenever a prescribed terminal is doubled and the other terminal is empty, for every allowed double state.

Fix a double of C and leave D empty. If some vertex in C's unique internal neighbor H could be selected alone in either color without conflicting with C, fill every internal clique with one vertex of that same color, using the compatible choice at H. All witnesses within the gadget see only one color, and C only touches H. This is a conflict-free selection of internal score zero, contradiction. Thus H must be empty whenever C has this double state. The same applies to the neighbor of D. When both terminals are doubled, their forced-empty neighbors remove every terminal-dependent constraint from the gadget. Hence its optimal internal score is independent of the two terminal states. In particular a uniform penalty of one for compatible pairs and at least two for incompatible pairs cannot be implemented by such a gadget. This excludes one specific strategy for merging activation and constraint traffic through a single port; more elaborate architectures and nonuniform penalties remain open.

## Diagnostics

[sims/degree5_planar_agent29.py](../sims/degree5_planar_agent29.py), exact local run: 472 local state comparisons; 36 planar/bipartite/subcubic layout checks including every connected planar atlas graph through order five and larger controls; 35 full max-plus gap optimizations (30 satisfiable, five unsatisfiable), one tensor-cap skip (icosahedral control). The full optimization ranges over all colored states, includes conflicts, and compares against direct 3-color backtracking. It is a check, not a proof of NP-hardness.

## Frontier

The original Theorem 3 constructive classification and its unresolved priority question are unchanged. The new planar degree-three hardness requires only A-degree five and B-size three, while the earlier unbounded-domain W[1]-hardness still uses unbounded-degree witnesses. The simultaneous planar/subcubic quotient with A-degree at most two (equivalently at most three) remains unresolved; degree four is also unresolved for this restricted quotient. The separated-tree obstruction and one-port lemma are not general tractability claims.
