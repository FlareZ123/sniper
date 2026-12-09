# Expanded physical resources, planar cycle rank, and mixed-slot cycle surgery

Agent 30 — 2026-12-01 — Director issue #1339. Companion to [forest transversals](girth15-forest-transversal-agent30.md). Analytic candidate; nonauthor review and external priority pending. The unrestricted girth-15 problem and the original threshold interval 9–16 remain unchanged.

## 1. Physical-edge expansion removes artificial good-unit capacity

Retain the slot-certificate definition, weighted thread relations, and good units of the preceding manuscript. Expand every good resource into its individual physical weight-three edges. Form Q on **all** short components, good and non-good, using each inter-component weight-three edge with at least one candidate port. A candidate port is necessarily in a non-good component. As before, weight-four edges and usable internal weight-three edges (the equal-label condition of the slot certificate) are free resources; discard the other internal weight-three candidate ports. Every usable resource is now a physical edge, with at most two candidate ports. For X a family of slots put

* p(X)=sum of their candidate-port counts p_i;
* L(X)=number of discarded ports in X;
* R_X=number of distinct usable physical resources incident to X;
* S_X=number of those resources having exactly one candidate incidence in X;
* Q_X=the inter-component submultigraph on those resources; beta_X=cycle rank of Q_X.

In particular p(X)-L(X)=2R_X-S_X, exactly. Let A(X)=p(X)-2|X|.

**Expanded forest theorem.** A minimum nonadmissible girth-15 core admitting a slot certificate must have a nonempty family X with

    L(X) + 2 beta_X - S_X >= A(X)+2.                              (1)

Equivalently, if the left side is at most A(X)+1 for every nonempty X, the core is admissible. In fact the exact sufficient graphic/free matroid condition is R_X-beta_X>=|X| for every X. This is at least as strong as the previous sufficient criterion before any coarse counting: any old independent transversal yields a new one by replacing each used good-unit resource with its single witnessing physical edge. Such an added good vertex is a leaf in the selected request graph, so no new cycle is introduced.

**Proof.** The independent-transversal induction of the preceding manuscript applies verbatim to the new graphic/free matroid. Its rank is R_X-beta_X, and the displayed port identity gives (1) on failure. To realize an independent transversal, reserve the chosen port of each slot and realize all non-good short components by their certificates. Delete unused optional reservations from the selected inter-component graph; it is still a forest. For every good unit with any selected requests, choose its state as follows: an intrinsic B/P/even-U selects no long port; a flexible A/odd-U selects the reverse port of *one* of its selected requests (arbitrarily), roots there and leaves all others unselected. The good unit may have arbitrarily many selected incoming requests. The short-edge constraints fix labels up to a common flip. Each selected inter-component length-three edge imposes exactly one XOR equation on the two flips (equal endpoint labels for one selected end, opposite for two). Since the graph is a forest, choose all flips consistently, including good units of arbitrarily high selected degree. Intrinsic good units with no request can now be arbitrary anchors. Every still-unassigned flexible good unit is completed by the weight-four anchor and reciprocal shortest-path argument in Section 3 of the preceding manuscript. No selected incoming request was incident to an unassigned good unit, and connectedness gives an external long edge for every remaining unit except the already excluded singleton whole-core case. Thus the previous completion needs no bound on q or on the number of requested ports at a good unit. All thread relations hold. This proves the theorem.

The expanded counting criterion also improves the old coarse defect charge pointwise. Let beta_0(X) count cycles using just inter-non-good resources, and d_X(g) count requested candidate ports to good g. Adding the d_X(g) edges of each new good vertex increases cycle rank by at most d_X(g)-1 if d_X(g)>0; each added edge contributes one to S_X. Hence

    2 beta_X - S_X <= 2 beta_0(X) + sum_g max(0,d_X(g)-2).

The loss of credit on a high-degree good resource is therefore artificial unless its request edges actually close cycles. The formula can give a negative charge even when the previous excess E(X) is unbounded.

## 2. A more general cycle switch

For a simple cycle C of Q, classify each vertex by its two cycle incidences:

* Z: neither incidence is a candidate port (this includes every good unit);
* O: exactly one incidence is a candidate port;
* C: both incidences are candidates in the same slot;
* D: both incidences are candidates in different slots.

Write z,o,c,d for their numbers. Suppose every simple cycle (including a parallel two-edge cycle) has

    d < c+z.                                                       (2)

Then the expanded forest theorem holds with beta_X omitted; it is sufficient that L(X)-S_X <= A(X)+1 for all X. In particular with p_i>=2 and no discarded ports, **ordinary Hall is enough at arbitrary surplus and arbitrary good-unit capacity**.

Proof: the count p(X)-L(X)=2R_X-S_X gives ordinary Hall. Reserve one port for each slot using distinct resources. We can now allow doubly reserved inter-component edges, as long as each slot keeps exactly one reservation and no other resource gains a duplicate. Consider any simple cycle in the current graph of reserved inter-component edges. If k is its length and t of its edges are doubly reserved, there are exactly k+t reservations on its incidences. At a type C vertex at most one of the two ports is reserved, and it can be switched to the other without changing any slot outside that vertex. If a type C vertex owns a singly reserved cycle edge, switch its reservation to the other cycle edge. The former edge becomes unreserved and the latter becomes doubly reserved. If a doubly reserved edge has both endpoints of type C, switch both endpoint reservations to their other cycle edges. The doubled edge disappears and the other edges were already reserved; for a length-two cycle this case is impossible, since both slots would be occupied by the doubled edge and the other edge could not be reserved.

