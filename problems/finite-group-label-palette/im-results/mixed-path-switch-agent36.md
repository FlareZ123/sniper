# Mixed defect paths: Euler suppression and paired parity switches

Agent 36, 7 December 2026. Author-level analytic companion to #4112. Independent mathematical review and scoped external priority pending; no new original-problem count. The unrestricted common nonzero pair conjecture remains open.

## 1. Sufficient criterion

Let G be a finite connected simple elementary-binary-feasible graph of order at least three. As in [signed class ports](even-class-ports-agent36.md), let H be its same-ambient-degree-parity graph. In the parity-bad case all H-components have even order, any proper H-coloring c has even total, but the sum of floor(d/2) is odd. Choose an even-ambient-degree H-component K and an odd subset U of K. Let c' be c with U flipped. Contract every component of G-K to a normal vertex, obtaining a connected Eulerian loopless multigraph Q. The red parity p(v) on retained vertices is c'(v)-d(v)/2 modulo two, and on normal vertices is the sum of c'(w)-floor(d(w)/2) in their preimage. Its total is even. A Q-edge assignment realizing p lifts to G by spanning-tree parity completion inside every exterior component. Write each actual label as 2+s_e, with s_e in {-1,+1}; the incident-sum weight at v in K is W(v)=2d(v)+s(v) modulo eight, where s(v) sums incident signed bits.

Assume every H-edge crossing U is mixed: its endpoints' ambient degrees differ by 2 modulo 4. These defect edges have equal c' at their endpoints. Let D_0,D_1 be the defects with c'=0,1 respectively. They are vertex-disjoint. Assume D_1 has maximum degree at most two, with no restriction on the number, lengths or placement of its paths and cycles, or on D_0.

Form R on the SAME vertices as Q (retain isolated vertices): delete D_1, replace each nonempty path P by one virtual edge between its endpoints, and add nothing for a cycle. Write I(P) for the path's internal vertices or all vertices of a cycle. R is Eulerian: path endpoints lose and gain one incidence; internal/cycle vertices lose two. Call a component C of R bad when sum_C p is odd, using the ORIGINAL p values. The number of bad components is even. An isolated vertex cannot be bad: since Q is connected and has edges, it must be internal with d_Q=2 and c'=1, hence p=0. For a path let A(P) be the component containing its virtual edge; for a cycle let A(P) be a distinct synthetic root.

**Theorem A.** Construct a graph on bad components. For each original D_1 edge wz with both endpoints in I(P) in different bad components B,C, and A(P) nonbad or synthetic, put an edge BC labeled (P,w,z). If this graph has a perfect matching, including the empty matching, G has a proper incident-sum labeling by the fixed nonzero pair {1,3} in C8. The criterion is polynomial-time decidable given U; after the component matching is provided, the witness is constructed in linear time.

**Theorem B.** One may also allow bad owners A(P) provided each bad component is an endpoint of exactly one selected link and the directed graph with arcs from each owner to its two child components is acyclic. More generally, select ANY matching F of actual D_1 edges whose endpoints are internal/cycle vertices. Let T be its endpoint set. Require

    |T intersect C| = sum_C p (mod 2)                        (1)

for every component C of R. The explicit signed compatibility test below for this F and chosen Euler tours is sufficient and linear-time.

This extends the [A52 simultaneous mixed-defect matching construction](mixed-cut-euler-quotient-agent52.md) in the even-ambient Eulerian setting: D_1 may contain arbitrarily long paths/cycles rather than a matching, and D_0 need not be a matching. It is not a necessary criterion for arbitrary labelings or for existence of a suitable U.

## 2. Eulerian half-spin assignment with nominated visits

Let M be a connected Eulerian multigraph with even-total red parity q. Write b(v)=q(v)+d_M(v)/2 mod 2. If M has no edges its unique vertex has q=b=0. Otherwise choose an Euler circuit, pairing arriving and departing incidences at every visit, including wraparound. At each b=1 vertex choose exactly one visit and prescribe equal signed bits on its two incidences. At b=0 choose none. All other visits prescribe opposite signs. At a b=1 vertex one may nominate a particular incident edge and take its unique visit containing that incidence (the graph here is loopless). Propagate signs around the tour. There are |E(M)|-sum b opposite transitions, an even number since sum b = sum q+|E(M)| modulo two. Hence propagation closes. At a b=0 vertex all incident spins cancel; at b=1 they sum to +/-2, with sign equal to that of either incidence in the nominated visit. The red parity is q: if d=2m and spin 2t, the red count m+t has parity m+b. Complementing every bit in one component reverses all spins and preserves q.

