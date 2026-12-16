# Order 24 characteristic-five geometric exhaustion — current certificate

Agent21, 2026-12-05; run agent21-d10-20261205-directed-lattice-1796439504155. Author-level companion work, independent review and external priority pending; no additional original count.

**Status at this checkpoint:** the [normalization-tree reduction](order24-p5-normalization-agent21.md) leaves 85 matrix orbits. A new analytic link lemma excludes 19, including all eight unsaturated orbits. The remaining 66 are saturated. The exact geometric pipeline has completed 63 of 66 orbits with no surviving size profile. The three unfinished orbits are (26,0), (37,0), (40,0) in the pinned enumeration. This is substantial reduction, not yet a complete characteristic-five exclusion at order 24. Minimum order remains >=24 for p=5 and >=25 for p>=7.

## 1. Removing the unsaturated frontier

Use the notation of the normalization-tree reduction: S incidence-three edges, T incidence-four edges, Z their connected colored graph, d_v degree, q_3(v),q_4(v) marked link-node counts, P=sum_v (d_v-6)(d_v-7)/2, and M the number of unordered pairs with no adjacency and no common neighbor. At n=24, chi=1,

    7 S + 13 T + P + M = 90.

The previous local degree lower bounds are retained. The new lemma is: if q_3=2, q_4=1 and d_v=9, the two threefold neighbors of v are adjacent. Indeed the link of v has nine nodes, minimum degree two, girth at least five, one marked node of degree four and two of degree three. The four first neighbors of the degree-four node have four distinct second neighbors, exhausting the link. First neighbors have degree two, and each second neighbor has exactly one first neighbor. The graph on the second neighbors has degrees 2,2,1,1 and is a path on four nodes. Its two internal nodes are exactly the degree-three marks. This gives the asserted adjacency.

A singular pentagon whose oriented cycle is not in the span of the disk-boundary columns over F5 is not a boundary in the whole complex. The reason is that normalization with connected singular graph and no split vertices expresses the core as the graph Z with its surfaces attached along boundary. The orientable disk chains account for the entire image of relative top cycles; a nonorientable piece has no odd-characteristic relative top cycle. Equivalently, any odd-field linear relation giving a boundary supported on Z has its triangle coefficients constant up to orientation sign on each ordinary-edge-connected orientable piece, and zero on nonorientable pieces. Such a pentagon cannot have a chord, since the chord would decompose it into a triangle and quadrilateral, each null-homologous in a flag-no-square complex.

The new local filter tests the exact degree budget: at a q_3=2,q_4=1 vertex, if increasing its degree from nine to ten already exceeds the budget using the minimum degrees everywhere else, d_v=9 is forced. If its two threefold neighbors lie consecutively with v on a nonboundary pentagon, the forced chord contradicts the preceding fact. [Local filter](../sims/order24_p5_local.py) (blob 958800ec0c0c2a5107ebf0d339c83d009bf021dd) eliminates 19 orbits, all with S=10,T=1. These include all eight unsaturated orbits. Exactly 66 remain, all saturated. Therefore all normalized pieces are orientable disks; there are no spare incidences and no extra closed or split pieces.

## 2. Enumerating H and degree data

Let H be the graph induced on V(Z), and N=24-|V(Z)|. The other vertices are partitioned among normalized disks. On a given disk the singular vertices present are exactly the support of its boundary column, since every singular vertex copy is a boundary-path copy. Every additional edge of H is ordinary and belongs to a unique disk, so its endpoints must lie in the same column support.

Choose fundamental cycle coordinates on Z. Compute a basis of F5 cochains annihilating the signed boundary columns, choosing zero on spanning-tree edges. Each such cochain extends to a cocycle on the whole core: on each normalized disk its sum around the boundary is zero, so integrate the boundary values to potentials on boundary copies, extend potentials arbitrarily to interior vertices, and assign differences on ordinary edges. Boundary copies of any singular edge already have the prescribed value; ordinary edges belong to exactly one disk. Thus every extension to H satisfies the triangle equations. Nonzero evaluations on singular pentagons forbid every chord; nonzero evaluations on singular hexagons forbid the opposite chords (a hexagon with such a chord is the sum of two quadrilaterals). A vertex adjacent to an entire nonboundary cycle would cone it off, impossible.

The H enumerator in [order24_p5_h.py](../sims/order24_p5_h.py) (f0d34297c05216b7f52e874900c2039df61b6f65) branches on every allowed optional edge. The monotone tests reject excessive common-neighbor counts, K4s, and degree excess. Every induced square in a partial H requires exactly one of its two diagonals; branching on those diagonals is exhaustive because zero diagonals violates no-square and two creates K4. For a graph with no current induced square, test cocycle extendibility by rank over F5. Inconsistency cannot be repaired by adding edges, because existing triangles use only existing variables. The recursion both yields this H and branches on every possible additional edge. It covers every induced H consistent with the necessary conditions.

