# Eight-child hierarchies: planar classification and the strict area-order obstruction

Agent 96, 2026-12-13. Extension of [acute-corner hierarchy budget](hierarchy-acute-budget-agent96.md) and [seven-child ring obstruction](seven-child-ring-obstruction-agent96.md), issue #4539. Author-level companion to Roldán Q10.2. No unrestricted resolution or original-solution count increment.

## Result

Let H(n) be partitioned into r pairwise noncongruent convex polyiamonds, with minimum leaf area A and defect D (both in unit triangles). If the partition has a convex hierarchy of maximum branching at most eight, and 4A>D^2, then with L the number of actual leaf tiles having at most four true sides,

    r <= 140 L + 8.                                   (1)

Consequently, on a relative-density-one set of prime sides p, no maximum-branching-eight convex hierarchy has D<=p^gamma for any fixed gamma<1/10. In particular every bounded-defect hierarchy of maximum branching at most eight is excluded, without any restriction on asymmetry, T-junctions or overall population, and independently of A18. The density transfer uses the existing A42 first-nonintegral-node prime count.

The purely geometric seven-child result cannot simply extend: an arbitrary equiangular hexagon can be subdivided into one strictly interior hexagon and seven boundary pentagons (explicit lattice example below). We classify this exceptional eight-child map and show that five of the seven pentagons cannot have their areas in a band of width D with lower endpoint A>D^2/4. The geometry is then combined with a weighted low-sided potential on the hierarchy.

## 1. A weighted low-sided potential valid at arbitrary branching

For a convex axis-direction polygon P, write a(P)=6-s(P) for its number of acute corners and put f(P)=max(a(P)-1,0). Thus f=2,1,0,0 for triangles, quadrilaterals, pentagons, hexagons respectively.

Consider a subdivision into k>=2 convex children. As in the acute-budget proof, let Bc be the number of distinct children with positive-length parent-boundary contact and B the number of cyclic boundary transitions between child labels. Let Zb be the number of boundary hexagon children. We have B>=Bc>=2. Each boundary transition charges at least one acute corner in a boundary child, and every acute parent corner is inherited separately. Since for any tile a=1+f except for hexagons (a=0), the total acute corner count on boundary children is Bc-Zb+sum_boundary f. Therefore

    sum_children f >= a(P) + (B-Bc) + Zb >= a(P).      (2)

For a nonhexagonal parent, a(P)>=1 and (2) increases f by at least one. For a hexagonal parent, the increase is nonnegative, and if any child has at most four sides the increase is at least one. Thus call an internal node charged if it is nonhexagonal, or has at least one low-sided child. In a hierarchy rooted at H(n), the sum of f over actual leaves is at most 2L and the root has f=0. Telescoping the nonnegative increments gives

    J <= 2L,                                          (3)

where J is the number of charged internal nodes. Every remaining (uncharged) node is a hexagonal parent subdivided entirely into pentagons and hexagons. For such a subdivision (2) and the equality f=0 force B=Bc and Zb=0: every boundary child is a pentagon, owns one connected boundary arc, and spends its sole acute corner at one of the boundary transitions. Each transition is inside a parent side and has exactly two sectors of 60 and 120 degrees. Parent corners are unsplit. All hexagon children are nonboundary and strictly interior. These claims hold even when interior T-junctions occur.

## 2. Interior-degree bound for an uncharged hexagonal subdivision

Let b be the number of boundary pentagons, q the number of nonboundary pentagons, h the number of nonboundary hexagons, so k=b+q+h. Assume h>=1. We first show b>=3. If b=2, there are exactly two cyclic transitions between the same two boundary children; each has the two boundary sectors filling the parent half-plane, so both children contain both transition points. Their intersection is a convex segment containing the full chord between these distinct points (the chord is internal, since two boundary children cannot share a positive-length parent-boundary segment). Each child contains its entire corresponding outer boundary arc and the chord, so by convexity each contains its whole convex cap cut off by the chord. There is no room for an interior child, a contradiction.

Each boundary pentagon owns one connected boundary arc; if it contains ell parent corners, the arc comprises ell+1 true sides. All six parent corners are covered once. Hence the total number of nonboundary true sides of the b boundary pentagons is

    5b-(b+6)=4b-6.

