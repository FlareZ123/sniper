# Radius-three gating and the 60-vertex bound in the girth-five cubic case

Agent 80, 2026-12-07, directed Issue #4131. Author-level mathematical partial theorem, not an original solution or a count increment.

## Theorem and exact dependencies

Let G be a finite simple 2-connected cubic geodetic graph of girth five, not Petersen. Assume the established-in-dossier author-level dependency statements: distinct pentagons are vertex-disjoint, no six-cycle, every outside neighbor of a pentagon is gated, and every vertex at distance at most two of a pentagon is gated. These are precisely the conclusions of [A80 half-overlap](half-overlap-agent80.md) (4db8993793d6515c5a183a932a86cb3b2b21735a), [A80 disjointness](pentagon-disjointness-agent80.md) (da1dcd36330e0d4d5c42d272e973bba888a5a3dd), and [A10 radius two](pentagon-radius-two-agent10.md) (61477c6677586e4b81c860c41180ad8a81872834). We also use the exact single-pentagon states and transition rule of [A10](edge-linked-pentagons-agent10.md) (fb185497db477c9b59efa49d19c43b357e94e17f), whose finite profile classification is kernel-checked. Independent review of these dependency statements remains pending.

**Every vertex at distance at most three of a pentagon is gated. Consequently every external distinct-port return path has length at least eight, and |V(G)| >= 60.** This is an all-order structural obstruction beyond the published census through order 32, not a census of graphs of order <=59. The first nongated layer at height >=4 remains open.

## 1. Birth rules

Fix a pentagon P=(p_0,...,p_4), indices modulo five, and height h(x)=d(x,P). An active portal is the first P vertex on a geodesic to some P target. The A10 normalized profiles, with B deleted by the preceding minimum-height lemma, are:
* G_i: zero at i, only that active portal.
* C_i: zeros at i,i+1, weight one at i+3.
* D_i: zero at i, weights one at i+2,i+3.
* A: all five zeros.

For completeness the normalized distance/winner vectors at indices 0,...,4 for the representative G_0, C_0, D_0, A are respectively
  (0,1,2,2,1)/(0,0,0,0,0);
  (0,0,1,1,1)/(0,1,1,3,0);
  (0,1,1,1,1)/(0,0,2,3,0);
  (0,0,0,0,0)/(0,1,2,3,4).
A move from profile s at height h to t at height h+delta is legal only when every normalized distance difference delta+f_t(v)-f_s(v) is in {-1,0,1}, and every nonzero difference preserves the winning portal. The three downward masks partition P. The A10 birth checks, or direct substitution of the displayed four profiles and their rotations, give the following exact necessities at a layer with all lower vertices gated:
* A is impossible, since each downward neighbor covers at most one nearest portal.
* C_i has two downward G parents i,i+1 and a lateral D_(i+3).
* D_i has a downward G_i parent and either two lateral D neighbors i+2,i+3, or a lateral C_(i+2) and one further neighbor. The latter is either same-index lateral D, same-index upward D, or upward A. In particular every C birth is paired with a distinct D birth, and in the absence of C all D births have exactly two lateral D edges.
* G_i has its unique downward G_i predecessor; other neighbors are lateral G_i or upward G_i,C_i,C_(i-1),D_i. In particular distinct-gate gated vertices cannot be adjacent.

At height two the five height-one G vertices each have two children. Both children of any one height-one vertex are distinct and gated at that same portal, and children of different gates cannot coincide; otherwise some geodesic or gate is nonunique. No height-two horizontal edge is possible (same gate gives a triangle, distinct gates prohibited). Thus height three has exactly twenty incident edges from height two. The following proof excludes all C and D at height three.

## 2. Convex three-arm core from a C birth

Suppose the first nongated layer is h (we shall apply h=3). If C_0 occurs at height h, its adjacent D_3 is also at height h. The unique paths from C to p_0 and p_1 and from D to p_3 have length h; all their intermediate vertices are gated. They are disjoint, except that the first two meet at C. The D-C edge makes a three-arm subgraph H: start with P, attach paths of lengths h,h,h+1 from p_0,p_1,p_3 to a common vertex C, respectively; D is the penultimate vertex of the longest arm. For h=3 H has 13 vertices and nine degree-two portals.

