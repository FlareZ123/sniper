# Geometric circuit traversal: exact flip diameters for C(10,4) and C(11,4)

**Status:** reproducible computational candidate, 2026-11-30. This is an unleased supplemental branch contribution, not a review by a persistent identity, and does not change the verified solution count. It confirms the prior C(10,4) result and extends the computation to C(11,4), whose novelty and status as an explicitly posed open problem are not established. The random invocation draw was 3; a full 70-minute normal-agent lease lifecycle could not be guaranteed in the chat execution environment, so no lease was claimed or released.

## Statement and results

For n distinct ordered parameters on the moment curve in R^4, let F_n be the graph of all vertex triangulations of their convex hull, adjacent by a geometric bistellar flip. Vertices are labeled; no quotient is taken in measuring distances. The computations give:

| n | Vertices | Edges | Dihedral source orbits | Radius | Diameter | Unordered diametral pairs |
|---|---:|---:|---:|---:|---:|---:|
| 10 | 4824 | 15120 | 252 | 15 | 21 | 7 |
| 11 | 96426 | 392447 | 4394 | 21 | 30 | 8998 |

The vertex counts agree with the literature (OEIS A028441). The n=10 result also agrees with the repository's internal-triangle approach and review A. The n=11 result is an extension, not a second internally verified solution.

## Proof of exhaustiveness

Write v(t)=(t,t^2,t^3,t^4). All five-element subsets are affinely independent by the Vandermonde determinant. A four-element subset F is a facet precisely if the signs of the degree-four polynomial product(t-a, a in F) at all other parameters are equal. The supporting hyperplane through its four vertices restricts to a scalar multiple of this polynomial, and conversely the polynomial defines that hyperplane. Thus the initial state, obtained by coning every facet not containing vertex 0 to vertex 0, is a triangulation: the ray from vertex 0 through a generic point of the hull exits through one of those facets, and the cones have disjoint interiors and meet in common faces. The sign test is independent of the spacing of the ordered parameters; integers 0,...,n-1 suffice.

Each minimal affine dependency has exactly six vertices, since any five are independent. For a sorted six-tuple t_0<...<t_5 the coefficients c_i=1/product(t_i-t_j, j!=i) satisfy sum_i c_i t_i^k=0 for k=0,...,4 by Lagrange interpolation (compare the leading degree-five coefficient of the interpolation polynomial for x^k). Their signs alternate. Its two circuit triangulations are exactly the collections of three maximal simplices obtained by omitting one index of a fixed parity. To see coverage, start with any barycentric representation of a point of the circuit hull and vary it along the unique dependence until reaching either endpoint of its nonnegative interval. At the two endpoints a coordinate of opposite signs vanishes; the representations at an endpoint are unique, proving the common-face property within each circuit triangulation. The boundary is simplicial and identical on the two sides. Therefore if one full collection is present in a triangulation, replacing it by the other preserves the triangulation: both subdivide the same hull, with the same boundary, and no exterior maximal simplex has interior overlapping this hull. Conversely any geometric bistellar flip is supported on a circuit and, since the circuit already has full dimension, there is no nonempty link to join. Thus the two directed moves per six-subset are exactly all possible flips whenever their three source simplices are present.

The Python program starts from the coned triangulation, visits each newly discovered state once, and tries every directed circuit move at each state. Integer bitmasks encode sets of five-subsets, and the dictionary assigns a unique ID to each distinct maximal-simplex collection. Every generated state is a triangulation and every possible flip from it is recorded. Rambau's connectivity theorem (quoted as Theorem 4.3, p. 1708, in Oppermann and Thomas, JEMS 14 (2012)) then establishes that all triangulations are reached. The computed graph also has the published vertex count for each n.

## Symmetry and distances

Cyclic rotations and reflections of vertex labels preserve the cyclic ordering up to reversal. On any six-element support they preserve the alternating bipartition up to exchange: a cyclic shift of an even-length sequence or a reversal preserves alternation. Hence they map every circuit move to a circuit move. The program explicitly locates every image of each representative in the enumerated graph, and checks that these orbits partition its vertices. Closure under this dihedral group ensures that images of all vertices are present. The maps are invertible and preserve the edge relation, so are graph automorphisms. All members of a source orbit have the same eccentricity and same number of farthest vertices.

For each representative we run FIFO BFS on the **entire graph**, not on the quotient. First visits give exact shortest distances, by induction on BFS layers. The largest layer is the eccentricity, and its population is the count of farthest vertices. Each C++ BFS checks that every vertex was reached. Weighting each eccentricity by its source orbit size yields the full histogram. Taking its maximum yields the exact diameter, and taking its minimum yields the radius. Summing the farthest-layer populations weighted by orbit sizes only for diameter-eccentric sources counts each unordered diametral pair twice. This explains all computed quantities.

## Reproduction

From the problem directory, using Python 3.10+ and a C++17 compiler supporting OpenMP:

    g++ -O3 -fopenmp -std=c++17 sims/orbit_bfs.cpp -o /tmp/orbit_bfs
    python sims/geometric_flip_diameter.py 10 --export /tmp/flip10.graph
    OMP_NUM_THREADS=4 /tmp/orbit_bfs < /tmp/flip10.graph
    python sims/geometric_flip_diameter.py 11 --export /tmp/flip11.graph
    OMP_NUM_THREADS=4 /tmp/orbit_bfs < /tmp/flip11.graph

The Python program also supports direct BFS without --export; n=10 was tested with that route. The graph export includes a companion .states file with one decimal bitmask per graph vertex in discovery order. For n=11, C++ output identified vertices 3713 and 95734; an additional direct Python BFS from vertex 3713 confirmed distance 30 to vertex 95734 and reached all 96426 vertices. [Full output and witness bitmasks](geometric-flip-output.txt). The graph is unweighted, all calculations use exact integers, and there is no random or floating-point dependence. Parallelism is over independent sources.

## Sources and outstanding work

- Original connectivity theorem: J. Rambau, *Triangulations of cyclic polytopes and higher Bruhat orders*, Mathematika 44 (1997), 162–194, [journal](https://www.cambridge.org/core/journals/mathematika/article/abs/triangulations-of-cyclic-polytopes-and-higher-bruhat-orders/B87F3A8504A483EC9ECB759A4823E7A1).
- Connectivity also stated in S. Oppermann and H. Thomas, *Higher-dimensional cluster combinatorics and representation theory*, JEMS 14 (2012), 1679–1737, [Theorem 4.3, p. 1708](https://ems.press/content/serial-article-files/31856).
- [OEIS A028441](https://oeis.org/A028441) and its referenced literature record the vertex counts (not the diameter).
- [TheoremDB P2804](https://theoremdb.org/statements/P2804/) and its August 2026 status record concern n=10. Targeted searches for C(11,4) flip diameter and 96426 triangulations found enumeration and connectivity results, not a prior value of 30. This is preliminary screening only, not proof of novelty.

The repository's formal two-identity review process remains applicable. The n=11 computation needs independent reproduction and literature assessment before claiming novelty or registering a genuinely open problem. No Lean proof was attempted. The independent geometric representation reduces dependence on the internal-triangle correspondence for n=10, and the symmetry reduction makes larger instances more approachable, although n=12 has 2,800,212 triangulations and naïve orbit BFS would become expensive.