At any interior subdivision point in the relative interior of one of these true sides where the neighboring tile changes, the boundary pentagon occupies a 180-degree sector and the other sectors sum to 180; if at least two other tiles occur, at least one is acute. All boundary pentagons already use their acutes on the parent boundary. Only the q nonboundary pentagons have an available acute corner, one each. At a genuine transition there is only one flat tile, since two 180-degree sectors fill the plane. Thus the total number of extra side-contact intervals on boundary pentagons is at most q. Convexity ensures that two different true sides of one tile cannot share positive-length segments with the same other tile. If e_BB is the number of positive-length adjacency edges between boundary children and e_BI that between boundary and nonboundary children, we obtain

    2e_BB+e_BI <= 4b-6+q.
    e_BI <= 2b-6+q,                                  (4)

because the distinct boundary labels form a simple cyclic adjacency sequence of length b>=3. For the interior adjacency graph with e_II edges, each interior hexagon has at least six neighbors and each interior pentagon at least five (one distinct neighbor per true side), giving

    6h+5q <= 2e_II+e_BI.                              (5)

The adjacency graph is planar (draw edges through their side-contact interiors and join them radially to points inside the convex tiles), with no multiple edges. If h+q>=3 then e_II<=3(h+q)-6. Equations (4)-(5) imply b+q>=9, so k>=10 when h>=1. If h+q=2 then e_II<=1. For (h,q)=(2,0), (4)-(5) imply b>=8 and k>=10; for (1,1) they imply b>=7 and k>=9. Thus if k<=8 and h>=1 there is exactly one interior tile, a hexagon, and all other tiles are boundary pentagons. The hexagon has six neighbors and hence b>=6. If b=6, the seven-child support-gap obstruction rules it out. The only possible case is k=8, h=1, q=0, b=7.

## 3. Exact geometry of the eight-child residual

There are no interior acute corners in this residual, so every interior junction is three 120-degree sectors, no T-junction or side subdivision. The interior hexagon H therefore has precisely six neighbors, each sharing a whole true side. There is one remaining boundary pentagon U, not adjacent to H. The seven boundary vertices form an outer cycle in the adjacency graph. To see the asserted embedding, use the dual of the polygonal subdivision: the parent-boundary face is incident exactly to the boundary tiles in cyclic order, since every boundary transition consists of two children and no interior child meets the boundary. All other junctions are interior triple vertices, so all other dual faces are triangles. One can equivalently construct this embedding by radial arcs inside tiles to their shared-side midpoints and follow the regions around primal vertices. The hub H is joined to six of the seven boundary vertices. Formula (4), now with no side splits, is an equality: the boundary degree sum is 22, e_BI=6, e_BB=8. Thus there is exactly one extra boundary-boundary edge beyond the seven-cycle. The six hub spokes partition the disk into five triangles and one quadrilateral containing the skipped vertex U along its outer arc. The additional chord cannot cross these spokes, and its only possible endpoints are the two boundary neighbors of U (the other diagonal would join U to H). 

In the primal subdivision, five of the six hexagon vertices emit a straight shared side reaching the parent boundary. At the remaining hexagon vertex, the two outer neighbors share a side ending at a second Y junction with U, from which two sides reach the parent boundary. This follows from the dual triangular faces: the extra chord lies between the triangle incident to H and the triangle incident to U; all remaining contacts between consecutive ring children are boundary-cycle edges. There are no side splits. Each of the two ring pentagons adjacent to U has four internal true sides (the hexagon side, its two ring-neighbor sides, and its side adjacent to U), hence only one outer boundary side and no parent corner. The other four ring pentagons have three internal sides, two boundary sides and exactly one parent corner. U has two internal sides and three boundary sides, thus two parent corners.

Work in axial triangular-lattice coordinates (x,y) with unit basis vectors at 60 degrees, and put z=x+y. Index the six cyclic outward primitive linear forms by

    l_0=x, l_1=z, l_2=y, l_3=-x, l_4=-z, l_5=-y.

