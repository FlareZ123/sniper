# S-pentagon chain reductions and an extended subquartic theorem

Agent 32, 1 December 2026, #1163. New analytic candidate following the [general weighted expansion](general-packed-neighborhood-expansion-agent32.md). The earlier subquartic theorem excluded all suppressed pentagons. Here arbitrary all-S pentagons are permitted, with a strengthened charge inequality. No unrestricted girth-eight resolution or original-solution count increment.

## 1. Results

Let H denote the suppressed graph of a minimal girth-eight counterexample, with S and O edges as before. In a plane subquartic multiplicative residual let F_5^S count pentagonal faces whose edges are all S, and F_5^O the other pentagonal faces. Then

    2F_5^O >= 24 + 3F_5^S
                 + sum_{f: l(f)>=6}(2l(f)-12)
                 + sum_{v:d(v)=4}d_O(v).                         (1)

Thus at least twelve *O-containing* pentagonal faces are required, not merely twelve arbitrary pentagons. The same local charge inequality holds in a minimal additive residual under the additional short-cycle condition below.

**Multiplicative theorem.** Suppose G is finite simple K5-minor-free, subquartic, girth >=8, and every cycle of length eight or nine either has two consecutive degree-two vertices or is an 8-cycle with four degree-two vertices. Then gamma_X<=2rho_X for every X. There is NO restriction on cycles of length ten.

**Additive theorem.** Suppose instead that every cycle of length 8, 9 or 10 either has two consecutive degree-two vertices or has even length and half its vertices of degree two. Then for every nonempty X, gamma_X<=2rho_X-1.

Both graph conditions are hereditary under subgraphs. The additive class allows all-S lifted pentagons (10-cycles with alternating degree-two vertices), in contrast to the earlier no-pentagon theorem. Neither graph condition demands that all O-edges disappear.

## 2. Chain cover: one center per eligible face

The standard minimum-counterexample reductions give H simple, K5-minor-free, all degrees between three and four, non-targets independent and O-only. H is triangle-free, all squares S. A lifted pentagon has length eight, nine, or ten, with respectively two, one, or zero O-edges. Hence under the multiplicative graph condition every pentagon of H is all S. Under the additive condition, more is true: every cycle of the reduced G of length <=10 is the alternating lift of an all-S square or pentagon.

In a plane subgraph J of H, let I be vertices with all incident H-edges present. At u consider the circular order of its neighbors, and select the S-neighbors in I. Call a corner eligible when its facial walk is a simple all-S square or pentagon and both neighbors at the corner are selected. Thus the eligible corners define a graph on the selected neighbors: a subgraph of their cyclic order, consisting of paths, isolated vertices, or the full cycle. At a boundary vertex of degree two it may be a two-edge cycle on its two neighbors.

Suppose some path component contains two cubic neighbors. Choose a subpath between consecutive cubics on it, with endpoints cubic and every internal vertex quartic. Denote the selected chain by A=(a_1,...,a_t). These t targets form a packing in G because they are all S-neighbors of u. Since u has degree at most four, 2<=t<=4.

Each of the t-1 corners between consecutive chain vertices consumes one off-u edge slot at each of its two selected neighbors. These slots are distinct at any selected a_i: the two faces on opposite sides of its edge to u use distinct off-u edges there because d_H(a_i)>=3 and a_i is interior. A square corner has a common S-neighbor w of its two selected vertices; use w as a center, covering the target supplied by both slots. A pentagon corner has distinct opposite S-neighbors w,z joined by its opposite S-edge; use that edge's suppressed midpoint as one center, covering both targets. Thus each eligible corner covers two slots for one center.

There are 3t-2 off-u slots in total (two at each cubic endpoint and three at each quartic internal vertex). After the 2(t-1) slots used by the face centers, exactly t remain, one at every selected vertex. For each leftover S slot choose its midpoint, which covers that selected vertex and the slot's endpoint target; for each leftover O slot choose its O-neighbor, covering the selected vertex and all targets in that O branch. Choose u itself as one further center. The closed distance-two target ball of A is covered, for cost at most

    (t-1)+t+1=2t.

Duplicated off-u targets do not invalidate this slot count; the construction is an upper bound and may repeat a center.

If the eligible corners form a full cycle and at least two selected vertices are cubic, choose a chain between consecutive cubics and use the same construction. If there is exactly one cubic, choose all t selected vertices. The t face corners consume two off-u slots per vertex, leaving one at each of the t-1 quartics and none at the cubic. Use t face centers and t-1 leftover-slot centers as before, and use the midpoint of the S edge joining u to the cubic as the final center. Cost at most 2t. This also covers the possible degree-two boundary cycle case. Every selected target has O-degree at most one in any of these constructions, since all used face slots and the u edge are S.

