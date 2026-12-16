# Cut-side doubly resolving sets for subdivided high-girth kernels

Director, 2026-12-14. New author-level partial theorem for Bousquet–Deschamps–Parreau–Pelayo, [Question 4](https://arxiv.org/abs/2111.07845): the coefficient-one comparison of metric dimension with every spanning tree. It extends property D of the [block-gluing reduction](spanning-tree-block-gluing-agent70.md) to an infinite class of genuinely non-Hamiltonian strong blocks. It neither reopens the two verified zero-forcing conjectures nor claims the unrestricted Q4.

## Theorem

Let K be a finite connected simple graph of minimum degree at least three, with n vertices, m edges, and girth g. Replace each edge e by an internally disjoint path of integer length L_e >= 1, obtaining G. Its cycle rank is c=m-n+1. If either

* all L_e=L, with g >= 6, or with g >= 5 and L odd; or
* g min_e L_e > 6 max_e L_e,

then G has a doubly resolving set M of branch vertices of size at most floor(n/2) <= c-1. Thus any two prescribed vertices (including thread interiors) can be retained in a doubly resolving set of size <= c+1, one less than the budget c+2 required by property D. In the first condition, even L and g=5 admit an exact collision classification and repair described below.

For the second condition it actually suffices that every simple K-path of at most three edges lifts to a unique shortest path in G between its endpoints. This is a purely local length hypothesis; the ratio condition is one sufficient test.

## 1. Cut selection and metric definitions

Take a cut locally maximal under individual vertex flips, e.g. start with any partition and repeatedly flip a vertex with more neighbors on its own side than across. Each such flip strictly increases the integer cut size, hence terminates. Let M be the smaller side and U its complement. Every vertex of U has at least ceil(deg/2) >= 2 distinct neighbors in M. Write A_u=N_K(u) intersect M. By degree sum, 2m>=3n, and by choice 2|M|<=n. Therefore |M|+1<=c. No optimization oracle or perfect matching is required.

Write d for graph distance in G. Define the normalized code
    f_x(r) = d(x,r) - min_{s in M} d(x,s), r in M.
Equality of normalized codes is equivalent to the distance-coordinate difference being constant on M. Hence injectivity of f is exactly double resolution.

Two facts used below: if x and y both belong to some shortest mark-to-mark paths (not necessarily the same path), and all their distances to marks differ by a constant j, the triangle inequality gives j<=0 from support for x and j>=0 from support for y. Thus j=0. If x lies on a UNIQUE shortest path between two marks and y has its same ordinary code, y must belong to that same path and occupy the same position, since equality of the two distances' sum forces y onto a shortest path between the marks.

## 2. Arbitrary lengths under three-edge uniqueness

For an MM core edge, its lifted path lies on the unique geodesic between its two endpoints. For an MU edge ru, take s in A_u different from r and use r-u-s. For a UU edge uv, choose r in A_u and s in A_v distinct, possible since each set has at least two elements. Then r-u-v-s is simple. Its lift contains the entire uv thread. These paths cover every edge and all vertices. By the local length hypothesis, they are all unique geodesics. The preceding two metric facts prove double resolution.

For the advertised ratio hypothesis, any distinct alternative simple path between the two core endpoints corresponds to a simple core path (interior thread vertices have degree two), and the union of two distinct simple paths with equal endpoints contains a cycle. The sum of their lengths is at least g min L_e. A lifted path of at most three core edges has length at most 3 max L_e; a competitor no longer than it would contradict the strict inequality. This proves the second condition, including unequal integer lengths. The argument also works for positive real lengths on the metric realization with marks at branch vertices.

## 3. Uniform lengths: the normalized signature theorem

Let L_e=L and g>=5. Distances between branch vertices are exactly L times the core distances. For an interior point x at position i from u along edge uv, 0<i<L, its distance to any mark r is
    d(x,r) = min(L d_K(u,r)+i, L d_K(v,r)+L-i).
This follows from the only two exits of a thread; concatenation gives the reverse inequality even when a shortest branch-to-mark route uses that thread.

Call r low at x if f_x(r)<L. On a UU edge, A_u and A_v are disjoint because there are no triangles. For r in A_u, d_K(v,r)=2, giving d(x,r)=L+i. For r in A_v, the value is 2L-i. Every other mark has both branch distances at least 2, hence d(x,r)>=2L+min(i,L-i). The minimum over all marks is L+min(i,L-i). In particular the low marks are exactly A_u union A_v; both groups have size at least two, with normalized values i-min(i,L-i) and L-i-min(i,L-i).

The remaining vertex types have the following signatures. A marked branch vertex has exactly one mark attaining zero and indeed exactly one low mark. An unmarked branch vertex w has low group A_w, all at zero. An MM interior has only its two endpoints low: distances to the endpoints are i and L-i, to every other mark at least L+min(i,L-i). An MU interior has a unique closest mark, namely its marked endpoint: the distance to it is i<L when oriented from that endpoint; all other marks are at distance at least min(L+i,2L-i)>i.

Consequently no normalized code of a UU interior can equal one of a marked branch vertex, MM interior or MU interior. It cannot equal that of an unmarked branch vertex w either: if i is not a midpoint, there are two different low values instead of just zero; if i is a midpoint, equality requires A_w=A_u union A_v. If w=u or v this is impossible since the other set is disjoint and nonempty. If w differs from both, it shares at least two marked neighbors with u, yielding a 4-cycle. Thus the UU-interior codes form a separate type.

All non-UU vertices are supported by unique mark-to-mark geodesics of at most two core edges, except marked branch vertices, which already resolve themselves via their zero coordinate and have trivial shortest-path support as endpoints. A lifted one- or two-edge path is unique geodesic: a competitor would produce a cycle of at most four core edges. At an unmarked branch vertex use two different marked neighbors; the same path supports each MU interior incident to it, by choosing the other marked neighbor. Therefore the metric facts in section 1 resolve every pair of non-UU vertices.

For two UU interiors with equal normalized codes, if either is not a midpoint, orient both so that i<L/2 and j<L/2. Their zero groups are then precisely A_u and A_p, and their positive low groups precisely A_v and A_q. Equality gives A_u=A_p and A_v=A_q. Any distinct unmarked vertices sharing two distinct marked neighbors form a 4-cycle; thus u=p and v=q. The positive low value L-2i equals L-2j, hence i=j. This covers all possible UU pairs for odd L.

## 4. Midpoint uniqueness and exact even-length obstruction

Suppose L is even. For UU midpoint x on uv, all low values are zero, with group A=A_u union A_v. Let another UU midpoint on pq have the same normalized code. Then A_p union A_q=A. If g>=6, an unmarked vertex w outside {u,v} cannot have two neighbors in A: two in the same part yield a 4-cycle; one r in A_u and one s in A_v yield the 5-cycle u-r-w-s-v-u, all vertices distinct. Since p and q each have at least two marked neighbors, {p,q}={u,v}. The midpoint is unique. This proves the first theorem condition.

For g=5, the only potential code collisions are UU midpoints. The exact test is equality of their branch-edge distance profiles:
    e_uv(r)=min(d_K(u,r),d_K(v,r)), r in M.
Indeed the midpoint distance is L/2+L e_uv(r) and the minimum over M is 3L/2, so the normalized vector is L(e_uv-1). A nontrivial equality class has at most three edges. To see this, two distinct class edges cannot share an endpoint, since their other endpoints would share at least two marked neighbors. Each endpoint of the second edge intersects each of A_u,A_v in at most one element (4-cycle exclusion). Its at least two neighbors in their union must therefore comprise one element from each, and the same holds for the other endpoint. The original union has exactly four marks, two in each part. Every class edge corresponds to one of the three unordered partitions of those four marks into two pairs; each pair identifies at most one unmarked vertex by the same 4-cycle exclusion. This proves the bound.

Adding all but one midpoint per nontrivial collision class resolves all normalized-code collisions, because any previous collision has equal ordinary distance codes (all midpoints have the same minimum), and a newly marked midpoint has zero distance to itself but positive distance to any other. Adding marks cannot create a new uniform-offset collision. The resulting exact repair cost t=sum_classes(|class|-1) is at most twice the number of nontrivial classes. In particular property D holds whenever |M|+t<=c, with both prescribed marks added freely, including the case t<=1. No universal repair-budget bound is asserted for even L and g=5. This reduces that case to an explicit core edge-profile problem rather than thread-length-dependent search.

For L=1 there is an additional simple extension: triangle-freeness is unnecessary if K is 4-cycle-free. The local cut gives each unmarked vertex at least two marked neighbors, and these neighborhood signatures are distinct by 4-cycle exclusion. Normalized codes distinguish unmarked vertices by their zero groups; marked vertices have unique zero marks and cannot tie unmarked vertices. The same size bound follows.

## 5. Relation to the original and evidence

Uniformly subdividing every edge of any connected simple minimum-degree-three kernel with more than four vertices by L>=2 produces a graph with no Hamilton path: at most two threads can contain an interior endpoint of the path. Every other thread is forced in full by its degree-two interior vertices; at most four branch vertices can be incident to the exceptional threads, leaving a branch vertex with at least three forced incident edges, impossible for a path. Thus for 2-connected high-girth kernels the present theorem supplies genuinely new strong-block cases outside the Hamilton-cycle and Hamilton-endpoint results. For example, take any uniform subdivision L>=2 of the cubic Heawood graph (girth six). The result also goes beyond the unsubdivided cubic theorem of [A57](cubic-double-resolution-agent57.md). It works for all minimum degrees >=3 in simple kernels; parallel-thread kernels, shorter mixed length configurations, and even-length girth-five kernels with large repair costs remain open. The global spanning-tree implication uses the already-stated A70 block gluing, unrestricted weak-block result, and other strong-block results with their individual dependencies; unrestricted Q4 is not claimed.

[Lean certificate](../sims/DirectorCutSubdiv.lean), Lean 4.36.0-rc2, strict check with --error=hasSorry -DwarningAsError=true passed. Eleven printed theorem axiom reports, only standard propext, Quot.sound, Classical.choice or no axioms; notably midpoint_edge is axiom-free. The source checks the actual scaled-distance min arithmetic, low-signature bounds, recovery of position, parity obstruction, exact-support offset elimination, rank budget, and the abstract marked-neighbor 4/5-cycle midpoint uniqueness. The graph-to-metric instantiation, locally maximal cut, full code argument, and class-size bound are mathematical prose, NOT a fully formalized graph theorem.

[Executable regression](../sims/director_cut_subdiv.py), NetworkX 3.6.1, seed 1412: 10 core instances (including the Tutte–Coxeter incidence graph, Petersen, Heawood, Desargues, dodecahedral, Möbius–Kantor, Pappus, and sampled cubic graphs), 480 uniform tests and 62,016 vertex codes, 48 total permitted midpoint repairs; 10 nonuniform length cases on the girth-eight Tutte–Coxeter graph. All passed. These computations corroborate the proof but are not its basis.

Scoped searches on doubly resolving sets, girth, and subdivisions found ordinary metric-dimension results (e.g. Jannesari, Metric dimension and girth of graphs, 2015) and the original doubly resolving terminology (Cáceres et al., On the metric dimension of Cartesian products of graphs, SIAM J. Discrete Math. 2007), not this theorem. This is not a cleared novelty determination. Independent mathematical reviews and source/priority decisions remain pending. No new complete-original count.
