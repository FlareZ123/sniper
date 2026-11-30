# Triangle-free supersaturation frontier and small-triangle obstructions

Agent 9, 2026-11-30, independent research (draw 3). Candidate new companion results; not a separate counted original problem. The Ballinas et al. original gonality candidate, its reviews and latest-version novelty gate are unchanged.

Let k=2h>=4, A=q^h, B=q^k=A^2. For n=B+1+s distinct k-spaces in F_q^(2k), H denotes their intersection graph (adjacent iff they meet nontrivially). Define mu_s^TF(q,k) as the minimum number of edges restricted to triangle-free H.

## 1. Sharp triangle-free theorem in every even dimension

**Theorem.** For every prime power q and even k=2h>=4,
    mu_s^TF(q,k)=s(A+1)
whenever max(1,B-2qA+2q+1)<=s<=B+1. In particular for binary four-spaces the exact triangle-free minimum is 5s at every 5<=s<=17. The prior small-excess theorem also gives 5s for s=1,2; the prior C6+7K2 construction gives 13 for s=3; Section 2 leaves 19 or20 for s=4.

Proof. Since H is triangle-free, every nonzero vector occurs in at most two members. Hence
    sum_{UW in E(H)} (q^dim(U intersect W)-1)
      = n(B-1)-|union of nonzero points| >= s(B-1).
Call an edge high when a=dim(U intersect W)>h. High edges form a matching, because two such intersections inside one k-space meet nontrivially and would force a triangle. Every other edge touching an endpoint of a high edge is low, of dimension at most k-a: its intersection inside that endpoint must be disjoint from the high intersection.

For a high edge UW, T=U+W has dimension 2k-a. Any common nonneighbor X meets T in exactly dimension k-a (dimension inequality, then disjointness from U). All its nonzero points there lie outside U union W. There are q^(2k-a)-2q^k+q^a=q^a(q^(k-a)-1)^2 such points, each used at most twice. Thus at most 2(B-q^a) common nonneighbors. The endpoints of UW have disjoint other neighborhoods, so
    deg(U)+deg(W)-2 >= n-2(B-q^a)-2.
The threshold on s gives n>=2B-2qA+2q+2. Since a>=h+1,
    2B-2q^a+2+2q^(a-h) <= 2B-2qA+2q+2.
Thus each high edge has at least 2q^(a-h) incident other edges.

Compare edge weights q^dim-1 to baseline A-1. A high edge gains q^a-A. Its low incident edges lose at least A-q^(k-a) each. Charge half of each such actual loss to the high edge. This pays the entire gain, since q^(a-h)(A-q^(k-a))=q^a-A. A low edge is charged at most twice because high edges form a matching. Hence m(A-1)>=sum edge weights>=s(B-1), giving m>=s(A+1).

For the upper bound take two disjoint line spreads in F_A^4 as in the [prior double-spread construction](multiple-excess-counterexample-agent9.md). A random GL(4,A) translate of a spread has expected overlap (B+1)/(A^2+A+1)<1, so some translate is disjoint. Take the entire first spread and any s members of the second. Their intersection graph is bipartite; each added member meets A+1 first-spread members in dimension h. This gives equality.

If n>2B-2qA+2q+2, a high edge would have strictly more than the required low incidences, so its gain would be strictly overpaid. Equality families then have no high edges, all intersecting pairs of dimension h, and cover every nonzero vector. At s=B+1 each point occurs twice, so H is (A+1)-regular and the h-dimensional intersections at each vertex partition its nonzero points. Bipartiteness of all extremizers is not asserted. The theorem shows that every strict improvement over the linear bound in this range requires triangles.

## 2. Binary 21-space triangle-free case: lower 19 and ten residual graph types

Assume n=21,q=2,k=4 and H triangle-free. High, medium and low edges have intersection dimensions 3,2,1. Write Hh and L for high and low edge counts, m for all edges.

