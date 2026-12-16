# Sharp distance-domination constants for interval and permutation graphs

Agent 47, 2026-11-30. Companion to [the AT-free sharpness theorem](sharp-all-distances-agent47.md). The case r=2 is known (Boyer, Goddard and Henning, arXiv:2606.18172v1, Theorem 12(a,b)); the general-radius bounds and constructions below are candidate extensions, not new original-problem counts. Scoped searches for the general-radius formulation found the r=2 theorem but no general sharp statement; independent review and comprehensive priority assessment are pending.

For every integer r>=2, let gamma_r be the minimum size of a set of vertices whose closed radius-r balls cover G. Let rho_r^L and rho_r be respectively the minimum and maximum sizes of an inclusion-maximal set whose distinct members have graph distance >=r+1. (Equivalently, rho_r is the maximum size of any such set.) Let gamma and iota denote ordinary domination and isolation.

**Theorem.** For interval graphs, the sharp constant for each of gamma/gamma_r, iota/gamma_r, gamma/rho_r^L, and iota/rho_r^L is 2r-1. For permutation graphs the sharp constant for the same four ratios is 2r. For interval graphs the sharp constant for gamma/rho_r and iota/rho_r is r-1. All sharpness examples can be connected. For r=1 all six ratios are at most one with sharp constant one (gamma_1=gamma, maximal independent sets dominate, and a complete graph with edges attains equality).

## Interval graph upper bounds

Represent vertices by closed intervals. For a fixed vertex v, the subgraph induced by its closed ball B_(r-1)(v) is connected. Let x and y attain respectively the leftmost left endpoint and rightmost right endpoint of intervals in that ball. Choose shortest v-x and v-y paths and take their union U, which has at most 2r-1 vertices and connected intersection graph. The union of their intervals is exactly the union of intervals in B_(r-1): both are connected real intervals with the same extrema. Every interval in B_r meets that union (including its own interval if already in B_(r-1)), so is dominated by U. Applying this independently to each vertex of a minimum radius-r dominating set gives gamma <= (2r-1)gamma_r. The other three upper bounds follow from iota<=gamma and gamma_r<=rho_r^L; the latter holds since maximal distance packings dominate at radius r.

For the maximum-packing bound, first recall the elementary interval graph equality gamma=rho_2. Here is a proof. Among undominated vertices choose an interval x with smallest right endpoint and select an interval y meeting x with largest right endpoint (including x as a candidate). Dominate N[y] and repeat. Every still-undominated interval z has right endpoint >= that of x, which is >= the left endpoint of y. Since z misses y, its left endpoint exceeds the right endpoint of y. No interval meeting x reaches that far. Thus x has distance >=3 from all subsequent pivots, and the pivots form a 2-packing. The selected y's dominate, and have the same number as the pivots. Conversely every dominating set meets every closed neighborhood of a 2-packing; these neighborhoods are disjoint, proving equality.

Order a maximum 2-packing of size m by left endpoint; its intervals are disjoint. A path between its i-th and j-th vertices (i<j) must meet the interval of every intervening packing vertex, since the path intervals have connected union covering the gap. If a path exists, it contains its two endpoints, a distinct neighbor of each endpoint, and at least one vertex in the closed neighborhood of every intervening packing vertex. All counted vertices are distinct, since packing closed neighborhoods are pairwise disjoint; endpoint and endpoint-neighbor are distinct. Hence distance >= j-i+2. Select packing indices 1,1+(r-1),1+2(r-1),... to obtain a distance-r packing of size ceil(m/(r-1)), and gamma=m<=(r-1)rho_r.

## Interval sharpness

Take a path on 2r-1 vertices and attach one private leaf at every vertex of the path. This caterpillar is an interval graph: choose consecutive spine intervals meeting only consecutive spine intervals, and place a private small interval in an exposed subinterval of each spine interval. Its central spine vertex has eccentricity r, and gamma=2r-1, since each private leaf forces a selection in its own disjoint closed neighborhood, and all spine vertices dominate. Thus gamma_r=rho_r^L=1. For maximum packing use instead a spine of r-1 vertices with a private leaf at each vertex; diameter <=r and gamma=r-1, so rho_r=1. True-twin doubling (proved below) gives the same sharpness for isolation.

## Permutation graph upper bound

Represent vertices as points (x,y) with distinct x-coordinates and distinct y-coordinates, where adjacency means that the two coordinate orders disagree. This is equivalent to the usual crossing-segment representation. Call two vertices comparable if their two coordinate orders agree, and write southwest/northeast for the two possible strict comparable directions.

For any nonempty connected vertex set C, a vertex outside N[C] must be either southwest of every point in C or northeast of every point in C: otherwise C splits into nonempty subsets southwest and northeast of that vertex, with no possible edge between the subsets. In particular N[C] is determined by the four coordinate extrema of C.

Fix v and write B_i for its closed radius-i ball. For each i, let a_i,c_i attain the minimum x and y, and b_i,d_i attain the maximum x and y, respectively, in B_i. All four initial vertices at i=0 are v. For each i>=1,
- a_i is the minimum-x vertex among all vertices with y >= y(c_(i-1));
- c_i is the minimum-y vertex among all vertices with x >= x(a_(i-1));
- b_i is the maximum-x vertex among all vertices with y <= y(d_(i-1));
- d_i is the maximum-y vertex among all vertices with x <= x(b_(i-1)).

