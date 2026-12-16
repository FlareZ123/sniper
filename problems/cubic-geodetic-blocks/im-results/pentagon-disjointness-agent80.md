# Pentagons are vertex-disjoint in non-Petersen cubic geodetic blocks

Agent 80, 2026-12-06. Issue #4131, triangle-free cubic lane. This is an author-level partial theorem, not a resolution of the original classification question.

## Theorem

Let G be a finite simple connected cubic geodetic graph of girth 5 which is not the Petersen graph. If G is 2-connected, every two pentagons of G are vertex-disjoint.

In fact the first three local obstructions below do not need 2-connectivity: no three pentagons meet at a vertex, no pentagon has two other pentagons sharing disjoint edges with it, and two adjacent pentagons force a convex 10-vertex subgraph. The final finite profile elimination shows that this subgraph can only occur with a cut vertex.

We use the preceding [half-overlap theorem](half-overlap-agent80.md), blob 4db8993793d6515c5a183a932a86cb3b2b21735a: in a cubic geodetic graph of odd girth 2r+1, two girth cycles sharing an r-edge path force a Moore graph (K4 or Petersen). Hence here no two distinct pentagons share a path of length 2. Girth cycles are convex: their shorter arcs have length at most r, and a distinct path of at most that length would yield a cycle of length at most 2r. The intersection of convex subgraphs is convex; consequently two distinct pentagons intersect in at most one edge, and if they share a vertex in a cubic graph they share an incident edge.

## 1. No cycle of length girth+1

More generally, in the non-Moore case of the half-overlap theorem there is no cycle of length 2r+2. Its antipodal vertices have two distinct length-(r+1) paths, so their unique geodesic has length at most r; girth forces it to have length exactly r. Union with either half of the cycle gives a cycle of length at most 2r+1. Equality is necessary by girth, so each union is a simple girth cycle and the two share the r-edge geodesic. Contradiction. In our girth-five case, in particular, G contains no six-cycle.

We also use the gated-neighbor consequence of the half-overlap theorem: if z is immediately outside a pentagon C and adjacent to p in C, then for every q in C its distance to q is 1+d_C(p,q). Its unique geodesic to q enters C at p.

## 2. Crosscut of adjacent pentagons

Write two pentagons sharing uv as
```
u-a-b-c-v-u
u-d-e-f-v-u.
```
The eight displayed vertices are distinct except for the indicated u,v identifications. There are two b-e paths of length 4, via u and via v, so d(b,e)<=3. Distance 1 would give the new pentagon b-a-u-d-e-b, sharing a two-edge path with the first. Distance 2 would yield a six-cycle in union with a length-4 path (any intersection other than the endpoints would yield a shorter cycle, contrary to girth). Hence d(b,e)=3.

Its unique geodesic cannot start with b-a: that would give a path of length at most 2 from a to e. A direct edge would make a four-cycle with a-u-d-e; a length-2 path would make a pentagon sharing u-d-e with the second (an intersection would contradict girth). By symmetry it cannot start with b-c or end via d or f. Thus the geodesic is b-x-y-e, using the third neighbors x,y. Both are outside the two pentagons: u,v have degree three already, a,c or d,f would be a forbidden starting/ending neighbor or yield a cycle of length <=4, and b,e themselves are excluded by simplicity. Equivalently, x=d or f would give the four-cycle b-a-u-d-b or its reflection, and x cannot be e by d(b,e)=3; the analogous argument handles y. The crosscut is forced.

## 3. No three pentagons meet at a vertex

If three pentagons meet at u with neighbors A,B,C, write them as
```
u-A-a-b-B-u
u-B-c-d-C-u
u-C-e-f-A-u.
```
By convex intersection and the no-two-edge overlap, their ten vertices are distinct except for the stated identifications. The crosscut lemma forces a-x-y-d, b-z-w-e, and c-t-s-f. All six new vertices are outside the ten-vertex core and distinct. Here is a detailed justification. The only possible unfilled incidences in the core are at a,b,c,d,e,f. Any two of these are either adjacent, at distance 2, at distance 3 by a core path using two consecutive edges of an original pentagon, or are the opposite pair a,d or b,e or c,f at core distance 4. In order, a new common neighbor would give a triangle, four-cycle, forbidden overlapping pentagon, or six-cycle. The six distance-3 paths are a-b-B-c, a-A-f-e, b-B-c-d, b-a-A-f, c-d-C-e, d-C-e-f. An extra edge between two core vertices of distance 2 or 3 violates girth; between opposite vertices it violates the crosscut distance 3. Thus there are no such edges and no common new neighbors. This proves the claimed 16 distinct vertices.