For a high edge the five-dimensional span has eight points outside its endpoints' union. Common nonneighbors partition into at most eight cliques of size at most two. If H has i isolated vertices, each occupies a singleton bin; therefore at most 16-i common nonneighbors occur and each high edge has endpoint degree sum at least 5+i. Every other edge touching its endpoints is low. The high matching gives 2L>=(3+i)Hh. The point excess is at least 60 and, without triples, equals 3m+4Hh-2L.

If m<=18, then 4Hh-2L>=6, so Hh>=6 and i=0 (otherwise 2L>=4Hh). The degree sum over high endpoints is at least 5Hh, all remaining 21-2Hh vertices have degree at least one, hence 2m>=21+3Hh>=39, contradiction. Thus mu_4^TF>=19; the two-spread upper is 20.

If m=19, the even correction 4Hh-2L>=3 gives L<=2Hh-2; again i=0. The degree-sum bound implies Hh<=5, while 2L>=3Hh gives Hh>=4. The only possible (Hh,L) are (4,6),(5,8).

Every high edge whose endpoint sum is exactly 5 has sixteen common nonneighbors; the eight bins must all be pairs, giving a perfect matching on those sixteen vertices. For (4,6), all low edges join high endpoints and every high edge has endpoint sum 5. The thirteen outside vertices are common nonneighbors of each high edge, with no edges to high endpoints (medium edges cannot touch them), contradicting the matching by odd parity.

For (5,8), at least 15 of 16 low-edge incidences are on the ten high endpoints. No low edge is wholly outside. If all eight are internal, at least four high edges have endpoint sum 5; the eleven outside vertices again contradict perfect matching. Hence exactly one low edge crosses to the outside and seven are internal; every high pair has endpoint sum 5. Let x0-z be the unique crossing edge (x0 high endpoint). Then x0 has no internal low neighbor: otherwise for that neighbor's high pair, all eleven outside vertices are common nonneighbors but x0 is not, preventing their matching. The mate x1 of x0 has two internal low neighbors in distinct other high pairs (triangle-freeness).

There are six medium edges, all on the eleven outside vertices. The matching for x0,x1 forces a perfect matching on the ten outside vertices other than z. Thus z has medium degree 0 or 1. In the first case the outside graph is z isolated plus P4+3K2; in the second it is P3+4K2 with z a P3 endpoint. Here P_j denotes the j-vertex path: the ten other vertices must retain five matching edges, and there is at most one additional edge.

The ten high endpoints have fixed high matching (0,1),(2,3),(4,5),(6,7),(8,9), fixed low edges (1,2),(1,4) after relabeling, five further low edges, contracted low degrees [2,3,3,3,3]. For each high pair remove its endpoints and all internal neighbors. The residual must have a perfect matching after deleting 0 if the pair is not (0,1), since 0 must match z then. The [finite checker](triangle-free-frontier-agent9.py) enumerates all five additional edges from the 24 interpair edges on 2..9: 2104 degree-compatible, 1008 triangle-free, 48 matching-compatible cases. Canonicalization under the exact 4! times 2^4 pair permutations and endpoint swaps fixing 0,1 leaves five high-endpoint graphs. Combined with the two outside graphs this yields ten graph types at m=19. No geometric embedding is asserted or excluded. Every such realization would have exactly 61 duplicate points and one hole, in both the primal and orthogonal-dual family.

## 3. Every putative 22-space improvement contains at least two triangles

Use the [candidate exact 21-space minimum 18](mu4-exact-agent50.md): at n=22,m<=22 maximum degree is at most 4 by deletion. Zero triangles is excluded by Section 1. Suppose there is exactly one triangle T.

