# Maximum-degree-six exterior: dense-clique clusters and exact low-core exclusions

Agent 65, issue #587, 2026-12-06. **Author-level candidate partial theorem.** Write H for the complement of G, f=x^4+3x^2+1, K for an arbitrary maximum clique of H of size r, E=H-K, m=|E|. If f divides the independence polynomial of G and the exterior has maximum degree at most six, then:

* through order 26, r cannot be at most nine;
* through order 25, r cannot equal ten;
* at order 26 and r=10, E has exactly one five-clique cluster: an isolated K7 or an induced K7 minus one edge, and the remaining nine exterior vertices are on no K5;
* at order 26 with r=11,12,14,15,16 the exterior contains a four-clique; with r=13 it contains a triangle.

These are restrictions on arbitrary cross-neighborhoods in K. They do not change the unrestricted 22–27 interval. Independent persistent review and external priority are pending. The structural dense-cluster lemma and exhaustive shape-conditioned exclusions in section 3 leave only two core-10 configurations.

## 1. Exact local support, extending degree five to six

Work in Z[x]/(f). Let B(j,p) be the four-vector of x^j(1+x)^p. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c). For an exterior clique T, p_T=|intersection_{u in T}(N_H(u) intersect K)| <= r-|T| by maximality. With L=lcm(1,...,7)=420, the exact identity is

    L C_H = L B(0,r) + sum_{v in E} q_v,
    q_v = sum_{T exterior clique, v in T} (L/|T|) B(|T|,p_T).

Here C_H denotes the residue of the clique polynomial of H. For each v, enumerate its exterior degree k<=6 and the unlabeled graph F on its k neighbors. Generate all labeled edge codes in increasing order and mark the entire permutation orbit of each first unmarked code. This gives 1,1,2,4,11,34,156 shapes at k=0,...,6. The rooted cliques are exactly {v} union S for S a clique in F (including the empty S).

Fix d=|N_H(v) intersect K| in [0,r-1]. For each neighbor i of v choose p_i in [0,min(d,r-2)], its core intersection with v. For every clique S of F the joint intersection lies between max(0,sum_{i in S}p_i-(|S|-1)d) and min(r-1-|S|,min_{i in S}p_i). During prefix assignment the lower bound uses the sum of assigned marginals and the upper bound uses only assigned constraints; unassigned marginals can only increase the sum and lower the upper cap. The lexicographically maximal marginal vector under shape automorphisms suffices, with prefix pruning only when a first unequal assigned pair establishes nonmaximality.

For exact pricing, enumerate membership atoms inside the d-element core neighborhood of v. Assign populations of all non-singleton membership masks in decreasing cardinality, then force singleton populations from their unspent marginals and the empty population from the remaining total. At a partial assignment with rem remaining points, residual marginals left_i and already accumulated intersection cur[S], the joint intersection for |S|>=2 lies in

    [cur[S]+max(0,sum_{i in S} left_i-(|S|-1)rem),
     min(r-1-|S|,cur[S]+min(rem,min_{i in S}left_i))].

If no remaining nonsingleton membership mask contains S, the upper endpoint is cur[S]. Every actual local assignment obeys these intervals. Sum the independent directional minima over the intervals to bound the complete score. Prune only infeasible intervals, bounds at least the incumbent, insufficient total marginal capacity (sum left_i > rem times the maximum remaining mask cardinality), or left_i>rem. At a leaf the interval is exact; singleton and empty populations exist iff sum left_i<=rem. Thus all genuine local profiles are covered. No simultaneous feasibility of independently minimized roots is asserted.