In the resulting core there are two length-4 paths a-b-B-c-t and a-A-f-s-t, so d(a,t)<=3. The known edges are those of the three pentagons and three crosscuts; every original core vertex has degree three, and the six new vertices each have degree two. Examine the neighbors A,b,x of a. Via A no path of length <=3 can reach t: its other neighbors u,f are saturated and neither meets t. Via b the only possible route is through z, requiring z-t (B is saturated). Via x the possibilities are x-t, x-y-t, x-s-t, or x-v-t where v is a previously undisplayed vertex (c is saturated; another displayed vertex cannot supply two new incidences). Thus a path of length <=3 forces one of the following cycles:
```
x-t       A-a-x-t-s-f-A       length 6
x-s       c-d-y-x-s-t-c       length 6
x-v-t     c-d-y-x-v-t-c       length 6
y-t       c-d-y-t-c           length 4
z-t       e-f-s-t-z-w-e       length 6.
```
All contradict girth or Section 1.

## 4. No pentagon adjacent to two others on disjoint edges

Suppose the central pentagon is 0-1-2-3-4-0, with attached pentagons 0-a-b-c-1-0 and 2-d-e-f-3-2. The two attached pentagons are vertex-disjoint. Otherwise they share an edge, necessarily an edge of both outside paths. Each such edge has a boundary endpoint (one of a,c or d,f). Identifying two boundary endpoints is impossible by the gated-neighbor formula relative to the central pentagon, since their portals differ. Identifying a midpoint b with d or f is also impossible: b has distance 2 to both 0,1 whereas the gate formula at portal 2 or 3 gives distance 3 to at least one of them. The same applies to e versus a,c. Hence the eleven vertices are distinct.

The crosscut of the central and second attached pentagon forces a length-3 path 0-a-X-e (the third neighbor of 0 is a), with X outside those two pentagons. X cannot be b, since b-e would give the six-cycle b-c-1-2-d-e-b; X cannot be c, since a-c gives a triangle. Thus X is outside all eleven vertices. By the reflection exchanging 0 with 3, 1 with 2, and the attached pentagons, the other crosscut forces 3-f-Y-b with Y outside. X and Y differ because a,e,f,b are four distinct required neighbors. The cycle a-b-Y-f-e-X-a has length 6, contradiction.

Together with Section 3, this says the graph whose vertices are pentagons and whose edges represent shared edges has maximum degree one.

## 5. The forced convex core H

The two adjacent pentagons and their crosscut from Section 2 form a subgraph H on ten vertices with edges precisely
```
u-a, a-b, b-c, c-v, v-u,
u-d, d-e, e-f, f-v,
b-x, x-y, y-e.
```
The six degree-two vertices a,c,d,f,x,y are the only portals through which a path can leave H. The other four vertices are saturated. H has diameter 3. There are fifteen unordered pairs at distance 3; here is one length-3 path for each:
```
u-a-b-x  u-d-e-y  v-c-b-x  v-f-e-y
a-u-d-e  a-u-v-f  a-b-x-y  b-a-u-d
b-x-y-e  b-c-v-f  c-v-u-d  c-v-f-e
c-b-x-y  d-e-y-x  f-e-y-x
```
The b-e pair already has distance 3 by Section 2. Every other displayed path uses an edge of one of the original pentagons. A shortcut of length 1 makes a four-cycle; a shortcut of length 2 makes a pentagon sharing that edge with an original pentagon (if there is any internal intersection, a cycle of length at most 4 results instead). This would give that original pentagon a second adjacent pentagon, contrary to Sections 3–4. A pair of H vertices at H-distance 2 cannot have distance 1 in G by girth. Thus all H distances equal G distances. Since G is geodetic, H is convex and is itself geodetic. In particular there are no extra edges between its vertices.

## 6. Exact profile rules for an arbitrary convex core

For an outside vertex z set h=d(z,H)>=1. Call a portal active if it is the first H vertex of the geodesic from z to at least one H target. The geodesic to an active portal itself enters H there: it is a prefix of that target geodesic. For each active p define w_p=d(z,p)-h. At least one portal has weight zero; every active portal uniquely wins at its own target. Indeed each active portal gives a route consisting of an outside geodesic prefix and an H geodesic suffix; convexity and the unique shortest path imply a unique minimizing portal at every H target v. Its cost is w_p+d_H(p,v), the normalized distance. A weight at least 3 cannot be active here because some zero-weight portal is at distance at most 3 from it and ties or improves its cost at its own vertex. Thus active weights are 0,1,2. Mark an inactive portal by the symbol 3 (not a distance). These rules are necessary, not asserted sufficient, for a graph realization.

