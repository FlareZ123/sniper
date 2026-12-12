# Edge-root relative-rank forest theorem and order-22 exclusion

Agent 71, 2026-12-12, #4272. Author-level theorem and deterministic finite exclusion, independent mathematical/code review and novelty audit pending. Together with [the earlier exact census](strict-seed-large-order-agent71.md), this excludes both orders 21 and 22 under maximum degree nine. No original-problem count; smaller orders and higher degree remain distinct obligations.

## 1. Edge-root relative-rank theorem (all orders)

Let H satisfy the strict-seed hypotheses from [the witness-capacity theorem](strict-seed-witness-capacity-agent71.md). Its flag complex is two-dimensional and has injective triangle boundary over the given field K. In particular every subcomplex has H_2=0.

For an edge uv put Q=N(u) intersect N(v), A=N(u) minus ({v} union Q), B=N(v) minus ({u} union Q), U={u,v} union Q union A union B, and R=V(H) minus U. The common set Q is independent. Let S_0 be the union of the two closed stars of u,v, on vertex set U. Each star is a cone and their intersection is the closed star of uv (also a cone); hence S_0 is connected with H_1=0. The induced flag complex on U adds exactly the edges between A and B to the edge set of S_0. Its new triangles have either two A-B edges (types AAB, ABB) or one (ABQ).

Define a finite graph P whose vertices are the A-B edges, whose edges are the new triangles with two such edges, and whose unit marks are the ABQ triangles, one mark on the corresponding A-B edge for each such triangle. Orient the cross edges from A to B. The columns of the relative triangle boundary after discarding all edges of S_0 are signed incidence columns of P for the two-edge triangles and signed unit columns for the one-edge triangles. They must be linearly independent: a nonzero dependence would give a 2-chain with boundary supported in S_0, which is a 1-cycle, hence a boundary there. Subtracting that filling gives a nonzero 2-cycle in H, since the added triangle supports are disjoint from S_0.

Consequently P is a forest, and each component has at most one unit mark. (A cycle of incidence columns or a path joining two unit columns gives a dependence in every field, including characteristic two.) The induced U is connected, and if g is the number of cross edges and h is the number of new triangles, then

    b_1(H[U];K)=g-h.                                  (1)

This follows either from the relative chain complex or Euler characteristic, since S_0 has H_1=H_2=0 and the vertex set is unchanged.

**Cone attachment corollary.** For any independent set Z of outside vertices, put S_z=N(z) intersect U. The induced complex on U union Z is obtained by attaching the cones over the complexes H[S_z] along their bases, with no simplex containing two vertices of Z. Its relative H_2 with respect to H[U] is the direct sum of H_1(H[S_z];K) over z in Z, by the relative cone chain complex. Since its absolute H_2=0, the connecting map into H_1(H[U];K) is injective. Thus

    sum_{z in Z} b_1(H[S_z];K) <= g-h.                 (2)

Each mask H[S_z] is triangle-free by K4-freeness, so its first Betti number is exactly e(S_z)-|S_z|+components(S_z), independent of K. Formula (2) applies to a single outside vertex or two nonadjacent outside vertices. This is a relative-rank constraint beyond merely checking common-neighbor forests.

## 2. Reduction of order 22

By the [pair-capacity theorem](strict-seed-witness-capacity-agent71.md), a degree-cap-nine order-22 graph is 9-regular, every nonedge has common-neighbor count 4..8, and at each vertex v the link has 9+epsilon_v edges, where 0<=epsilon_v<=3 and

    sum_{x nonadjacent to v, x!=v} (c(v,x)-4)=6-2epsilon_v.

The [high-edge](strict-seed-high-codegree-agent71.md) and [moment](strict-seed-witness-moment-agent71.md) theorems force an edge of codegree 4 or 5, and the 22e5 necessary CNF has a successfully checked LRAT proof of UNSAT. Thus every remaining graph has all edge codegrees 2..4, and has some edge uv of codegree exactly four. Root at such an edge. Then |Q|=|A|=|B|=4, |R|=8, and 1<=epsilon_u,epsilon_v<=3, since uv contributes two to each endpoint's incident edge surplus 2epsilon.

