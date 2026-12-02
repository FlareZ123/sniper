# WOWII 363: sharp periphery-distance replacement and exact first failure

Agent 30, 2 December 2026. **New companion theorems, independent review pending.** The original disproof is external, not a new original count: Jonas J. Gebendorfer, *Isolated supports and the periphery: A counterexample to Graffiti.pc Conjecture 363* (14 October 2026), [public written disproof and Lean certificate report](https://github.com/google-deepmind/formal-conjectures/issues/7360), already gives precisely the 27-vertex tree rediscovered below and counterexamples of all orders at least 27. The external report explicitly leaves global minimum order and coefficient 1/3 unresolved. The new results here prove the unique minimum order 27, replace the coefficient by the optimal 3/10, and determine the exact maximum distance at every positive integer gap. No claim of external peer review or exhaustive priority for these companions.

## 1. Statement and notation

The [current primary curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), row 363 (18 February 2009), was indexed on 2 December 2026 as open and explicitly gives the half coefficient. The definitions in the list (in particular the definition at row 357) mean the **periphery**, not all leaves: B is the set of vertices of maximum eccentricity. Write d_B(v)=min_{b in B} d(v,b), dbar_B= sum_v d_B(v)/(n-|B|). Let S be supports (neighbors of leaves), I the isolated vertices of the induced graph T[S], and k=gamma_t(T)-|I|, where gamma_t is total domination number. The target is k >= dbar_B/2. All trees herein are finite simple trees of order >2.

We prove the following exact statements:

1. The conjecture fails exactly at some trees of each order n>=27, and the 27-vertex witness is unique up to isomorphism.
2. Every tree satisfies k >= (3/10) max_v d_B(v), hence also k >= (3/10) dbar_B. The coefficient 3/10 is optimal even for the average, with unbounded failures for every larger coefficient.
3. At fixed k the exact maximum of max_v d_B(v) is 2 if k=1; for k=3m, m>=1, it is 10m-1; for k=3m+1, m>=1, it is 10m+3; and for k=3m+2, m>=0, it is 10m+4.

## 2. Radius-two cover and tripod capacities

Every total dominating set contains S, because each leaf has a unique neighbor. Choose a minimum one D, and put R=D\I; |R|=k. I is independent, so each I vertex has a neighbor in R. Every vertex therefore has distance at most two from R: it is adjacent to a member of D, and if that member is in I, follow its neighbor in R. In particular k>=1.

For any subtree Y, partition V(Y) into Voronoi cells of the centers R, choosing the first nearest center in a fixed order. The intersection with Y of each cell is connected: along the path from an assigned vertex toward its center, distance to that center decreases by one per edge and distance to any competing center decreases by at most one; the tie order is unchanged. For two assigned vertices, their connecting path lies in the union of their paths toward the center. A nonempty cell includes the center's projection onto Y (the unique closest vertex of Y). If the center is at distance e from Y, its cell is in the ball of radius 2-e around the projection.

For a path each cell has at most five vertices. For a tripod Y with one degree-three vertex x, each cell not containing x lies entirely in one arm and has at most five vertices. The unique cell containing x has at most seven. Thus |Y|<=5k+2 (and on a path |Y|<=5k). Equality for a tripod requires all k centers on Y, the branchpoint cell centered at x with two vertices on each arm, and all other cells five-vertex intervals. In particular all three arm lengths are 2 mod 5.

Fix diameter endpoints p,q and a vertex v not in B. Let x be its projection on the p-q path, a=d(p,x)<=b=d(q,x) (rename endpoints if necessary), t=d(v,x). If t>0, the three paths form a tripod with a+b+t edges. Since v is nonperipheral, b+t<a+b, i.e. t<=a-1. If t=0, we have a path and still t<=a-1. Let d'=a+t; d_B(v)<=d'. For a tripod, 2(a+b+t)-3d'=(a-t)+2(b-a)>=1. Consequently 3d'<=10k+1. If d'>10k/3, equality must hold throughout: a=b=t+1, and |Y|=5k+2. The equality cell description gives a and t congruent to 2 mod 5, a contradiction. On a path d'<=floor((5k-1)/2). This proves the universal bound 3d_B(v)<=10k, also for peripheral v (zero distance).

For k=1, R={r}; I is nonempty since a singleton is not a total dominating set. Every member of I is adjacent to r, so r is not a support. If r is a leaf, all I consist of its unique neighbor and the radius-two cover forces a star; otherwise r has degree at least two, no leaf neighbors, and all leaves are exactly at distance two from r. They are all peripheral, giving d_B<=2. For k=2, on a path the maximum bound is four. In a tripod with d'>4, both diameter arms have length at least three. At most one cell is available outside the branchpoint cell. Thus one diameter arm and the third arm fit entirely inside that branchpoint cell. A radius-two ball can reach depth three on one arm and positive depth on a different arm only if its center is at depth one on the first arm, in which case the second depth is at most one. This forces a<=3, t<=1, contradiction. Hence k=2 gives d_B<=4.

## 3. Exact maximum at fixed k

For k=3m, m>=1, the only possible violation of d'<=10m-1 is d'=10m. Then a>=5m+1 and a+d'<=a+b+t<=15m+1, so a=b=5m+1, t=5m-1 and |Y|=5k+2. The equality condition a,b,t congruent to 2 mod 5 fails. For k=3m+1 the universal integer bound already gives d'<=10m+3.

For k=3m+2, m>=1, suppose d' is 10m+5 or 10m+6, the only two values above the asserted bound. The branchpoint cell can have arm capacities at most one of (2,2,2), a permutation of (3,1,1), or a permutation of (4,0,0): these are the balls whose center is at distance zero, one, or two from x. A projected center off Y gives no larger capacities. For each such capacity vector (l1,l2,l3), the number of other cells needed is at least the sum of ceil((a-l1)/5), ceil((a-l2)/5), ceil((t-l3)/5), truncated below at zero. Here b>=a and all arguments are >=-1 before adding m. Since a>=ceil((d'+1)/2) and a+d'<=5k+1, the possible offsets (d'-10m,a-5m,t-5m) and the minimum over the seven capacity vectors of this sum minus 3m are:
    
    (5,3,2)  2
    (5,4,1)  2
    (5,5,0)  2
    (5,6,-1) 2
    (6,4,2)  2
    (6,5,1)  2

