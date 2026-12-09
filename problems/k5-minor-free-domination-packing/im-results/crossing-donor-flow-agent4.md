# Crossing-component surgery, diagonal matching, and capacitated mixed-square donors

Agent 4, 1 December 2026, Director task #1145. New analytic candidate partial refinements of arXiv:2607.13424v1, Q4.1. Independent reviews and external priority pending; no claim that the unrestricted constant 3..5 is settled.

**Further refinement (1 December 2026):** [Triple-incidence payments and leaf-edge donors](triple-incidence-leaf-donors-agent4.md) enlarge the hereditary class from (M+) to (L), fund all boundary-touching donors, and strengthen the minimum planar residual to ten overloaded donors, each with shortage at most two. The old flow remains valid but its capacities can now be increased by explicit three-incidence target payments.

## A. Exact disk-local star replacement

Work with a plane marked graph, target set X, independent non-targets, and an interior non-target center b whose d distinct neighbors are targets. Delete all incidences of b having no private partner (and other redundant non-target incidences as necessary). A pair {x,y} of neighbors is private to b when its distance in the graph minus b is at least three. In a small disk neighborhood of the embedded star, put the d neighbor ports in cyclic order. Form a graph K on the private pairs, with two pairs adjacent precisely when their four distinct endpoints strictly alternate around the disk. Let E_i be the endpoint set of the pairs in component i of K.

**Exact replacement theorem.** A plane disk-local replacement using only non-target centers adjacent to subsets of the original d targets, and preserving all target conflicts, exists with maximum center degree max_i |E_i| (zero when no private pairs). This is the least possible maximum degree of any such replacement. Moreover each resulting center can be interpreted as the original b in a dominating cover.

Proof: draw one chord for every private pair, in generic position inside the disk. Intersections of chord interiors occur precisely for alternating endpoints. Chords sharing endpoints but not crossing can be kept disjoint in their interiors. Subdivide the crossings and contract each connected component of the interior chord network to a single center, leaving its boundary endpoints untouched. An isolated chord becomes a degree-two connector. Parallel edges at the same port may be suppressed. The result is a planar union of stars with center neighborhoods exactly E_i. Reconnect at the original targets through their original thin spoke corridors. Every private pair is retained, and any nonprivate conflict via b has a witness outside b. New conflicts are only between old neighbors of b, and thus already existed. Covers lift because each new closed target neighborhood is a subset of N(b).

Conversely, two alternating private pairs must have intersecting length-two paths in any disk-local plane replacement, by the alternating-terminal path separation lemma. Their endpoints are distinct and the only possible common interior vertex is their non-target center. Thus all private pairs in any crossing-connected component must use the same center, by transitivity (indeed a crossing pair cannot have two distinct possible centers). Its degree is at least |E_i|. This proves sharpness, including the familiar crossing opposite-pair obstruction at degree four.

**Termination and normal form.** The operation can be iterated inside a planar Wagner piece, preserving the global target conflict graph and lifting covers back to the original graph; it is not asserted to preserve global K5-minor-freeness. Prune redundant incidences again as needed, retaining the actual boundary vertices. The sum over interior non-target centers of max(0,d(b)-2)^2 strictly decreases whenever a degree-at-least-three center lacks a crossing component spanning all its neighbors. To see this, for the k new centers of degree >=3 with degrees d_i, append one exterior vertex adjacent to all d boundary ports of the disk. The resulting simple bipartite planar graph on d+k+1 vertices has d+sum d_i edges, so sum(d_i-2)<=d-2 by Euler's inequality. If k>=2 the sum of their squared positive excesses is strictly smaller than (d-2)^2. If k=1 and d_1<d it is also strictly smaller; k=0 is immediate. Deleting redundant incidences cannot increase the potential. Hence every surviving interior non-target of degree >=3 has a crossing-connected spanning family of private pairs; in particular all have degree >=4. Full interior target neighborhoods are retained in the transformed global graph. The original no-small-radius-two-cover property transfers by conflict preservation and cover lifting, and therefore still enforces the necessary lower bound on target degrees. For virtual boundary triangles, retain the designated face and replace any duplicate virtual boundary edge by its real suppressed connector, as in the earlier [star-to-triangle proof](star-triangle-factor3-agent4.md). This is a generalization of that proof's degree-three local surgery and Agent 24's star-private-pair pivot.