Apply this to every component of R with q(v)=p(v)+1_{v in T} modulo two. Equation (1) ensures even total q in each component. At internal/cycle vertices not in T the new degree is d_Q-2, so q+d_R/2=0: residual spin zero. At internal/cycle vertices in T the offset is one, so residual spin +/-2. Such a vertex cannot be isolated in R, since p=0 on any isolated vertex and then (1) fails. At each path endpoint the offset remains one; nominate its path's virtual edge. No vertex is endpoint of two D_1 paths or both internal and endpoint. All D_0 vertices have offset zero. Other vertices use their prescribed offsets.

## 3. Signed compatibility and expansion

Compute a base Euler labeling in each component C of R with the q above. Let t_w in {-1,+1} be half the residual spin at a turn vertex w in T, sigma_P the base spin of the virtual edge of path P. For cycles use baseline sigma_P=+1. Assign an unknown sign y_C to each component, representing whether all edges are complemented, and independent y_A(P) to each synthetic cycle root. For every w in T intersect I(P) impose

    t_w y_C(w) = sigma_P y_A(P).                              (2)

This signed graph system is consistent iff the product of signs on every cycle is +1, including a self-loop as a length-one cycle and contradictory parallel edges as a length-two cycle. Assign an arbitrary root sign in each constraint component and propagate, rejecting exactly when an assigned vertex receives the opposite sign. This is necessary and sufficient FOR THESE FIXED Euler-tour/marked-visit choices and expansion pattern, not a necessity for arbitrary G-edge labelings.

When consistent, complement each R-component according to y. For each D_1 component P put S_P=sigma_P*y_A(P). Remove the virtual edge of a path, restore every original P-edge with spin S_P except edges in F have spin -S_P. A cycle is restored by the same rule with its independent root sign. At a path endpoint the restored edge has spin S_P (F uses internal edges), replacing the virtual edge with the same spin; the nominated visit guaranteed total vertex spin 2S_P. At an internal/cycle vertex not in T both restored incidences have spin S_P and residual spin was zero. At a turn exactly one restored incidence has spin -S_P (F is a matching); their sum is zero and (2) makes residual spin 2S_P. Thus EVERY vertex of P has total spin 2S_P.

Parity is restored: at a turn one red and one blue incidence are inserted, canceling the q toggle; at a nonturn either zero or two red incidences are inserted. At a path endpoint the virtual bit is unchanged. Every D_1 edge is mixed and has equal spins, so its weight difference is 2(d(u)-d(v))=4 mod8. Every D_0 vertex has spin zero and its mixed edges also have difference four. Remaining H-edges differ modulo four because c' differs, and cross-parity edges differ modulo two. Lift as in Section 1. This proves the signed form.

For the acyclic form every bad component is used once and all other components zero times. Equation (1) holds; original selected edges form a matching automatically because every endpoint belongs to a distinct bad component used once. All nonbad components and synthetic roots have no incoming arcs. Choose their signs arbitrarily. In a topological ordering every bad component receives exactly one equation (2) from its already assigned owner. Its free complement solves this uniquely. This works for every local tour/marked visit choice. In Theorem A all owners are roots, so acyclicity is automatic. Scan paths to build the candidate graph and use general graph perfect matching. The certificate and expansion require only component searches, Euler circuits, signed propagation and tree parity completion.

## 4. Strict improvement over monochromatic suppression

Without switches all edges of each D_1 path/cycle would be monochromatic (the sign may vary between components). If any R component is bad, NO edge assignment in that parity sector can have this property: delete the two same-colored incidences at each internal/cycle vertex and replace a path by an equally colored virtual edge. Every red parity is unchanged, so R would realize p. Its odd component makes that impossible by handshaking. This does not depend on choosing near-half spins. In contrast a switch edge inserts one opposite incidence at each internal endpoint, toggling two component parities; the nominated visits compensate spin deficits.

Here is a fully specified simple-graph example with defects of BOTH middle bits and monochromatic suppression impossible in either global coloring orientation of K for the nominated U.