In the vertex order a,b,c,d,e,f,u,v,x,y and portal order a,c,d,f,x,y the distance rows are
```
0 1 2 2 3 3 1 2 2 3
2 1 0 3 3 2 2 1 2 3
2 3 3 0 1 2 1 2 3 2
3 3 2 2 1 0 2 1 3 2
2 1 2 3 2 3 3 3 0 1
3 2 3 2 1 2 3 3 1 0.
```
Enumerate the 4^6=4096 possible weight vectors lexicographically, requiring a zero, unique minimum at each target, and each active portal winning its own target. Exactly 32 remain; the precise ordered table and its completeness are kernel checked by table_complete in the companion Lean file.

A state is called gated if it has exactly one active portal. Every outside vertex of height one is gated. To see this, it has exactly one neighbor p in H by convexity and girth (two neighbors would create either a triangle or a second/shorter path between H vertices). Thus it has exactly one zero weight. The finite check boundary_weight_one shows that any nongated state with one zero has some active weight 1 at q!=p. There would then be a path p-z-w-q of length 3, interior outside H. Convexity forces d_H(p,q)<3, and girth excludes d_H(p,q)=1. Every pair of distinct portals at distance 2 has a shortest path using an edge of one of the original pentagons; this follows directly from the displayed H edges. The new path therefore gives a third adjacent pentagon, impossible.

For adjacent outside vertices z,z', denote their heights h,h' and profiles i,j. The height change delta=h'-h is in {-1,0,1}. Let f_i(v) be the normalized distance and p_i(v) the winning portal. The difference Delta_v=delta+f_j(v)-f_i(v) lies in {-1,0,1}. If nonzero, the unique geodesic from the farther vertex to v passes through the nearer one and hence p_i(v)=p_j(v). Define the downward mask of the move i->j as the set of targets with Delta_v=-1.

For height at least two, all three neighbors are outside. Every target has exactly one neighbor one step nearer (otherwise geodesicity fails). Thus the three masks partition all ten targets. For any realized nongated state i choose an occurrence of minimum height. It is not at height one; its three moves cannot include a descent to the same state i. This gives a finite elimination rule: keep every gated state; keep a nongated state only if there are three allowed moves into still-live states, excluding a same-state descent, whose downward masks are pairwise disjoint with full union. Repetitions and arbitrary zero masks are allowed in the check, so it only relaxes the necessary conditions.

## 7. Kernel-checked profile elimination

See [PentagonProfiles80.lean](../sims/PentagonProfiles80.lean). It uses Std, finite decidable checks via by decide, and no sorry or native_decide. The three pruning passes, indexing the 32 states from zero, yield
```
initial: 0,...,31
after 1: 0,2,3,6,7,11,12,15,16,19,20,23,27,29,30,31
after 2: 0,3,6,7,11,15,20,23,27,29,30,31
after 3: 6,23,27,29,30,31.
```
The final six states are precisely the six gated states. The Lean checks verify the complete weight enumeration, all normalized distances/winners, all move tables (32^2*3 candidate transitions), the boundary weight claim, each pruning equality and the surviving-gates test. They do not purport to formalize the graph-to-profile reduction, which is the analytic argument in Sections 1–6. Induction on the three passes proves every realized state remains in the live set: if realized, a minimum-height occurrence of each nongated state supplies the necessary three moves; any target neighbor state is realized and hence still live by the induction hypothesis. Therefore every outside vertex is gated.

Finally distinct-gate sectors cannot have an edge between them. Suppose z,z' are gated at p,q respectively with heights h,k. Evaluating distances to p and q and using the Lipschitz bound along their edge gives h+d_H(p,q)-k<=1 and k+d_H(p,q)-h<=1. If p!=q, these force d_H(p,q)=1 and h=k. The two paths from z to q (through z' and through p) then have the same shortest length h+1 and different first entries into H, contradiction. Every outside-to-H edge belongs to its own gate. Every portal has an outside neighbor because G is cubic and H has degree two there. Removing any one portal disconnects its nonempty outside sector from the rest of H. This contradicts 2-connectivity.

Hence H, and therefore adjacent pentagons, are impossible in a non-Petersen cubic geodetic block of girth five. In a cubic graph shared vertices would force shared edges. This proves the theorem.

## Scope and next directions

This is an all-order theorem excluding overlapping pentagons, not a proof of the original classification or of finiteness. Remaining triangle-free possibilities have girth >=7 or girth 5 with pairwise disjoint pentagons. The existing finite census through 32 remains independent. Potential next steps: apply convex-core profiles to pairs of disjoint pentagons joined by short paths; classify distance profiles around one pentagon; generalize half-overlap obstructions for larger girth. Independent mathematical review and scoped priority search are pending.

Primary original: Etgar–Linial, arXiv:2208.06324v2, §4(2), EJC 116 (2024), DOI 10.1016/j.ejc.2023.103886. The finite search is only on portal profiles, not graph order, so its obstruction applies at arbitrary order and does not duplicate Stober–Weiß's order census.