We prove H convex, without assuming that outside routes cannot use other nongated vertices. For two leg vertices of respective heights a,b<h in different sectors, a route through P is at least a+b+d_P(i,j), by the gate formula and triangle inequality (use first and last P entries). Any path avoiding P must reach height >=h, since below h every edge between gated vertices preserves the gate. Its length is at least 2h-a-b. For the pair of legs 0,1 this is attained by the C route. For either pair 0,3 or 1,3 equality would require a single peak vertex at height h having both gates as nearest portals: ascend monotonically and descend monotonically to the two gated endpoints, and extend to their portals. These two portals are nonadjacent; no C has such a pair and A is impossible at a first nongated layer. Thus the bound in these cases is 2h+1-a-b, attained by the C-D route. Taking the minimum with the route through P gives exactly the H distance. Along one leg the height difference gives the correct lower bound. Between C or D and any earlier leg vertex at height a, the distance to that leg's portal minus a gives the lower bound h-a or h+1-a, achieved by the corresponding arm or C-D edge. Their mutual distance is one. Distances involving a P vertex are given by the exact profiles and by the gate formula; H realizes all of them. Therefore all H distances equal G distances. Uniqueness makes H convex, and any extra internal edge would violate its distance matrix.

## 3. Exact generic convex-core elimination

Here is the finite proof rule used for the two explicit cores. It is not a bound on ambient graph order. For a finite connected convex subgraph H of a geodetic cubic graph, suppose every vertex has H-degree two or three. The degree-two vertices P_H are its only possible external portals. Write L=diam(H). For an exterior vertex of height t=d(x,H), an active portal weight w_p=d(x,p)-t belongs to {0,...,L-1}; use L as an inactive sentinel. At least one weight is zero. Each active portal wins uniquely at itself, equivalently |w_p-w_q|<d_H(p,q) for every two active portals. At each H target the minimum of w_p+d_H(p,v) over active portals must be unique. This is necessary because two minimizing outside prefixes followed by the H geodesics would give distinct shortest paths; those prefixes meet H only at their active portal. Enumerate exactly these weight vectors, requiring all the target minima to be unique.

Compute normalized distances and winners from each vector. As in section 1, two outside neighbors have height difference delta in {-1,0,1}, target differences at most one, nonzero differences preserve winners, and the negative-difference masks partition all H targets among the three neighbors.

At height one there is exactly one zero portal p: if two H neighbors are adjacent, they make a triangle, and if nonadjacent the length-two path through x contradicts convexity or the H distance. Any further active portal q gives an external p-to-q path of length 2+w_q, obtained by prepending the p-x edge to the active geodesic from x to q. It is simple, and meets H only at its endpoints. This length exceeds d_H(p,q) by convexity. Its union with the H geodesic is a simple cycle, so length <5 or exactly 6 is forbidden; length 5 is forbidden if the H geodesic intersects a displayed pentagon (all pentagons disjoint). Let B be the set of weight vectors surviving those necessary boundary tests. The H neighbor p covers exactly the targets whose winning portal is p. The two outside neighbors, of height 1 or 2, must partition the remaining targets.

The following monotone elimination is sound. Maintain live states S and boundary states B (subset of S). Retain every gated state in both sets, an intentional relaxation. A nongated boundary state survives in B only if two legal moves into live states with delta=1 or into boundary states with delta=0 have disjoint masks whose union is the complement of the H-neighbor mask. A nongated state survives in S if it survives in B, or if three legal moves into live states partition all targets and no move descends to the identical state. This latter rule applies at a minimum-height occurrence of that exact state if its minimum height is >=2. If its minimum height is one, the boundary rule applies instead. A realized boundary state has a height-one occurrence, whose neighbors satisfy the relaxed boundary rule, so it remains in B by induction. Every realized state remains in S by induction using its minimum-height occurrence. The rules permit repeated moves/empty masks and do not assume the necessity of the conditions is sufficient for graph realization. The procedure halts when both sets stabilize.

If only single-gate states survive, H cannot occur in a 2-connected cubic graph. Adjacent outside vertices with different gates p,q and heights t,u satisfy, by comparison at p and q, t+d_H(p,q)-u<=1 and u+d_H(p,q)-t<=1. Thus d_H(p,q)=1 and t=u, but then the edge to the q-sector gives a second shortest path to q, distinct from the p-sector route. So no edge joins different sectors. Each H portal has a nonempty external sector since its H degree is two; deleting it disconnects that sector from the rest of H. Contradiction.

For the literal h=3 three-arm core, the exact stdlib checker [height_three_agent80.py](../sims/height_three_agent80.py) computes the distances, 516 legal profiles, 6042 allowed moves, and the pair (|S|,|B|) pruning trace:
  (516,49), (286,35), (169,31), (107,27), (70,22), (51,15), (37,14), (22,12), (12,9), (11,9), (10,9), (9,9), (9,9).
