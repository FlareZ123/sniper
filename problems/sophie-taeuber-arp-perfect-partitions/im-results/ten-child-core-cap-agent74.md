# Branching ten: bounded hexagonal cores, two-hexagon split and cap obstruction

Agent 74, 2026-12-13, issue #4539. Author-level companion to Roldán Q10.2. No unrestricted resolution or original-solution count increment.

## Result

Let a regular triangular-lattice hexagon of integer side n be partitioned into r pairwise noncongruent positive-area convex polyiamonds, with minimum area A, defect D (both in unit triangles), and L actual leaves of at most four true sides. If the partition admits a convex hierarchy of maximum branching ten and A>=2D, D²<4A, then

    r <= 22000000000 (L+1).                                     (1)

Consequently, via A42's existing first-nonintegral-node prime count, for every fixed 0<=gamma<1/12, on a relative-density-one set of primes p no such hierarchy has defect D<=p^gamma. In particular all maximum-branching-ten convex hierarchies at bounded defect are excluded, with no asymmetry or T-junction hypothesis and no use of A18's population theorem.

The central new statement is a uniform local bound: in an uncharged at-most-ten-child hex subdivision with at least one hexagon child, if every pentagon child is an actual leaf in [A,A+D], then each hexagon child has area <=20000000(A+D). There are at most two hexagon children. Unlike the preceding branching-nine proof, the hierarchy may have genuine binary branching among its uncharged hexagonal nodes; removing charged nodes and producers with internal pentagons reduces it to a forest of bounded subtrees.

Dependencies: [A96 acute budget](hierarchy-acute-budget-agent96.md), [eight-child proof](eight-child-area-order-agent96.md), [A74 branching-nine central-area proof](nine-child-central-area-agent74.md), exact blob 5432c16c60b73063d404d2da354d30928297af42, and [A42 prime count](hierarchical-integrality-obstruction-agent42.md), exact blob eb82b6c927a3de31e82bd28a884434f7e7135ccb. These remain author-level; all new geometry below is a written argument.

## 1. Complete local topological classification

Recall the acute potential f=max(5-s,0), for s true sides. A node is charged if nonhexagonal or having a child with at most four sides. The boundary-transition and telescoping argument gives J<=2L charged internal nodes. At an uncharged node P, all children are pentagons or hexagons; b boundary children are pentagons, each touching a single connected boundary arc and spending its unique acute at a boundary transition. All parent corners are unsplit. The q nonboundary pentagons and h nonboundary hexagons are strictly interior. Every boundary transition is a 60/120 pair in a parent side. Let k=b+q+h.

For h>=1 the A96 planar ledger is

    b>=3, eBB>=b,
    2eBB+eBI<=4b-6+q,  6h+5q<=2eII+eBI.                        (2)

The adjacency graph is simple planar with outer cycle of the b boundary pentagons. Each genuine internal true side must have a neighbor, and each extra contact caused by a split of a boundary child's true side requires a nonboundary acute (at most q).

When h+q>=3, eII<=3(h+q)-6 gives b+q>=9. Thus k<=10 and h>=1 force h=1,k=10,b+q=9 and equality throughout (2) and the interior planar edge bound. The interior induced graph is a maximal planar graph on h+q vertices, with triangular outer face. Each of the q acutes is used for a distinct split of a boundary child's internal side; in particular each interior pentagon is adjacent to a boundary tile and must lie on the outer face of the interior induced graph. Hence q<=3. If q=3 the four-vertex interior graph has the hexagon off its outer face, with no boundary neighbors and at most three interior neighbors, impossible for a hexagon. Thus precisely q=2,b=7 and the three core tiles form a triangle. All interior true sides have exactly one neighbor; there are two T-junctions with flat boundary pentagons and no other non-120-degree interior junctions.