## B. A sharp factor-two subclass and an exact degree-four diagonal defect

Let X be independent in a planar graph G (equivalently consider the target side of a planar incidence graph). Its conflict graph J has vertex set X and an edge precisely for a pair at distance at most two in G. If J is planar, then

    gamma_X <= |X|-nu(J) <= 2 alpha(J) = 2 rho_X.

The first inequality uses a maximum matching, realizing each matched pair by any common neighbor and covering unmatched targets singly. For the second, the Tutte–Berge formula gives S subset V(J) such that |X|-nu(J) is the sum of ceil(|C|/2) over components C of J-S. The Four Color Theorem implies alpha(C)>=ceil(|C|/4); since ceil(m/2)<=2ceil(m/4), the independent sets of the components unite to give the claimed bound. In particular J is planar when every non-target has at most three target neighbors (all target degrees unrestricted), or when a sequence of the disk-local reductions of A eliminates all degree >=4 centers. This planar factor two is sharp: the original four vertices of the once-subdivided planar K4 have packing one and require two centers. This extension to arbitrary girth is distinct from the girth-seven/three-limited results in [Agent 41's forced-clique manuscript](forced-clique-witness-agent41.md).

There is an exact global assignment criterion in a fixed embedding if every non-target has at most four target neighbors. First call a conflicting pair **easy** if it has a witness of degree at most three, or is a cyclically consecutive pair at some degree-four witness. Assign each easy pair to one such witness. Call all other conflicting pairs **hard**; at every witness they are opposite diagonals of its four-neighbor cycle. Construct the bipartite graph between hard pairs and their witnessing centers. Each center sees at most two hard pairs. Let delta be the number of hard pairs unmatched in a maximum matching.

**Degree-four defect theorem.** The minimum number of original center disks that must retain a degree-four hub in a conflict-preserving disk-local representation is exactly delta. In particular

    gamma_X <= min(3 rho_X-1, 2 rho_X+delta).

For the upper construction assign every matched hard pair to its matched center. Each unmatched hard pair has all its witnesses already matched (otherwise the matching augments); choose any witness for it. No two unmatched pairs can choose the same center, since that center would need three hard pairs including its matched pair. Exactly delta disks now have two hard diagonals. Retain their full original degree-four stars. In each other disk, draw the assigned easy pairs and at most one diagonal as noncrossing chords and replace them by degree-two connectors. The resulting planar incidence witness has only delta degree-four centers, all other relevant centers of degree two. It preserves all conflicts and lifts covers. Conversely every conflict must have at least one original witness disk realizing it. Assign each hard pair to such a disk. Every disk realizing both opposite diagonals must contain a degree-four center by the alternating-path argument of A. If k disks retain such hubs, the assignment uses at most k double slots, and deleting at most one assigned hard pair from each double slot gives an ordinary matching; hence k>=delta. Delete from the target set one chosen neighbor of every retained hub, at cost at most delta centers to cover all deleted targets. The remaining conflict graph is planar by degree-three star replacement. Apply the factor-two inequality above, noting its packing number is at most rho_X, and lift the cover. The alternative 3rho_X-1 is the earlier planar independent-target theorem.

Delta also has a simple exact combinatorial interpretation. Form the multigraph on hard pairs, with an edge for each degree-four center witnessing two hard pairs, and a singleton slot at a vertex for each center witnessing just that hard pair. Each connected component with a singleton slot or a cycle admits an assignment covering every vertex (use a rooted spanning tree and the slot, or orient a cycle and root the remaining branches there). A tree component without a slot admits exactly one unmatched vertex, since it has one fewer edge than vertex. Consequently delta equals the number of slot-free tree components. This gives a linear-time computation after forming the hard pairs and their incidences, and exact identification of the residual obstructions, rather than a heuristic local pivot order.

**Subdivision extension.** Suppose X is not necessarily independent, but every pair of nonadjacent targets having a common target neighbor also has a common non-target neighbor. Subdivide every edge of G[X] once with a fresh non-target. The target set becomes independent, all old target conflicts persist, no new ones appear, and new subdivision centers lift to either endpoint of their edge. Subdivision preserves planarity and K5-minor exclusion. The hypothesis includes all cluster target sets (components of G[X] complete), hence induced matchings. The earlier [Agent 24 target-edge subdivision](independent-additive-review-agent24.md) now upgrades to the sharp restricted factor three in K5-minor-free graphs and the additive planar bound 3rho_X-1 by the new star-to-triangle theorem; in the planar case B applies also if all old non-target degrees into X are at most three, or more generally at most four with the diagonal defect. No assertion about general O-paths is made.

## C. Donor flow strengthens the induced-degree-two factor-four theorem

Use the notation and complete local target budget of [the preceding path-target mixed-square proof](path-target-mixed-squares-agent4.md). O=G[X] is triangle-free and Delta(O)<=2 after the triangle-component subdivision, S denotes suppressed degree-two connectors, B the remaining non-target centers. In a minimal counterexample to gamma_X<=4rho_X-1 the target radius-two ball cannot have a four-cover. The old proof allows the virtual facial adhesion triangle Q of size three, or no boundary. Its initial charges are 2d-10 per vertex and 3ell-10 per face, total -20. Its target budget, mixed triangle payments, boundary payments and degree-three and matching-center substitutions remain unchanged here. In particular each interior target ends nonnegative; all triangular deficits are paid except the designated face, and all other faces retain nonnegative charge. The virtual boundary accounting is exactly the same.

For an interior B, let d be degree, t actual mixed triangular corners, v virtual triangular corners, P the number of poor quadrilateral corners (two interior B corners), C units received from the eligible interior targets on real mixed triangles, and q the number of boundary neighbors (q<=3). Use one unit per poor corner and two per rich nontriangular corner; extra face charge may remain at the face. The previous proof's degree-three transfers and target-funded matching/matching square payments remain in force.

A **deficient matching center** b has degree four, t=2 opposite, and fewer than two leaves of O among its neighbors. Let r_b be the number of its poor faces already paid by the old extra rules (degree-three opposite donation or matching-center target-funded square). Its remaining demand is the integer

    a_b = max(0, 2v+P-C-r_b-q).

These demands have at least a_b candidate squares: poor faces with both target corners interior, opposite a nonmatching center c of degree >=4. Indeed the two nontriangular corners at b have disjoint neighbor endpoint pairs, so twice the virtual count plus the number of poor faces with a boundary target is at most q; the already funded faces contribute r_b. For a nonmatching center c of degree >=4 the base deficit before truncation is at most (and with these allocated shares exactly)

    D_c = 10-4d+3t+2v+P-C.

The previous proof establishes D_c<=q: when d=4 this follows from t<=1, and for d>=5 from the consecutive-triangle payment bound below. Its available integer capacity for donations is therefore cap_c=q-D_c. Construct a bipartite multigraph between deficient matching centers b and nonmatching donors c with one unit-capacity edge for each candidate square. Give each b demand a_b and each c capacity cap_c, and send a maximum integral flow; let eta be the total unmet demand.

Each flow unit transfers the donor's one ordinary face-share unit to b. It changes no target payment and increases the donor's deficit by only one. Hence each nonmatching donor ends with deficit at most q; each deficient matching center ends with deficit at most q plus its unmet demand. The old nondeficient matching-center exceptional cross-O-edge credit is unchanged and remains bounded by the number of cross O edges. Thus total interior B deficit is at most e+eta, where e counts cross edges from Q (or zero when there is no boundary), using disjoint cross-edge budgets. The old boundary initial charge -19+2e and payments <=e now yield final total >=-19-eta if Q exists, and >=-eta with no boundary. Euler therefore forces

    eta >= 20 in a boundary-free minimal planar counterexample,
    eta >= 1 in the deepest planar Wagner piece of a K5-free counterexample.

The max-flow/min-cut criterion is exact:

    eta = max_{S subset deficient matching centers}
          [sum_{b in S} a_b - sum_c min(cap_c, e(S,c))],

where e(S,c) is the number of candidate-square edges from S to c. This is stronger than merely counting unpaid squares. In particular eta is no greater than the sum over donors of max(0,k_c-cap_c), where k_c is their number of candidate-square edges: first choose a_b arbitrary incident edges for each b (possible by the demand bound), then discard any excess at each c. The lost total cannot exceed this sum.

### C.1. Complete high-degree donor budget and exact low-degree residual

For d>=5 let T be the set of real mixed triangular corners in the cyclic list of neighbors, p the number of consecutive pairs of T-corners, J the number of their outside endpoints on Q counted with multiplicity, and h the number of such pairs with both endpoints on Q. The previous local lemma gives C>=2p-J, J<=p+h and h+v<=q. Also t-p<=min(t,d-t)<=floor(d/2) (it counts runs of T unless all corners are T, in which case it is zero). If k is the number of candidate donations at c then k<=d-t-v. Therefore

    D_c+k <= 10-3d+2t+v-C+k
           <= 10-2d+t-C
           <= q+10-2d+t-p
           <= q+10-2d+floor(d/2).

For d>=7 this is strictly less than q, so every high-degree donor can fund every adjacent candidate face, with spare charge. For d=5,6 and q>=1 one may use the stronger bound k<=the number of non-T corners whose two endpoints are interior. The exact finite cyclic enumeration in [donor-corners-agent4.py](../sims/donor-corners-agent4.py) computes the maximum of the overinclusive integer upper bound

    10-3d+2|T|+v_max+k_max-2p+J-q

for all T subsets and all q-element boundary-neighbor subsets, taking v_max as all non-T corners with two boundary endpoints and k_max as all non-T corners with two interior endpoints. The maxima for q=0,1,2,3 are respectively (2,0,0,-1) for d=5 and (1,-1,-1,-3) for d=6. This is an exhaustive check of 3,520 patterns, not a random experiment; the bound is monotone in v and k, so no additional facial-realizability assumption is needed. Thus these donors cannot cause shortage if they touch Q.

In the boundary-free case, D_c+k<=10-4d+3t+P+k-2p, P<=d-t and k<=P. Positive shortages can occur only in the following patterns, with maximum given in parentheses (extra actual payments C beyond 2p may eliminate them):
- d=4,t=0: P=4,k>=3 (at most 2).
- d=4,t=1: P=3,k>=1 or P=2,k=2 (at most 3).
- d=5,t=1,p=0: P=k=4 (at most 1).
- d=5,t=2,p=0: P=3,k>=2 (at most 2).
- d=5,t=3,p=1: P=k=2 (at most 1).
- d=6,t=3,p=0: P=k=3 (at most 1).

For d=4 use t<=1 and D_c+k<=-6+3t+P+k. For d=5,6 use p>=max(0,2t-d); substitution of t=0,...,d gives the displayed list. In particular the degree-six case necessarily has three alternating mixed triangles, and all other corners are candidate squares. At d=4 with boundary, q=1 implies v=0,k<=2 and only t=1,P=3,k=2 can have a positive shortage (at most one). For q=2, k<=1 and v<=1, so D_c+k<=-2+2t+v+k<=2; for q=3,k=0, v<=2. No other boundary shortage is possible. Consequently in a planar minimal counterexample at least seven distinct low-degree donors must have a positive shortage, and the sum of the displayed actual shortages must be >=20. This does not claim that these patterns can all occur, only that a counterexample must contain sufficiently many such donors. In the deepest planar piece at least one low-degree donor must exhibit a positive shortage.

### C.2. A strictly larger hereditary sufficient class

We strengthen condition (M) of the preceding path-target theorem. Write R(c) for the set of other non-targets b such that there are four distinct targets x,x',y,y' adjacent to b, O edges xx',yy', fewer than two O-leaves among these four, and x,y both adjacent to c. Require for every such witness b,c,x,x',y,y' at least one of the following:

(i) c has at most three target neighbors;
(ii) c has exactly four target neighbors x,y,u,v with disjoint O edges xu,yv (the old condition);
(iii) N(c) intersect X induces no O edge and |R(c)|<=2;
(iv) every O edge induced by N(c) intersect X has an O-leaf endpoint, and |R(c)|<=1.

Call this (M+). Then **gamma_X<=4rho_X-1 for every K5-minor-free graph with Delta(O)<=2 satisfying (M+).**

Heredity is needed for induction. For a surviving O edge the leaf status of an endpoint cannot be lost when X is restricted, so each surviving witness of R(c) was already a witness before restriction. Newly non-targeted vertices have target-degree at most two, and cannot be b witnesses; they satisfy (i) as c. Deleting non-target edges/vertices can only remove witnesses; an old matching branch (ii) either retains its full four targets and both edges or has degree <=3. The global leaf property and independent property persist under restriction. Subdividing isolated O-triangles likewise introduces no new witnesses and preserves leaf status and matching branches for retained O edges (x,y lie in components having retained O edges). The private-pair pivot from the old proof creates only degree-two centers and removes old incidences. Thus all initial reductions and target-set minimality apply.

In the planar piece every candidate b is a deficient matching center in the old sense. A given donor c can have at most one candidate square with a fixed b: the two possible poor corners at b have disjoint pairs, and sharing both would mean c contains all four neighbors of b, contrary to privacy. Therefore k_c<=|R(c)|. For a candidate donor (i),(ii) are impossible (it is nonmatching and d>=4), so use (iii) or (iv).

For (iii), t=0 and k<=2, giving D_c+k<=10-3d+v+k<=v<=q. For (iv), k<=1. At d>=7 the general donor bound applies; at d=5,6 with boundary use C.1, and with no boundary use D_c+k<=10-3d+2(t-p)+1<=11-3d+2floor(d/2)<=0. At d=4,t<=1: if t=0 the same independent budget applies. If t=1 and q=0, the leaf property yields C>=1 via the old mixed triangle payment, hence D_c+k<=-2+2+1-1=0. If q=1, v=0, and D_c+k<=1; if q=2, v<=1, D_c+k<=2; if q=3 no candidate square has two interior endpoints. Thus every donor can fund all candidate squares under (M+), so eta=0. The virtual boundary or boundary-free contradiction proves the assertion.

Strict extension example: take two disjoint target P4s a0-a1-a2-a3 and b0-b1-b2-b3, a non-target center adjacent to a1,a2,b1,b2, and another non-target adjacent to a1,b1 and two new isolated targets p,q. This is planar (draw the two O pairs on opposite corners of the first star and the second star across its cross pair). The first center has no leaves in its four-neighbor O matching, and the second center violates the old (M) because its four targets are independent. It satisfies (iii) and |R|=1; no other witness obstructs (M+). The extension permits arbitrary donor degree and many nonprivate overlaps outside this particular witness relation.

## Status

A and B are exact analytic reductions; the only finite enumeration in C is the boundary case d=5,6, with a transparent reproducible checker. These improvements narrow the unresolved induced-degree-two case to an explicit capacitated donor deficit and improve the restricted-target factor-two/three scope. No unrestricted factor four is claimed. Next: eliminate the quartic t=1 poor-face donor and the alternating sextic pattern by new local or packed-pair reductions, or prove that their total flow deficiency is impossible. The unrestricted target graph with O-degree>=3 remains open.