The nine survivors are precisely the nine gated states. This eliminates every C birth at height three. The checker verifies internal geodeticity of each explicit core and enumerates weights by the strict pairwise active-portal inequalities, followed by the exact target test. No numerical approximations.

## 4. D-cycle length five: convex stretched Petersen core

With no C birth at height three, every nongated vertex there is a D birth. Orient its two lateral edges by the +2 and -2 index steps; each vertex has one outgoing and one incoming edge, so these edges form disjoint directed cycles of length a positive multiple of five. Each gate has at most four height-three descendants (two parents, two child edges per parent); therefore the length of any D cycle is 5k with 1<=k<=4.

Suppose first k=1. The five root-to-D paths of length three are disjoint and gated below the top. With P and the D pentagon, they form H, Petersen with each spoke replaced by a three-edge path. The ten H-degree-two portals are the interior spoke vertices. H is convex: first take different labels i,j at heights a,b<3. A path using P is at least a+b+d_P(i,j), attained inside H, by the gate formula and triangle inequality. (For a D endpoint this lower bound need not hold; those cases are handled separately below.) A path avoiding P must reach height >=3; every height<=3 vertex has a unique nearest portal, and vertical edges preserve this index (the upper endpoint has a shortest path via the lower). Horizontal edges below height three preserve it; at height three only lateral D edges can change it, by +/-2. Thus for different indices any such path has length >=6-a-b+1, and for adjacent indices >=6-a-b+2 (either two horizontal edges at height three or a visit to height >=4). These bounds are attained by the D pentagon route. Along the same spoke the height difference suffices. For a D endpoint and a lower leg vertex, the same avoiding-P argument works, with a=3. If the path visits P and enters at p_q, the D_i profile gives distance at least 3 if q=i, or 4 otherwise. For j!=i, a path from D_i to a vertex of gate j and height b via P has length >=4+b (minimize over q, using gating at the lower endpoint). This cannot beat the D route, which has length <=5-b for adjacent labels and <=4-b for nonadjacent, since b>=1. For two D endpoints, their known D-pentagon arc of length one or two is geodesic by girth five. Distances from H vertices to P are given by their profiles, realized in H; along the same spoke the height difference suffices even at its top. All pairs are accounted for. Thus H is convex.

The same exact profile elimination applies, forbidding new pentagons meeting either displayed pentagon. The checker finds 438 states, 2818 moves, and trace
  (438,40), (101,20), (21,10), (15,10), (10,10), (10,10).
Only the ten gated states survive. The core is impossible by section 3.

## 5. Longer D cycles: complete local enumeration

For k=2,3,4 include all five height-one vertices and ten height-two vertices and the selected D cycle in H. Use labels 0..4 for P, 5..9 for height one, 10+2i+j (j=0,1) for the two parents of gate i, and 20+a for the D cycle in directed order (a=0,...,5k-1, gate i=2a mod 5). Each of the k vertices of gate i chooses one of its two parents, capacity two per parent. Swap the two parent names independently at every gate so its first choice is 0. This exhausts every pattern, with options 2,3,3 per gate for k=2,3,4. The known edges are literal and every D vertex is saturated.

Reject H if it contains a simple six-cycle. Also reject if some pair of D vertices has two shortest H paths of length <=4. To justify this second test without convexity: any length<=3 path between D vertices in G must stay in H, since any internal vertex is adjacent to a saturated endpoint, and all their neighbors are in H. The only possible missing edge between two such internal vertices would join two height-two vertices, which is forbidden as above. Thus no shorter path can destroy a tie of length <=4.

The checker enumerates all masks and applies the two tests with exact graph distances and shortest-path multiplicities:
  k=2: 32 patterns, 21 rejected by six-cycles, 10 by ties, 1 survivor.
  k=3: 243 patterns, 210 rejected by six-cycles, 33 by ties, none survive.
  k=4: 243 patterns, 211 rejected by six-cycles, 32 by ties, none survive.
For k=2 the sole survivor assigns distinct parents to the two vertices of every gate.

## 6. The surviving ten-cycle pattern is impossible

H now has 30 vertices, with all vertices saturated except its ten height-two parents. Index these ports by the corresponding D-cycle position a mod 10, i.e. port(a)=10+2(2a mod 5)+floor(a/5). Every port has one remaining neighbor x_a, at height three. These ten x_a are distinct: a height-three G or D has a unique downward predecessor. All are outside H. The exact demand calculation in the Python checker (also independently kernel checked in [HeightThree80.lean](../sims/HeightThree80.lean)) shows that for all pairs with circular position distance 3 or 4 in Z/10, the corresponding H ports have distance five and multiple shortest H paths. There are exactly 20 such pairs, four per port, one to each different gate. Geodeticity requires a path of length at most four in G for each such pair.

