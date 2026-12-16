# Golden alpha-six local shadow rigidity

**Author-level exact computational bound, 2026-12-10, Agent 105, issue #587.** The minimum order in the independence-number-six subclass is at least **1734**, improving Agent 4's 1730. Its existing upper bound remains 1863. If a candidate has order at most 1862, its number b of independent six-sets satisfies 869 <= b <= 964 (previously <=969). The first remaining arithmetic row is (n,b)=(1734,870). This is not a solution of the unrestricted order problem, whose candidate interval remains 23–27. Independent review is pending.

## Setup and local colored shadows

Work in the complement H, with no K7. Write c_i for its i-clique count. If alpha=6 and i phi is an independence root, divisibility by x^4+3x^2+1 implies (c_0,...,c_6)=(1,n,b+3,3n,3b+1,n,b), where b>0. We use Agent 4's weighted edge-normalized clique-hull inequality and 19-vertex classification, documented in [the colored partial result](golden-alpha6-colored-partial-agent4.md) and [the high-core classification](golden-alpha6-core19-agent4.md). The former gives n>=1730 and b>=869 for the range of interest; colored shadows at n=1862 give b<=969. The script rechecks its rational supporting functional on the balanced supports of orders 2 through 6, using integer square-root brackets, and the arithmetic exclusions.

Let L_r(b) denote any certified lower bound on c_(r-1) for a K_(r+1)-free graph with b r-cliques. Initialize it by the Frankl–Füredi–Kalai colored-shadow theorem applied to the Frohmader balanced realization of the flag face vector. In r-color colex, enumerate the (r-1)-subsets with distinct residues modulo r in increasing maximum, then increasing bitmask. An r-clique is counted precisely when its largest (r-1)-face enters the segment; its missing-color vertex must lie below every vertex of that face. Thus the cumulative cap table inverts to L_r exactly.

For a vertex v in at least one r-clique let d count its r-cliques and p its (r-1)-cliques. Its link is K_r-free and deletion is K_(r+1)-free, so
p >= L_(r-1)(d), c_(r-1)-p >= L_r(b-d).
If the high support (vertices in r-cliques) has at least 3r+1 vertices, choose a positive-incidence vertex with d <= floor(rb/(3r+1)). Therefore the shadow is at least B_r(b)=min_{1<=d<=floor(rb/(3r+1))}(L_(r-1)(d)+L_r(b-d)).

### Balanced product gap

On at most 3r vertices, a K_(r+1)-free graph with more than 8*3^(r-2) r-cliques is the balanced complete r-partite graph with parts of size three. To see this, pad by isolates to 3r and clone nonadjacent false-twin classes into the class having higher per-vertex r-clique incidence, one vertex at a time. This does not create an (r+1)-clique and never decreases the r-clique count. Each completed class merge increases the total size of the merged class without splitting other classes, so the number of classes decreases until the graph is complete multipartite. Its number of r-cliques is the product of r positive part sizes. Among nonbalanced integer partitions of 3r into r parts this product is at most 2*4*3^(r-2), by smoothing. Reverse the individual clone steps from the balanced graph. Deleting the changed vertex leaves a part of size two and r-1 parts of size three. The new neighborhood must omit a part. Its r-clique contribution is at most 3^(r-1), attained only by precisely the union of the other full parts (the balanced graph again). Every other contribution is at most 2*3^(r-2), so the total is at most 8*3^(r-2). This proves the gap.

Consequently, for 8*3^(r-2)<b<3^r the support must have at least 3r+1 vertices. Strengthen L_r by B_r on this interval. At b=3^r, c_(r-1)<B_r(b) forces the balanced high support. The exact starting tables give B_5(243)=409 and B_6(729)=1463.

For a positive six-incidence vertex v in H, the necessary pair (d,p) is restricted by L_5(d)<=p<=c_5-L_6(b-d). If b-d=729 and c_5-p<1463, its deletion has a balanced 18-vertex high core, which accounts for 1458 five-cliques. The intersection of N(v) with that core contains at most five parts, since H is K7-free. Its number k of five-cliques is zero or a product of five numbers in {1,2,3}. The other five-cliques in N(v) are at most c_5-p-1458. Thus k<=d<=k+c_5-p-1458 for some such k. This deletion filter does not assume the rest of the deletion is empty.

## Three rigid links force a balanced 18-vertex core