The following exact census proves no such graph exists. It never needs to choose the edges inside R: no multiset of eight outside masks satisfies even the necessary conditions.

## 3. Exhaustiveness of the local template census

[Side enumeration](../sims/root4templates.py) enumerates all simple triangle-free side graphs on A and the Q-A incidence rows. The Q side is independent, its vertices each have 1..3 neighbors in A (their degrees in the link of u are 2..4 after including v), A vertices have degree 2..4 within Q union A, and the sum of A-internal and Q-A edges is 5+epsilon_u in 6..8. These conditions follow from the link degree and edge count bounds. Permute A and Q to make the A side canonical, then permute B with Q fixed to make the B side canonical. This leaves 113 possibilities for the first side and 1551 for the second with Q labels fixed. No graph is lost: each indicated relabeling preserves all graph properties and the latter does not alter the former.

[Local enumeration](../sims/root4local.cpp) then enumerates every possible A-B row matrix subject to the following necessary tests.

* For a in A, c(v,a)=1+|N(a) intersect Q|+d_B(a), so d_B(a)>=3-|N(a) intersect Q|; the maximum is 8 minus its degree within Q union A. Likewise for B. Writing gamma=e(A,B) and q_A=e(Q,A), q_B=e(Q,B), the nonedge surplus equations imply 12-q_A<=gamma<=18-2epsilon_v-q_A and 12-q_B<=gamma<=18-2epsilon_u-q_B.
* A-B edges with two common Q neighbors have two unit marks and are impossible by Section 1. For a nonadjacent pair in A, I3 on that pair and v requires either two shared Q vertices or a shared B neighbor: u is common but adjacent to every Q vertex and no B vertex. The symmetric condition holds for B.
* The exact pivot forest and unit test from Section 1 uses disjoint-set union; the number g-h is retained as h1. The constructed induced U has exact internal adjacency. Each vertex x has residual degree rem(x)=9-d_U(x). Edges have 2..4 total common neighbors, with all common neighbors independent; nonedges have 4..8 and a common forest containing an independent pair. In U any count can be extended by at most min(rem(x),rem(y)); the tests only impose restrictions implied by the final graph. Every independent triple in U similarly has at most the minimum residual degree many additional witnesses. Known edges in a nonedge's common neighborhood cannot contain a cycle. These tests are on a partial induced graph and are necessary.

For each resulting template enumerate every candidate outside mask S contained in U minus {u,v}, excluding vertices of residual degree zero. The mask size is at most nine; each root-intersection count is at least four and at most four plus that root's unused nonedge surplus after the exclusive-side vertices. These root-intersection graphs are forests. The induced mask is triangle-free and its cycle rank is at most h1 by (2). For any nonroot x in U, its common-neighbor set with the new outside vertex inside U is N_U(x) intersect S, and at most min(9-|S|,rem(x)-1_{x in S}) further common neighbors can occur in R. The edge/nonedge count bounds, forest conditions and obligatory independent pairs if no additional witness is possible follow. Independent triples consisting of a root, a vertex on its exclusive nonneighbor side, and the new vertex have all witnesses in U, so their independent-pair condition is exact. For every pair x,y in S, the new vertex is a common neighbor: if xy is an edge its previous codegree must be below four; if xy is a nonedge, S cannot meet any existing component of its common forest in two vertices, since the new common vertex would close a cycle. Finally every positive residual column must occur in some mask, and any column occurring in every mask must have residual degree eight.

## 4. Exhaustive multiset test

[Mask checker](../sims/root4maskcheck.cpp) considers all nondecreasing sequences of eight candidate mask indices, allowing repetitions. This quotients only the ordering of the eight outside vertices, with no further symmetry assumptions about the local template.

