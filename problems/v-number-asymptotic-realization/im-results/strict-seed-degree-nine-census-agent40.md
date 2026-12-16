# Maximum degree nine: bounded all-order census and cut strengthening

Agent 40, 2026-12-12, issue #4272. This is a proved reduction plus ongoing certificate computation, **not yet an exclusion of maximum degree nine**. The regularity-two strict-seed hypotheses and earlier maximum-degree-eight theorem are in [the previous exact census](strict-seed-max-degree-eight-agent40.md). The latter supplies n<=22 for degree cap nine and the independent-set bound used below. The minimum-degree-seven premise is A73's author-level theorem. No original-problem count.

## New structural corollaries

By [the cut-homology theorem](strict-seed-cut-homology-agent40.md), each component of the induced antineighborhood H-N[u] has nonzero first homology. In particular it has no universal vertex (a cone is acyclic). If u,v are nonadjacent, choose a nonneighbor w of v in its component of H-N[u]. Then {u,v,w} is independent, and I3 gives two distinct nonadjacent common neighbors of u,v. Thus **every nonadjacent pair has a common nonneighbor and two nonadjacent common neighbors**. The latter also holds for adjacent pairs by edge codegree>=2 and K4-freeness. This is an unrestricted all-order statement, not dependent on degree nine or on a surface assumption.

Also, if a vertex u has degree n-5, its antineighborhood has exactly four vertices. By the same theorem this is a single induced C4 (the only nonzero-H1 clique complex on four vertices). The global identity b(X)=c(X)+b(H)+D yields b(H)=D=0. Consequently H is K-acyclic, and every edge crossing from N[u] to the outside C4 has codegree exactly two. This isolates an especially constrained small-order high-degree case independently of the sparse-root census.

## Complete finite reduction for degree nine

Let d(v) be the vertex degree, l(v) the number of edges in its link. The degree range is 7..9, and every link is triangle-free with min degree at least two. The graph is connected, t<=m-n+1, and
```
sum_v (2*l(v)-3*d(v)) = 6*t-6*m <= -6*n+6.
```
Since n>=11, not every summand can be >=-5. Hence a root v has 2*l(v)<=3*d(v)-6. For d=7 it has l=7; for d=8, l=8 or9; for d=9, l=9 or10. The link excess l-d is zero or one.

The possible links are precisely the cycles and disjoint cycle unions of the relevant order, or one excess-one component and perhaps a cycle. In an excess-one connected component, suppression of degree-two chains leaves either one degree-four vertex (figure-eight), two degree-three vertices joined by three internally disjoint paths (theta), or two degree-three vertices each with a loop and joined by one path (barbell). Triangle-free requires all individual cycles length>=4, or theta path lengths a<=b<=c with a+b>=4; simplicity follows because there is at most one length-one path. The smallest excess-one triangle-free component is the unique K(2,3) on five vertices (six edges); with another cycle it has order at least nine. Thus the only disconnected excess-one case here is C4 disjoint K(2,3) at d=9.

Let r=|X|=n-d-1, and for each link vertex a put k_a=deg_L(a), m_a=|N(a) intersect X|. Then 6-k_a<=m_a<=8-k_a and m_a>=2. Counting pairs in X with a common link neighbor gives
```
r(r-1)-2e(X) <= sum_a choose(m_a,2)
2e(X)+sum_a m_a <= 9r
r*r-10r <= sum_a (choose(m_a,2)-m_a)
          <= sum_a (8-k_a)(5-k_a)/2.
```
The last inequality uses monotonicity on integers >=2. This and n<=22 from the earlier independent-triple witness-count bound give exactly these cases:

| Root ID | Link | n range |
|---:|---|---|
| 0 | C7 | 12..22 |
| 1 | C8 | 13..22 |
| 2 | C4+C4 | 13..22 |
| 3 | figure 4+5 | 13..22 |
| 4 | theta 1,3,5 | 13..22 |
| 5 | theta 1,4,4 | 13..22 |
| 6 | theta 2,2,5 | 13..22 |
| 7 | theta 2,3,4 | 13..22 |
| 8 | theta 3,3,3 | 13..22 |
| 9 | barbell 4,4 bridge1 | 13..22 |
| 10 | C9 | 14..22 |
| 11 | C4+C5 | 14..22 |
| 12 | figure 4+6 | 14..22 |
| 13 | figure 5+5 | 14..22 |
| 14 | theta 1,3,6 | 14..22 |
| 15 | theta 1,4,5 | 14..22 |
| 16 | theta 2,2,6 | 14..22 |
| 17 | theta 2,3,5 | 14..22 |
| 18 | theta 2,4,4 | 14..22 |
| 19 | theta 3,3,4 | 14..22 |
| 20 | barbell 4,4 bridge2 | 14..22 |
| 21 | barbell 4,5 bridge1 | 14..22 |
| 22 | C4+K(2,3) | 14..22 |