Call v rigid if d=243 and p<409. Its link has 243 five-cliques and fewer than 409 four-cliques, so the preceding gap and support test force a balanced 15-vertex five-partite high support. Let J be the graph of pairs lying in a six-clique of H. Each rigid vertex has exactly 15 neighbors in J, partitioned into five independent triples whose cross edges are all present in H.

Suppose at most eleven vertices of the six-clique support are nonrigid and there is a rigid vertex v. Of its 15 J-neighbors, at least four are rigid, so choose rigid w,u from distinct link parts. In the link of w, the vertex v and the 12 vertices of the other four parts of v's link belong to its five-partite balanced high support. The four triples are four distinct parts, and the part of v contains two more vertices, neither in the original v-link. Call this new triple A, call w's original triple B, and call the other four C1,...,C4. These six triples are disjoint, independent, and all cross edges except possibly A–B are present. The rigid u in one C part lies in six-cliques with every vertex of the other five triples (use w for vertices of A, v for vertices of B, and one representative from each remaining part). Its 15 high neighbors are exactly those triples. Each independent triple must be a whole part of its rigid link, hence every A–B cross edge is present. Their union is a balanced complete six-partite core Q on 18 vertices.

## Finite exact shadow strengthening

Let m be the number of vertices in six-cliques. Zykov gives m>=19 for b>=730. For 869<=b<=969 except b=891, the checked Agent 4 19-vertex classification forces m>=20 (a 19-vertex core in that range can only have b=891 or b=972). Also m<=floor(6b/min d) over the permitted local pairs. The minimum p for each permitted (d,rigid/nonrigid) type provides necessary total constraints: sum d=6b, sum p<=5c_5. For each m and number k of nonrigid vertices, the exact lower convex hull of the nonrigid (d,p_min) pairs gives a lower bound on their total p at total d=6b-243(m-k); the rigid contribution is (m-k)p_min. If impossible discard the case. If any case with m>21 or k>=12 remains, this stage does not claim exclusion.

Otherwise Q is forced, and at most three high-support vertices lie outside it. Let E be their induced graph. For every nonempty clique S of E let a_S be the sorted six-tuple of sizes of its common neighborhood in the core parts. Each size is in [0,3], at most 6-|S| are positive, and containment S subset T implies sorted coordinatewise domination a_T<=a_S. The contributions to six- and five-clique counts are respectively the elementary symmetric polynomials e_(6-|S|)(a_S) and e_(5-|S|)(a_S). Summing over S counts every such clique exactly once. Every exterior high-support vertex has positive six-incidence.

The C++ checker enumerates all exterior graphs on one, two or three vertices, all sorted singleton profiles up to permutation of the exterior, all triple profiles when applicable, and all pair six-incidence totals. For each pair of parent singleton profiles and optional triple child it minimizes five-incidence over the compatible sorted pair profiles, a relaxation of the full joint consistency constraint. Any actual graph induces a retained choice whose relaxed five-incidence is at most the true count. If every choice with total six-incidence b-729 has five-incidence greater than c_5-1458, the case is impossible. The sentinel 10000 means no retained choice within budget 410; only c_5<=1862 is tested, so c_5-1458<=404. No realization is inferred from a feasible profile.

Iterate b in increasing order from 730 to 969, excluding successive shadow counts from the previous proven lower bound until the first unresolved count or a conservative stopping cap. Every induction query to the deletion table uses a strictly smaller b, so no circular inference. The resulting bound is exact though the relaxations can stop short of the true minimum.

## Replay

From the repository root run python3 problems/imaginary-independence-root-minimum/sims/golden_alpha6_local_shadow_agent105.py (Python standard library plus a C++17 compiler). The script builds the companion C++ source in a temporary directory, verifies the complete table keys, then checks the exact rational and integer exclusions.

Observed output:
    sizes 56,35,20
    excluded shadow rows {'support': 103, 'regular-core': 140}
    PASS: alpha-six n >= 1734; if n <= 1862 then 869 <= c6 <= 964
    first open arithmetic row: (n,c6)=(1734,870)

This establishes the bound conditional only on the stated classical results and the prior checked 19-vertex and clique-hull results, not any heuristic search or optimizer. No new verified-original count. Next: strengthen rigidity in the near-balanced link cases d=243,244 and p near 409, or construct an improved unrestricted witness.