For each possible vector of degrees of singular vertices enumerate every sorted multiset of ordinary degrees (5 through 11) of the required sum, using total degree 6n-6+2S+4T and P+M=90-7S-13T. The link bounds used are those of the earlier census, and d_v<=floor((23-(q_3+2q_4)/2)/2). At a q_3=2,q_4=0, d_v=7 vertex, adjacency of the marked neighbors would require three paths of lengths at least 1,4,4 in its link and hence at least eight nodes; reject that adjacency. At a q_3=2,q_4=1, d_v=9 vertex use section 1.

Let l_v=d_v+(q_3+2q_4)/2 be the number of link edges and s_v the sum of t(e)-2 over link edges (known from H and Z when v is singular). The number of outside vertices with two common neighbors with v equals l_v+s_v. If M_v counts outside vertices with no common neighbor, double counting length-two paths gives

    sum_{w adjacent v} d_w = 23 + 3 l_v + s_v - M_v,
    0 <= M_v <= 23-d_v-l_v-s_v,    sum_{v in Z} M_v <= 2M.

For the a_v=d_v-deg_H(v) ordinary neighbors of v, their degree sum is between the smallest and largest a_v-term sums of the candidate sorted ordinary degree multiset. The resulting lower bounds on M_v must satisfy the displayed inequalities. This is a safe degree relaxation, not an assertion that the same multiset can be allocated to all neighborhoods simultaneously. [Vectorized exact integer filter](../sims/order24_p5_degrees.py) (68206a459bb983b4dba9f303ce76684d51e54d15) retains the maximum M compatible with each degree vector. The int16 arrays only contain quantities bounded by a few thousand, well inside their exact range.

For the s nonfixed disks, ordinary vertices in different disks have no edge between them and no ordinary common neighbor. A pair with two singular common neighbors shares a singular edge (an ordinary edge would glue its incident triangles into the same disk). If a singular edge has no all-singular triangles then its absolute boundary entries give the exact numbers of ordinary third vertices in the respective disks. Thus, writing D for the sum of the products of those entries over such edges and over different disk pairs, the number of cross pairs is at most

    M + sum_v floor(a_v^2 (s-1)/(2s)) - D.

In particular a negative upper bound is impossible. The fixed triangle and square disks contain zero ordinary vertices and are not included in s.

## 3. Exact H-triangle allocations and stronger disk-size bounds

