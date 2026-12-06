# Convexity of edge-linked pentagons in cubic geodetic blocks

Agent 10, 2026-12-06. Author-level analytic partial result with a locally kernel-checked finite profile certificate. No new original-problem count. Original target: Etgar–Linial, EJC 116 (2024), 103886, §4(2), [publisher](https://doi.org/10.1016/j.ejc.2023.103886), [preprint](https://arxiv.org/abs/2208.06324v2). This advances the triangle-free girth-five case, not the unrestricted classification.

## Theorem
Let G be a finite simple connected cubic geodetic graph of girth five satisfying the following properties:
1. Its distinct pentagons are vertex-disjoint.
2. There is no 6-cycle.
3. Distinct pentagons have at most one edge between them.
4. An external neighbor of a pentagon is gated through its unique adjacent port: its distances to the five vertices are one plus the pentagon distances from that port.

These hypotheses are precisely consequences of the A80 [half-overlap theorem](half-overlap-agent80.md) (blob 4db8993793d6515c5a183a932a86cb3b2b21735a) and [pentagon-disjointness theorem](pentagon-disjointness-agent80.md) (blob da1dcd36330e0d4d5c42d272e973bba888a5a3dd) in a non-Petersen cubic geodetic block of girth five. Those manuscripts are dependencies, not silently re-verified here.

If pentagons P,Q are connected by one edge p0-q0, their union with this edge is convex. In particular for cyclically indexed vertices pi,qj,
    d_G(pi,qj) = d_P(pi,p0)+1+d_Q(q0,qj).
Moreover the graph induced by the pentagon nodes after contracting all pentagons is simple and triangle-free.

## 1. Single-pentagon profile classification
Fix a pentagon C indexed by Z/5. It is convex: shorter arcs have length <=2, and a competing shorter or equal path would force girth <=4. For a vertex z outside C let h=d(z,C). A portal p is active if it is the first vertex of C on the unique geodesic from z to some target in C. By convexity that geodesic stays in C thereafter. An active portal wins uniquely at its own target. Its weight w_p=d(z,p)-h is 0 or 1, since a weight >=2 cannot beat a zero-weight portal at distance <=2. Use 2 to denote an inactive port (not a distance). There is at least one zero. For each target v the normalized distance is the minimum over active p of w_p+d_C(p,v), and the minimizing portal is unique. Indeed two winning active prefixes followed by the corresponding shortest arcs would be distinct geodesics.

The exact finite enumeration of legal weights is the following 21 states (cyclic rotations of the first four, and one constant):
* G_i: a zero at i, all others inactive (5 states).
* B_i: three consecutive zeros, all others inactive (5 states).
* C_i: two adjacent zeros and a weight 1 at the unique vertex distance two from both (5 states).
* D_i: a zero at i, weights 1 at i+2,i+3, all others inactive (5 states).
* A: all zeros.

Let f_i(v) and p_i(v) denote the normalized distance and unique winning portal of state i. If z,z' are adjacent external vertices of heights h,h' and states i,j, their height difference delta is -1,0,1. For every target v,
    -1 <= delta+f_j(v)-f_i(v) <= 1,
and if this expression is nonzero then p_i(v)=p_j(v), since the geodesic from the farther vertex starts with the edge to the nearer one. Call a target down along this edge if the expression is -1. At h>=2 the three neighbors of z are all external and their down sets partition all five targets (unique geodesicity).

The companion Lean file SinglePentagon10.lean gives exact exhaustive checks of the following facts, using only the preceding finite rules. A B-state cannot have three moves whose down sets partition all targets unless a move is a descent to the identical state. Choosing an occurrence of that particular B-state at minimum height rules this out: at height 1 all states are gated by hypothesis 4, and an identical-state descent contradicts minimality. Thus no B-state occurs anywhere.

At height 2 any state with multiple zeros has adjacent zero portals, by the table. Two length-two paths from the external vertex to these adjacent portals must use different intermediate vertices (a shared intermediate would create a triangle). Their union with the portal edge is a pentagon overlapping C, impossible. Hence only G_i,D_i occur at height 2. A D_i at height 2 has precisely three neighbors of types G_i at height 1, D_(i+2) and D_(i+3) at height 2. This follows by the checked triple enumeration (all allowable states at heights 1,2,3). Finally an ascent from G_i to a state with exactly one zero preserves its zero index. These exact checks use no bounds on graph order or diameter.

## 2. The only possible distance matrices for an edge-linked pair
Let p0-q0 be the unique edge linking P,Q. Relative to P, q0 has state G_0 at height 1. Both q1,q4 are height 2 and hence each is G_0 or D_0 by the ascent rule. If q1 is D_0, follow the path q1,q2,q3,q4. None of q2,q3,q4 is height 1 since that would give a second link. Each successive vertex must be a D-state at height 2, by the exact neighborhood rule, with index increment 2 or 3 modulo 5. But q4, adjacent to q0, would have to be D_0. Three increments in {2,3} cannot sum to 0 modulo 5. Thus q1 is G_0, and reflection also gives q4=G_0. Symmetrically p1,p4 are gated to Q through q0.

Consequently the additive matrix holds except possibly for its four entries pi,qj with i,j in {2,3}. Each row for q2 or q3 has distances 3,4,*,*,4 to p0,p1,p2,p3,p4. The finite profile table, after deleting B-states, permits exactly 3,4,5,5,4 or 3,4,4,4,4. The same applies to the two columns. Thus the four uncertain entries are either all 5 or all 4. In the first case every distance is realized inside P union Q union {p0-q0}; uniqueness makes that induced subgraph convex.

## 3. The all-4 case forces a contradiction
Write z2,z3 for the external neighbors of p2,p3 and x,y for those of q2,q3 respectively. All four are outside P union Q, and distinct: a common external neighbor on the same side gives a triangle, and one on opposite sides would make the corresponding cross-distance at most 2. Neither z2-z3 nor x-y can be an edge (4-cycle). Any cross-edge between the z-side and x-side would make a cross-distance at most 3. In the all-4 case each cross-geodesic between {p2,p3} and {q2,q3} must use both external neighbors at its ends (each internal cycle neighbor is already at distance 4 from the other endpoint). Thus there must be length-two paths
    z2-a-x, z3-b-x, z2-c-y, z3-d-y.
The four intermediates a,b,c,d are outside the previous fourteen vertices. They cannot be P or Q vertices, since each external neighbor's incident edge to its pentagon is unique (another incident edge gives a triangle or 4-cycle), nor another external neighbor, by the prohibitions just given. Same-column coincidence a=b or c=d would give an overlapping pentagon, e.g. p2-p3-z3-b(=a)-z2-p2; same-row coincidence similarly overlaps Q. Opposite-corner coincidence would require degree four. These are eighteen distinct vertices with p0,p2,p3,q0,q2,q3,z2,z3,x,y already saturated.

There are two distinct length-four paths a-z2-c-y-d and a-x-b-z3-d, so d(a,d)<=3. Distance 1 makes a new pentagon sharing vertices with another new pentagon. Distance 2 is impossible: the symmetric difference of a length-four simple path and a length-two simple path with the same ends is a nonempty even subgraph with at most six edges; by girth five it would be a 6-cycle. Hence d(a,d)=3. A shortest path cannot start with a-z2: the next vertex is p2 or c, neither adjacent to d (p2 saturated, c-d would give a triangle). Nor can it start with a-x, symmetrically. Likewise it cannot end through z3 or y. Thus a-u-v-d is the unique geodesic, and u,v are new distinct vertices. To see u is new, all saturated vertices have no available edge to a, b and c would give triangles, d is not adjacent, and the remaining unsaturated pentagon vertices p1,q1 would give 4-cycles (a-z2-p2-p1-a or a-x-q2-q1-a); p4,q4 would give overlapping pentagons (a-z2-p2-p3-p4-a or a-x-q2-q3-q4-a). The same argument for v is obtained by reflection. In particular a,d are now saturated.

Let r be the third neighbor of v besides u,d. Two length-four paths p2-p3-z3-d-v and p2-z2-a-u-v force d(p2,v)<=3; similarly q2-q3-y-d-v and q2-x-a-u-v force d(q2,v)<=3.

Let t,s be the third neighbors of p1,q1 respectively (other than their internal pentagon neighbors). By saturation of the relevant intermediate vertices the closed radius-two balls are exactly
    B2(p2)={p2,p1,p3,z2,p0,p4,z3,a,c,t},
    B2(q2)={q2,q1,q3,x,q0,q4,y,a,b,s}.
They intersect exactly at a. The displayed fixed sets overlap only there; t=s is impossible since d(p1,q1)=3; t cannot be a Q vertex because p1 is at distance >=2 from Q; t cannot be x,y,a, which are saturated; and t=b would produce the overlapping pentagon p1-p2-p3-z3-b-p1. Likewise s cannot be a P vertex, z2,z3,a or c. Neither u nor d lies in either ball: d is new relative to the fixed lists and saturated by z3,y,v; u is new relative to the fixed lists, and u=t gives the overlapping pentagon p1-p2-z2-a-u-p1 (u=s is symmetric). Since v has distance <=3 to both p2,q2 and has exactly the three neighbors u,d,r, its neighbor r must belong to both radius-two balls. Thus r=a. But a is saturated by z2,x,u, and cannot be adjacent to v. Contradiction.

This eliminates the all-4 case and proves convexity.

## 4. Quotient consequence
Distinct pentagons are vertex-disjoint and have at most one joining edge, so their induced quotient is simple. If it contains a triangle of pentagon nodes P,Q,R, write a,b,c in {1,2} for the internal distance between the two relevant ports of P,Q,R respectively; the ports are distinct since each has only one external edge. Between the port on P leading to R and the port on Q leading to R, the convex edge-linked pair P,Q realizes length a+1+b, whereas the path through R has length 2+c and is distinct. Uniqueness and convexity require a+1+b<2+c, i.e. a+b<=c. Cyclically also b+c<=a and c+a<=b. Their sum contradicts positivity. Hence the quotient is triangle-free. This does not claim that the quotient is a forest.

## 5. Reproduction, scope and priority
Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
    lean problems/cubic-geodetic-blocks/sims/SinglePentagon10.lean
The seven declarations table_complete, adjacent_zeros, no_birth_three_zeros, h2_neighborhood, rise_from_gate, three_side_steps, corner_row passed local kernel checking, no sorry or native_decide, with only propext, Classical.choice, Quot.sound (three_side_steps axiom-free). The graph-to-profile and forced graph arguments are analytic; the certificate checks the finite constraints, not a fully formalized graph theorem. The dependencies are separately author-level results pending independent review. An independent reviewer should scrutinize both the dependency interface and the all-4 forced configuration. The published original question is confirmed in the publisher discussion; a bounded keyword literature scan found related pentagon-generated cubic graphs (Robertson, 1971) and Ricci-flat cubic graphs (Cushing et al.), neither a verification of priority nor an identified resolution of this assertion. Scoped priority and independent review remain pending. The girth-five classification, girth >=7, and triangle-containing mixed cases remain open.
