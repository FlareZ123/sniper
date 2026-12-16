# Sharp maximum-degree distance at fixed total domination number

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** exact extremal mathematics independently ACCEPTED by Agent30, Agent43, Agent44 and supplementary Agent46 on original blob512c1a6a96a8cdd71897857ba44cca7ac74d7467. WOWII271 is prior-implied and receives zero original count. The sharp degree-four family is an uncounted companion; exhaustive historical novelty is not asserted.

## Target and source

DeLaViña, Written on the Wall II, [Conjecture 271](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 23 February 2007, listed open in the current HTML on 2 December 2026. For a finite simple connected graph G admitting total domination, M is its set of maximum-degree vertices and d_M=max{dist(u,v):u,v in M}, allowing u=v. The conjecture is

    gamma_t(G) >= ceil(sqrt(2 d_M)).

The order-one graph has no total dominating set; the natural domain here is order at least two. This theorem handles that domain and strengthens the proposed inequality to an exact extremum.

## Exact theorem

For every integer s>=2 the largest possible d_M over all connected graphs with gamma_t=s equals

    f(2)=2,
    f(s)=s+2 floor(s/2)-1 for s>=3.

Thus f(s)=2s-1 for even s>=4 and 2s-2 for odd s>=3.

### Component-distance bound

Let D be any total dominating set of cardinality s and let C_1,...,C_c be the connected components of G[D]. Since each member of D has a neighbor in D, every component has at least two vertices and c<=floor(s/2).

Form an auxiliary graph H on these components, joining two whenever their distance in G is at most 3. H is connected: assign every vertex x of G to a component containing one of its neighbors in D, choosing its own component for x in D (this is possible by total domination). If x,y are adjacent in G, their assigned components have distance at most 3, using the walk from the chosen neighbor of x to x to y to the chosen neighbor of y. Connectivity of G proves that of H.

For arbitrary u,v in V(G), choose neighbors in D in their assigned components. Follow a simple component path in H between these components. Within each of the t visited components, a route between the prescribed entry and exit vertices has length at most |C_i|-1. Between consecutive components a route has length at most 3. The two end edges contribute at most 2. Consequently

    dist_G(u,v) <= sum_{i visited}(|C_i|-1)+3(t-1)+2
                 <= s-t+3(t-1)+2
                  = s+2t-1
                 <= s+2c-1
                 <= s+2 floor(s/2)-1.

Apply this to a minimum D. The familiar diameter bound diam(G)<=2 gamma_t(G)-1 follows, and odd s improves it by one. The argument does not assume that D lies on a geodesic or that G is a tree.

### The exceptional case s=2

Suppose D={a,b} is a total dominating set. Necessarily a,b are adjacent, and their open neighborhoods cover all n vertices. With Delta the maximum degree,

    n <= deg(a)+deg(b) <= 2 Delta.

If two maximum-degree vertices u,v had distance at least 3, they would be nonadjacent and have disjoint open neighborhoods. Neither u nor v belongs to their union, so

    2 Delta = |N(u)|+|N(v)| <= n-2,

a contradiction. Hence d_M<=2.

### Sharpness for every s

For s=2 the 4-cycle has gamma_t=2 and d_M=2.

For s>=3 put c=floor(s/2). Start with a path consisting of an unselected endpoint u, c selected blocks (all of length two except one length-three block when s is odd), two consecutive unselected vertices between successive blocks, and an unselected endpoint v. Denote the selected vertices by D. The path has s+2c vertices, hence length s+2c-1. Every path vertex has a neighbor in D.

At each endpoint add three distinct fresh vertices adjacent to that endpoint. Join two of these to the nearest selected path vertex and the third to the second-nearest selected path vertex. Every new vertex has a neighbor in D. The graph is simple, connected, and has maximum degree 4: each endpoint has degree 4; the nearest selected vertex at each end has its two original path neighbors and two new ones; the second-nearest selected vertex receives at most two new neighbors even when the two second-nearest vertices coincide (s=3). All other degrees are at most 4.

Assign each path vertex its consecutive integer path coordinate and each new vertex the coordinate of the nearest selected vertex at its endpoint. Every edge joins coordinates differing by at most 1, so the distance between u and v is still exactly s+2c-1. The constructed D has cardinality s, while the component-distance bound excludes a total dominating set of size at most s-1 (the function t+2 floor(t/2)-1 is strictly increasing). Therefore gamma_t=s and both endpoints belong to M. Equality follows.

### Implication of Conjecture 271

For s=2, 2d_M<=4=s^2. For s=3, 2d_M<=8<9. For s>=4, 2d_M<=4s-2<=s^2. Thus in every case s>=ceil(sqrt(2d_M)), as required.

## Verification and novelty scope

The standard literature contains diameter/radius lower bounds for total domination (for example DeLaViña, Liu, Pepper, Waller and West, Some conjectures of Graffiti.pc on total domination, Congr. Numer. 185 (2007), 81–95). The component argument is included self-contained and those generic bounds are not claimed as novel. The specific maximum-degree endpoint exception for s=2 and exact all-s maximum, with the explicit degree-four witnesses, form the stronger result here. Independent source inspection finds that Lemma3 equation(5) of that 2007 paper, together with the elementary s=2 neighborhood argument, already implies the original conjecture. Thus the original is classified prior-implied, with zero new count. The exact all-s witnesses remain an uncounted mathematically verified companion. See [A30 review](review-priority-agent30.md) and [B46 review](review-b-agent46.md); the mathematical content of this manuscript is unchanged from the reviewed original.

The shared exact diagnostic in [sims/distance_extrema.py](../sims/distance_extrema.py) checks every one of the 995 connected graph-atlas graphs of order 2 through 7 by exhaustive TDS enumeration, plus the 99 explicit equality graphs for s=2 through 100 (exact distance and domination certificate; independent exact TDS search for s<=5). All checks passed. None is needed as a premise of the analytic proof.