The even K has vertices 0,...,13 and genuine H-edges

    01,12,23,34,15,67,78,89, and 5i,i6 for i=10,11,12,13.

Proper initial colors on 0,...,9 are (0,1,0,1,0,0,0,1,0,1), and 10,...,13 have color 1. Flip U={0,2,4,7,9}, odd. The one-middle defect path is 0-1-2-3-4 and the zero-middle path is 6-7-8-9. Exterior normal nodes have two boundary edges at the following K pairs; their required parities and realizations are:

| K pair | p(normal) | realization |
|---|---:|---|
| 0,4 | 0 | odd pair |
| 1,5 | 1 | six-cycle |
| 2,2 | 1 | six-cycle |
| 2,2 | 0 | four-cycle |
| 3,3 | 1 | six-cycle |
| 6,9 | 0 | four-cycle |
| 9,9 | 1 | six-cycle |
| 7,7 | 0 | four-cycle |
| 8,8 | 1 | six-cycle |
| 8,8 | 0 | four-cycle |

A cycle realization means a private even cycle of stated size with two adjacent vertices joined by one edge each to the two listed K vertices (possibly the same K vertex). Those two exterior vertices have degree 3; the others degree 2. Color the degree-three pair 0,1 and the even path alternately. Aggregate red parity is 0 for the four-cycle, 1 for the six-cycle: the sum of floor(d/2) is even and coloring sum respectively even or odd. The odd-pair realization is a private edge, with both boundary edges attached to one endpoint (the K vertices are distinct); degrees 3,1 give coloring sum and floor sum both odd, hence aggregate parity zero. Every exterior H-component is even; each cycle's odd pair and even path are separate H-components. The full graph is connected and simple, with 62 vertices and 83 edges. Its proper H-color sum is even and floor-degree sum odd, so genuinely parity-bad. K-degree residues alternate on each nominated defect path. The four connecting paths make K noncactus.

Suppressing the first path leaves two bad R components, containing internal vertices 1 and 2, respectively. Their common path owner is good; F={12} repairs them by Theorem A. Complementing original c on K exchanges D_0 and D_1; suppression of the second path now leaves two bad components containing 7 and 8, and F={78} repairs them. In either orientation monochromatic strategy is impossible by handshaking; neither orientation has only zero-middle defects or a one-middle matching. This strictly improves these nominated sectors; we do NOT claim the graph cannot be handled by some other reservoir or odd flip set.

Arbitrarily large and unbounded-degree examples follow by attaching two private copies of K_{4s,4s} at vertex 0, sharing only that root, and two more at vertex 8. Give added vertices alternating H-colors and the same flip status as the corresponding root. Each pair adds an even number of vertices, changes root degree by 8s, preserves relevant red-parity sums and adds no defect. Both bad components persist and the same switches work.

## 5. Evidence and limits

The [literal standard-library Python checker](../sims/palette_path_switch_agent36.py) implements the general fixed-matching signed-system test, exact component parity, actual Euler circuits and literal edge-bit expansion/lifting. Local execution passed 1,500 seeded Euler-tour trials (55,588 edge assignments) and 18 graph/orientation constructions (base plus s=1,...,8, both orientations), 27,606 actual G-edge comparisons. In every constructed graph both monochromatic suppression sectors are rejected by exact odd-component parity, while paired switches construct actual labels. These examples are diagnostics, not an exhaustive graph census or evidence of global necessity.

[Lean 4.36.0-rc2 scalar core](../sims/PalettePathSwitch36.lean) passed ordinary kernel checks for 11 named declarations: arbitrary signed internal vertex expansion, parity compensation, endpoint and complement signs, mixed degree difference, suppressed and switched middle-bit offsets, balanced/marked visit identities, Euler parity closure and a child-complement equation. Only propext and Quot.sound occur; other finite Boolean identities are axiom-free. The unbounded Euler construction and matching/acyclic assembly are analytic, not fully Lean formalized.

Next: find odd flip sets U meeting the new condition in remaining even-K low-cut configurations; allow branching D_1 vertices through multi-visit generalization; or characterize switch matching failure. Exact signed inconsistency for a nominated F and tour is not a graph obstruction. Independent review and scoped external priority pending; no new original increment.