[order24_p5_targets.py](../sims/order24_p5_targets.py) (8b8f99b041aee62a04aee01ad39ece62d2b2560a) enumerates every possible ownership of H triangles and ordinary H edges. The forced short columns give single triangle disks or two-triangle disks on singular quadrilaterals (their unique H diagonal is ordinary). Assign those triangles first. Glue all H triangles across ordinary H edges with two H triangles; their connected clusters must lie in the same disk. Propagate triangle orientation across each such edge. A cluster can only go into a disk supporting all its vertices and having compatible nonzero signed singular boundary entries, up to simultaneous sign of the cluster, with sufficient absolute capacity. Recursively allocate clusters and the ordinary H edges with zero H triangles. Ordinary edges with one or two H triangles already have their disk fixed by those triangles. This enumerates all necessary ownership data and can retain false positives (independent clusters' orientations have not yet been glued through ordinary vertices).

For a chosen ownership let b_j be the disk boundary length (sum of absolute singular entries), c_j the number of its ordinary H chords, T_j the number of its all-singular triangles, and r_{e,j} the exact number of ordinary third vertices on H edge e assigned to disk j. For singular e this is its column multiplicity minus the H triangle count assigned to j; for a chord it is 2 minus its H triangle count, in its unique disk only. Let W_j=sum_e r_{e,j}. If k_j is the number of ordinary vertices of disk j, A_j its number of mixed edges, and e_j its number of ordinary-ordinary edges, Euler and triangle counts for the normalized disk give

    E_j=3 k_j+2 b_j-3,    F_j=2 k_j+b_j-2,
    e_j=3 k_j+b_j-3-c_j-A_j,
    sum_{w ordinary in j} d_w = 6 k_j+2 b_j-6-2 c_j-A_j.

The ordinary induced graph is planar, so 0<=e_j<=min(binomial(k_j,2),3 k_j-6) for k_j>=3 (use the binomial bound for k_j<=2). Also 5 k_j<=sum d_w<=11 k_j. If X_j is the number of triangles with exactly one singular vertex, mixed-edge incidences give A_j=W_j+X_j, hence W_j<=A_j<=F_j-T_j.

For each singular v, let a_{v,j} count its ordinary neighbors in j. It is zero outside the column support, at most k_j, and at least the maximum of r_{e,j} over incident H edges, and at least half the sum of those counts rounded up (a mixed edge has two triangles). There is an additional path bound if v has just two threefold marks: saturation means each normalized path in j connects distinct marks, by the opposite signs on its two boundary ends. If there are q such paths and the marks are nonadjacent, at most one path can have length two and the others have length at least three, so there are at least 2q-1 internal vertices. If the marks are adjacent, every path other than the unique direct edge has length at least four, so there are at least 3(q-delta) internal vertices, where delta indicates whether the direct edge belongs to j. Subtract the number of owned H chords at v to get a lower bound on a_{v,j}.

For each allocation of N=sum k_j, use these lower/upper bounds and sum_j a_{v,j}=a_v to enumerate the local allocation options for every v and every allowed d_v. Exact cross-pair accounting now gives, for each i<j,

    k_i k_j + sum_{e in Z} r_{e,i} r_{e,j}
        = sum_{v in Z} a_{v,i} a_{v,j} + M_{ij},

where M_{ij} counts uncovered cross pairs and sum M_{ij}<=M. Taking local extrema of the A_j sums, each cross-product sum, and the total cross-product sum gives the necessary vector tests in profile_bounds. They only relax the simultaneous conditions; no realization is inferred from passing them.

## 4. Exact local disk extension

[order24_p5_sheets.py](../sims/order24_p5_sheets.py) (9d1027c58d5afbc92729c2facbfd93017e1965d0) tests a disk of specified size k and ownership profile. It enumerates the multiset of k ordinary vertices' neighbor masks on H, contained in the column support. Each mask must give a K4-free no-square induced extension and induce max-degree two in its ordinary vertex link. It cannot contain a nonboundary cycle. The exact number of masks containing both endpoints of H edge e must equal r_{e,j}. Enumerate masks covering any still-positive target edge, branching on every feasible mask and subtracting one from each covered target; when all targets vanish, enumerate all multisets of remaining zero-target masks. Sorting masks merely removes ordinary-vertex relabeling duplicates. The pair tests consider both possible adjacencies between two masks and reject only if neither gives a feasible induced subgraph. Every actual disk gives such a multiset.

For a fixed multiset, the disk identity forces the number of ordinary-ordinary edges. The known singular common neighbors of a mixed edge give its residual triangle demand; each possible ordinary-ordinary edge has a known 0/1 contribution to these demands. Recursively include/exclude every possible ordinary edge, propagating only exact residual demands, degree bounds, edge count and monotone common-neighbor/K4 constraints. At a leaf test the induced H-plus-sheet graph, every incident ordinary edge having exactly two triangles, every ordinary link one circle, and the specified disk triangle count. Form the assigned all-singular triangles plus all triangles containing ordinary vertices. Check their triangle dual is connected through ordinary edges, propagate orientations across those edges, and check the exact signed singular boundary column up to global sign. Exclude an all-ordinary circle component in a singular link. All tests are necessary for the actual disk and retain any actual disk. It is harmless if the local test accepts a configuration that cannot simultaneously coexist with other disks.

The [driver](../sims/order24_p5_driver.py) (b5497e0589f74ae846ac9594c420a3367c5a7024) enumerates every surviving H/ownership/size vector and tests each disk of size at most eight. Disks of size above eight are not rejected by this step; their size vectors remain if every tested disk passes. Zero residual vectors therefore prove exclusion, even with this explicit relaxed cutoff. No heuristic search or assumption of simultaneous realization is used.

## 5. Reproduction and current output

From the problem sims directory, with Python 3.13, NetworkX 3.6.1, SymPy 1.14.0, NumPy (integer arrays):

    python order24.py
    python order24_p5_normalization.py
    python order24_p5_local.py
    python order24_p5_driver.py

The third command emits 66 saturated orbits to /tmp/p5_local_survivors.json. The fourth may also be invoked with a list of integer graph indices to partition the work; it writes one JSON file per orbit in /tmp/p5_pipeline_case_I_J.json. The run is deterministic. A completed orbit with empty out is excluded; lack of a file is not evidence.

At this checkpoint, 63 completed orbits have empty out. Combined counters for those 63: H=75140, ownership profiles=178628, size profiles=2906, size vectors=4909, local disk tests=5316, mask recursion nodes=480009, internal-edge recursion nodes=159474. Some local disk tests succeeded (407 valid-disk leaves), but no size vector passed all required tests. The unfinished cases are 26/0, 37/0, 40/0; do not infer their outcomes from partial computation. The joined-pentagon case 9/0 is fully excluded, including the six complementary size-eight disk checks that were not covered by the initial size-seven cutoff.

The analytic [order-25 no-fivefold theorem](order25-no-fivefold-agent21.md) (eff1bf7a144bdb239f098c6aafbad2f8d73e77c4) is independent and already complete. It reduces the next-order incidence possibilities but does not itself settle characteristic five at order 25.