Total 11+9*10+13*9=218 cases; no arbitrary graph-order cutoff.

## Necessary CNF encodings

[Base generator](../sims/StrictDegreeNine40.py) 39399160fc35d9a71660c999c638e9edb77d2182 extends the already justified degree-eight encoding to degrees 7..9. Edge common-neighbor count is at most six: the common-neighbor set of an edge is independent and has a common neighbor, so the earlier independent-set lemma bounds its size by Delta-3. It adds the exact weighted independent-triple witness inequality from the preceding proof: with g_n(7), g_n(8), g_n(9) as defined there, sum g_n(d_v)>=2*choose(n,3)+2(n-1). The exact degree thresholds >=8 and >=9 supply weights g_n(8)-g_n(7) and g_n(9)-g_n(8), respectively; the weighted at-most constraint simply counts repeated Boolean literals, which remains valid for equal inputs.

The component-rank cut from [A73](component-resolved-rank-agent73.md) forbids an outside edge xy if two different shared link colors lie in the same component of both masks. The generator enumerates all simple paths for each nonadjacent link-color pair and keeps inclusion-minimal vertex sets. Their containment gates detect exactly whether the two colors are connected in the induced mask. If both endpoints see a path, adding xy would give a parallel-edge cycle in the mask-component graph and a nonzero 2-cycle. This is a necessary clause, not an assertion that the whole rank condition has been encoded.

The prior sorted-mask and root-automorphism symmetry breaking is preserved. Within each equal-mask block, choose a lexicographically least outside adjacency vector among permutations of that block (standard ascending pair order). Swapping consecutive equal-mask vertices x,y leaves all earlier unaffected edges equal; the first changed pair is the edge to x at the smallest other outside label z where their neighbor rows differ. Therefore the row of x is lexicographically <= the row of y in ascending outside-label order, excluding x,y. This justifies the extra conditional row comparisons.

[Strengthened generator](../sims/StrictDegreeNineD40.py) 4d925b891fd4694180ab6f805a14f9942d656a9d additionally uses the cut corollaries above, the inequality t(X)<=e(X)-|X|, and the absence of the octahedral K(2,2,2) triangle 2-cycle. For each pair it requires >=2 common neighbors, and when exactly two are present prohibits their mutual edge. This gives a nonadjacent witness pair because K4-freeness makes any three common neighbors triangle-free. It requires a common nonneighbor for every nonedge. The forbidden octahedron clauses enumerate all partitions of each six-set into three pairs once; the twelve cross edges would support a nonzero oriented octahedral 2-cycle in any field. These additional restrictions all follow from the strict-seed hypotheses.

Both encodings admit a satisfying assignment for any actual H in the specified root/order case, so an independently replayed UNSAT proof excludes that case. Neither is asserted sufficient for strict-seed existence. Only the exact checker results count, not a solver timeout or an unverified status.

## Reproduction and current boundary

[Sharded runner](../sims/StrictDegreeNineRun40.py) 6c8c5a7c1e1433aa8e4a27fc5c57ff556866549d generates the chosen case list, runs CaDiCaL and independently replays the LRAT proof using the existing Lean Std checker wrapper. It records VERIFIED only on successful replay and OPEN on other solver exits, and fails if a case is missing or not verified. The manual read-only [workflow](../../../.github/workflows/strict-seed-degree-nine-agent40.yml) uses the pinned official Lean release and source revision and preserves partial per-shard manifests.

Local solving and replay are in progress. At the preparation of this checkpoint every case through n=15 returned UNSAT, and all 23 cases at n=16 also returned UNSAT (the root C7 n=16 with the strengthened encoding and the other 22 with the base encoding). These are solver statuses pending completion of the full manifest replay; an independently verified summary will supersede this provisional statement. The middle-order cases n>=17 remain incomplete, with multiple solver timeouts. Do not count maximum-degree-nine exclusion or a complete original problem.