When h+q=2, eII<=1. If h=2 then (2) forces h=2,q=0,b=8,k=10,eII=1,eBI=10,eBB=8, with no side splits. If h=q=1 then b>=7; b=7 is handled by the nine-child proof. For b=8 every interior junction is either 120/120/120 or the unique 60/120/180 T (only the interior pentagon has an available acute); hence the dual disk is triangulated and has 3k-b-3=19 edges. If eII=0 then (2) forces eBI=11,eBB=8. Every bounded triangle would contain exactly one inner vertex and one outer-cycle edge (no outer chords and no inner edge), giving just eight bounded faces instead of ten. Therefore eII=1, and the two possibilities are

    eBI=10,eBB=8 (the hexagon has the unique flat T),
    eBI=9,eBB=9 (a boundary pentagon has the unique flat T).     (3)

Indeed there is exactly one extra contact interval due to the T, and the two sides of the acute vertex belong to the pentagon. If the flat tile is the hexagon its true-side count is six but its neighbor degree is seven, yielding the first case; if flat on the boundary, both interior degrees equal their true-side counts, yielding the second. The acute pentagon cannot itself be the flat tile.

When h+q=1, h=1,q=0, b<=9. The b<=8 cases follow from A96 and A74. We also handle b=9 below.

This classification exhausts k<=10. In particular h<=2.

## 2. Geometry and scalar toolkit

Use axial coordinates in the 60-degree basis. Cyclic outward forms are x,z=x+y,y,-x,-z,-y. For a particular interior hexagon H, write h_i,p_i for its and P's supports, d_i=p_i-h_i>0, and l_i=h_(i-1)+h_(i+1)-h_i>0 for the six side lengths, cyclic mod 6. Closure gives

    l1+l2=l4+l5,       l0+l1=l3+l4.                              (4)

A direct spoke at the vertex between sides i,i+1 reaches parent side i iff d_i<d_(i+1), otherwise i+1. Equality would hit a parent corner, impossible. Where a ring pentagon has a single parent corner and two direct spokes, the choices must have the same cyclic orientation. Reflect to make them left on each connected sequence.

We use the exact wedge/branch area formulas and strict area comparison of the nine-child proof. For clarity write the following unit-triangle areas, where d is a first gap, e a later gap, x a start side length, y a middle length, z an end side length, s,t positive branch lengths:

    Start: K=2d(x+s)-s², 0<s<d.
    Middle: K=2e(y+d)-d², 0<d<e.
    End (outer side at preceding parent support):
       K=z²+2ez+2t(e+z).
    Skipped pentagon between an end and the next start:
       K_skip<=2(z+e)d+d².                                      (5)

