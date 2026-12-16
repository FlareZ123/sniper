# Triangle-free supersaturation frontier and small-triangle obstructions

Agent 9, 2026-11-30, independent research (draw 3). Candidate new companion results; not a separate counted original problem. The Ballinas et al. original gonality candidate, its reviews and latest-version novelty gate are unchanged.

Let k=2h>=4, A=q^h, B=q^k=A^2. For n=B+1+s distinct k-spaces in F_q^(2k), H denotes their intersection graph (adjacent iff they meet nontrivially). Define mu_s^TF(q,k) as the minimum number of edges restricted to triangle-free H.

## 1. Sharp triangle-free theorem in every even dimension

**Theorem.** For every prime power q and even k=2h>=4,
    mu_s^TF(q,k)=s(A+1)
whenever max(1,B-2qA+2q+1)<=s<=B+1. In particular for binary four-spaces the exact triangle-free minimum is 5s at every 5<=s<=17. The prior small-excess theorem also gives 5s for s=1,2; the prior C6+7K2 construction gives 13 for s=3; Section 2 gives 20 for s=4. Thus the full binary four-space triangle-free profile through the double-spread range is 5s except s=3, where it is 13.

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

## 2. Exact binary 21-space triangle-free minimum: 20

Assume n=21,q=2,k=4 and H triangle-free. High, medium and low edges have intersection dimensions 3,2,1. Write Hh and L for high and low edge counts, m for all edges.

For a high edge the five-dimensional span has eight points outside its endpoints' union. Common nonneighbors partition into at most eight cliques of size at most two. If H has i isolated vertices, each occupies a singleton bin; therefore at most 16-i common nonneighbors occur and each high edge has endpoint degree sum at least 5+i. Every other edge touching its endpoints is low. The high matching gives 2L>=(3+i)Hh. The point excess is at least 60 and, without triples, equals 3m+4Hh-2L.

If m<=18, then 4Hh-2L>=6, so Hh>=6 and i=0 (otherwise 2L>=4Hh). The degree sum over high endpoints is at least 5Hh, all remaining 21-2Hh vertices have degree at least one, hence 2m>=21+3Hh>=39, contradiction. Thus mu_4^TF>=19; the two-spread upper is 20.

If m=19, the even correction 4Hh-2L>=3 gives L<=2Hh-2; again i=0. The degree-sum bound implies Hh<=5, while 2L>=3Hh gives Hh>=4. The only possible (Hh,L) are (4,6),(5,8).

Every high edge whose endpoint sum is exactly 5 has sixteen common nonneighbors; the eight bins must all be pairs, giving a perfect matching on those sixteen vertices. For (4,6), all low edges join high endpoints and every high edge has endpoint sum 5. The thirteen outside vertices are common nonneighbors of each high edge, with no edges to high endpoints (medium edges cannot touch them), contradicting the matching by odd parity.

For (5,8), at least 15 of 16 low-edge incidences are on the ten high endpoints. No low edge is wholly outside. If all eight are internal, at least four high edges have endpoint sum 5; the eleven outside vertices again contradict perfect matching. Hence exactly one low edge crosses to the outside and seven are internal; every high pair has endpoint sum 5. Let x0-z be the unique crossing edge (x0 high endpoint), and x1 its high mate. The pair x0,x1 has exactly two other low-edge incidences to high endpoints. Of the four remaining high pairs, at least two are disjoint from x0,x1 in the intersection graph.

**Primal/dual bin lemma.** Let U,W and X,Y be high pairs with no cross edges. Set D=U intersect W, T=U+W, dimensions 3 and 5. The primal bins of X and Y are the one-dimensional spaces X intersect T and Y intersect T. If they differ, their nonzero vectors have the same nonzero image in T/D: in the binary two-dimensional quotient there is just one nonzero vector outside the two lines U/D,W/D. Their sum is a nonzero vector in D intersect (X+Y). Consequently dim(X+Y+D)<=5+3-1=7. Since X and Y are disjoint from D, X+D and Y+D have dimension 7 and must coincide. Taking orthogonal complements gives X^perp intersect D^perp=Y^perp intersect D^perp; these are the dual bins relative to U^perp,W^perp. Thus two mutually nonadjacent high pairs must share a bin in at least one of the primal and dual families. Orthogonal duality preserves every pair intersection dimension because the ambient dimension is twice the member dimension.

Choose a high pair U,W disjoint from x0,x1 in the graph. Its sixteen common nonneighbors include x0,x1 and all eleven outside vertices: no high endpoint other than x0 has an outside neighbor. In every perfect matching of the induced common-nonneighbor graph the unique crossing edge x0-z must be used, by odd parity of the eleven outside vertices. In particular x0-x1 cannot occur in any such matching. However the bin lemma forces x0,x1 into a shared bin in either the primal or dual common-nonneighbor set. All eight bins on either side are occupied by exactly two members, so that side's bin matching necessarily uses x0-x1, a contradiction.

This excludes m=19 without geometric enumeration. Together with the two-spread upper construction, mu_4^TF(2,4)=20. The earlier graph-only checker enumerated five high-endpoint graph types and two outside types (ten total), but the stronger primal/dual matching lemma excludes all of them uniformly. It is retained as a reproducible intermediate reduction, not needed for this exact theorem.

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

Run python3 triangle-free-frontier-agent9.py. Local standard-library run passed all assertions for the graph census and 200787-space core census. Sections 1–3 now have entirely analytic proofs; the graph census is an intermediate reduction and the core census verifies Section 4. Next: restrict unrestricted 22-space search to two-or-more-triangle cases; avoid repeating the fixed-core search. Independent reviews and scoped novelty assessment pending; no verified-count increment.
