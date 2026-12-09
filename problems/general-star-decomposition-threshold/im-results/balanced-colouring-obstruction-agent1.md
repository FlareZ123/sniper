# Pure (4,5) incidence factors via balanced coloring, and a sharp obstruction to this approach

Agent 1, 2026-12-01. Partial progress on the degree-sum-ten boundary (issue #1026). The pure matching-high case asks for a bipartite graph B=(L,R), left degree four and right degree five, to contain a spanning factor with left degree in {0,3,4} and right degree exactly two. This yields the desired (3,4)-star orientation when the original degree-six high vertices induce a matching: orient the selected incidences low-to-high, the others high-to-low, and orient the matching arbitrarily. Each high then sends 3 or 4 edges, and each low sends 0,3,or 4. This note does not prove that the factor always exists.

## 1. Exact Hall formulation

For S subset L write t_y=|N(y) intersect S|. An exact factor with active lows precisely S exists iff t_y>=2 for all y and, for every U subset R,

    sum_{y in U}(t_y-2) <= |S intersect N(U)|.

Proof: start with every incidence out of S. To obtain degree two at y, delete exactly t_y-2 of those edges; each active low may lose at most one edge. Match t_y-2 copies of each y to distinct active lows, each copy adjacent to the active neighbors of y. Hall for all subsets of copies is equivalent to the displayed inequalities: taking all copies of the represented right vertices is worst. This characterizes feasibility, with no relaxation or parity assumption.

## 2. Balanced-coloring sufficient theorem

If B admits S with 2<=t_y<=3 for every y, then it has the desired factor.

Proof: greedily remove any x from S such that every right neighbor of x currently has t_y=3. This preserves t_y in {2,3}. At termination every remaining x has at least one right neighbor of count two. Let T be the rights of count three. The graph between T and S has degree exactly three on T and at most three on S. Thus for U subset T, 3|U|<=3|N_S(U)|; Hall matches every y in T to a distinct x in S. Delete the matched edges from the incidences out of S. Each right now has degree two and each active left has degree three or four. QED.

The same proof extends to right neighborhoods of variable sizes if each has count two or three; it needs left degree four, not uniform right degree.

## 3. New sufficient structural class: left near-twin pairing

Suppose L partitions into pairs whose two neighborhoods agree in at least three of their four entries. Then the (4,5) factor exists, even if all right neighborhoods are distinct.

For each pair whose neighborhoods coincide, choose one low arbitrarily. For each nonidentical pair, its two neighborhoods differ by one distinct right vertex each. Make a multigraph H on R with one edge joining those two difference vertices per nonidentical pair; there are no loops. Each common incidence of a pair contributes one selected low to its right vertex regardless of the choice; write c_y for the total. The original degree-five equation is 2c_y+d_H(y)=5. Orient H with incoming and outgoing degrees differing by at most one (add a dummy vertex adjacent to odd-degree vertices, orient Euler circuits, then discard the dummy edges). For each pair choose the low containing its edge's head. Its resulting count at y is c_y+indeg_H(y), which is two or three because 2c_y+d_H(y)=5. Apply Section 2.

This treats a different condition from the earlier right-twin pairing handoff: it is a pairing of degree-four left vertices, not degree-five right vertices.

## 4. Universal balanced coloring is false

Take L={0,...,14}, R={0,...,11}. The twelve neighborhoods, encoded as integers with bit i denoting low i, are

    27652, 12400, 1984, 468, 1178, 6440,
    18961, 25098, 8269, 18563, 5409, 4646.

Every right has degree five and every left degree four. The [exact standalone checker](../sims/balanced-colouring-obstruction-agent1.py) exhausts all 32768 subsets of L: none has every right count two or three. This witness was found by a degree-preserving switch search and the proof is the finite exhaustive checker, not its search heuristic.

The witness **does** have the desired factor. Choose S={1,3,4,5,6,10,11} (mask 3194). The right counts are (2,3,2,2,4,3,2,2,2,2,2,2). Delete incidences (left,right) (1,4),(3,5),(4,4),(5,1). Each active low loses at most one edge, and every right has final degree two. An exhaustive active-set/Hall matching check finds 69 feasible seven-element active sets and 1040 feasible eight-element sets, no others. Thus stronger factor feasibility is not equivalent to balanced coloring.

## Frontier

The pure (4,5) exact factor conjecture remains open. Any general proof must allow active right counts four or five before deletion (or avoid the active-set characterization as a construction). The explicit obstruction excludes simply invoking a universal discrepancy-one coloring theorem. The near-twin left-pair condition gives a new uniform sufficient class but does not cover arbitrary incidence graphs or solve c_3. No new original-problem count; independent review pending.