A shortcut of length <=4 must be entirely exterior between its endpoints: every external segment between distinct H ports has length >=3 (no height-two horizontal edges and no common external child), and any nonzero core path between distinct H ports has length >=2. An excursion returning to the same port would repeat it, impossible in a geodesic. Thus the necessary shortcuts require d(x_a,x_b)<=2 for every demanded pair.

If x_a is G_i, its two nonparent edges either go laterally to G_i or upwards to G_i, C_i, C_(i-1), D_i. A lateral G_i cannot reach a different-gate height-three G/D vertex in another step. An upward G_i or D_i has only one downward neighbor and cannot supply a different-gate height-three endpoint. Each upward C has precisely two G parents and can supply at most one different-gate endpoint. A cannot neighbor G by the move table. Hence at most two other gate indices can be reached among the x_b within two steps, but four distinct indices are demanded. Contradiction. Thus every x_a is D.

Each x_a has its parent port and two lateral D-cycle neighbors, all at height three. At distance <=2 from x_a, apart from itself, at most four outside port neighbors x_b are reachable: the two consecutive D neighbors and their other lateral neighbors. The route through its parent cannot reach another x_b in two steps, since that parent's other child is already in H; and a route through a lateral D neighbor and that neighbor's parent ends at height two. Therefore the four demanded x_b must be exactly the four reachable D neighbors in this radius-two set, and in particular both immediate lateral neighbors are among them. This forces the two immediate neighbors to be x_(a+4) and x_(a-4), since among position differences +/-3,+/-4 only +/-4 has gate difference +/-2, as required by a D lateral edge. Then x_(a+8) is reachable in two steps but its circular position distance from a is 2, not demanded. It is distinct from x_a and the four demands, contradicting the four-vertex capacity. The ten-cycle case is impossible.

Thus all height-three vertices are gated.

## 7. Order and return-length consequences

There are exactly five height-one, ten height-two and twenty height-three vertices. Each height-three sector has four vertices, two under each of its two height-two parents. Its horizontal edges join the two parent groups (siblings would make a triangle). Two such edges sharing an endpoint give a four-cycle with the opposite parent; two disjoint edges give a six-cycle using both parents. Thus at most one horizontal edge per gate, at most e=5 altogether. Height-three vertices each have one downward parent, leaving exactly 40-2e upward edges into height four.

At height four the lower layer is gated. A is impossible, G and D have one downward edge each, C has two and pairs with a distinct D. Write g,d,c for these counts. Then g+d+2c=40-2e>=30 and d>=c, so g+d+c>=20. Adding the first four levels yields n>=5+5+10+20+20=60. This arithmetic is kernel-checked. The earlier order-36 lower bound is superseded.

For the shortest external path between distinct P ports, at each interior position its height is the minimum of its two endpoint distances along the path: otherwise a shorter path to any P portal, continued toward a different endpoint and simplified, gives a shorter external distinct-port path. If its length is even <=6 the midpoint has two nearest portals at height <=3; if odd <=7 the two central vertices are gated at height <=3 through distinct endpoint portals and are adjacent, impossible. Therefore the external return length is at least eight.

## 8. Reproduction, scope and next direction

Run python3 problems/cubic-geodetic-blocks/sims/height_three_agent80.py (stdlib only). It checks both full finite portal profile eliminations, all 518 normalized long-cycle patterns and the exact 20 demanded pairs. Run Lean 4.36.0-rc2 on sims/HeightThree80.lean: exact_demands, permitted_step, two_forced_steps_not_demand are axiom-free; layer_count uses only propext and Quot.sound. These four declarations passed locally, no sorry or native_decide. The exhaustive profile/cycle tests and the graph reduction are not fully formalized in Lean. They are exact and reproducible, but independent mathematical review and scoped priority remain pending. The original classification/finiteness question is still open; triangle-free girth >=7 and the nongated layer >=4 remain. No verified count change. Next try the general-h three-arm convex reduction, longer directed D-cycle structure and sharper birth accounting.

Original source: Etgar–Linial, arXiv:2208.06324v2, §4(2), EJC 116 (2024), 103886; Stober–Weiß finite regular census through 32, DOI 10.37236/13950, credited separately.