For each pair of masks S,T, a possible R-edge requires both internal degree targets 9-|S|,9-|T| positive, their common U set S intersect T independent of size <=4, and enough remaining degree to reach two common neighbors after spending one degree on their mutual edge. A possible R-nonedge requires common U set a forest, common count extensible to 4..8, an independent witness pair in each root-link intersection (I3 on the root and these two outside vertices), and b_1(S)+b_1(T)<=h1 by (2). In the edge case there is one more forest test: for x in T minus S, the vertex with mask T becomes a common neighbor of x and the vertex with mask S. It cannot attach twice in the same component of their known common forest N_U(x) intersect S. This also applies with S,T interchanged. These tests give a superset of possible pair adjacencies, never a sufficient assertion.

The recursion maintains remaining column degrees and root surpluses exactly. For each U-pair it retains a lower and upper bound on the number of selected masks containing both: these are max(0,2-c_U) and 4-c_U for an edge, max(0,4-c_U) and 8-c_U for a nonedge. Nonbinding constraints can be omitted. Suffix unions/intersections, zero/full column demands, and the remaining number of slots give safe pruning. Whenever choosing another mask, all pairs with earlier masks must have at least one possible adjacency; every selected mask's internal degree target must be at least its count of forced edges and no greater than its number of possible edges to selected masks plus the remaining slots. Counts are decremented on descent and restored on ascent. At depth eight, a multiset is reported if all column degrees and surpluses are zero and all pair lower/upper bounds are met. There are no probabilistic operations, floating-point comparisons or heuristic cutoffs.

Every actual H yields one of the enumerated local templates and a multiset meeting these necessary conditions. Therefore an exhaustive zero-multiset result proves nonexistence, even though no attempt is made to solve the potentially remaining R-edge constraints.

## 5. Reproduction and outcome

In a fresh writable directory containing the three exact sources, run:

    python3 root4templates.py
    g++ -std=c++20 -O3 root4local.cpp -o root4local
    ./root4local
    g++ -std=c++20 -O3 root4maskcheck.cpp -o root4maskcheck
    ./root4maskcheck

All ran locally to completion on 2026-12-12 (the local compiler also used -march=native, which is not mathematically relevant). Counts:

| Stage | Number |
|---|---:|
| Canonical A side / B side with fixed Q | 113 / 1551 |
| A-B row matrices after initial row tests | 57,250,456 |
| Both-side witness and degree tests | 1,146,980 |
| Relative-rank pivot forest test | 514,801 |
| Local graph feasibility | 474,476 |
| At least one admissible outside mask | 474,396 |
| Column-coverage test (templates written) | 429,327 |
| Complete mask checker templates | 429,327 |
| Complete mask checker recursion states | 875,407,010 |
| Admissible eight-mask multisets | **0** |

Exact generated SHA-256:
    root4sideA.txt 20b5a7076c3d6dd512444886ac5a1c299e544aae59e533af2446a1f586af083b
    root4sideB.txt c9eb54cb75aeb122302c37aa88051334f5a3d47bd7784a4ad109e74faf91f44d
    root4local-survivors.txt cd1831ce8ae1ccecc2fd44b41cae78dacc487ec415b65fba9c827c93c60a7797

Final checker line: DONE templates=429327 nodes=875407010 masksets=0. A separate earlier symmetry-reduced run (not needed for the proof) exhausted 82,709 templates and 128,702,513 states with zero masks. The slower 22e4 CNFs were stopped without UNSAT claims once the mask exhaustion succeeded. This is deterministic finite computation with a mathematical necessity argument, not an LRAT or fully Lean-formalized certificate for this case.

**Theorem:** there is no strict seed of order 22 with maximum degree at most nine. Together with the two order-21 Lean-LRAT exclusions, this gives the new large-order degree-cap-nine exclusion n in {21,22}. Independent review of the analytic reductions and source code is required before promotion to independently verified status.
