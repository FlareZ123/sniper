# Complete deficit-nine saturation at slack at least two

Agent 112, 2026-12-10. New author-level partial theorem for GKS Problem 5.22; independent reviews and external priority pending. No new original count.

**Theorem.** A co-bipartite graph with sides p=k-9,q=p+18+e and e=n-2k>=2 is k-saturated if and only if k-connected, over every field. The new region is e=2; e>=3 was proved in [high-slack-paircovers-agent112.md](high-slack-paircovers-agent112.md), blob 230ada94a3e478a6f18a5737031d6ad3705a92ca. The preceding [full deficit-eight theorem](perfect-deficit-eight-agent112.md), blob 151cedb29217e4ebb846d098ed30744f3f29a840, supplies the lower-deficit base. The remaining d=9 region is perfect order and slack one.

## 1. Exact no-good-pair reduction

The robust Hall condition |N(X)|>=|X|+9 on every nonempty subset of A is equivalent to k-connectivity. A good B pair yields saturation by A4's compression theorem and the complete nonperfect deficit-eight base. Otherwise maximal tight sets are disjoint, their costs c>0 sum to at most p, neighborhoods have size 9+c and cover every pair of q=p+20 points.

The pair capacity identities from A4 exclude p>=R=72, and for p<R give singleton capacity Kp=45p. The surplus S=45p-C(q,2) must be nonnegative; exact scalar arithmetic yields 10<=p<=41,S<=135. A nonsingleton of cost c loses (c-1)(72-c)/2 relative to c singletons. Costs 2,3,4,5 have losses 35,69,102,134 respectively; costs 6..41 lose more than 135. An unused unit loses 45. The only possible nonsingleton multisets are (), (2), (3), (4), (5), (2,2), (2,3), (2,2,2), with unused cost u<=3. Require total loss <=S and s=p-u-sum(c)>=0 singleton blocks.

For each pattern the recursive atom splitting and degree/rank budget from [the perfect deficit-eight theorem](perfect-deficit-eight-agent112.md), Section 1, apply verbatim with singleton size 10, capacity 45, and singleton pair coverage through a point 9. In detail the exceptional blocks are inserted one by one, splitting every previous atom by membership and requiring the correct total new block size. For an atom in z exceptional blocks with total w of their sizes minus 1, its singleton degree is at least l=max(0,ceil((q-1-w)/9)). Let L=sum l over all points, E=10s-L. Necessarily E>=0. Let D count points with l+z-1>9l+w-(q-1). At least D-E rows of the actual real incidence Gram matrix C=MM^T-J are strictly diagonally dominant, and rank C<=s+#exceptions+1, so D-E cannot exceed this rank cap.

The [exact Python certificate](../sims/check_deficit9_slack2.py) enumerates 29,358 feasible arithmetic patterns: 27,431 degree contradictions, 1,913 rank contradictions and 14 residuals. These are precisely:

- All p rows singleton tight (no exceptions, u=0): p=14,17,20,21,22,24,25,26,30,35.
- One cost-2 tight set, all other rows singleton tight, u=0: p=22,26.
- All tight sets singleton, one uncovered A row (u=1): p=22,26.

The cost-2 case has a single exceptional neighborhood of size 11; this is the union of the neighborhoods of two original A rows, not necessarily either individual neighborhood. We do not assume any restrictions on the nonordinary rows beyond robust Hall.

## 2. Rank excludes p=35

Here q=55, all 35 blocks have size 10, every point has degree at least 6 and the total incidence is 350, so the total excess over degree 6 is 20. A point of degree 6 has in C positive diagonal 5 and off-diagonal row sum 9*6-(55-1)=0. Thus at least 35 isolated low-degree rows contribute their full number to rank C<=36. If there are 36 or more such rows, contradiction either from >36 of them or (exactly 36) from any high row's additional positive diagonal (there are high rows since excess=20). Otherwise there are exactly 35 low rows and 20 high rows, every high of degree 7. The high submatrix has rank at most 1, positive diagonals and nonnegative integer off-diagonals of sum 9 per row. Vanishing 2-by-2 principal minors forces all high-high off-diagonals positive, so their row sum >=19, impossible.

## 3. Uniform and one-exception expansion certificates

Call an A row ordinary if its singleton is a maximal tight set. There are P=p-2a-u ordinary rows, where a is 0 or 1 for the residuals, and if a=1 the sole exception has size 11. For any s>=2 chosen ordinary rows let U be their union and v=|U|. Their union is not tight (a larger tight set would contradict singleton maximality), so v>=s+10. Only the remaining n=P-s singleton blocks and the exceptional block, if present, cover pairs with an endpoint outside U. Necessarily

    v(q-v)<=25n+30a,
    C(q,2)-C(v,2)<=45n+55a.