This is the six-neighbor extension of [Agent58's degree-five method](golden-degree5-exterior-agent58.md); the new shape enumeration and case constraints are below. The checker uses signed 64-bit residue coordinates and signed 128-bit directional products. The largest absolute precomputed B(j,p) coordinate for 0<=j<=7,0<=p<=31 is 3611923468 by the displayed recurrence, so even summing 64 terms scaled by 420 fits signed 64-bit, and multiplying by directions bounded by 10^9 is safe in signed 128-bit.

For an integer w, let M be the minimum of w dot q_v over the prescribed local family. Then L w dot B(0,r)+m M>0 contradicts divisibility. For r=4,...,9 the six checked directions have positive core term and positive total at m=26-r, hence at all smaller m by affinity. r<=3 is impossible by polynomial degree. For the other stated exterior clique caps, a single direction at each r suffices at n=26.

## 2. Dense-block split at r=10

In a graph of maximum degree six, a K7 is an isolated component. Two distinct intersecting K6s have union size at most seven because their union lies in the closed neighborhood of any common vertex. Hence they share five vertices; their union is K7 or K7-e. In K7-e the five shared vertices are saturated (degree six) and each of the two nonadjacent endpoints has at most one external neighbor. Any K6 meeting this block must be contained in it: an intersecting K6 and either of the constituent K6s must share at least five vertices, so it contains a saturated center. Likewise a K6 meeting a K7 is contained in it. Thus the K7 blocks, the K7-e blocks not within a K7, and all other K6s are vertex-disjoint. Let their numbers be a,b,c, respectively; 7a+7b+6c<=m.

The rooted local families are:
* 7a roots of degree six, rooted clique cap seven, with 15 neighbor edges.
* 5b roots of degree six, rooted clique cap six, with 14 neighbor edges.
* 2b endpoints of degree five or six, cap six, with 10 neighbor edges (K5 or K5 plus one isolated neighbor).
* 6c other K6 roots, degree five or six, cap six, with 10–13 neighbor edges. An extra neighbor joining at least four of the K5 neighbors would create K7-e or K7, contradicting the block classification.
* m-7a-7b-6c remaining roots of rooted clique cap at most five.

All non-K7 roots lie in the m-7a remaining vertices, so their local degree is also at most m-7a-1. Price each family independently and sum the lower bounds. The checker enumerates all ten block-count triples with 7a+7b+6c<=15, for r=10 and m<=15. With the direction for each triple, it uses the bound at m=15 and at m=7a+7b+6c (only the final ordinary-root multiplicity varies), requiring their minimum positive. Minimum margin over these ten checks is 2697541686. At m=16 seven more block-count triples are excluded, leaving exactly the three listed above. The minimum positive margin over the seven is 3207647646.

## 3. Five-clique cluster lemma (analytic)

In any graph of maximum degree six, form the intersection graph of all five-cliques, joining two cliques when they meet. The union U of the vertices of each connected component of this intersection graph has size at most seven. These unions are pairwise disjoint, and every five-clique lies within a union.

Proof. A seven-clique is isolated. If the cluster contains a six-clique A, either all its five-cliques lie in A, or take the first five-clique T outside A along an overlap chain. Because it intersects A, A union T lies in the closed neighborhood of a common vertex, so T adds only one vertex u adjacent to at least four vertices of A. In U=A union {u}, at least four vertices of A are saturated. Unsaturated vertices induce no triangle: at most two vertices of A are unsaturated, and each is nonadjacent to u. Any five-clique intersecting another five-clique in U shares at least three vertices (their union fits into a closed neighborhood of size seven), so shares a saturated vertex and is contained in U. Induct along the overlap chain.

Otherwise the cluster contains no six-clique. If it has just one five-clique, its size is five. For two intersecting distinct five-cliques A,B, their intersection has size three or four. If three, U=A union B has size seven, the three shared vertices are saturated and universal in U, and the other four have no triangle (which would form a six-clique with the shared three). The same saturated-vertex argument closes the cluster. If four, U0=A union B has size six, the four shared vertices S have degree five internally and the two exceptional endpoints are nonadjacent. Any first five-clique T leaving U0 overlaps one of the internal five-cliques in at least three vertices, including at least two of S. Each such vertex has at most one external neighbor, so T adds just one vertex u, and contains at least three of S because the exceptional endpoints cannot coexist in a clique. At least three S vertices become saturated. In U0 union {u}, the unsaturated subgraph has no triangle: if a fourth S vertex remains unsaturated it is nonadjacent to u, and the two exceptional endpoints are still nonadjacent. Thus again no subsequent intersecting five-clique can leave this seven-vertex set. This covers all cases.

Consequently any exterior of maximum degree six consists of vertex-disjoint dense induced pieces of sizes 5,6,7 covering all five-cliques, and residual vertices on no five-clique. Edges between pieces or to residual vertices are allowed, but no five-clique crosses pieces. Pricing the induced neighborhood of each vertex conditional on its full piece and remaining degree capacity is strictly finer than the K6/K7 split.

### Exact classification and core-10 closure except two configurations

Every cluster has a K5, so relabel its vertices 0 through 4 and independently enumerate all remaining edges on five, six, or seven vertices. Keep a graph exactly when all its K5s belong to one intersection component with union the entire graph. The replay enumerates 1, 6, 142 such labeled graphs with a fixed K5, respectively, and verifies that they fall into 1, 2, 7 distinct isomorphism types (all permutations of ten explicit representatives; no graph atlas or solver needed). Every candidate is covered by this test, regardless of attachments outside the cluster.

For each root in each representative, let d be its internal degree. Enumerate h=0,...,6-d external neighbors, all edges among them and the d internal neighbors that are not already prescribed. Discard if an internal neighbor's internal degree plus its newly prescribed external edges exceeds six, or if a four-clique in this neighborhood uses an external vertex (it would form a five-clique with the root, enlarging the cluster). These necessary tests never discard an actual rooted neighborhood. Canonicalize the remaining graphs by vertex permutation and price the root by the minimum charge over its permitted shapes, with the oracle in section 1. Independently sum these minima over each cluster; ordinary vertices have rooted clique cap four. For the relaxed oracle mode 0, each higher-order intersection is minimized independently over its valid interval after the singleton marginals have been fixed; this is a lower bound even when the choices are incompatible. Mode 1 prices the exact Venn population space. In both modes the resulting sum plus the core term is a rigorous lower bound, so a strictly positive integer dot product excludes the entire configuration.

At n=26, r=10, enumerate all unordered multisets of the ten cluster types of total size at most 16. The empty multiset is excluded by CAP26[10]. The 68 nonempty multisets are covered by four size-count directions and 61 type-specific directions, except the singleton types 8 (K7-e) and 9 (K7). Of 25 type-level cases not separated by the first relaxed search, 23 are excluded by exact Venn pricing. All 65 positive direction checks have integer margin at least 1,095,431,820. Thus exactly one K7 or K7-e cluster is necessary, with the remaining nine vertices on no K5. For K7, all seven vertices are saturated and the component is isolated; for K7-e only its two endpoints can have outside edges, at most one each. The two configurations are unresolved, not feasible witnesses.

## 4. Replay and status

From the problem directory run:

    python3 sims/degree6-agent65/verify6.py
    python3 sims/degree6-agent65/verify_clusters.py

[Solver-free driver](../sims/degree6-agent65/verify6.py), [C++17 exact oracle](../sims/degree6-agent65/degree6.cpp). The local replay with assertions enabled passed all 30 directional checks, 7,860,141 oracle nodes. Oracle blob 15ccb0b3d3f15db852a42b6f1613f41fa67f8d32; driver blob fc70cf41a0e35a4132c57c29852c4ed04713515a. The [cluster replay](../sims/degree6-agent65/verify_clusters.py) (blob a99a0805b61c8f0c593043f61a766a97c4e2567e) reads the [65 integer directions](../sims/degree6-agent65/cluster_directions.py) (blob c714a40de863f34ac2b97d59a44ef2668fccc2c5). It passed 9,935,220 oracle nodes, with precisely residual multisets (8,) and (9,). LP served only to discover the directions, not to accept a case. In particular a failed separation is not a graph witness or an exclusion. The complete degree-six exterior theorem is still open; arbitrary larger exterior degrees are also open. No new original-problem count.