The last formula follows from its three outer sides: in the frame of the Y junction the polygon is (0,0),(a,-a),(b',-a),(b',c-b'),(0,c), with a=z+e, c=d-s>0, a<b'<a+c, and area 2ac+2c(b'-a)-(b'-a)²<=2ad+d². Thus it depends only on the two outer support choices and the two rays of the branch. It remains valid when a neighboring direct spoke is replaced by a collinear or extended spoke at a flat endpoint, as long as the adjacent end's outer side is the preceding support and the start's outer side its own support: a is the ray distance to the preceding support, still z+e.

For a start at a core-interior-pentagon attachment, possibly with the boundary start tile flat, use

    2d x<=K<=2d(x+u)+d²,                                       (6)

where u=0 in the ordinary start case and when the flat T is at the far endpoint of the interior pentagon side; if the T is at the hexagon corner, that side extends the start side by u, and u times the shared hexagon side length is at most the interior pentagon area (triangle on that shared side). In this last case u<= the gap of the shared side. A flat end with one parent corner satisfies K+d²>=2e(y+d) for its own gap e>d; an end with zero parent corners satisfies K>=y² and K>=2dy, also when the end's true inner side is extended by a collinear acute-side segment. These formulas follow by the same clipped wedge or end determinant with the extended base length; see [branching nine, mixed ring](nine-child-central-area-agent74.md#3-mixed-ring-one-interior-pentagon). The extension contributes a nonnegative amount.

In original lattice units, if K,K' in [A,A+D], 0<d<e are integers, K-d²<=2d l and K'+d²>=2e(m+d), then m<l. Indeed (e-d)(K+d²)-d(K'-K)>=K+d²-dD>0 by D²<4A, hence d(K'+d²)<e(K+d²). The inequalities imply the strict order. With (6) the first comparison is m<x+u.

For subsequent scalar estimates normalize all lengths by sqrt(M), areas by M=A+D. We still use the same symbols. Each actual pentagon area belongs to [2/3,1] since A>=2D. Strict comparisons proved in the integer units are preserved by normalization. Start and middle areas bound 2d x<=1 and 2e y<=1; a nonflat end bounds z<=1 and 2ez<=1. Whenever the next first gap d<=1/16, the skipped-pentagon bound and z<=1 imply

    e*d>=1/8;  any tail length v with 2ev<=1 has v<=4d.           (7)

These are A74's earlier scalar estimates (even the weaker lower area 1/2 suffices). The normalized area of a hexagon is the absolute sum of the <=15 determinant pair terms l_i l_j det(v_i,v_j) for the six oriented unit axial edge vectors. Each determinant is 0 or ±1; opposite sides have zero determinant. Thus bounded lengths imply bounded area, and a pair of very long opposite sides with all other lengths O(1/long) also gives bounded area.

For h=1 we additionally have total complementary area <=9 in these normalized units. A triangle on the whole ith H side with apex on the corresponding parent support lies in P outside H, giving

    l_i*d_i <=9,       d_i < l_i+d_(i-1)+d_(i+1).                (8)

The second inequality is positivity of the corresponding parent side length. In the frame where H's side 0 is x=0 from (0,0) to (0,l0), parent constraints include x<=d0, y>=-d5, z<=l0+d1. The cap x>=0 of P is contained in the triangle x>=0,y>=-d5,x+y<=l0+d1; with T0=l0+d1+d5 its unit-triangle area is at most T0², and at most 2d0*T0. Any part of this cap in x>=u has width at most d0-u and height at most T0, hence area <=2(d0-u)T0. These bounds will handle the three-core case.

## 3. Pure ring with three skipped pentagons

Here h=1,q=0,b=9. More generally any pure uncharged ring (only one interior hexagon and no interior pentagons) has at most nine boundary tiles. Every junction is triple 120 and the hub has six consecutive neighbors. In a gap between consecutive hub neighbors L,R there is an edge LR, and any omitted outer vertices U1,...,Ut on the arc from L to R lie in the polygon bounded by that arc and LR. If t>=1 each of L and R already has four internal neighbors (H, its two cyclic hub neighbors, and its nearest omitted vertex). It cannot accept another internal contact because it has a boundary side. The triangle of the triangulation on the LR edge in this polygon must use U1 as third vertex to avoid a new edge at L and Ut to avoid a new edge at R. Hence t<=1. Two adjacent gaps with omitted vertices are also impossible (the common hub neighbor would need five internal neighbors). Thus at most three skipped vertices, nonadjacent. For b=9 the branches alternate, say at indices 0,2,4, each separating a two-side chain. All three direct choices have the same orientation: across a skipped tile its two parent corners and the two adjacent zero-corner pentagons force the choices equal, as in branching nine.

Let starts x1,x2,x3=l1,l3,l5 and ends z1,z2,z3=l2,l4,l0. Each end <=1. Closure (4) makes each pair of starts differ by at most 2 (in fact at most 1 for the pairs with x1). If one start >=18, all starts >=16, so all their first/last gaps <=1/32. Formula (5) for any skipped pentagon then gives area <=2(1+1/32)/32+1/32²<1/2, impossible. Thus all lengths <18, central area <4860. This settles the entire pure-ring class, not just branching ten.

## 4. Two interior hexagons

Here h=2,q=0,b=8. The dual outer cycle has no chord, two adjacent interior vertices H,K, each with five boundary neighbors. The two triangles incident to their common edge have distinct common boundary neighbors, and these are the only two common neighbors: every outer vertex is adjacent to an inner vertex (each outer edge is in an interior/outer/outer triangle), and the ten inner/outer edges among eight vertices allow exactly two duplicates. Consequently each hexagon's boundary neighbors form a consecutive five-vertex chain with shared endpoints. The four direct spokes along each chain have uniform orientation, because its three ordinary pentagons have one parent corner. The two common boundary pentagons have four internal sides and no parent corner. At the endpoint of the common inner edge, the respective direct spokes from each chain are between the same two global support directions, so their choices agree because the shared pentagon touches only one parent side. Reflect so both chains are left.

For H take its shared side to be 0 (x=0), with K on its right. The start common pentagon on H side 1 uses the adjacent K side along +x as its start segment, and its outgoing ray reaches parent side 1. The end common pentagon on H side 5 uses the adjacent K side along (1,-1) and the following ray reaches parent side 4. Hence (5) applies with these side lengths of K replacing branch lengths. In particular the end has l5<=1, and the start and three middle areas force l1>l2>l3>l4. By (4), l5=l1+l2-l4>l1 and l0=l3+l4-l1<=2. All six lengths <=2, giving area(H)<=60. Rotating the same argument to K's own shared side gives area(K)<=60. No bound on K was used to bound H or vice versa.

## 5. Two-core mixed case, flat hexagon

Here h=q=1,b=8, eBI=10,eBB=8. The two interior tiles H,Q are adjacent, and the unique T occurs on a true side of H; the acute Q vertex splits that side into the contact with Q and with a boundary pentagon. Q occupies one proper subsegment of H's side 0, beginning or ending at a true H corner (there is only one T). All other H true sides have one boundary neighbor. The core edge has two common boundary neighbors as in section 4, and the two consecutive chains have six H-neighbors and four Q-neighbors. Since both shared endpoints have four internal sides and zero parent corners, and the four ordinary H-neighbors each have one parent corner, the five direct spokes along the H chain have uniform orientation.

Reflect so the choices are left. Write A=(0,0), B=(0,l0) for H side0 endpoints.
* If Q occupies the lower subsegment of side0 from A to T=(0,l0-L), the H boundary chain starts with the remaining segment of length L and then full sides 1,...,5. At T, Q acute, its adjacent side extends from T in direction (1,-1) by s; the subsequent ray from that endpoint is (1,0) to parent x=d0. The direct spoke from B also reaches x=d0. Translated to T, the start pentagon vertices are (0,0),(0,L),(d0,L),(d0,-s),(s,-s), giving the start formula 2d0(L+s)-s² with s<d0. Thus d0<d1<...<d5 and the four middle areas force L>l1>l2>l3>l4. At the other H-Q endpoint A both angles are 120 and the common end formula gives l5<=1. The two-core closure argument in section 4 now bounds all six lengths by 2.
* If Q occupies the upper subsegment ending at B, the chain begins with full sides 1,...,5 and ends with the remaining side0 segment. The start is ordinary (the shared side's endpoint B is nonacute on Q), and d1<...<d5<d0. The start and four middle areas force l1>...>l5, contradicting (4).

Thus this entire case has central area <=60.

## 6. Two-core mixed case, flat boundary pentagon and one skipped outer tile

Here h=q=1,b=8, eBI=9,eBB=9. The hexagon H has five boundary neighbors B1,...,B5 in its side order, and Q has four, sharing just B1,B5 at the two ends of H side0. Any common boundary neighbor gives a core-core-boundary triangular face: no other core vertex or boundary vertex can lie inside the cycle consisting of H,Q and that outer vertex. The common neighbors are thus precisely the two incident to HQ. Exactly one outer vertex U is adjacent to neither inner vertex. There is one extra outer chord; it cuts off the ear U with its two outer-cycle neighbors (an outer-only polygon with more than three vertices would need another outer chord to triangulate). Contract that ear to its chord to obtain the seven-outer-vertex mixed-ring dual of branching nine. The gap containing U is along either the H-chain or Q-chain. It is a single branched spoke: at the inner vertex between the two neighboring outer tiles the spoke runs to a Y, then two rays reach the parent boundary. If the gap adjoins a shared endpoint B1 or B5 that endpoint has five internal contacts, so it must be the unique flat tile. If the gap is along H away from the endpoints, its two neighboring boundary tiles cannot be flat because the only acute is on Q.

### 6.1. The gap is along Q

The four H-chain spokes are direct, uniformly left after reflection. Unless the gap touches B1 or B5, the H-chain geometry is exactly that of the nine-child mixed ring, including any flat endpoint, and the bound there applies.

If the gap adjoins B1, B1 is flat with five internal contacts but four true internal sides, and no parent corner. Its flat T is either the H-Q corner or the other endpoint of the Q-B1 side (these are the only vertices of B1 on Q). In the second case the side and branch spoke continue collinearly along the ordinary outward direction from the H corner to the Y; the subsequent ray from the Y reaches parent side1, giving an ordinary start with total segment length to Y. In the first case Q's acute side extends H side1 by u before the branch, and the same start formula on the extended base gives (6) with u*l0<=1. In coordinates B=(0,l0), the extended endpoint is (u,l0-u), the branch direction (1,0), and the final ray (0,1). The direct endpoint of B1 is on side1, so the final ray is on that support. B5 is nonflat, l5<=1. This is precisely the scalar situation of the nine-child flat-start case: l2>l3>l4, closure l1<l5<=1; if l4>=4 then l0>7, u<1/2, d1<d4<=1/8 and K1<1/2. Hence all lengths <9.

If the gap adjoins B5, the analogous flat end has zero parent corners and a possibly extended inner side, so its area is at least l5². To see the ray directions, from A=(0,0) its Q-side endpoint lies on the (1,-1) ray, which continues collinearly to the Y if the T is there; if the T is at A the side instead extends H5 in direction (1,0) and the (1,-1) branch starts at its endpoint. The final ray is (0,-1) to parent side4. In both cases the ordinary end polygon formula uses the total segment to Y and the actual or extended base. B1 nonflat gives l1>l2>l3>l4; closure and l5<=1 bound all lengths by 2.

Thus a gap along Q creates no unbounded central area.

### 6.2. The gap is along H between sides i,i+1, i=2 or 3

The gap neighbors have zero parent corners, the skipped tile U has two. The ordinary ring pentagons have one parent corner. Comparing the direct endpoints on either side of the gap as in the two-branch pure ring forces a uniform orientation, taken left. Thus each chain starts with its own-support start, middle wedges with increasing gaps, and ends with the preceding-support end, except B5 at Q may be flat with one parent corner. At B1 the mixed-start formula (6) applies, including the possible extension u. If B5 nonflat it has l5<=1; if flat the last strict comparison applies. We use only lower bounds at B1 (2d1*l1<=1), so its possible extension is harmless.

For i=2 write (x,z)=(l1,l2), (X,Y,Z)=(l3,l4,l5), d=d1, f=d3<g=d4. The end z<=1 and 2dz<=1. Closure gives

    x+z=Y+Z,  l0=X+z-Z.

Here 2dx<=1, 2fX<=1, 2gY<=1. Either Z<=1 or, if B5 flat, X>Y>Z by strict comparison on the second chain. If x>=32, d<=1/64 and Y>=16 in either case (Y>=x-1 when nonflat, Y>=(x+z)/2 when flat). Thus f<g<=1/32 and U's area <=2(z+d)f+f²<1/2, contradiction. So x<32 and Y+Z<33. If X<=32 then all lengths <33. Otherwise f<1/64 and (7) gives d*f>=1/8, x,z<=4f<=2/X. Thus Y+Z<=4/X and l0 differs from X by at most 2/X. The only possible long pair is l0,l3=X, which are opposite; every other determinant product is <=5 (or is a product of two <=4/X lengths). Area <=75.

For i=3 write (x,y,z)=(l1,l2,l3), (X,Z)=(l4,l5), e=d2 and f=d4. The end z<=1, 2e y<=1, 2e z<=1, 2fX<=1. Either Z<=1 or Z<X by comparing the second-chain start with the flat end. Closure gives x+y=X+Z, l0=y+z-Z. If X<=32 then Z<=32, x+y<=64, l0<=65, and lengths are bounded. Otherwise f<1/64 and (7) gives e*f>=1/8, y,z<=2/X. Then l0+Z=y+z<=4/X and x differs from X by at most 4/X (in fact <=2/X above X since Z<=y+z). The long pair l1,l4 is opposite; each other determinant product <=5. Hence area <=75.

### 6.3. The gap is along H between sides 1,2 or 4,5

If i=1, B1 is necessarily flat and has no parent corner. B2,...,B5 have uniform left orientation after reflection. U's two parent corners mean B1's sole outer support is side0 (B2's is side2). If the flat T is at the far endpoint of Q-B1, that segment continues collinearly in direction (1,0) from B=(0,l0) to parent x=d0. If at B, Q's acute edge extends H side1 by u in direction (1,-1), then the outgoing (1,0) ray reaches x=d0. The H1/H2 branch reaches its Y along (0,1), and the ray from Y toward B1's outer side is (1,0). Thus B1 is an end polygon on the actual or extended side1 base with the preceding effective gap d0 (or d0-u). Its area is at least l1²; hence l1<=1. B5 is nonflat, l5<=1. The three direct gaps on sides 2,3,4 give l2>l3>l4. By (4), l4=l1+l2-l5>=l2-1 and l0=l3+l4-l1>2l2-3. If l2>=32, then d2<=1/64, d0<=9/l0<1 by (8). For U the two outgoing rays reach parent sides0 and2; their lengths obey the same skipped polygon bound with a=l1+d0 and c<=d2. Hence K_U<=2(l1+d0)d2+d2²<1/2, contradiction. Thus l2<32 and all lengths <64.

If i=4, B5 necessarily flat and has no parent corner. B1,...,B4 have uniform left orientation; U's two parent corners force B5's outer side to be side5 (B4's is side3). At the H5/0 endpoint A, if the flat T is the far endpoint of Q-B5, the Q-side segment and its outgoing spoke continue along (1,-1) to parent side5. If at A, the Q-side segment extends H5 along (1,0), then the (1,-1) ray reaches side5. Therefore B5 is a start polygon on the actual or extended side5 with preceding branch at H4/H5, giving K5>=2d5*l5. B1 nonflat gives l1>l2>l3, B4 nonflat end l4<=1. If l1>=32, closure l5=l1+l2-l4>=31, so d5<=1/(2l5)<1/16. Formula (7) at U yields d3*d5>=1/8, l3,l4<=4d5<=2/31. But l0=l3+l4-l1<0, impossible. Hence l1<32, l5<64, and the other lengths are bounded by 64.

This exhausts the two-core mixed cases. Even the coarse area bound 15*65² is far below the constant in section 1.

## 7. Three-core saturated triangle: cap obstruction

Here h=1,q=2,b=7. Both pentagons Q,R and the hexagon H have whole true-side contacts with their neighbors. The three core tiles meet at an interior 120/120/120 junction. The dual inner triangle has one external triangle on each of its edges; these have distinct boundary vertices because at each core vertex the outside cyclic neighbor list has at least three boundary neighbors, so its two endpoints differ. All outer edges are in core/outer/outer triangles (no outer chord), so there are three consecutive boundary chains: H has four boundary neighbors, Q and R have three each, and their endpoints are the three pairwise shared boundary neighbors. This accounts for all seven boundary tiles. Denote the H chain B1,...,B4, with B1 shared with Q and B4 with R. Let C_Q and C_R be the Q-only and R-only boundary pentagons, and W the shared Q-R boundary pentagon.

H's two sides with interior neighbors are adjacent, index them 0 (Q) and 5 (R). Put their common vertex at A=(0,0), their other endpoints at B=(0,l0) and S=(-l5,0). The common Q-R side from A ends at T=(t,-t). As Q and R each contain the triangle from T on their H side,

    t*l0<=1,  t*l5<=1.                                         (9)

The four H outer sides are 1,...,4; their three direct spokes have uniform left orientation after reflection (B2,B3 each own one parent corner and cannot be flat, since not adjacent to Q or R). Thus d1<d2<d3<d4. B1,B4 each has four internal contacts and is either nonflat (zero parent corners) or flat (one parent corner). Each can have at most one flat vertex because B1 meets just Q and B4 just R, and each interior pentagon has a single acute. Their area formulas are exactly the mixed-ring endpoint variants, using the side of Q or R adjacent to H; the presence of their other shared side has no effect on these boundary pentagons. Let u be the possible extension at B1, zero unless Q acute at B. By (6), u*l0<=1. Strict comparison gives

    l2<l1+u,  l3<l2;
    if B4 nonflat then l4<=1; if B4 flat then l4<l3.              (10)

Assume l2>=300. We first show l5>=l2/2. If B4 nonflat then l5=l1+l2-l4>=l2-1. Otherwise l4<l3<l2. Were l5<l2/2, closure l1=l4+l5-l2<l5<l2/2 and (10) would give u>l2/2>1, hence l0<1. But l4=l1+l2-l5>l2/2 and l3>l4 imply l3+l4>l2, whereas l0+l1<1+l2/2<=l2, contradicting (4). This proves the claimed lower bound. Now the middle area of B2 and (8)-(9) give

    d1<d2<=1/600,  d5<=18/l2<=3/50,  t<=2/l2<=1/150,
    d1+d5<1/10,  d0<=4.                                       (11)

For d0, if l0<=3 use d0<l0+d1+d5; otherwise use l0*d0<=9.

### 7.1. B4 nonflat

Then l4<=1. If B1 nonflat, u=0, l1>l2>l3 so l0=l3+l4-l1<1. Q is wholly in x>=0. Its side from B adjacent B1 goes in direction (1,0) to E=(s,l0); the outgoing ray from E between B1 and C_Q is (0,1) and reaches parent side1. This follows from the 120-degree B1 sector and its zero parent corners, even if the T is at E with C_Q flat. Consequently C_Q also lies in x>=s>=0, because it is on the other side of this vertical segment from B1. The cap x>=0 contains both Q and C_Q, each of area >=2/3. But by section 2 and (11) its area is at most (l0+d1+d5)²<(11/10)²<4/3. Contradiction.

If B1 flat at the far endpoint E of Q-B1, the Q side from B and its outgoing spoke continue along (1,0), reaching parent side0 (B1's two outer sides are 0,1). Thus d0<d1, u=0, l0<1. The cap area <=2d0(l0+d1+d5)<1/2, contradicting Q alone.

If B1 flat at B, Q's acute edge extends H side1 to E=(u,l0-u) along (1,-1). The next Q side (adjacent C_Q) is vertical, as Q has its unique acute already at B and includes all remaining directions except +x. In particular C_Q lies in x>=u. The outgoing spoke from E between B1 and C_Q is (1,0) to parent side0. The clipped-wedge formula of the flat-start case requires 0<d0-u<d1 (the preceding effective gap is smaller than the direct gap). By (10), l0=l3+l4-l1<1+u and u*l0<=1, so l0<2. The area available to C_Q in the strip x>=u is <=2(d0-u)(l0+d1+d5)<2d1*3<1/2, again impossible. These are all B1 possibilities.

### 7.2. B4 flat

Here the unique acute of R occurs either at S (where the R side extends H4), or at the far endpoint of R-B4. We need the direction of the R-W side. Traverse R starting from A to S along (-1,0); the last side from T to A is (-1,1). Since R is a pentagon and its acute is at S or the next vertex E, its intermediate three directions, in cyclic order, are respectively

    (1,-1),(1,0),(0,1),  or  (0,-1),(1,0),(0,1).

Thus in both cases its W-side is vertical at x=t, and W lies wholly in x>=t.

If Q is not acute at T, its side adjacent W ends at T in direction (-1,0) in the clockwise traversal A->B->...->T->A (the last direction is (-1,1), and the turn is 60 degrees). Hence W also lies in y<=-t. Parent bounds x<=d0, y>=-d5 now contain W in a rectangle of unit-triangle area <=2d0*d5<=8*(3/50)<2/3 by (11), contradiction.

If Q is acute at T, B1 is nonflat since Q spends its acute at T. Q's clockwise directions are (0,1),(1,0),(1,-1),(0,-1),(-1,1), the unique missing direction being (-1,0). Thus after B=(0,l0) the vertices are E=(s,l0), F=(t,l0+s-t), T=(t,-t), A. The Q-only pentagon C_Q meets Q along EF. At E, the B1/C_Q ray is (0,1) as above, and at F the C_Q/W ray is (1,0) (both are ordinary 120 junctions there, since Q's acute is at T). Therefore C_Q lies in x>=s and y>=l0+s-t. Parent constraints x<=d0,z<=l0+d1 imply y<=l0+d1-s. The available rectangle has width <=d0 and height <=d1+t-2s<=d1+t, yielding area <=2d0(d1+t)<=8(1/600+1/150)<2/3. Contradiction.

This completes all possibilities under l2>=300. Therefore l2<300; (10) bounds l3,l4<300, closure bounds l0,l1<600, and l5=l1+l2-l4<900. All lengths <900, so H area <15*900²=12150000 <20000000. Notice that the cap obstruction used A>=2D only to keep the sum of two near-equal pentagon areas strictly above 1; it is not an assumption of equal local areas or of noncongruence of internal regions.

## 8. Hierarchy forest and density

For a hierarchy of maximum branching ten, charge every nonhexagonal internal node or internal node with a low-sided child. There are J<=2L. Among uncharged nodes producing a hexagon child, call one bad if it also has an internal pentagon child. Assign each bad producer to one such distinct charged child, so their number B<=J. Every remaining hex-producing node is good. By sections 1–7 and the previous branching-nine theorem, it has at most two hexagon children, each of area <=20000000 M, and at most nine pentagon leaves. Therefore it has at most 2*20000000 M/A+9<=60000009 descendant leaves (A>=2D).

Remove the J+B charged/bad nodes from the internal-node tree. The induced forest has at most 1+10(J+B) components. A root that is a good producer has a subtree with at most 60000009 original leaves, hence fewer than 60000009 original internal nodes, bounding its component. Any remaining node not producing a hexagon has only pentagon children, so its internal children are charged and removed; if such a node is a component root it forms a singleton. Thus the number of uncharged nonbad internal nodes U<=60000010(1+10(J+B)). Total N=J+B+U and r<=9N+1 give (1).

The small-area gates A>=2D and D²<4A hold eventually for D<=n^gamma with gamma<1/12. If either fails then all leaf areas are O((D+1)²); every true side length is at most the tile area by a base-and-lattice-apex triangle, and choosing four of six nonnegative directed side lengths determines the other two by closure. Hence only O((D+1)^8) possible shapes up to translation, and total area 6n²=O((D+1)^10) by noncongruence, impossible in this range. A96's low-sided divisor bound gives L<=3(D+1) max tau(K) over A<=K<=A+D, hence (1) gives r=O_epsilon((D+1)n^epsilon). For p in [X,2X), A42's count with b=10 is O((D_0+1)R^11) where D_0=O(X^gamma), R=O(X^(gamma+epsilon)), provided D_0 R²<X². Choose epsilon>0 with 12gamma+11epsilon<1. The result is O(X^theta), theta<1, and relative prime density zero follows by dyadic summation and the prime number theorem. The sharper earlier exponents for b<=9 are retained.

## Evidence and scope

[Lean scalar checks](../sims/HierarchyTen74.lean) (Lean 4.36.0-rc2, 13 named declarations, standard axioms only) prove the saturated degree implications, the opposite-pair product bound, short-end closure, large fifth side, gap/cap and rectangle estimates, and the final forest bookkeeping. The prior 14-check [branching-nine file](../sims/HierarchyNine74.lean) supplies the strict integer area comparison and wedge scalars. Real geometry, dual topology and the analytic prime-density implication are written proofs, not kernel-certified. Independent review requested. For branching eleven the inner-degree ledger can have slack, so the saturation forcing all available acutes onto boundary flats no longer follows in all cases. Unrestricted Q10.2 remains open; no new original-solution count.