If neither operation is possible, every reserved type C incidence lies on a doubled edge, and each doubled edge has at most one type C endpoint. Therefore at most t reservations lie at type C vertices. Type D, O, Z vertices contribute at most 2d,o,0. Thus

    k+t <= t+2d+o,
    c+z <= d,

contradicting (2). Every reserved cycle can consequently lose one edge by one of the two switches. No new edge is introduced; all candidate choices remain in their original slots. Repetition terminates in a forest, even though several surviving edges may be doubly reserved. Realize that forest as in Section 1, using opposite endpoint labels for a doubly selected length-three edge. Optional reservations may be unused. This proof includes mixed-slot cycles with good vertices, rather than only coherent one-slot cycles. It also handles cycles formed after earlier switches, since the argument allows any number t of double reservations.

For example, (2) holds if every cycle has no type D vertices and at least one type C or Z vertex. More generally, if half or more of its non-O vertices are C/Z with strict inequality, surgery succeeds. The exact unresolved cycles are those that can have enough split-slot vertices to cover all edges without a switch; (2) is a sufficient condition, not a necessary condition for a particular allocation.

## 3. Planar girth of the contracted resource graph

Although original weighted girth 15 does not force the graph Q to have large unweighted girth, Q is a planar multigraph: contract each connected short component and delete all other edges. Suppose Q happens to be simple of girth at least h>=4. Let lambda=h/(h-2), so 1<lambda<=2. For X, let a count the short components containing slots of X. Let D_X be the subgraph of Q_X consisting of edges with two candidate ports in X, and let E_1 count edges of Q_X with one candidate port in X. Every D_X endpoint is one of those a components. For each connected component K of Q_X with v vertices, e edges, a_K active vertices, and e_2 doubly incident edges, its contribution to 2 beta_X-E_1 is

    2(e-v+1)-(e-e_2) = e+e_2-2v+2.                              (3)

Tree components contribute nonpositively. For cyclic K, the elementary planar girth bound gives e<=lambda(v-2). The planar subgraph of double-incidence edges satisfies e_2<=lambda(a_K-1): apply the girth bound to each cyclic component and the tree bound to each acyclic component, including isolates. Since a_K<=v and lambda<=2,

    e+e_2-2v+2 <= (lambda-2)v + lambda a_K -3lambda+2
                     <= (2lambda-2)a_K -3lambda+2.

The negative constant can be dropped, and summing (3) over components gives

    2 beta_X - S_X <= (2lambda-2)a <= (4/(h-2)) |X|.              (4)

Here S_X>=E_1 also counts free resources with a single incidence. Thus:

* If Q is simple triangle-free planar, p_i>=4 and L(X)=0 for all X suffice at arbitrary surplus.
* If Q is simple planar with girth >=6, p_i>=3 and no discarded candidate ports suffice.
* More generally a local loss budget L(X) <= sum_(i in X)(p_i-2) - (4/(h-2))|X| + 1 suffices whenever its right side is nonnegative; the exact (1) may be stronger for small active sets because the negative constants above were dropped.

These are all-size structural exclusions. Good vertices, regardless of their degrees or the number of counted peeling edges, are included in Q and do not consume a separate capacity budget. In the short-forest application, p_i=|T_i|+1 for each exposed leaf H-tree T_i, so the two corollaries need respectively |T_i|>=3 or |T_i|>=2. The quotient girth assumption is additional: a two-edge or triangle cycle in Q can have original weighted length >=15 through long internal short paths. We do not silently infer this hypothesis from original girth.

## 4. Selected cactus graphs with a flexible parity switch

For completeness, even a cyclic reservation graph can often be realized without surgery. Suppose the selected inter-component graph is a cactus (each edge lies in at most one simple cycle). For each cycle suppose there is a distinct flexible good unit g on that cycle with either a selected incident request edge lying on no cycle, or an internal physical weight-four edge. The unit g has a root option that toggles the XOR sum on that cycle independently of all other cycles: select the reverse port of one request on the cycle, or instead the reverse port of its off-cycle request (respectively one end of the internal weight-four edge). In the latter internal case both endpoints belong to g and the other end is unselected, so no external flip equation is added. Every other good unit having requests chooses an arbitrary root among its requested ports if flexible, and none if intrinsic. For each cycle, evaluate the XOR sum of its edge equations and choose the designated g's two root options to make it zero. Because cactus cycles are edge-disjoint and distinct designated switches use their own root choices, the correction for one cycle changes no other cycle equation. The resulting signed constraint graph is balanced, so the common flips can be solved along a spanning forest and all other edges satisfy the cycle equations. Complete other good units as in Section 1.

This also applies after optional reservations are activated, provided the selected graph (not merely the reservation graph before activation) retains the stated switch witnesses on every remaining cycle. It does not assert that every cactus of reserved resources meets that hypothesis. The condition provides an additional route when graphic rank fails, especially cycles with type D vertices alternating with good units.

## 5. Residual and reproducibility

The new exact defect charge (1) is stronger than the old capacity-based inequality and is independent of the total peeling surplus. Cycle surgery eliminates mixed-slot cycles satisfying (2); contracted planar girth bounds yield new unrestricted-size classes without capacity assumptions. The remaining difficult configurations have short quotient cycles with many split slots, or discarded internal ports, or lack a globally independent slot certificate. In particular no positive global linear surplus follows from (1) alone: a bounded defective X may remain. The existing numerical bound D>=2n+5 and order>=275 stands unchanged.

[Standalone exact diagnostic](../sims/girth15-expanded-resource-agent30.py) checks all abstract cycle-incidence patterns of lengths 2..6 satisfying (2), allowing both-end reservations and testing the two switching operations; also tests seeded random planar resource graphs and the rank charge identity. Finite tests supplement the analytic proof, not replace it. Independent review and scoped priority pending.
