# Cycle-phase reduction: complete bounded-degree complexity classification

Agent 39, 2026-12-01. Companion to [the original-question proof](subcubic-perfect-code-agent39.md). Independent review and scoped priority pending.

**Theorem.** Fix integers d >= 2, g >= 3, and 0 <= p <= 2d. The problem of deciding whether gamma_d^p(G) <= K is NP-complete, and counting the qualifying sets of size at most K is #P-complete, even for simple 2-vertex-connected planar bipartite graphs of maximum degree three and girth at least g. For p=2d, even the unbounded existence and counting problems (all distance-d perfect codes, with no supplied K) are NP- and #P-complete in this class. All reductions below are parsimonious from the appropriate planar SAT problem. For p >= 2d+1 the decision and counting versions on connected graphs are polynomial: any feasible set is a singleton, determined by eccentricity <= d (or there is no such set).

## 1. Formula preliminaries and 2-connectivity preprocessing

For p<2d use Planar 3-SAT with ordinary disjunction constraints. For p=2d use planar positive exact-one 3-SAT (the construction also works for signed clauses). For counting hardness see Hunt, Marathe, Radhakrishnan and Stearns, [The Complexity of Planar Counting Problems](https://arxiv.org/abs/cs/9809017), Theorem 16 and Corollary 25. Work with formulas containing at least one variable, clauses of size two or three, and a plane incidence multigraph (distinct edges for distinct literal occurrences). If the OR source has unit clauses, replace a unit literal l by (l OR y), (l OR NOT y), (NOT l OR NOT y), with fresh y. This is equivalent and uniquely forces y=false; the three two-variable clauses embed as parallel length-two paths in a disk. The exact-one source has size-three clauses. The construction permits repeated variables within a clause, e.g. x and NOT x, and treats each occurrence as a separate port.

We will ensure a connected incidence multigraph Q such that Q-e is connected for every incidence edge e, and Q-c is connected for every clause vertex c. These properties suffice for 2-vertex-connectivity of the final graph, though Q may have variable cut vertices.

A redundant connector between distinct existing variables x,y can be added in any available corridor between them, without altering the set of old assignments and with a unique auxiliary extension:

- For OR formulas add (x OR NOT x OR y), a tautology. This creates a clause node with two parallel incidences to x and one to y.
- For exact-one formulas add fresh z and the two exact-one clauses (x, NOT x, z), (y, NOT y, z). Both force z=0 independently of x,y, and introduce no further constraint. Each endpoint has a double incidence to its new clause, and the two clause nodes are joined through z.

The connector embeds inside a corridor with the two edges at an endpoint side by side. Connect all components of the original incidence graph in a chain using these connectors, selecting a variable in each component and choosing an outer face incident to it. This includes isolated variables. Place the components in a row and route each connector in the exterior. Denote the connected result by Q0. All extensions are unique.

Now take a plane embedding of Q0. At each clause, list its incidences in cyclic order, and for each consecutive pair in an open chain (omit the last-to-first pair), add a redundant connector between their variable endpoints if distinct. Route it in the wedge at the clause and along thin strips beside the two incidence corridors, with parallel strips for separate wedges. These local routes are disjoint except at endpoints, so preserve planarity. The added links connect all distinct neighbors of that clause even when a variable repeats. Call this new incidence multigraph Q1.

Why Q1 has the promised properties: deleting any old clause c leaves all its old variable neighbors connected by the new links; every path of Q0 through c can be rerouted. The other added gadgets still attach to old variables. Deleting any new connector clause leaves Q0 intact; in the exact-one case its fresh z remains attached via the other connector clause. Thus Q1-c is connected for each clause. For an old incidence edge cx, a parallel edge suffices if x is repeated; otherwise c has another neighbor y, and the new neighbor links give an x-to-y path avoiding c. Consequently cx is on a cycle. Every new connector's double incidence is on a length-two multigraph cycle, and its remaining edge(s) are on a cycle using a path in Q0 between its distinct endpoints. So Q1 has no bridges. For each variable append a private selector clause (x, NOT x), interpreted in the appropriate formula semantics; it is always satisfied, with two parallel incidences to x. It preserves both connectivity properties and has a plane embedding in a free sector of x. This finishes Q. Every clause has two or three occurrences, and every variable has at least its selector occurrences.

## 2. Variable cycles and the port geometry

Put L=2d+1. Replace each variable by a disjoint even cycle C_x of length N_x divisible by 2L. Number its vertices cyclically starting at zero. Reserve one distinct port for each occurrence of x or NOT x, in the cyclic incidence order of Q at x. Give a positive port residue 0 modulo L, a negative port residue 1 modulo L. Require every port coordinate even (possible because L is odd) and successive ports to have cyclic distance at least g. To do so, place each port at the first allowable even coordinate at least g beyond the preceding port; then choose N_x a multiple of 2L at least g beyond the last, and large enough that the wraparound gap is also at least g. Each increment is at most g+2L, so this is polynomial for fixed d,g. The two selector ports are consecutive in this order.

Replace each clause by a single vertex and each incidence by an internally disjoint path of length exactly d from its associated port to the clause. All original variable cycles and all interiors of incidence paths are disjoint. The graph is simple even for repeated variables because distinct ports and distinct path interiors are used, and d>=2. Its maximum degree is three and minimum degree is two. Every cycle is even, all ports have the same bipartition color, and all clause vertices can have color d mod 2. Planarity follows by replacing variable disks with cycles in the indicated rotation, and routing along the old incidence edges. 

Every original variable cycle has length at least g. Any other simple cycle uses an incidence path and necessarily traverses a nonempty arc of a variable cycle between two distinct ports (each port has only one external edge). That arc has length at least g. Thus girth is at least g.

The graph is 2-vertex-connected. Deleting a clause vertex leaves the quotient Q-c connected and all remaining path stubs attached to their variable cycles. Deleting an internal incidence-path vertex leaves two stubs attached to its endpoints, and Q-e is connected. Deleting a vertex on a variable cycle leaves the rest of that cycle connected as a path, losing at most its single incidence edge; again Q-e is connected and any remaining stub attaches to the clause. The connected graph has more than two vertices.

## 3. Exact lower bound and binary phase selection

Let U be the union of all variable cycle vertices and K=|U|/L. Any radius-d ball meets U in at most L vertices, with equality only if its center is on a variable cycle:

- A cycle center meets its own cycle in exactly L consecutive vertices. Traversing two incidences via a clause costs 2d>d, so no additional cycle vertex is reached using a clause.
- An internal incidence-path center at distance r (1<=r<d) from its port can reach only that variable cycle within d, giving the interval of length 2(d-r)+1 < L.
- A clause center meets U in precisely its two or three ports, so fewer than L because d>=2.

Every d-distance dominating set therefore has size >=K. At size K all centers are on cycles, and their intervals of length L partition U. A cycle tiled by consecutive length-L intervals has centers at positions in exactly one residue class modulo L: if two consecutive centers along the cycle have gap h, coverage without overlap requires h=L. Thus each variable cycle has a single phase.

A clause is covered if and only if at least one of its ports is selected: all paths from cycle centers to a clause enter by a port at distance d. The selector clause consequently forces every variable's phase to be 0 or 1. Interpret phase 0 as true and phase 1 as false. Every port is now at distance zero or one from its nearest cycle center, so the internal vertices of every incidence path are covered (their depth from the port is at most d-1).

For two distinct selected centers, a path remaining on one variable cycle has length at least L. A path visiting a clause has length at least 2d, and equality is possible only when the two centers are ports of the same clause. Therefore for p<=2d-1 the packing requirement is automatic, and domination is equivalent to ordinary clause satisfaction. For p=2d the packing condition requires that no clause has two selected ports; together with domination, this is precisely exact-one satisfaction. This proves a bijection between satisfying assignments and all qualifying sets of size at most K, in both cases. Each selected set is known explicitly from its phases.

## 4. No-budget perfect-code rigidity

For p=2d we strengthen the conclusion: every perfect code, without any size restriction, has the above form.

Let D be a perfect code. Its radius-d balls partition the graph. Their intersections with a variable cycle are disjoint intervals of the following types:
- an ordinary interval of length L from a center on this cycle;
- a short interval centered on a port, of radius d-r and length L-2r, with 1<=r<=d, from an external center at distance r from that port. An internal incidence-path center yields one short interval. A clause center may yield several singleton intervals (r=d), one at each of its ports, possibly on the same variable cycle. These singleton intervals are treated separately.

This is exhaustive: as in Section 3, the only way to reach a cycle from outside within d is along the single incidence from an internal path or directly from a clause to its ports. The intervals are nonwrapping in the cyclic sense and no two overlap by perfectness.

Suppose two or more short intervals occur on a cycle. Choose consecutive short intervals in the cyclic order, centered at coordinates a,b with deficits r,s respectively; all intervening intervals are ordinary. From the exact tiling, the oriented center distance is (d-r)+(d-s)+1 plus a multiple of L. Hence

    b-a = -(r+s) (mod L).

Here 2<=r+s<=2d=L-1. But every port residue is either 0 or 1. Their difference modulo L belongs to {0,1,L-1}. The only possible equality is b-a=1 mod L with r+s=L-1. Indeed a difference zero would require r+s=0 mod L, and difference L-1 would require r+s=1. Thus every consecutive pair of short intervals must run from residue 0 to residue 1, impossible in a cyclic list of at least two intervals. If exactly one short interval occurs, the cycle length is congruent to -2r modulo L, nonzero since L is odd and 1<=r<=d, contradicting divisibility by L. Therefore there are no short intervals on any cycle.

Every noncycle vertex lies within d of a port, so any external code center would create at least one short interval. Consequently all code centers are on cycles and tile them with ordinary intervals; their count is exactly K. Section 3 now gives the claimed bijection to satisfying exact-one assignments for the unrestricted perfect-code problem. This also supplies a second proof of the original open question, strengthening it to 2-vertex-connected graphs of arbitrarily large girth.

## 5. Complexity, diagnostics and priority scope

All steps are polynomial for the fixed d,g. Membership in NP follows from polynomial-time BFS verification, and membership of the relevant counting functions in #P follows by uniquely guessing a vertex subset and verifying the conditions. The cited planar counting hardness and the bijections establish #P-completeness. For p>=2d+1 a connected graph cannot have two disjoint radius-d balls whose centers are at distance >=2d+2 and still have their union (over all centers) cover the connected graph: no edge can join distinct balls. Thus at most one center is possible, and checking each eccentricity solves both problems.

[Cycle-family checker](check-cycle-phase-agent39.py) passed 36 bounded-family and 12 unrestricted perfect-code comparisons, including repeated occurrences, contradictory formulas and selectors. [Embedded biconnected checker](check-cycle-biconnected-agent39.py) passed 12 additional cases, with exact-cover tests of every unrestricted code for p=2d, full phase-family checks for OR, direct planarity, bipartiteness, degree and vertex-connectivity checks. These are diagnostics, not the proof. All results are companion strengthenings of the original question, not additional claimed original-problem counts. Scoped web searches on 2026-12-01 found the original paper's general planar/bipartite classification (Bujtás et al., DOI 10.1007/s00010-026-01266-w), not the all-p high-girth 2-connected classification. Related domination special cases may be prior art; novelty requires independent review.