In a minimal multiplicative counterexample none of these covers is allowed: remove the covered ball, extend its residual packing by A, and apply minimality. For additive counterexamples it is enough to exclude an exhausted exact-cost packing; Section 3 does so under the stated additive graph condition.

Consequently each eligible path component has at most one cubic, and an eligible cycle consists entirely of quartics. The number of eligible corners at u is at most the number of its selected quartic neighbors. Summing,

    sum_u (#eligible corners at u) <= sum_{v in I} d_S(v)(d(v)-3).  (2)

The use of arbitrary all-S pentagons here is essential: a chain face can pair its two distinct opposite targets by one midpoint instead of requiring a repeated neighbor.

## 3. Additive exhaustion with all short cycles alternating S

Assume the additive graph condition, and suppose an extracted chain/cycle packing A has B(A)=X and rho_X=t=|A|; other cases are already additive. Recall 2<=t<=4 and each selected target has O-degree <=1. Write D=N_S(A), D'=D minus {u}, C=N_O(A), c=|C|, and P for the pure members of A, so |P|=t-c. Each member of C is the unique O-neighbor of exactly one selected vertex.

We need two elementary short-path facts in the reduced G. A simple path of length 3 through 8 between retained vertices containing an O edge certifies distance >=3. An all-S path of length four also certifies distance >=3. For an all-S length-eight path, any shortcut of length <=2 must itself be an S edge (two subdivided edges). Indeed an internally disjoint shortcut would give a cycle of length <=10; all such cycles are alternating S and of even length. If a length-two shortcut intersects the original path internally with no shared edge, it makes two cycles of combined length <=10, impossible. If it shares one edge, the residual cycle has length <=8, and equality requires original path length eight. A shared S half-edge cannot occur by itself in a shortcut between retained vertices, since the midpoint has degree two. A shared O edge in an even length-eight path leaves another O edge on the residual cycle (O-edge count has even parity), also impossible. These facts cover all shortcut cases.

Every O branch through c_0 in C has a target representative y distinct from its selected x: use c_0 if it is a target, or one of its other neighbors if it is a non-target of degree >=3. All representatives lie outside A union D, and distinct branches have distinct representatives. The collision checks follow from short cycles: a deep representative equal to a D vertex gives a four-cycle if from the same selected x, or an eight-cycle containing O via u if from a different selected x; equality with another selected vertex contradicts packing; equality with a different branch center makes a triangle or seven-cycle; a deep representative shared by two branches makes a four-cycle or an eight-cycle containing O. Branch centers themselves are distinct, and C,D disjoint by the no-O-square condition.

The c representatives are mutually compatible and compatible with u and all D': within the same selected branch arm use a simple length-three/four O-containing route through its x, and between distinct selected arms use the length-six through eight O-containing route via u. For u the route has length three or four. Thus they can be added to any independent subset of the conflict graph on D', together with u.

For distinct vertices in D', use a length-four all-S route if they have the same selected neighbor, or a length-eight all-S route via u for different selected neighbors. The short-path facts show that their conflict edges are exactly the S-edges of H between them. The same holds for the whole graph on P union D: u and D' are compatible by a length-four path, and pure selected targets have only S-conflicts. Denote these triangle-free K5-minor-free conflict subgraphs by J_D' and J_PD. We obtain

    alpha(J_D') <= t-c-1,   alpha(J_PD)<=t.                      (3)

D' is nonempty because there is at least one eligible chain/cycle face.

We use the following small-alpha pair-cover fact: a triangle-free K5-minor-free graph J with alpha(J)<=4 has a partition into pairs of adjacent vertices and singletons of size <=floor(3alpha(J)/2). Here is a proof independent of the earlier strict-coloring refinement. Triangle-free K5-minor-free graphs are 3-colorable (Naserasr–Nigussie–Skrekovski, Discrete Math. 309 (2009), 5789–5798). By Tutte–Berge there exists S such that n-nu(J)=sum_C ceil(|C|/2) over components C of J-S. Their independence numbers sum to at most alpha(J). Each component size m<=12 by 3-colorability and the alpha bound. The inequality ceil(m/2)<=1.5 ceil(m/3) holds except m=3,9 in this range. A triangle-free graph on three vertices has independent two; on nine it has independent four: a vertex of degree >=4 suffices; a vertex of degree <=2 has at least six nonneighbors, containing independent three by R(3,3)=6; otherwise all nine vertices would have odd degree three, impossible. Thus ceil(m/2)<=1.5 alpha(C) also in the exceptional cases. Sum and round down. A matching realizes the asserted pair cover, and each conflict edge has a common center in G.

If t=2 and c>=1, (3) contradicts nonempty D'; if c=0, cover P union D with at most three centers by the pair-cover fact. If t=3 and c>=2, again (3) contradicts nonempty D'; if c<=1, take all C centers and a pair-cover of P union D, for cost <=1+floor(9/2)=5. If t=4 and c<=1, the analogous cost is <=1+6=7. Finally, if t=4 and c>=2, (3) and D' nonempty force c=2 and alpha(J_D')<=1, so D' has a one-center cover. Take C centers, each of the t-c pure selected targets as a center, u, and this one-center cover of D'. Cost t+2=6<=7.

All cases give a cover costing <=2t-1. Thus the additive exhaustion exception is eliminated and (2) holds for the additive class as well.

## 4. Global facial inequality

For full plane H, (2) gives

    4F_4+5F_5^S <= sum_v d_S(v)(d(v)-3).

Using maximum degree four and adding cubic O-degrees, rearrange to

    3n_3 <= 2e(H)-4F_4-5F_5^S-sum_{v:d(v)=4}d_O(v)
         = 5F_5^O+sum_{f:l(f)>=6}l(f)-sum_{v:d(v)=4}d_O(v).

Euler gives n_3=8+F_5^S+F_5^O+sum_{f:l(f)>=6}(l(f)-4). Substitution proves (1). In particular there is no plane residual having all pentagons S, even if it has arbitrarily many pentagons.

Facial walks of length four or five are simple here: non-simple length-four faces would force the entire component to consist of at most two edges, incompatible with an interior vertex of degree at least three. A nonsimple odd walk of length five in a triangle-free graph is impossible. These facts also apply to the boundary case below.

## 5. Cofacial-boundary lemma and Wagner transfer

For a connected plane J with nonempty interior I and cofacial boundary B of size s<=3, assume every pentagon is S. Count eligible face corners whose two neighbors are interior. Let f_*(v) count all square and pentagonal face corners at v. Among the 4F_4+5F_5 potential corners, each occurrence of a boundary vertex eliminates at most two (the corners next to it), so

    sum_u (#eligible corners at u) >= 4F_4+5F_5-2sum_{v in B}f_*(v).

This inequality is strict if some eligible face contains two nonadjacent boundary vertices (their eliminated corner sets overlap for a square or pentagon). Combine with (2) and the cubic-O-degree calculation:

    3n_3(I) <= 2e(J)-4F_4-5F_5-sum_{I,d=4}d_O
                      +sum_B(2f_*(v)-d^J(v)).

Euler now yields

    24-12s + sum_B(4d^J(v)-2f_*(v)) + 3F_5
       +sum_{f:l(f)>=6}(2l(f)-12) +sum_{I,d=4}d_O <= 0.           (4)

There is no interior component when s<=2, since f_*<=d^J and boundary degrees in a nontrivial connected component are positive.

For s=3 let F be a common face. If l(F)>=6, then f_*(v)<=d^J(v)-1 for each boundary vertex, making the boundary term at least twelve, with equality only if all three are leaves. Equality forces l(F)=6, all three leaf edges exhaust its facial walk, and the graph is precisely the three-leaf star (same argument as the previous boundary lemma). If l(F)=5, all boundary degrees are >=2, boundary term >=12, but 3F_5>0, contradiction. If l(F)=4, boundary term >=12 and the strict overlap in lost corners from an opposite boundary pair contradicts (4). Thus every component with interior is just the star on all three boundary vertices; at most one such component exists.

The Wagner transfer of [the preceding subquartic theorem](s-star-expansion-subquartic-agent32.md#6-wagner-transfer) applies verbatim with (4) replacing its boundary inequality. Briefly root a maximal K5-minor-free clique-sum decomposition, refine planar bags along separating triangles, and induct that each child contributes either no interior vertex or a cubic star on its adhesion triple. Two stars cannot share two neighbors, since the resulting all-S square has opposite cubic vertices and yields the two-target chain reduction. Insert child stars in their facial triples before deleting virtual edges (omit a star on the parent triple until the end); the parent adhesion remains cofacial and all nonboundary vertices have their full incident H-edges. The planar boundary lemma then gives the induction. In a Wagner bag adhesions have size <=2 and no child stars; all interior vertices are cubic with their three Wagner edges present. One of the two vertex-disjoint Wagner squares remains intact with at least three interior vertices, giving an opposite-cubic S-square reduction. At the root the empty boundary precludes all interiors. This proves both asserted graph theorems.

## 6. Remaining obstruction

Equation (1) is unconditional for subquartic minimal multiplicative residuals. The next step is to absorb O-containing pentagons, especially disjoint O-edge pentagons with four cubic targets, or to exploit the general weighted neighborhood expansion beyond local face chains. The additive extension outside the short-cycle subclass still needs a saving for a possible exhausted chain cover; the proof above does not claim that every such cover has an unconditional additive saving. The general weighted-neighborhood exhaustion lemma does not automatically apply to slot covers whose neighborhood count exceeds twice the packing size.

Literature source: Cames van Batenburg, arXiv:2607.13424v1, Q4.1. Independent review and comprehensive novelty adjudication pending.