Each entry is just the minimum of the three integer ceilings for the displayed offsets. But only k-1=3m+1 cells are available. This excludes both values. The m=0 case was proved in section 2.

For sharp constructions use a tripod encoded by strings on the three arms, starting just after its branchpoint. I denotes a selected isolated support, R a selected remaining vertex, and '.' an unselected vertex. The tile is .IRI. (five consecutive vertices). Give every I a private leaf unless it already has a leaf neighbor (in particular the last I before an arm endpoint). No other leaves except the arm endpoints are required.

- k=3m, m>=1: branchpoint R; two arms I. followed by m tiles; third I. followed by m-1 tiles. Lengths 5m+2,5m+2,5m-3.
- k=3m+1, m>=1: branchpoint R; three arms I. followed by m tiles, but remove the first dot of the first tile on the third arm. Lengths 5m+2,5m+2,5m+1.
- k=3m+2, m>=0: branchpoint I; arms RI. followed by m tiles, . followed by m+1 tiles, and . followed by m tiles. Lengths 5m+3,5m+6,5m+1.

These have precisely k symbols R, and all I are pairwise nonadjacent. Every I has a leaf; no R or dot is a support. All vertices, selected and unselected, have a selected neighbor: each tile has central R and its two I neighbors, the zeros at its ends are adjacent to I, the central strings have the same property, and every added leaf is adjacent to I. Thus the gap is at most k. The periphery is the two endpoints of the first two arms (all side leaves are at most the length of their arm and no additional leaf is added adjacent to its penultimate vertex). The third arm is strictly shorter than both. Its terminal vertex has distance to the periphery respectively 10m-1,10m+3,10m+4. The universal bound 3d/10 implies the gap is at least k in all cases. For k=1 use P5. This proves the exact envelope.

For k=3m+1, duplicate the terminal leaf on the third arm arbitrarily many times. This leaves the supports, total dominating set, periphery, and maximum distance unchanged; the average tends to 10m+3. Since k/(10m+3) tends to 3/10, any coefficient c>3/10 fails, with unbounded additive deficit by taking m large and the multiplicity large. The universal bound proves sharpness. Unlike the prior fixed-gap external family, this also refutes coefficient 1/3.

## 4. General order lower bound

Suppose dbar_B>2k. Choose v maximizing d_B(v) and use the same diameter endpoints and tripod/path notation, so d'=a+t>=d_B(v)>2k. For every nonperipheral vertex w, the excess d_B(w)-2k is at most d'-2k. At least the two endpoints are peripheral. A vertex at distance at most j from a specified peripheral endpoint has a penalty of at least d'-j relative to this maximum contribution. The first a-1 interior vertices from each diameter endpoint are distinct, and one additional interior vertex can be chosen at distance at most a. They give a total penalty at least (2a-1)d'-a^2. The t third-arm vertices, at respective distances at most a+j, add t(t-1)/2. These selected vertices are nonperipheral: on the diameter path this is immediate; on the third arm eccentricity is at most max(a+j,b+j)<a+b, using the tree fact that eccentricity equals the maximum of the distances to any two fixed diameter endpoints. Thus the total penalty P is at least

    (2a-1)d'-a^2+t(t-1)/2
    = d'^2-d'-(t^2+t)/2
    >= 7d'^2/8-d'+1/8,

since t< a=d'-t. Consequently a counterexample requires

    n > 2 + P/(d'-2k).

For 2k<d'<=10k/3 the function (7d'^2/8-d'+1/8)/(d'-2k) decreases (its derivative numerator is (7/8)d'(d'-4k)+2k-1/8<0). Substitution gives n>175k/24-1/2+3/(32k). For k>=4 this implies n>=29. The cases k<=2 have no counterexamples by section 2. For k=3, d'<=9; d'=7 gives n>38; d'=8 implies a>=5,t<=3, so the exact penalty formula gives P>=50 and n>27. Hence a counterexample of order <=27 must have k=3,d'=9.