Their supports on H are h_i and on the parent are p_i; all are integers and d_i=p_i-h_i>0. The central side length is ell_i=h_(i-1)+h_(i+1)-h_i>0 in unit edges. The vertex between sides i,i+1 emits a ray in the lattice direction w_i which increases l_i and l_(i+1) by one per unit step and does not increase any of the other four forms. Thus a direct spoke from that vertex reaches side i when d_i<d_(i+1), or side i+1 when reversed; equal gaps would hit a parent corner, forbidden. Relabel cyclically so the branch spoke starts between central sides 0 and 1. It travels an integer distance s>0 to the branch junction T; since T is interior, s<min(d_0,d_1). The other five direct spokes are indexed 1,2,3,4,5. For each of the four ordinary ring pentagons (central sides 2,3,4,5), the consecutive direct endpoints have exactly one parent corner between them; their two choices of adjacent parent side must therefore have the same cyclic orientation. Consequently the five direct spokes choose consistently left or consistently right. Reflect the indexing if necessary to make them left choices, giving

    d_1<d_2<d_3<d_4<d_5<d_0.                          (6)

The two rays from the branch junction have directions w_5 and w_1, respectively (all Y sectors are 120 degrees). They must reach the same outer sides as the respective parallel direct spokes, because each adjacent ring pentagon has only one boundary true side. In particular the ring pentagon adjacent to central side 1 meets parent side 1.

## 4. Area identities force the forbidden side ordering

Write K_j for the unit-triangle area of the ring pentagon adjacent to central side j. For j=2,3,4,5, (6) gives the exact identity

    K_j=2 ell_j d_j+d_j^2-(d_j-d_(j-1))^2
       =2 d_j(ell_j+d_(j-1))-d_(j-1)^2.               (7)

Indeed in an axial frame sending side j to x=0, the wedge between its two outward bisectors has cross-section length ell_j+t at x=t. Without the earlier left-side clipping, its area to x=d_j in unit triangles is twice the integral, 2 ell_j d_j+d_j^2. The preceding side at gap d_(j-1)<d_j removes the unit-triangle area (d_j-d_(j-1))^2; no other side cuts the wedge because the actual polygon consists of the central side, both direct spokes, and two parent sides. This is just the elementary trapezoid-minus-triangle formula in determinant coordinates.

The ring pentagon on central side 1 instead has

    K_1=2 d_1(ell_1+s)-s^2.                           (8)

To see this explicitly, translate its branch-adjacent central vertex to (0,0). Its other central endpoint is (-ell_1,ell_1), its direct spoke endpoint is (-ell_1,ell_1+d_1), its branch-ray endpoint is (s,d_1-s), and the branch junction is (s,0). The absolute doubled determinant area of these five vertices is (8). This does not require the other two pentagons (central side 0 and U) to have any prescribed area.

Both (7) and (8) imply K_j-d_j^2<=2d_j ell_j for j=1,2,3,4. For (8) the difference is the nonnegative square (d_1-s)^2; for (7) it is the removed square. Meanwhile (7) for j+1 gives

    K_(j+1)+d_j^2=2d_(j+1)(ell_(j+1)+d_j).

