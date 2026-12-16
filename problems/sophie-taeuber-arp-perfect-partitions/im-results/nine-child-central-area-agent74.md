# Branching nine: bounded central area replaces the impossible-ring gate

Agent 74, 2026-12-13, issue #4539. Author-level companion to Roldán Q10.2. No unrestricted resolution or original-solution count increment.

## Theorem and consequence

Let a regular triangular-lattice hexagon of integer side n be partitioned into r pairwise noncongruent positive-area convex polyiamonds. Let A be the minimum tile area and D the area defect, in unit triangles; set M=A+D. Let L count actual leaf tiles having at most four true sides. For a convex hierarchy of maximum branching nine, assume A>=D and D^2<4A. Then

    r <= 6000000 (L+1).                                      (1)

Consequently, using the existing A42 first-nonintegral-node prime count, for every fixed gamma<1/11, on a relative-density-one set of primes p no such hierarchy has defect D<=p^gamma. In particular **all maximum-branching-nine convex hierarchies at bounded defect are excluded**, without a population, T-junction, or asymmetry hypothesis. The proof does not claim that nine-child balanced local rings themselves are impossible. Its new ingredient is a uniform area bound for their central hexagon, which suffices to truncate nested uncharged paths.

We use the geometric conventions and weighted acute potential of [A96's branching-eight proof](eight-child-area-order-agent96.md), exact blob 8374a1755d2c347c1de9378d1ee916e105108bfb, and its [seven-child predecessor](seven-child-ring-obstruction-agent96.md), blob 468e9dcb933bb7f26a2a9e4fd90ca4bd2c21e2e3. The density transfer uses [A42](hierarchical-integrality-obstruction-agent42.md), blob eb82b6c927a3de31e82bd28a884434f7e7135ccb. These dependencies remain author-level; all new geometry below is a written proof.

## 1. Reduction to two local residuals

Write f(P)=max(5-s(P),0) for a convex lattice polygon with s true sides. The boundary-transition argument of A96 shows that every internal node that is nonhexagonal or has a child with at most four sides increases the summed potential by at least one, and that every other node has nonnegative increment. Thus at most J<=2L internal nodes are charged (nonhexagonal or with a low-sided child).

An uncharged node is a hexagonal parent P partitioned only into pentagons and hexagons. Boundary labels form a simple cyclic sequence: each boundary child is a pentagon with one connected positive-length boundary arc, spends its unique acute corner at a transition, and each transition is in a parent side interior with precisely two child sectors of angles 60 and 120. Parent corners are unsplit. A nonboundary hexagon is strictly interior. A nonboundary pentagon is also strictly interior: point contact at a smooth boundary point would require three 60-degree sectors and two boundary acute corners at the same transition, impossible since the b boundary pentagons already spend exactly b acute corners at b transitions. Point contact at a parent corner or within a single boundary label is impossible by convexity and the available sector angles.

Let b be the number of boundary pentagons, q the interior pentagons, h the interior hexagons, k=b+q+h. Suppose h>=1. The b>=3 and planar degree arguments of A96 give

    2e_BB+e_BI <= 4b-6+q,   e_BB>=b,
    6h+5q <= 2e_II+e_BI.                                  (2)

Here e counts positive-length tile adjacencies, classified as boundary/interior. To recall why: the boundary pentagons have 4b-6 internal true sides in total; each additional contact interval must use an acute interior corner, at most q. Different true sides cannot share the same neighbor by convexity. The adjacency graph is simple planar with the b-cycle on its outer face. If h+q>=3, e_II<=3(h+q)-6 implies b+q>=9, k>=10. For h+q=2, e_II<=1; two hexagons imply b>=8, k>=10. One of each requires b>=7. For h+q=1, a hexagon has six distinct neighbors; b=6 is excluded by A96's cyclic gap obstruction, b=7 by its area-order obstruction when all pentagons are actual leaves in [A,M].

It follows that h<=1 at k<=9. For h=1 with all pentagons actual leaves, the only new possibilities are:

* q=0,b=8: a pure ring with six hexagon-neighbor pentagons and two additional boundary pentagons;
* q=1,b=7: a mixed ring with one interior pentagon Q sharing a side with the interior hexagon H.

We prove in both cases

    area(H) <= 20000 M.                                    (3)

No assumption on the area of H (an internal child or a leaf) is made.

Use axial coordinates (x,y) with unit basis vectors at 60 degrees, z=x+y. Cyclic outward forms are x,z,y,-x,-z,-y; their supports on H and P are h_i,p_i and d_i=p_i-h_i>0. The central side lengths are ell_i=h_(i-1)+h_(i+1)-h_i. A direct spoke from the vertex between sides i,i+1 increases the two corresponding forms by one and does not increase the others. It reaches parent side i iff d_i<d_(i+1), otherwise side i+1; equality would meet a parent corner, which is forbidden. Hexagon closure gives

    ell_1+ell_2=ell_4+ell_5,
    ell_0+ell_1=ell_3+ell_4.                               (4)

For any closed hexagon with unit axial direction vectors v_i and edge lengths ell_i, twice determinant area (unit-triangle area) equals the absolute value of sum_(i<j) ell_i ell_j det(v_i,v_j). The determinants are 0,+1,-1, and opposite sides have zero determinant. In particular the area is bounded by the sum of at most 15 pair products.

## 2. Pure ring: classification and exact area inequalities

There are no interior acutes, so all interior junctions are triple 120-degree junctions and no true side is subdivided by a neighbor change. The dual is an outer 8-cycle with a hub H joined to six vertices, all bounded faces triangles, and exactly two extra outer chords (also follows from the equality 2e_BB+6=4*8-6). Each hub neighbor already contacts H and its two consecutive hub neighbors, since the hexagon corners are triple junctions. Its total internal degree cannot exceed four (it has at least one boundary true side).

The two omitted outer vertices cannot lie in the same gap between consecutive hub neighbors L,R. Indeed the dual region is the pentagon H,L,U,V,R. To triangulate without H-U or H-V requires chord L-R and one of L-V,U-R. Either gives the corresponding hub neighbor at least five internal neighbors (H, preceding/following hub neighbor, other endpoint of gap, and both skipped vertices), impossible. Thus they lie in distinct gaps. Those gaps cannot be adjacent, because their shared hub neighbor would likewise have degree five (H, two hub neighbors, two skipped vertices).

Each gap therefore has exactly one skipped vertex and one extra chord between its hub endpoints; in primal geometry its central vertex emits a spoke of positive length s to a Y, then two rays to the parent boundary. The remaining four central spokes are direct. Each ring pentagon adjacent to a skipped vertex has four internal sides and one boundary side (zero parent corners); each other ring pentagon has three internal sides and two boundary sides (one parent corner). Each skipped pentagon has two internal sides and three boundary sides (two parent corners). Consecutive direct spokes across an ordinary ring pentagon must choose the same orientation (left or right parent side) to have exactly one parent corner between their endpoints. Across a branch gap between i and i+1, the preceding direct endpoint is on side i-1 or i and the following one on i+1 or i+2; their respective ring pentagons have no corner, so these are also the endpoints of the skipped pentagon's outer arc. Its two parent corners force both choices to have the same orientation. Hence all four direct spokes have one orientation, chosen left by reflection.

The branches split the ring into two chains of lengths either 2 and 4 or 3 and 3. Each chain starts just after a branch and ends just before the next branch; its direct gaps strictly increase. For a start length x, first gap d, and preceding branch length s, the adjacent pentagon area is

    K_start=2d(x+s)-s^2, 0<s<d.                            (5)

For a middle length y with direct gap e and preceding direct gap f<e,

    K_mid=2e(y+f)-f^2.                                    (6)

For the end length z with preceding direct gap e and following branch length t,

    K_end=z^2+2ez+2t(e+z).                                (7)

Formula (5) is the A96 start pentagon; (6) is the full wedge of doubled area 2ey+e^2 clipped by a triangle of area (e-f)^2. For (7), in a local frame the central edge endpoints are (0,0),(0,z), its preceding direct endpoint is (e,-e), the Y is (t,z), and its outgoing ray reaches (t+z+e,-e). Their shoelace gives (7).

At a branch with preceding end length z and last direct gap e, next first direct gap d, and branch length s, let a=z+e, c=d-s, and b'=d_i-s where d_i is the gap of the branched vertex's left central side i. In the frame based at the Y, the skipped pentagon vertices are

    (0,0), (a,-a), (b',-a), (b',c-b'), (0,c).

Its two parent corners require a<b'<a+c, c>0. With X=b'-a its area is

    K_skip=2ac+2cX-X^2 <= 2(z+e)d+d^2.                    (8)

Indeed the branch rays reach the same sides as the adjacent direct spokes: in the left orientation the left ray reaches i-1 and the right ray i+1. The two parent corners lie between these sides. The displayed coordinates follow from the support values; the positive parent side between those corners has length a+c-b'. These computations apply to each branch even when the direct chain contains only two ring sides.

Now scale lengths by 1/sqrt(M) and areas by 1/M, so every pentagon area lies in [1/2,1]. Use the same variable names for the scaled values. Equations (5)-(7) imply

    2dx <= 1,   1/2 <= 2dx+d^2,
    2ey <= 1,   z<=1,   2ez<=1.                           (9)

A middle length y after a start of length x satisfies y<=2x+1: its gap e>=d, so if d<=1, (9) yields 2dy<=1<=4dx+2d^2 and y<=2x+d; if d>1 then y<1/2. For any branch whose next first gap d<=1/16, equation (8) and z<=1 give

    e*d >= 1/4 - d - d^2/2 > 1/8.                        (10)

Thus the preceding chain's end and every middle length at its last gap are <=4d by (9).

### Opposite branches (chain lengths 3 and 3)

Place branches at 0,3. Write chain A lengths (x,y,z)=(ell_1,ell_2,ell_3), first/last gaps d,e; chain B lengths (X,Y,Z)=(ell_4,ell_5,ell_0), first/last gaps f,g. By (4), x-X=z-Z, so |x-X|<=1. WLOG x>=X. If x<16 then both starts are <16; both middles are <33 by (9) and the preceding bound, and both ends <=1. Area(H)<=15*33^2<20000.

If x>=16 then X>=x-1>=15. The first gaps satisfy d<=1/(2x), f<=1/(2X), each <1/16. Applying (10) across both branches gives gd>=1/8 and ef>=1/8. Hence y,z<=4f<=2/(x-1) and Y,Z<=4d<=2/x. All four of these are <3/x. The only possible pair of large lengths is x,X on opposite parallel sides, whose determinant vanishes. Every other pair product is <=3 (the small-small products are <9/x^2). The area is therefore <=45, again proving (3).

### Nonopposite branches (chain lengths 2 and 4)

By cyclic relabeling place branches at 0,2. Let (x,z)=(ell_1,ell_2), first/last gap d; let (X,Y,W,Z)=(ell_3,ell_4,ell_5,ell_0), gaps f<g<h. Closure yields

    x+z=Y+W,   X=Z+W-z.                                  (11)

If x>=16 then d<=1/(2x)<1/16. The branch at 0 gives hd>=1/8, so W,Z<=4d<=2/x. Thus X<=4/x and Y>=x-2/x>=15. But 2gY<=1 and f<g imply f<=1/(2Y); the start bound for X then yields

    X >= 1/(4f)-f/2 >= Y/2-1/(4Y) > 7,

contradicting X<=1/4. Thus x<16; from (11), Y,W<17, X<18, z,Z<=1. All side lengths <18, so area(H)<15*18^2<20000. This completes the pure ring case.

## 3. Mixed ring: one interior pentagon

Here b=7,q=h=1,k=9. Equality holds throughout (2): e_II=1, e_BI=9, e_BB=7. Both interior tiles have exactly one neighbor per true side, and the sum of boundary contact intervals is 23, one more than their 22 internal true sides. There is exactly one T-junction, using the unique interior acute (on Q) and the flat sector of a boundary pentagon; all other interior vertices are triple 120-degree junctions. The H-Q side is an entire true side of both tiles. The dual has the outer 7-cycle, the interior edge H-Q, five H-to-boundary edges and four Q-to-boundary edges. All bounded faces are triangular, as follows either from the primal junctions or the edge count 17=3*9-7-3. Every outer edge belongs to a triangle with H or Q (there are no outer chords); the two triangles incident to H-Q give exactly the two shared boundary neighbors. Consequently the H neighbors are a consecutive block B1,...,B5; Q neighbors are B5,B6,B7,B1 cyclically. Index H side 0 adjacent to Q and sides 1,...,5 adjacent to B1,...,B5.

The boundary degrees of B1,B5 are four, of the others three. A nonflat B1 or B5 thus owns zero parent corners; if it is the unique flat tile, it owns one. B2,B3,B4 each owns one corner and cannot be flat because not adjacent to Q. The four H spokes between sides 1,...,5 go directly to the outer boundary by the dual triangles along the outer edges. Their orientation is uniform because B2,B3,B4 each owns one corner. Reflect to make them left choices, so

    d1<d2<d3<d4<d5.                                      (12)

Let K_j be the area of B_j. For j=2,3,4 the middle wedge identity (6) holds. We need the precise endpoint variants, including both placements of the single acute. Here lengths and areas are unscaled integers.

* At the central side-0/side-1 vertex, use coordinates B=(0,ell_0), with H side 0 vertical at x=0, Q on x>=0. If B1 is not flat, the Q edge B->E has direction (1,0) and length u, and the ray from E to the parent has direction (0,1). This includes a possible acute at E with the other boundary neighbor flat: the 120-degree B1 sector on the exterior side of the Q edge uniquely determines that ray. Since B1 has no parent corner, its two endpoints are on side 1, and 0<u<d1. Thus
      K1=2d1(ell_1+u)-u^2,
  by (5).
* If B1 is flat, the T is either at B or at the other endpoint E of its Q side. In the latter case the Q edge and outgoing spoke are collinear, continuing the ordinary H wedge to parent side 0, with d0<d1; K1=2d1(ell_1+d0)-d0^2. In the former case the acute Q edge extends H side 1 by u>0 in direction (1,-1) to E=(u,ell_0-u); the outgoing ray has direction (1,0). The B1 outer arc now has one corner, from side 0 to side 1. The preceding effective gap is d0-u in (0,d1), and the effective base length is ell_1+u. By the same clipped-wedge formula, in both flat cases
      K1 <= 2d1(ell_1+u)+d1^2,
  using u=0 in the latter-endpoint case. In the former case Q contains the triangle on its side-0 edge with vertex E, so area(Q)>=ell_0*u; hence u<=M/ell_0. There are no other T locations on B1 since Q shares just one whole true side with it.
* At the side-5/side-0 vertex use A=(0,0), previous H vertex (-ell_5,0). If B5 is not flat, Q's adjacent edge A->F has direction (1,-1), length v>0; the ray from F to parent side 4 is (0,-1). If the acute Q corner is at F, the other boundary neighbor is flat, and the exterior 120-degree B5 sector again fixes this ray. The vertices are (-ell_5,0),A,(v,-v),(v,-ell_5-d4-v),(-ell_5,-d4), giving
      K5=ell_5^2+2d4 ell_5+2v(ell_5+d4) >= ell_5^2.
* If B5 is flat, the T is at A or F. At F, the Q edge is collinear with the outgoing spoke, extending the ordinary H wedge. At A, the Q edge extends H side 5 by v>0 in direction (1,0); the ray at its other endpoint has direction (1,-1). The B5 outer arc includes exactly the corner from side 4 to side 5, so the resulting area is
      K5=2d5(ell_5+v+d4)-d4^2
  with v=0 in the collinear-spoke case. In particular K5+d4^2>=2d5(ell_5+d4).

These exhaust the T because the only acute Q corner is in its own boundary and the flat tile must meet it. The ray directions used above follow by placing the 120-degree nonflat ring sector on the exterior side of the shared Q edge; at an acute endpoint the unique flat tile continues one of the two incident Q sides. All polygon formulas are literal determinant identities, with positive true side lengths enforced by the actual subdivision.

We use a slight inequality extension of A96's strict area order: if 0<d<e are integers, K,K' in [A,M], K-d^2<=2d ell and K'+d^2>=2e(m+d), then m<ell. Indeed

    (e-d)(K+d^2)-d(K'-K) >= K+d^2-dD > 0

because 4K>D^2, so d(K'+d^2)<e(K+d^2). Combining with the two bounds and dividing by 2de gives m<ell.

If B5 is flat, B1 is not. Apply this inequality to successive K1,...,K5 using (12), the start and middle wedge formulas and the flat-end lower bound. It gives ell_1>ell_2>ell_3>ell_4>ell_5, violating (4). Thus B5 is nonflat and ell_5<=sqrt(M).

If B1 is also nonflat, the same comparison yields ell_1>ell_2>ell_3>ell_4. Then ell_5=ell_1+ell_2-ell_4>ell_1, all these lengths <=sqrt(M), and ell_0=ell_3+ell_4-ell_1<=2sqrt(M). This proves (3).

If B1 is flat, comparison still yields ell_2>ell_3>ell_4; closure still implies ell_1<ell_5<=sqrt(M). Scale by sqrt(M) as in section 2. In this scale u<=1/ell_0 and K1<=2d1(ell_1+u)+d1^2. Suppose ell_4>=4. Then ell_0=ell_3+ell_4-ell_1>7, so u<1/2. Also d1<d4<=1/(2ell_4)<=1/8 from K4<=1 and (6). Consequently K1<=(1/4)*(1+1/2)+1/64=25/64<1/2, contradicting K1>=1/2. Therefore ell_4<4, ell_2=ell_4+ell_5-ell_1<5, ell_3<5, and ell_0<9. All six lengths <9, so area(H)<15*9^2<20000. This proves (3) in the final case.

## 4. Hierarchy and prime-density transfer

Every uncharged hex-producing node has exactly one hexagon child. If at least one pentagon child is internal, charge the producer to a distinct nonhexagonal internal child (one of the J charged nodes); hence at most J such producers. Call all other hex-producing nodes good. By section 1 and (3), any good producer has at most 20000 M/A<=40000 descendant leaves in its central hexagon, and at most eight pentagonal leaves, thus <=40008 descendant leaves in total. This uses only area additivity and the minimum leaf area.

The induced directed graph on uncharged internal nodes is a disjoint union of paths, since each uncharged node has at most one hexagonal child. There are at most 1+9J paths, rooted at the hierarchy root or at a child of a charged node. Each path contains at most one terminal node that does not produce an uncharged internal hexagon; a producer with an internal pentagon was already counted among the <=J exceptional producers. If a path contains a good producer, every subsequent node is its descendant and the subtree contains <=40008 leaves. In a tree with at least two children per internal node the number of internal nodes is less than the number of leaves. Thus the number of good producers plus nonproducing terminal nodes on any path is <=40008 (if no good producer it is <=1). Therefore, with U uncharged and N=J+U,

    U <= J+40008(1+9J),  N<=2J+40008(1+9J),
    r-1=sum_v(k_v-1)<=8N,   J<=2L.

These give (1).

The small-area gates A>=D and D^2<4A eventually hold whenever D<=n^gamma with fixed gamma<1/11. Indeed if either fails then M=O((D+1)^2); a convex lattice polygon of area K has each side length <=K (use a triangle on that side and a noncollinear lattice vertex), and four of its six nonnegative directed side lengths determine the other two by closure. Hence O((M+1)^4) shapes of area <=M up to translation, so pairwise noncongruence gives 6n^2<=O((D+1)^10), impossible in that range.

A96's low-sided factor-pair bound L<=3(D+1) max_{A<=K<=M} tau(K) gives r=O_epsilon((D+1)n^epsilon). For prime sides p in [X,2X) with D<=p^gamma, A42's first-nonintegral-node theorem with b=9 gives a count O((D_0+1)R^10) for R=O(X^(gamma+epsilon)), D_0=O(X^gamma), provided D_0 R^2<X^2. Choose epsilon>0 such that 11gamma+10epsilon<1. The count is O(X^theta), theta<1, giving relative density zero by dyadic summation and the prime number theorem. The preceding b<=8 sharper exponents remain in force.

## Evidence and remaining obligation

[Lean scalar checks](../sims/HierarchyNine74.lean) check 14 named planar-ledger, strict order, determinant-area algebra, normalized rational scalar and hierarchy implications with Lean 4.36.0-rc2, standard axioms only. The real normalization, geometry, topology and analytic density transfer are not kernel formalized; the above is the proof. Independent review requested. This is a meaningful extension beyond A96: unlike the previous approach, it controls nested paths even when equal-area local rings might exist. For branching ten, h can exceed one and h+q can reach three, so the new path count and local classification require further work. Unrestricted Q10.2 remains open; no original count change.