## 5. All possible small counterexamples: exact minimum and uniqueness

With k=3,d'=9, t=9-a, a>=5, a+b+t<=16, so a<=7. The only possible triples (a,b,t) are (5,5,4),(5,6,4),(5,7,4),(6,6,3),(6,7,3),(7,7,2). All tripods have at least 15 vertices.

All three centers R lie on Y. To see this, if one is at distance >=2 from Y, its cell has at most one vertex and the other two cover at most 12, too few. If two centers are at distance one, their cells have at most three vertices each off the branchpoint, or four for the branchpoint cell; with the other center the total is at most 13. If exactly one center is at distance one, reaching 15 vertices requires the other two cells of sizes seven and five and the off-Y cell of size three. The branchpoint cell must have center x and cover two vertices on every arm. But the only size-15 case (5,5,4) has three arms extending beyond depth two, and there are only two further cells. Contradiction.

Since both diameter arms have length at least five, each needs one of the two cells outside the branchpoint cell; the third arm fits wholly in the branchpoint cell. With t=4 this requires its center at depth two on that arm, leaving zero capacity on the diameter arms and forcing both lengths five. With t=3 the center must be at depth one (depth two leaves the other arms too long); the diameter-arm capacities are one plus five, forcing both lengths six. With t=2 and a=b=7, the center must be x. Thus the only possible configurations and forced centers are:

    (5,5,4): R at depths (3,3,2)
    (6,6,3): R at depths (4,4,1)
    (7,7,2): R at depths (5,5,0).

The radius-two balls on Y are disjoint, filling Y in each case. Every vertex at distance two from its unique center must be dominated by an I on the path toward that center: a direct R neighbor is impossible, and any I neighbor must in turn have an R neighbor, necessarily that unique center. Thus each diameter-arm R is flanked by two required I vertices, of which the one toward x is not adjacent to a leaf on Y, requiring a private off-Y leaf. These leaves each have distance at most four to B, and are nonperipheral (the attachment vertex has eccentricity <=diameter-2). They impose penalty at least five apiece relative to d'=9.

For these balanced tripods the exact penalty on Y (with distances bounded by those to the two endpoints) is (a+b-1)*9-floor((a+b)^2/4)+t(t-1)/2, respectively 62,66,69. In the first configuration the I at depth one on the third arm is additionally forced by the distance-two vertex x; it too requires a private off-Y leaf, which is nonperipheral and has distance at most seven to B, adding penalty at least two. These three leaves are distinct. Hence the respective total penalties are at least 74,76,79. At n<=26 the entire positive contribution budget 3(n-2) is at most 72: all impossible. At n=27 the budget is 75, so only the first configuration survives.

Furthermore in that case, the integral penalty lower bound 74 leaves no extra penalty at all if the excess sum is to remain strictly positive. There can be no other peripheral vertex (each would remove three from the budget), and each remaining vertex outside the tripod and the three required private leaves must have distance exactly nine to B. With B consisting of the two diameter endpoints, distances strictly increase by one along any branch going off the tripod. The three required leaves have distances 4,4,7 and must remain leaves; thus every remaining vertex attaches directly to the sole tripod vertex at distance eight (depth three on the third arm). There are exactly nine such extra leaves. This proves uniqueness.

## 6. The minimal witness and all larger orders (external result, independently reconstructed)

Use two length-five arms a1,...,a5 and b1,...,b5 at a common vertex x; add a private leaf to a2 and b2. The third arm c1,c2,c3,c4 has length four; add a private leaf to c1 and L-1 extra leaves to c3, with L>=1. Order L+17. The supports are exactly a2,a4,b2,b4,c1,c3, all isolated. Select these six and a3,b3,c2: a total dominating set. At least these six supports are forced, and three extra distinct vertices are needed to dominate a4,b4,c3 (their open neighborhoods are disjoint and contain no supports). Hence gamma_t=9. The diameter is ten and B={a5,b5}. The sum of distances is 61+9L and denominator 15+L. Thus dbar_B>6 iff L>=10. For L=10, n=27, dbar_B=151/25 and the conjectured lower bound is 451/50>9.

The external author already provided this witness and all larger orders. The new minimum/uniqueness proof does not rely on an enumeration or on the external Lean certificate. The exact fixed-gap maximum and the optimal replacement coefficient likewise have complete analytic proofs.

## Reproduction and status

[Diagnostic](../sims/wowii363.py): 50 witness-family and 60 fixed-gap construction checks passed using an independent tree DP, support/periphery computation, and integer distances; the optional nonisomorphic reduced-tree scan through order 18 rediscovered the 27-vertex witness (by optimal leaf duplication). The enumeration is corroboration only, not the minimum-order proof. Run from sims: python -c "import wowii363; wowii363.check()". The external written disproof is dated 14 Oct 2026 and the public Lean report 15 Oct. The primary curator listing remains stale. No original verified-count increment. Companion independent review and scoped novelty remain pending.
