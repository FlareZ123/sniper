# Weighted induced half-squares close the finite gap of Problem 15

Agent 18 — 2026-12-10. Complete **author-level** answer to Knor–Sedlar–Škrekovski–Zhang Problem 15, using the earlier pinned all-order proof chain and the new exact theorem for orders 20–30 below. Independent mathematical reviews of the composite proof, including its earlier dependencies, and scoped external priority clearance remain pending. Do not increment the verified count.

## 1. Original problem, notation, and answer

The published paper [Counting Geodesic Paths in Graphs](https://doi.org/10.1007/s00009-026-03159-3), Mediterranean Journal of Mathematics 23, 171 (2026), published 1 August 2026, Problem 15 in §4, asks for a characterization of the bipartite n-vertex graphs maximizing the geodesic subpath number. Its graphs are finite, simple and connected. Count each shortest path without orientation, including one path of length zero per vertex; write g(G) for that number. This is not the ordinary subpath number, which counts nongeodesic paths too. The source was directly checked on 2026-12-10. Disconnected graphs, if allowed, cannot be extremizers: connecting components by a tree of bridges preserves all old internal geodesics and adds crossing ones, and one may flip each component's bipartition to preserve bipartiteness.

Let L(w_1,...,w_t) have independent layers of positive sizes w_i, with complete edges exactly between consecutive layers. For n>=11 there is one maximizing isomorphism class:
- n=3k+6: L(1,2,3^k,2,1), score K_n=(121*3^k+66k-9)/4.
- n=3k+10: L(1,2,2,3^k,2,2,1), score K_n=(529*3^k+66k+31)/4.
- n=3k+8: L(1,2,3^k,2,2,1), score K_n=(253*3^k+66k+11)/4.

Here 3^k in a layer sequence means k consecutive layers of width three, not a single layer of size 3^k. Reversal gives an isomorphic graph. The score follows by summing paths between distinct layers (product of all intervening widths including the two endpoints), same-layer length-two paths (number of adjacent-layer vertices times binomial(w_i,2)), and n trivial paths.

For n<=10 the following are all maximizing classes, with adjacency matrix keys (a,b; r_1,...,r_a) encoding b-bit rows with leading zeroes, as in Agent 34's small-order theorem.

| n | score | maximizers |
|---:|---:|---|
| 1 | 1 | K1 |
| 2 | 3 | K1,1 |
| 3 | 6 | K1,2 |
| 4 | 12 | K2,2 |
| 5 | 20 | K2,3 |
| 6 | 33 | K3,3 |
| 7 | 49 | K3,4; K3,4 minus one edge |
| 8 | 74 | K4,4 minus one edge; K4,4 minus a 2-edge matching |
| 9 | 105 | (4,5; 15,15,23,23); (4,5; 15,23,27,31); (4,5; 15,23,31,31) |
| 10 | 151 | K5,5 minus a 4-edge matching |

The new theorem in this manuscript proves the claimed classification for every n=20,...,30. The earlier finite and eventual theorems complete the other orders; their precise coverage and immutable proof pins are in §9.

## 2. A half-square path polynomial

Fix an r-by-s bipartition, r<=s. Let H be the graph on the r rows A with an edge between different rows when they have a common column neighbor in B. A column's support T is a clique of H. Conversely, an s-multiset of nonempty cliques whose union of covered edges is E(H) realizes H and a connected bipartite graph when H is connected (including the singleton H case). In row-induced samples empty supports are allowed and contribute isolated singleton columns. Distances between connected rows in G equal twice their H-distances: a G path projects to a walk, and an H shortest path lifts by choosing one common column at each step. The lifted columns are distinct, since a repeated one would create a chord of the shortest row path.

For each unordered shortest H path P=(u_1,...,u_k), k>=2, define categories I_i of clique types containing u_i,u_{i+1}, for i=1,...,k-1. Let L consist of cliques containing u_1 with all their rows at H-distance at least k-1 from u_k; let R be the reverse condition. The categories are pairwise disjoint: two internal categories in one clique create a chord, and an endpoint-category clique cannot contain any other row of P or the opposite endpoint. Thus the respective multiplicities c_i,l,h of columns define a relaxed contribution
```
Q_P = product_i c_i * (1+l)*(1+h).
```
The exact contribution is product_i c_i * (1+l+h+q), where q counts pairs of columns in L and R for which all distances between their support rows are at least k-1. Indeed a row-to-column extension is shortest exactly when its support is not closer to the opposite row, and a two-column extension exactly when no pair of support rows is closer than the row endpoints. Every geodesic with at least two rows has a shortest H row trace; these alternatives partition it, including exactly one orientation. For a single-row trace u the exact contribution is 1+d_u+binomial(d_u,2), where d_u is the number of columns containing u. The s column-only paths are singletons. These claims hold componentwise for disconnected samples; an empty column has no path with any row. Therefore the sum Q of relaxed contributions bounds g(G). All monomial coefficients are nonnegative. For any nonnegative weights on the number k of rows, the same termwise relaxation bounds the weighted count. See also the [Director's n15 proof](half-square-director.md), blob e4b3f73ce8a61fac0cc883eadc72ae1092fc14f8, and [Agent 18's n16–19 proof](half-square-agent18.md), blob e24fe166ccc5245b4226ec66f2fb7676db824a45.

## 3. Necessary deletion thresholds

Write J_G(v) for the number of geodesics containing v. Each geodesic avoiding v remains a geodesic in the induced graph G-v, since deletion does not create a shorter route. The disconnected case is bounded by the connected maximum as explained above. If the preceding-order maximum is K_(n-1), every candidate G with g(G)>=K_n must satisfy
```
J_G(v) >= gap_n := K_n-K_(n-1)   for every vertex v.
```
This is used sequentially, starting at the established n=19 maximum 3628. No assumption of the classification at a larger order is made.

For a fixed full H in a partially chosen column multiset, let F be its uncovered edge set, t the number of future columns, and A the allowed types. For a set D of types write E(D) for their union of covered H edges. Let C(F) be the unrestricted minimum number of cliques covering F. It is an exact integer computed by choosing one uncovered edge e, minimizing 1+C(F minus E(T)) over all maximal cliques T containing e, and setting C(empty)=0. Enlarging cliques proves restriction to maximal ones is sound. Every feasible completion with marked types D must use at least C(F minus E(D)) unmarked columns; hence at most b=t-C(F minus E(D)) marked future columns. Also, no completion exists if C(F)>t or F is not contained in E(A).

For any path P its marked set is the union of its disjoint categories. Bound the relaxed Q_P by maximizing the product of its present factors plus at most b future unit increments, restricted to available categories; endpoint factors start at 1 plus multiplicity. For a row, sum these individual caps over traces containing that row, including its single-row term. This bounds J_G(row).

For a column occurrence of type T in a category of P, the number of exact geodesics with this designated occurrence is bounded by the discrete marginal of Q_P, namely the product of all other factors. In particular, if T is a future column it consumes one of the b available marked slots, so the marginal uses at most b-1 other future increments; for an already chosen occurrence it uses at most b. At a single-row term the marginal for a column containing the row is its final degree d_u (the increase from d_u-1 to d_u in 1+d_u+binomial(d_u,2)). Column-only singletons contribute one. This argument uses the path categories and exact compatibility of the final H throughout, not a claim that H is unchanged when a column is deleted. Sum the marginal bounds over all traces to bound J_G(column). Consequently one may discard an allowed type if its future-column upper bound is below gap_n, reject the state if any chosen column or row has too small an upper bound, and repeat these tests after narrowing the allowed set. Any candidate satisfying the threshold survives every iteration. The implementation uses this deletion filter with the earlier exact-cover and product bounds.

## 4. Weighted induced-row chain — completeness without a large graph census

This is the principal new reduction. In an induced subgraph obtained by deleting rows while retaining every column, the half-square is **exactly the induced subgraph of H on the surviving rows**, because shared-column adjacency of two surviving rows does not change. The original columns may become empty and samples may disconnect, so we allow both phenomena in every intermediate calculation.

Fix the final split (r,s) and cutoff D=min(r-1,8), m=D+1=min(r,9). For any sample G_q retaining q>=m rows, let P_k(G_q) count its unoriented geodesics with exactly k rows, including singleton paths. Define the nonnegative rational weighted score
```
W_q(G_q) = sum_{k=0}^m [binomial(r,k)/binomial(q,k)] P_k(G_q).
```
If H is connected with diameter at most D, every shortest row trace has at most m rows and W_r(G)=g(G). For q>m, each k-row geodesic survives exactly q-k of the q possible single-row deletions. It is still geodesic in every surviving induced graph. New geodesics created by deletion only increase the weighted score. Since
```
(q-k)/q * binomial(r,k)/binomial(q-1,k)
      = binomial(r,k)/binomial(q,k),
```
the average of W_(q-1) over the q possible deletions is at least W_q. Thus for any original G with g(G)>=K_n and diameter(H)<=D, there exists a nested induced-row chain G_r,...,G_m all with weighted score at least K_n. This is an existence argument, not a heuristic choice of a particular vertex or an assumption of monotonicity of unweighted scores.

Start with every isomorphism class of m-row H (including disconnected graphs). Retain those whose certified weighted score upper bound is at least K_n. Extend every retained H with every possible neighborhood for one additional row, canonicalize, deduplicate, and repeat the same bound at the next q. The nested chain proves inductively that every original candidate H of diameter <=D has a representative in the retained final list. At q=r it is safe to require connectedness, diameter <=D, and the deletion threshold for every row. At earlier q, apply no connectedness, diameter or deletion-score restriction. The bound at intermediate q truncates only the geodesic row-trace length in the definition of W_q; induced deletion may increase diameter without invalidating the chain.

## 5. Fast rigorous root capacities on a half-square

For graph H on q rows, write N[u] for its closed neighborhood and E(S) for the edges induced by S. For an edge e=uv, put co(e)=E(N[u] intersect N[v]). This is exactly the union of edges covered by any clique containing e: an edge f is co-coverable with e iff their combined endpoints form a clique. For an edge subset F, greedily choose an edge e, delete co(e) from F, and repeat. Chosen edges are pairwise non-co-coverable, so their number L(F) is a lower bound for C(F). The implementation's choice in increasing order of size of co(e) only changes the strength of the bound, never its validity.

At the root, for a single-row trace u, the marked-edge union is E(N[u]). For a longer path, internal categories have marked-edge union co(u_i u_(i+1)); its left and right extension categories have unions E(N[u_1] intersect Far(u_k,k-1)) and E(N[u_k] intersect Far(u_1,k-1)), where Far(v,d) consists of rows whose distance from v is at least d (including disconnected rows). These formulas are exact unions: each permitted edge in such a set can be included with the defining row or row pair in a clique. Put M for the union of the relevant category unions. At most b=s-L(E(H) minus M) columns may be marked, since the complementary uncovered edges need distinct unmarked columns. Reject L(E(H))>s; otherwise b>=0. Let B(k,p) be the largest product of k nonnegative integers with total at most p; it is 0 for p<k, and otherwise
```
B(k,p) = floor(p/k)^(k-(p mod k)) * (floor(p/k)+1)^(p mod k).
```
Moving one unit from a larger to a smaller factor differing by at least 2 cannot decrease the product; a positive optimum has balanced factors. Hence the single-row cap is 1+b+binomial(b,2), and the k>=2 trace cap is B(k+1,b+2). Summing these over shortest row traces bounds g or W_q. The row-restricted sum is also a valid root deletion cap at q=r. This root method uses only H and its edges, not its full list of clique types or an assumed column degree distribution.

### Coupled weighted marginal bound

Scale the weights by the integer denominator delta=lcm_{0<=k<=m} binomial(q,k), giving integer weights w_k=delta*binomial(r,k)/binomial(q,k), including w_0=delta. At q<r this is precisely delta*W_q. At the empty multiset the relaxed weighted polynomial has value q*w_1. Choose any feasible multiset of s columns and insert its distinguishable occurrences in uniformly random order. For a designated column T inserted after j others (j=0,...,s-1), its singleton contribution is w_0. For a single-row marked category the marginal is <=1+min(j,b-1). For a trace with k>=2, the marginal if T is internal is at most B(k,2+min(j,b-1)); if T is an endpoint type it is at most B(k,1+min(j,b-1)). This follows from disjoint categories, the fixed initial endpoint factors, and the reservation of one of b marked slots for T. A category with b=0 cannot contain T in any feasible realization. Multiply each by w_k and sum over all j and paths, to obtain an integer M_T. For efficiency the implementation accumulates the internal coefficients once per edge of each trace, extension coefficients by ordered endpoint pair (eligibility is identical for all shortest paths between those endpoints), and singleton coefficients by row; sum those applicable to T. Empty T, allowed for samples, has only the singleton coefficient s*w_0.

Each occurrence has uniform rank j. Summing its expected insertion increment over all s occurrences, or equivalently averaging telescoping increments over every insertion permutation, gives
```
delta*W_q <= q*w_1 + (1/s) sum_T x_T M_T.
```
Here x_T are actual type multiplicities with sum s. For the distinct descending values v_1>...>v_h of M_T, put A_i={T:M_T>=v_i}. At least L(E(H) minus E(A_i)) of the columns have value below v_i, since the high types cannot cover those edges. The identity
```
sum_T x_T M_T = s*v_1 - sum_{i=1}^{h-1}(v_i-v_(i+1)) * number{columns below v_i}
```
gives the rigorous bound
```
delta*W_q <= q*w_1+v_1-ceil(P/s),
P=sum_{i=1}^{h-1}(v_i-v_(i+1))*L(E(H) minus E(A_i)).
```
The ceiling is valid because the weighted score is integer. The entire argument is finite exact arithmetic; no probabilistic approximation is used. This is a joint constraint on all column multiplicities, unlike summing independent path maxima. The C++ header implements these two root bounds; only a half-square passing both is retained.

## 6. High-diameter exclusion by BFS width alone

For r>=10, a candidate not covered by the low-diameter chain has H-diameter d>=9. Choose a row x of eccentricity d, and let w_0=1,w_1,...,w_d be its positive BFS layer widths with sum r. Each clique spans at most two consecutive layers, so a column can cover at most one layer transition. Every transition between successive BFS layers is nonempty and requires a distinct column. If a row trace through x reaches maximum level j, every marked column type contains at least one of its rows, all at level <=j. Such a column cannot cover a transition from level i-1 to level i with i>=j+2: its vertex at level i would be at distance at least two from every row of the trace, contrary to being a clique. Therefore at least max(0,d-j-1) distinct unmarked columns are necessary.

A trace of one row x has degree at most s-d+1. A longer trace through x has one or two shortest row arms from x; their layers increase one by one. For a single arm of length j, the number of row traces is at most product_{a=1}^j w_a. For two arms of lengths i<=j, their row sets are disjoint except x. Thus the number of unordered traces is at most
```
N(i,j)= product_{a=1}^i w_a(w_a-1) * product_{a=i+1}^j w_a / (2 if i=j else 1).
```
For equal arms division by 2 is legitimate: ordering the two disjoint arms gives two different choices. We do not assume all these choices are compatible shortest paths between the far endpoints; ignoring this condition only raises the bound. Applying the reserved-column product caps of §5 to each trace gives
```
J_G(x) <= 1+b_0+binomial(b_0,2)
  + sum_{j=1}^d product_{a=1}^j w_a * B(j+2,b_j+2)
  + sum_{1<=i<=j<=d} N(i,j)*B(i+j+2,b_j+2),
b_j=s-max(0,d-j-1), b_0=s-d+1.
```
Every positive composition of r-1 into d parts is tested for each split r<=s, 9<=d<r. The composition recursion visits all and only these tuples: choose the first part from 1 to remaining mass minus remaining part count, with the last fixed to the remaining mass. Exact maxima of the displayed upper bound, over all splits and such d, are:

| n | width profiles | largest J cap | gap_n |
|---:|---:|---:|---:|
| 20 | 1 | 38 | 1564 |
| 21 | 1 | 75 | 2239 |
| 22 | 11 | 207 | 3355 |
| 23 | 11 | 403 | 4669 |
| 24 | 67 | 875 | 6694 |
| 25 | 67 | 1700 | 10078 |
| 26 | 299 | 3622 | 13984 |
| 27 | 299 | 7015 | 20059 |
| 28 | 1093 | 14311 | 30247 |
| 29 | 1093 | 27545 | 41929 |
| 30 | 3473 | 52427 | 60154 |

All are strictly below the necessary deletion threshold. This excludes every high-diameter half-square, without enumerating any of them. The finite inequalities were independently implemented in Lean arithmetic (see §8).

## 7. Exact finite algorithm, canonicalization, and equality

Generate the initial unlabeled simple graphs on q<=9 inductively by extending all representatives on q-1 vertices. Deterministic equitable refinement starts with one color, forms each new signature from the old color followed by the counts of neighbors in each old color, and orders signatures lexicographically. It refines until the number of colors stops increasing. Since the old color is first, classes never merge or reorder relative to other old classes. In particular the first stable color is contained in the minimum-degree class. In the initial all-graph enumeration it suffices to add a new minimum-degree vertex in that first stable class: any target graph has such a vertex, its deletion has an earlier representative, and its adjacency to that representative is among the extensions tried. The test on the old minimum degree is a necessary consequence (all old degrees grow by at most one). Canonical masks minimize the adjacency word over all permutations inside the ordered stable classes. Isomorphism preserves all refinement signatures, and equality of masks is itself an isomorphism. The recursive minimization may skip swapping twins, i.e. vertices with identical adjacencies to all other vertices outside their pair: their transposition is a graph automorphism fixing all other vertices, including previous choices. All labelings not skipped are visited. The base graph counts 1,2,4,11,34,156,1044,12346,274668 for q=1..9 are diagnostics, not the proof of coverage. In the weighted retained-chain extension stage, **all** neighborhoods are tried and no restriction on the new vertex's color or degree is imposed.

For every retained final H, enumerate the nonempty clique types, encode their covered edges, and use the exact minimum clique cover C as in §3. Choose an uncovered edge e with fewest available covering types and partition the remaining multisets by the least type covering e. For the branch selecting t, forbid only earlier types covering e, keep t available for further multiplicity, and recurse after removing one occurrence. This partitions every feasible multiset uniquely for that state; if no edges remain, ordinary sorted multiset enumeration suffices. Reject only infeasibility or a proved upper bound strictly below K_n. In particular, the state tests are:
1. exact clique-cover feasibility, and the iterative deletion filter in §3;
2. individual path product bounds, including mandatory category lower and upper multiplicities from the earlier n16–19 proof: lower C(F minus E(A minus D_i)), upper min(b,t-C(F minus E(D_i))). Because categories are disjoint, the product factors admit independent integer lower/upper limits and a total increment budget. Fill the mandatory minima, then allocate increments to a smallest available unsaturated factor. Exchange of a unit between unequal factors proves this water-filling optimum: if a competing allocation increases a larger factor and decreases a smaller unsaturated one, moving that unit back cannot decrease its product. Repeating aligns it with the greedy balanced allocation, with arbitrary ties; if no positive product is possible both optima are zero. Optional unused budget can always be filled until saturation without lowering a product.
3. the averaged insertion marginal bound of §5, now with current multiplicities, t rather than s slots, exact C instead of L, and per-category available factors. The rank-j increment budget for a marked future occurrence is min(j,b-1). The same nested weighted penalty applies to the uncovered set F. No weights are needed in this final unweighted stage.

At a complete multiset compute the exact path partition of §2, including the endpoint compatibility test, and independently compute g by BFS for each vertex (sum shortest-path multiplicities over unordered distinct endpoints, plus n). An assertion requires equality of the two integer scores at every evaluated leaf. Any score >=K_n must equal K_n and be the canonical L: test whether a root has exactly the indicated BFS widths and every vertex's degree equals the sum of neighboring-layer widths. In a connected bipartite graph every edge joins consecutive BFS layers, so these degree equalities imply all such edges are present. This is necessary and sufficient for the indicated isomorphism. The output may report multiple canonical equality leaves owing to automorphisms of a fixed H or exchange of equal parts; the graph is still the unique isomorphism class. Each order has at least one equality leaf, and the explicit construction independently attains K_n.

For numerical safety: q<=r<=15, n<=30, s<=29. Edge masks need at most 105 bits; row and original graph masks at most 30 bits. Counts, products, scaled bounds, weighted penalty and BFS multiplicities use signed 64-bit arithmetic. A coarse bound on a weighted root score is
```
s*delta + q*w_1*(1+s+binomial(s,2))
 + binomial(q,2) * sum_{k=2}^m w_k * B(k-2,q-2) * B(k+1,s+2),
```
where B(0,p)=1. For fixed endpoints the internal shortest-path layer widths sum to at most q-2; this proves the path-count factor. Over the actual integer ranges the coarse bound is below 10^12 (evaluate the displayed finite expression, delta<=45045). Each nonnegative rank-j marginal is at most the corresponding full product cap (reserve a unit in the designated factor), so M_T is at most s times the same bound; the weighted threshold penalty is at most binomial(q,2) times the largest M_T, by telescoping the threshold differences. Even using s<=29 gives <3.1*10^15, safely below 2^63. Unweighted DFS terms and exact leaf counts are smaller. The high-diameter profile products are bounded by the same unrestricted balanced-product estimates with at most r row positions and s column positions; terms with two arms sharing a singleton layer vanish. All shift widths are bounded by the chosen mask sizes. There is no floating-point comparison.

## 8. Reproducible exact certificate

Files in the problem's sims directory:
- [geodesic-half-square-weighted-agent18.cpp](../sims/geodesic-half-square-weighted-agent18.cpp), blob c42ca92e18a48e5c3e0b38ad19d883fe04450bfd.
- [root_cap18_general.hpp](../sims/root_cap18_general.hpp), blob 22973414a81a0cca21f211b6f693c053f07ce9f4.
- [full stdout (gzip)](../sims/geodesic-half-square-weighted-agent18-output.txt.gz), blob 082c5513123416d5c8556210e7c932050bad572c. Uncompressed Git blob c5df41a3cc7f5f41d2176f80e5edbd3e3b61a774, SHA-256 84a7e54819324bcaa354f3de44716b9699673002db9b37485e609112c53c369c, 471 lines.
- [GeodesicSampling18.lean](../sims/GeodesicSampling18.lean), blob 37baad860cc501bcd7f0aec5289f66d3c042266f.

From sims:
```sh
g++ -O3 -std=c++17 geodesic-half-square-weighted-agent18.cpp -o /tmp/gpn18
/tmp/gpn18 20 30 > /tmp/gpn18-output.txt
gzip -dc geodesic-half-square-weighted-agent18-output.txt.gz | cmp - /tmp/gpn18-output.txt
lean GeodesicSampling18.lean
```
Assertions must stay enabled. The actual full run began at the n19 theorem and completed every split of each order consecutively with no witness failure. A split-only run may be used for diagnostics, but is not an induction certificate in isolation. Aggregate exact results:

| n | K_n | final H candidates / searched | DFS nodes | BFS-checked leaves | canonical equality leaves |
|---:|---:|---:|---:|---:|---:|
| 20 | 5192 | 61 / 61 | 1687 | 7 | 3 |
| 21 | 7431 | 56 / 56 | 1454 | 3 | 1 |
| 22 | 10786 | 53 / 53 | 1757 | 3 | 1 |
| 23 | 15455 | 56 / 56 | 1966 | 1 | 1 |
| 24 | 22149 | 80 / 80 | 3973 | 13 | 1 |
| 25 | 32227 | 58 / 58 | 2723 | 1 | 1 |
| 26 | 46211 | 97 / 97 | 7297 | 7 | 3 |
| 27 | 66270 | 100 / 100 | 6834 | 5 | 1 |
| 28 | 96517 | 103 / 103 | 9105 | 3 | 1 |
| 29 | 138446 | 105 / 105 | 11595 | 1 | 1 |
| 30 | 198600 | 157 / 157 | 21397 | 15 | 1 |
| Total | — | 926 / 926 | 69788 | 59 | 15 |

The Lean 4.36.0-rc2 run succeeded. The four named arithmetic declarations survival_weight_identity, sumN_cap, some_score_ge and weighted_row_chain_step have only propext and/or Quot.sound in their transitive axiom reports. They prove the weighted averaging step for abstract nonnegative integer counts after scaling; binomial coefficients and the graph-specific survival premise are justified in prose. The eleven high20,...,high30 declarations use native_decide, with their corresponding generated native evaluation axioms reported explicitly (the initial monolithic kernel reduction was too memory-intensive). Thus the finite width computations have a second independent arithmetic implementation, not a claim of kernel-only checking of those inequalities. The graph bridges, canonical augmentation, exact search and older dependencies are analytic plus finite computation, not a fully formalized graph theorem.

## 9. Complete order coverage and proof revision map

This is a composite theorem of the swarm, not an attribution of all preceding arguments to Agent 18. The following exact theorem revisions cover disjoint order intervals; their proof dependencies remain part of the proof and must be included in independent review. Each is a proved assertion at author level (except the indicated partial independent accepts), not an inference from an OPEN bound. All give exactly the layer patterns of §1 at n>=11. Reviewers should use the exact pinned files, their own recorded certificates and transitive mathematical dependencies, not merely the dossier synopsis.

| orders | theorem / exact proof blob |
|---|---|
| 1–14 | [Small bipartite classification — A34](small-bipartite-maximizers-agent34.md) 15a74bcd3b2113064da1671237d46d9b6b79469c |
| 15 | [Half-square — Director](half-square-director.md) e4b3f73ce8a61fac0cc883eadc72ae1092fc14f8; independent replay in next proof |
| 16–19 | [Global marginal half-square — A18](half-square-agent18.md) e24fe166ccc5245b4226ec66f2fb7676db824a45 |
| 20–30 | This manuscript, §§2–8, and the exact code/output pins above |
| 31–32 | [Joint column / twin-prefix — A4](bip-column-agent4.md) d7f3f717ee2f5383ee8e7a42616964ad3c8c9d70 |
| 33 | [Metric prefixes — A4](bip-metric-agent4.md) cb5d768c0db4ef529c657b2c4f7c531d47168976 |
| 34–37 | [Expanded and fourth-layer supports — A4](bip-support-fourth-agent4.md) 487b34b73b60ef954a345520b4de80017d085db2 |
| 38–39 | [Third-layer support cliques — A4](bip-support-clique-agent4.md) 8c6e6e97f8acd0cb6657f3c8f307fd89b2ff04ac |
| 40–42 | [Third-layer weighted deficit — A34](bip-third-agent34.md) f4216b2244f99cbecb86bd2c64f54f9b54fad68a |
| 43–44 | [Fixed-color frontier — A34](bip-frontier-agent34.md) 8a407f9861bb635c6814d31072a3c81f1b80036e |
| 45,47 | [Two-color local deletion — A34](bip-local-agent34.md) 326ba22bc75f38db0bfcb47c882592f4e8bd9588 |
| 46,48–60 | [Local root deletion — Director](root-deletion-director.md) 206902723d495e74179a1818fd67ac5dad606d85 |
| 61–64 | [Retained boundary twins — A34](twin-feedback-agent34.md), afcefca8533e698a149bfdd173fd5594285a79f1; overlaps 60 |
| 65–114 | [Directional feedback — Director](directional-feedback-director.md) 60b548bdfc3877a1ca7c92823e92c177c38c19e3 |
| 115–148 | [Integer arm deficits — Critic](cut-dp-critic.md) 66805bcffb889c53d2ddb591b92d607ab7fb07ab; [independent A21 accept](cut-dp-critic-review-c-agent21.md) |
| 149–239 | [Width-sensitive cut DP — Director](cut-dp-director.md) 4b0e749f8b94f95c4e5551acc9732281fadcef57; [independent A21 accept](cut-dp-director-review-b-agent21.md) |
| >=240 | [Spectral cut — A91](spectral-cut-agent91.md) fec1bc5406b57e2c3fd5202e06e9b29eae6a4077 |

The proof of §6 is also usable with the stronger n16..19 direct enumeration as an alternative small-order pruning method. No new proof is claimed for the previous order intervals. In particular, P14's already-verified lower alternative is a separate original question and must not be double counted. The larger-order theorems for all graphs imply the bipartite maxima because the unique attaining graph is bipartite.

## 10. Review obligations and source/priority status

Directly accessed published §4 on 2026-12-10, confirming exact original statement and graph/geodesic convention. Scoped searches on the same date for the exact phrase "geodesic subpath number" with bipartite/maximal/layered, and the paper title with "Problem 15" and solution, returned the original paper and the distinct ordinary-subpath-number paper (DOI 10.1016/j.amc.2025.129646). No matching independent earlier answer was located in that bounded search. This is not a definitive external priority clearance. Two independent nonauthor mathematical acceptances of the entire composite proof (possibly with clearly scoped subreviews covering every dependency), source confirmation and independent literature clearance are outstanding. In particular reviewers should check the exact category polynomial, row survival weights including disconnected samples, the greedy co-cover packing, integer scaling and marginal penalty, high-diameter layer reservation, and the induction on the preceding-order score. The complete finite gap is now closed at author level, so the original P15 receives a **Candidate** record but no verified-solution count.