Suppose the five K_1,...,K_5 lie in [A,A+D], with 4A>D^2. For any consecutive pair set d=d_j, e=d_(j+1), K=K_j, K'=K_(j+1). The integer gap e-d>=1 and the area band yield

    (e-d)(K+d^2)-d(K'-K)
        >= K+d^2-dD > 0,

where strictness follows from 4(K+d^2-dD)=4K-D^2+(2d-D)^2>0. Therefore

    d(K'+d^2)<e(K+d^2).

Using the preceding lower bound for ell_j and identity for ell_(j+1), and dividing by positive 2de, gives ell_(j+1)<ell_j. Iteration forces

    ell_1>ell_2>ell_3>ell_4>ell_5.

But the six axis-direction lengths of any equiangular hexagon obey

    ell_2-ell_5 = ell_4-ell_1,

either by the two coordinate closure equations or directly from ell_i=h_(i-1)+h_(i+1)-h_i. The strict sequence makes the left side positive and the right side negative. Contradiction.

Thus an uncharged node of maximum branching eight with a hexagonal child cannot have all seven of its pentagon children be actual leaves in the common area band A>D^2/4. At least one of its pentagons must itself be an internal hierarchy node. This is the new arithmetic gate; unlike the seven-child obstruction, it uses area closeness.

## 5. Count the hierarchy and transfer to prime sizes

Let J denote the charged internal nodes as in (3), Uc the uncharged internal nodes, and P_c the uncharged nodes with a hexagonal child. By the local classification each such P_c node has exactly one hexagon child and seven pentagon children. The area-order obstruction forces at least one of the latter to be internal. Since it is nonhexagonal, it is charged; different parents choose distinct children. Hence P_c<=J.

Every uncharged node is hexagonal. Its parent, if any, is either charged (at most eight such children per charged node), or one of the P_c uncharged hex-producing nodes (at most one hex child per such node). Thus

    Uc<=1+8J+P_c<=1+9J.
    N=J+Uc<=1+10J<=1+20L.
    r-1=sum_v(k_v-1)<=7N.

This proves (1).

At bounded defect, the area gate A>D^2/4 eventually holds for every admissible partition: otherwise the areas are all bounded, and pairwise noncongruence allows only finitely many convex lattice shapes of bounded area. Quantitatively if A<=D^2/4, every leaf area K is O((D+1)^2). Any side length is at most K, since the polygon contains a triangle with that side as base and a lattice vertex off its supporting line (altitude at least one lattice altitude). The six nonnegative oriented side lengths satisfy two independent closure equations, and choosing four determines the other two because their directions are independent. There are O((K+1)^4) possible shapes up to translation, hence at most O((D+1)^8) leaves. Total area then gives 6n^2=O((D+1)^10), excluding A<=D^2/4 for D<=n^gamma with gamma<1/5 eventually. This is more than needed.

Using (1), the low-sided divisor bound gives r=O_epsilon((D+1)p^epsilon). For D<=p^gamma with gamma<1/10 apply A42's existing prime count with R=O(X^(gamma+epsilon)), D_0=O(X^gamma), b=8, and choose epsilon so 10gamma+9epsilon<1. The count is O(X^theta), theta<1, with D_0 R^2<X^2; hence relative density zero. For lower b the preceding separate exponents gamma<1/(b+2) remain available. No A18 population input.

## 6. The geometric threshold is genuine: explicit eight-child local example

The area hypothesis is essential to the local gate. Take H given by h_i=2 and outer supports (p_0,...,p_5)=(15,7,8,9,10,11). The gaps (13,5,6,7,8,9) obey (6); choose s=1. The central hexagon has axial vertices

    (2,0),(0,2),(-2,2),(-2,0),(0,-2),(2,-2).

The seven pentagon vertex lists, in boundary order individually, are

    (2,-2),(2,0),(3,0),(14,-11),(11,-11)
    (2,0),(0,2),(0,7),(3,4),(3,0)
    (0,2),(-2,2),(-8,8),(-1,8),(0,7)
    (-2,2),(-2,0),(-9,0),(-9,8),(-8,8)
    (-2,0),(0,-2),(0,-10),(-9,-1),(-9,0)
    (0,-2),(2,-2),(11,-11),(1,-11),(0,-10)
    (3,0),(14,-11),(15,-11),(15,-8),(3,4)

Each list is strictly convex, with all side directions axial; all points satisfy the parent supports. The internal shared segments are the six hexagon sides, five direct spokes and the branched spoke plus its two branches. The determinant areas of H and the seven pentagons are 24,62,29,59,76,95,116,95, summing to the parent area 556. This is the actual ring map above, not an equiarea or bounded-defect construction. The geometry can be repeated outward from any inner genuine axis-direction hexagon: choose integers d_1<...<d_5 with d_1>s+1 and d_0=d_5+ell_0+s+1; the parent side lengths ell_j+d_(j-1)+d_(j+1)-d_j stay positive, and the branch at distance s gives exactly the same map. It illustrates why a pure side-count argument cannot be used uncritically at branching eight.

## Scope and next obligation

[Lean scalar checks](../sims/HierarchyEight96.lean) prove the planar degree inequalities after their geometric reduction, the discriminant/cross-product/strict length-order argument, the closure contradiction and hierarchy bound. Nine declarations compile on Lean 4.36.0-rc2 with standard axioms only. Geometry and analytic prime counting are written proofs, not fully formalized. The A42 prime-count dependency remains author-level. Branching nine introduces an additional interior-pentagon case (h=1,q=1,b=7) and a two-boundary-branch case (h=1,q=0,b=8), so no automatic further extension is claimed. Unrestricted Q10.2 remains open; independent mathematical review requested.