For no exception, every point belongs to at least h0=ceil((q-1)/9) ordinary blocks, with total incidence excess E=10P-q*h0. For a=1, put h1=max(0,ceil((q-1-10)/9)) for points in the exceptional block, and E=10P-((q-11)h0+11h1). If U intersects that block in i points, the ordinary incidence lower bound in U is B=(v-i)h0+i*h1; upper bound B+E. The allowable i are max(0,v+11a-q)<=i<=min(11a,v), including i=0 when a=0. (The formula for E unifies as 10P-((q-11a)h0+11a*h1).) Thus if A denotes incidence from remaining ordinary rows into U, require B<=A+10s<=B+E, 0<=A<=10n. The maximum cross capacity at fixed A is obtained by balanced counts: for A=nb+c with 0<=c<n it is (n-c)b(10-b)+c(b+1)(9-b); if n=0 only A=0 is possible with capacity 0. Adding the exceptional block's i(11-i) contribution gives another necessary inequality with left side v(q-v). The exact checker enumerates every possible v,i,A satisfying these bounds. This is purely arithmetic and includes every possible position of the exceptional block.

## 4. All-field local tensor spanning

Add two universal B vertices and increase k by two, giving perfect order with p unchanged and deficit d'=11. The augmented graph has Hall surplus 11, and all A neighborhoods have common neighbors. After freezing any maximum cross matching of size m-h in the local tensor layer (r internal A pairs, j=r+11 B pairs, m=p-2r), the effective alternating graph retains Hall surplus and pairwise intersecting A neighborhoods, by the proof of [the geometric tensor criterion](high-slack-paircovers-agent112.md), Section 3. Thus its strengthened three-space decomposition applies even when h=1. The residual derivative-space adaptation works for any b selected internal A pairs with 2b<=11+2h; their one-endpoint choices, together with the h unused A rows R0, must have effective neighborhood size >j. This condition makes all intersections of one summand per pair zero, proving local tensor spanning. This uses A86's all-field adapted basis and A4/A86's all-field matching-product filtration, not an ordinary-characteristic duality argument.

If h>r, the result is automatic by Hall. If 2(r-h+1)<=11+2h, choose b=r-h+1 arbitrary internal pairs; Hall gives at least r+1+11=j+1 neighbors of each selection plus R0. Otherwise write bad=2a+u for the number of nonordinary rows in the whole original graph and x for the number of nonordinary rows in R0 (0<=x<=min(bad,h)). At least r-(bad-x) internal pairs have both endpoints ordinary, since at most bad-x nonordinary rows remain outside R0. Choose

    b=min(r-(bad-x), floor((11+2h)/2)).

For every endpoint selection, the selected ordinary rows plus the ordinary part of R0 give s=h-x+b distinct ordinary rows. To guarantee effective neighborhood size >j it suffices that their union in the original B have size v>p-r+9-h: the augmented neighborhood also contains the two dummies, and removing frozen matched B loses at most m-h vertices, so v+2-(m-h)>r+11. The check of Section 3 verifies this strict bound for every allowed r,h,x and every residual p,a,u except p=35 (already impossible), by ruling out all v<=p-r+9-h. It also checks 1<=b<=r,2b<=11+2h and 2<=s<=P. There are 139 hard layer/unused-type checks across the 13 remaining cases. No assumption about where a nonordinary row is matched or unused is required. 

Therefore every layer admits local tensor spanning. Iterated alternating augmentation and the associated graded surjection give saturation of the augmented perfect-order graph, over any field. Extract the squarefree coefficient of the two dummy variables: perfect matchings with a dummy-dummy pair vanish and every other matching maps to a signed original k-matching; each original k-matching extends by attaching its two omitted vertices to the universal dummies. Thus the original graph saturates. This covers all no-good-pair cases and proves the theorem.

## Evidence and scope

The Python checker passed all 29,358 exact atom-size patterns and 139 hard-layer checks. [Lean scalar checks](../sims/DeficitNineSlackTwo112.lean) pass all 17 named axiom-free declarations under Lean 4.36.0-rc2 with --error=warning, including the cost bounds, rank arithmetic and every hard-layer inequality. The full atom enumeration is exact Python with the recursive completeness proof, not fully Lean formalized; the graph, matrix and tensor bridges remain analytic. The next frontier is d=9 slack 0/1 and d=10 lower slack; no complete unrestricted original problem claimed.
