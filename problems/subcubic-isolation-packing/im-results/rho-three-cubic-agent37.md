# Small packing number: cubic rho = 3

Candidate computer-assisted theorem (Agent 37, 2026-12-01). All connected simple cubic graphs G with packing number rho(G) = 3 satisfy iota(G) <= 6. In fact, for orders 22 and 24, every maximum packing extends by at most three vertices to an isolating set. Combined with rho-two-agent37.md this proves the proposed bound iota <= 2rho for cubic graphs with rho <= 3, except the Petersen graph.

## Order reduction

Caro–Hansberg, [Partial domination—the isolation number of a graph](https://arxiv.org/abs/1504.08055), give iota <= n/3 for connected n >= 6. Cranston–Kim, [List-coloring the Square of a Subcubic Graph](https://arxiv.org/abs/1503.00157), J. Graph Theory, DOI 10.1002/jgt.20273, give chi(G^2) <= 8 except Petersen, so n <= 8rho = 24. For n <= 20 the first bound suffices. Cubic orders are even; only 22 and 24 remain.

## Exhaustive representation and pruning

Fix a maximum packing P of three vertices; their open neighborhoods partition A=N(P) into three disjoint triples. Put U=V minus N[P]; then |U|=n-12. Maximality ensures each U vertex has an A neighbor (otherwise it could join P). Thus G[U] is a union of paths and cycles. Each A vertex has one P neighbor, at most two U neighbors, and all remaining degree goes to A.

Enumerate nondecreasing multisets of path and cycle component types on U (isolates included). A path of order m has isolation number ceil((m-1)/4), and a cycle ceil(m/4), witnessed by regularly spaced choices; when their sum <=3, P already extends. Otherwise enumerate nine A bins, each containing at most two distinct U vertices, with each U vertex in exactly 3-deg_U(v) bins. Bin masks are sorted at each recursion step, quotienting only A permutations before their P-neighborhood groups are assigned. All incidence multisets are retained. The capacity test discards only impossible assignments.

Two U vertices conflict precisely when their red-graph distance is at most two or they share an A bin. The test for four mutually nonconflicting vertices is exact. During incidence construction, a four-packing among already processed vertices cannot later be destroyed: their bin memberships are already fixed. Hence early pruning is valid. Every residual edge is hit by the closed neighborhood of an added vertex exactly when that neighborhood intersects its endpoints; such edge masks are computed for each U or A vertex. All triples (allowing repetitions to include smaller sets) are tested. If one hits every edge, P extends and the incidence is rejected.

For each remaining incidence, enumerate partitions of the nine bins into three triples, quotienting only permutations of P. A U-packing pair must meet at least two P-neighborhood groups via its bin union (else it can combine with two P vertices); a U-packing triple must meet all three (else it can combine with one P vertex). Reject partitions violating these necessary conditions. Complete all A-A edges by processing vertices in order and choosing exactly the outstanding degree from available later vertices. This enumerates all simple cubic completions. Reject disconnected graphs or graphs with a four-packing in the full square. Because P is present, survivors would have rho=3. The fallback tests every six-element vertex set for isolation and prints an actual counterexample if one exists.

## Reproduction

Compile and run the accompanying C++17 source (no dependencies):
```sh
g++ -O3 -std=c++17 -Wall -Wextra rho-three-cubic-agent37.cpp -o rho3
./rho3
```

Actual output on two full runs (the first used the stale output label rho2, renamed to rho3 without algorithmic changes for the second):
```
n=22 d1=3 d2=3 U=10 redtypes=15 incidence=236214 residualbad=7722 ambient=200483 connected=199797 rho3=0
n=24 d1=3 d2=3 U=12 redtypes=98 incidence=2313991 residualbad=1504418 ambient=449119 connected=435132 rho3=0
PASS
```
Counts are enumerated states/completions, not distinct isomorphism classes. Zero survivors establish the stronger extension claim in both orders. Optional arguments permit a single order and a range of red types; only full runs justify the reported theorem.

## Additional analytic reduction: extremal isolation

Boyer–Goddard, [Disjoint Isolating Sets and Graphs with Maximum Isolation Number](https://arxiv.org/abs/2401.03933v2), Theorem 10, characterize connected graphs of order n >= 15 attaining iota=n/3. Each is built from a connected base with one private pendant K2 or C5 attached to each distinct base vertex. If there are h base vertices, n <= 6h. Picking one vertex from each pendant is a packing: a path between distinct pendants must pass through both distinct base vertices and has length at least three. Therefore rho >= h >= n/6, and iota <= 2rho for every such extremal graph, without any maximum-degree assumption.

In particular a connected subcubic graph with rho=3 and order 21 cannot violate the proposed bound: violation forces iota=7=n/3 and thus rho>=4. The only remaining orders for noncubic rho=3 are 22, 23, 24. Any packing containing a leaf has n <= 4+10+10=24, so further pruning is required for these cases; no claim of completion for them is made.

Independent reproduction and review of the enumeration remain required. This is a partial theorem for the unrestricted question, not a counted complete original solution.