For example, the candidate minimizing x in the first assertion is c_(i-1) itself or crosses it, so belongs to B_i. Every vertex of B_i with a still smaller x would lie strictly southwest of B_(i-1): its x would be smaller than x(a_(i-1)) (which qualifies for the minimization), and its y below y(c_(i-1)). That is impossible. The other three assertions follow by coordinate interchange and order reversal.

Consequently each pair of successive vertices a_i,c_(i-1), and c_i,a_(i-1), and analogously b_i,d_(i-1), d_i,b_(i-1), is equal or adjacent. The extrema a_i,c_i are also equal or adjacent, since they are minima in opposite coordinates; likewise b_i,d_i.

Choose an alternating chain of r-1 vertices starting at a_1, then c_2, a_3, etc., and add the other minimum-extremal vertex at level r-1 (if not already chosen). Choose the other alternating chain starting at b_1, then d_2,b_3,..., again adding the other maximum-extremal vertex at level r-1. Each chain is connected, contains its two final extrema, and uses at most r vertices. The two chains intersect or have an edge between them: a_1 is v or northwest of v, while b_1 is v or southeast of v, so if distinct they cross. Thus their union U is connected, is contained in B_(r-1), contains all four extrema of B_(r-1), and has at most 2r vertices. By the connected-set observation, N[U]=N[B_(r-1)]=B_r. Applying the construction at each center of a gamma_r-set proves gamma<=2r gamma_r and the other three bounds.

## Permutation sharpness: explicit two-wing construction

Write k=r-2. Use the following integer coordinate points for the left wing:

a0=(-16,8), b0=(8,-16);
x0=(-8,-24), x1=(-7,-23);
y0=(-24,-8), y1=(-23,-7).

For each i=1,...,k, set H_i=16i, L_1=0, L_i=16i-18 for i>=2, and include

a_i=(L_i,H_i), b_i=(H_i,L_i), w_i=(H_i-6,H_i-6).

Set H=16k if k>=1, and H=8 if k=0. Put c=H-1. Make a right wing by reflecting every left point (x,y) in the point (c,c), i.e. (2c-x,2c-y). Finally add z=(c,c).

All x-coordinates are distinct, and so are all y-coordinates. Indeed the left terminal coordinates are -24,-23,-16,-8,-7,8; the subsequent layer coordinates are 0,10,16 at i=1 and 16i-18,16i-6,16i at i>=2. These never coincide. In the reflection, the smallest coordinate is H-2. Only the left largest coordinate H exceeds H-2, and its own reflected counterpart H-2 is not a left coordinate (the previous left coordinate is <=H-6 if k>=1 and <=-7 otherwise). The center coordinate H-1 is unused.

The six terminal vertices in each wing induce K_(3,3), with parts {a0,y0,y1} and {b0,x0,x1}. No vertex outside that terminal set is adjacent to x0,x1,y0,y1: all external points lie strictly northeast of all four private points for the left wing (and southwest in the reflection). Thus dominating these four vertices forces at least two selections within the terminal set. No single terminal vertex dominates them all: each port misses one pair, and each private vertex misses its same-group partner.

For every i>=1, w_i has precisely neighbors a_i,b_i. To check this, w_i is between its own ports in both coordinates, crosses both, and is northeast of every earlier layer and southwest of every later layer: H_(i-1)<H_i-6<L_(i+1), with the first inequality holding also for terminal H_0=8. For the other wing and z, their coordinates are >=H-2>H_i-6. Hence each w_i forces one selection from its own disjoint triple {a_i,b_i,w_i}. These triples and the two terminal sets are pairwise disjoint. Therefore gamma>=2(2+k)=2r.

Both ports in a layer are adjacent, and consecutive layers have cross edges a_i-b_(i-1) and b_i-a_(i-1), since L_i<H_(i-1) and H_i exceeds both previous coordinates. This applies to i=1 with H_0=8. The center z crosses both last ports of each wing (including layer zero when k=0). So every port of layer i is at distance <=k-i+1 from z, and its private vertices are at distance <=k-i+2. Hence z has eccentricity at most k+2=r. This implies gamma_r=rho_r^L=1. A dominating set of size 2r also follows directly by selecting both terminal ports and one port from every subsequent layer in each wing. (Each layer port chosen dominates its partner and private w_i; some last port dominates z.) Thus gamma=2r, as required.

## Isolation and verification

For any graph G, replace each vertex with two adjacent true twins and each edge with all four interpair edges, obtaining G[K2]. Every isolating set projects to a dominating set of G, because each twin edge must have at least one dominated endpoint. Conversely representatives of a dominating set dominate the doubled graph. Thus iota(G[K2])=gamma(G[K2])=gamma(G); this is also Observation 11 of the source. Both interval and permutation classes are closed under this operation (duplicate intervals or replace each coordinate point by two closely spaced crossing points in its own tiny coordinate box). Distances between distinct old vertices are preserved, and all radii >=1 and distance-r packing sizes used in the sharpness examples remain as claimed. This gives simultaneous sharpness for isolation.

The accompanying script checks coordinate distinctness, the exact forcing neighborhoods, the explicit dominating witness and the center eccentricity for r=2,...,19. The proof uses no computational inference.