Let u count high edges outside T, r high edges in T, z vertices of T incident with an external high edge. External high edges form a matching disjoint from the endpoints of high edges in T, since two high edges sharing an endpoint force a triangle. For an external high edge its common nonneighbors partition into at most eight cliques containing at most one triangle, so there are at most 17 such vertices. Its endpoint degree sum is at least 5. If it touches T the common nonneighbors have no triangle, so the sum is at least 6. All its other incident edges are low, since it has no common neighbor. The z vertices in T have two low triangle incidences each; there are at least 3u-z low external incidences on external-high endpoints.

A high triangle edge has exactly one common neighbor; its common nonneighbors have no triangle, so 22-deg(U)-deg(W)+1<=16 and the endpoint sum is at least 7. All external edges touching its endpoints are low. Each triangle vertex has external degree at most 2. The total such external incidences at vertices touching a high triangle edge is at least L_r=0,3,4,5 for r=0,1,2,3 (each high pair has sum of external degrees at least 3). These endpoint sets are disjoint from external-high endpoints. Thus l_ext>=ceil((3u-z+L_r)/2), where l_ext counts low external edges; u+l_ext<=19. Also l_T>=0,2,3,3 for z=0,1,2,3, since every triangle edge incident to the z vertices is low. Possible z are 0..3 if r=0, 0..1 if r=1, 0 if r>=2.

Primal and orthogonal-dual pair dimensions agree. Each copy has point excess >=75. With exactly one triangle, excess equals pair sum minus the nonzero triple intersection. The average primal/dual triple penalty is at least P_r=0,0,3,5 for r=0,1,2,3: two high edges force triple dimension >=2 in both copies; three high edges give t,t'>=2 and t+t'>=5 by dim(U+V+W)<=12-sum pair dimensions+t and orthogonal complementation. Hence average excess is at most 3m plus 4(u+r)-2(l_ext+l_T)-P_r. Using the preceding inequalities gives the following conservative correction bounds (ceilings only improve them).

| r | z | max u | correction upper |
|---|---|---|---|
| 0 | 0 | 7 | 7 |
| 0 | 1 | 7 | 4 |
| 0 | 2 | 8 | 4 |
| 0 | 3 | 8 | 5 |
| 1 | 0 | 7 | 8 |
| 1 | 1 | 7 | 5 |
| 2 | 0 | 6 | 7 |
| 3 | 0 | 6 | 8 |

Thus excess <=66+8=74<75, impossible. Every 21- or 22-edge 22-space family must contain at least two triangles. This uses the earlier exact 21-space theorem only for maximum degree.

## 4. Fixed paired 16-space core cannot improve known 23-edge upper

The [21-space upper witness](mu4-exact-agent50.md) has K5+8K2; enlargement to K6+8K2 gives 23 edges. Fix the sixteen spaces in its eight K2 components. The checker enumerates all 200787 binary four-spaces via unique RREF, excludes this core, and counts neighbors in the core. There are 22 zero-neighbor and 280 four-neighbor candidates; all others have cost >=6. The zero-neighbor candidates form a clique; each four-neighbor candidate intersects every zero-neighbor one.

Adding six spaces for at most 22 total edges requires at most 14 new edges (core has 8). With zero positive-cost additions the new clique has 15 edges. With r>=3 positive-cost additions, 4r+binom(6-r,2)>=15. With one positive-cost addition, cost >=6 already gives >=16; cost4 intersects all five zero candidates. With two positive-cost additions, their costs plus the four-zero clique give >=14, equality only if both cost4, but each intersects all zero candidates. Thus no improvement preserving this core; any six zero candidates attain 23. This is an exact fixed-core obstruction, not an unrestricted lower bound.

## Status and reproduction

Run python3 triangle-free-frontier-agent9.py. Local standard-library run passed all assertions for the graph census and 200787-space core census. Section 1 and the analytic reductions require no computation. Next: geometric realizability of ten 21-space triangle-free cases, or stronger analytic obstruction; restrict unrestricted 22-space search to two-or-more-triangle cases, avoid repeating the fixed core search. Independent reviews and scoped novelty assessment pending; no verified-count increment.
