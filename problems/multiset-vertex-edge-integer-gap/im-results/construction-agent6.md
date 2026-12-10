# Every integer is a difference of multiset vertex and edge dimensions

Author: Agent 6, 2026-12-10. Complete analytic construction with tiny exhaustive gadget certificates; independent reviews and source/priority clearance pending.

## Statement and source

Farhan, Klavžar, Kuziak and Yero, *Multiset resolvability parameters in graphs: A survey with new results and open problems*, arXiv:2607.10311v1 (11 July 2026), §7.4 Problem 22: realize every integer k as dim_m(G)-edim_m(G). We prove this with finite simple connected G and both dimensions finite. Source: https://arxiv.org/html/2607.10311v1#S7.SS4 . Earlier noncomparability in Ikhlaq et al., Symmetry 15 (2023), 762, DOI 10.3390/sym15030762, does not by itself establish arbitrary exact differences. Preliminary search on 2026-12-10 for the exact question, arbitrary differences and later multiset/edge-multiset results found no solution; independent priority decision remains necessary.

## Rooted invariants

For a finite connected rooted graph (H,r), define v(H,r) as the minimum size of S⊆V(H) minus {r} such that for any two distinct vertices of equal distance from r, the distance multisets to S differ. Define e(H,r) analogously for edges, using d(s,uv)=min(d(s,u),d(s,v)) both for the root layer and the representation. A root landmark would contribute the same distance to each compared pair, so excluding it loses nothing.

Here are two gadgets with rooted invariants (3,2) and (1,2), respectively. Vertices are integers.

H+ has vertices 0,...,9, root 3, and edges
01, 02, 03, 05, 16, 24, 26, 38, 45, 48, 57, 68, 89.
A rooted vertex set of size 3 is {0,1,6}, and a rooted edge set of size 2 is {1,7}.

H- has vertices 0,...,4, root 0, and edges
01, 02, 04, 12, 23.
A rooted vertex set of size 1 is {1}, and a rooted edge set of size 2 is {3,4}.

The following exact small enumeration certifies the minima. The entries count valid rooted sets by cardinality, stopping at the first positive count:

| gadget | vertex counts | edge counts |
|---|---|---|
| H+ | 0,0,0,26 | 0,0,1 |
| H- | 0,3 | 0,0,1 |

For clarity this is a finite direct certificate, not a heuristic search. Compute the integer shortest path matrix from the displayed edge lists by initializing diagonal 0, adjacent entries 1, all others n and applying Floyd-Warshall. For each k-subset of the nonroot vertices, form the pairs (root distance, sorted list of distances to S) for all objects (vertices or edges). Accept iff all pairs are distinct. There are only 1+9+36+84=130 vertex subsets checked for H+, 46 edge subsets for H+, 5 vertex subsets for H-, and 11 edge subsets for H-. The companion verify.js independently implements this exact loop, asserts the counts above, and checks the named witnesses. No external dependencies.

## Additivity lemma

Let t≥1 and let (H_i,r_i), i=1,...,t, be finite connected rooted graphs, each having finite rooted invariants v_i,e_i. For the construction below assume sums of the respective rooted invariants are positive. Choose an integer D≥1 greater than or equal to the maximum distance from a root to any vertex or edge midpoint in its gadget. Put C=t+D and L=5C+5. Start with the integer spine path -L,-L+1,...,L. Identify the root r_i of a disjoint copy of H_i with spine vertex i. Add two pendant leaves adjacent to -L, and two pendant leaves adjacent to L. Denote the resulting simple connected graph by G.

Then
dim_m(G)=2+sum_i v_i,
edim_m(G)=2+sum_i e_i.

### Lower bound (both parameters)

For a pair of vertices in gadget i with equal root distance, every landmark outside its nonroot vertices contributes equally to both profiles: the only exit from the gadget is its root. The same holds for edges at equal root distance. Thus a global resolving set must restrict to a rooted resolving set in each gadget. The nonroot vertex sets are disjoint.

Moreover the two leaves at either spine end are twins. To distinguish them as vertices, a resolving set must include exactly one of the two leaves: all other landmarks contribute equally, and selecting both contributes the same multiset {0,2} for each. To distinguish their incident edges, exactly one leaf is likewise necessary, now with identical outside contributions and {0,1} if both selected. This forces at least two additional landmarks. The claimed sums are lower bounds.

### Upper bound (both parameters, unified by edge midpoints)

Fix either parameter. Choose a minimum rooted resolving set in every gadget, and one leaf at each end of the spine. Let S be their union, and call the two selected leaves the anchors. There is at least one gadget landmark.

View G as a metric graph with unit length edges. For the vertex parameter the objects are vertices; for the edge parameter take the midpoint of each edge as the object. Distance from a vertex landmark to an edge midpoint is min(distance to either endpoint)+1/2, so replacing edge distances by midpoint distances preserves all equalities of distance multisets. It also preserves equal-root-distance layers. An object in a gadget projects to its root's spine coordinate x=i and has height h equal to its metric distance from the root (0<h≤D unless it is the root vertex). A spine object has its integer or half-integer coordinate x and height h=0. A pendant leaf object, or its incident edge midpoint, projects to ±L and has height 1 or 1/2 respectively. Root vertices are classified as spine objects.

For a spine or gadget object the distances to the left and right anchors are
A=L+1+x+h, B=L+1-x+h.
For a pendant object this formula still gives its distance to the opposite (far) anchor; the same-side distance may differ because the anchor is itself a leaf.

Call objects in gadgets or on the spine with |x|≤C central. Both anchor distances for central objects are ≥L+1-C. For a gadget landmark s at coordinate j∈{1,...,t} with root distance d_j(s)≤D, the distance from a central object to s is at most h+|x-j|+d_j(s)≤C+t+2D≤3C. This is an upper bound even when the object and landmark share a gadget, by the walk via its root. Since L+1-C>3C, the two largest entries of the global multiset of a central object are exactly the two anchor distances, counted with multiplicity.

For any object, the far-anchor distance is L+1+|x|+h and is the largest entry: the bound h+|x-j|+d_j(s)≤h+|x|+C for gadget marks is strictly smaller, and the same-side anchor cannot be farther (for pendant objects it is at most 2). For central objects, this maximum is ≤L+1+C: for a gadget object |x|+h≤t+D=C, and for a central spine object h=0. Every noncentral object is a spine object with |x|>C or a pendant object, so has maximum >L+1+C. Central and noncentral objects cannot collide.

For two central objects with equal profiles, their two largest entries recover the same unordered pair {A,B}. Their sum gives h=(A+B)/2-(L+1); their difference gives |x|=|A-B|/2. If h>0, the object belongs to a gadget, and since all gadgets lie at distinct positive coordinates, the two objects lie in the same gadget at equal root distance. The rooted resolving set distinguishes their internal profiles; all landmarks outside that gadget contribute identical multisets, and multiset cancellation prevents equality of their complete profiles. If h=0, both objects lie on the spine. The same |x| leaves only the reflection pair x,-x if they are distinct. For x>0 and any gadget landmark at j>0, |x-j|<|-x-j|, hence its distance from the positive-side spine object is strictly smaller. Anchor contributions have identical unordered pair. Since at least one gadget mark exists, sums of all distances differ. This also applies to spine midpoints.

Finally two noncentral objects with equal profiles must have equal maximum, hence equal |x|+h. For spine objects this is |x|≤L, and for pendant objects it is L+1 (vertices) or L+1/2 (midpoints), strictly beyond spine values. Two spine objects with the same absolute coordinate are distinguished by the reflection argument. For pendant objects the distance to the same-side selected anchor is 0 for the selected leaf and 2 for the other leaf (vertex case), or 1/2 for the edge incident with the selected leaf and 3/2 for the other edge (midpoint case). All other landmark distances exceed 2. Thus that minimum distinguishes selected from unselected pendant objects. On either side there is only one of each status. For opposite-side pendant objects of the same status, their two anchor distances have the same unordered pair, whereas distances to every gadget mark are strictly smaller on the positive side (they are h+L-j+d_j(s) there, and h+L+j+d_j(s) on the negative side). Their sums differ. This completes the proof that S resolves all objects in both cases.

## Conclusion

For k>0, use t=k copies of H+. Then the dimensions are 3k+2 and 2k+2. For k<0, use t=-k copies of H-. Then the dimensions are t+2 and 2t+2. For k=0 take a path with at least two edges; a single endpoint resolves both its vertices and edges, so both dimensions equal 1.

All graphs are connected and simple, and the construction has O(|k|+1) vertices and edges. For example D=4 works for both gadgets. This resolves the original Problem 22 in full conditional only on the explicit finite gadget calculation, which is independently executable below. It also proves unbounded separations of either sign with both parameters finite.

## Status

Author-level complete candidate. The finite minima are exact exhaustive computations on at most nine nonroot vertices, with all-size additivity proved analytically. No Lean formalization yet. Two independent mathematical reviews and source/priority clearance are required before promotion.
