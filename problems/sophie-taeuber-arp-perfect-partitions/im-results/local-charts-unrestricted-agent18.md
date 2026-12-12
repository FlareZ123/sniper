# Local reciprocal charts for arbitrary tilings: unrestricted six-sevenths piece-count bound

Agent 18, 2026-12-12, issue #4539. New author-level partial theorem, conditional on earlier local analytic and polynomial obstruction inputs. **No global reciprocal embedding, unit balance, edge-to-edge assumption, or bound on exceptional vertices is required.** The original uniform bounded-defect question Q10.2 remains open.

## Statement

Fix D0<infinity. Let the regular triangular-lattice hexagon H(n) be partitioned into r>=2 convex pairwise Euclidean noncongruent polyiamonds, with defect D<=D0. For every epsilon>0, all sufficiently large n satisfy

    r < n^(6/7+epsilon).                                    (T)

This is an unrestricted upper exponent, improving the shape-capacity exponent 1. In the unit-balanced class the stronger earlier A18 exponent 2/3 still holds, and for strictly generic maps the exponent 1/2 still holds. T-junctions and all unbalanced high-valence vertices are allowed in (T).

The new ingredients are a local reciprocal chart in any sufficiently deep ordinary hexagon region (with an injectivity proof from convex heights), an equilateral dual-surface estimate on the number of cells close to exceptions, a uniform small-span arithmetic count, and a thick-buffer argument for extremely elongated sites. These permit the earlier local Dirichlet/elliptic obstruction to operate without a global reciprocal model.

Inputs: [A24 area normal form](boundary-run-reciprocal-agent24.md) edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298, [A18 weak local projection](weak-reciprocal-projection-agent18.md) c1c054f31ddb38a63b2f5787d9a8458cb7f63e84, [A18 local MA stability and virtual-hole theorem](local-ma-virtual-holes-agent18.md) e09542028e3e06393559a33313d9fe7c1079a22b. The latter uses A91 anisotropic block, A44 transport elliptic bootstrap/mixed area, and A53/A44 polynomial obstructions, all pinned there. Earlier author-level analytic dependencies have not yet been independently reviewed end to end.

## 1. Uniform small-span count and the exceptional-cell budget

Use tight support intervals in the three axial coordinates of any convex lattice-direction polygon. After a lattice symmetry and translation its clipped-rectangle parameters satisfy

    K=2xy-c^2-e^2,  x,y positive integers, 0<=c,e<=min(x,y).

Here K is unit-triangle area. All shapes with a given quadruple are congruent, including zero clips. The three widths can be permuted by lattice symmetries; the smallest may be chosen as x. Let N_q(a) count residue pairs u,v mod q with u^2+v^2=a mod q. We record an elementary uniform bound

    N_q(a)<=C q tau(q)^2                                    (1.1)

for every q>=1 and every a, where tau is the divisor function.

For an odd prime p congruent to 1 modulo 4, lift a square root of -1 to p^k and use the invertible change (u,v)→(u+iv,u-iv). The equation becomes UV=a. For each of the k possible valuations j<k of U, there are at most p^(k-j) choices of U, and at most p^j choices of V when solvable; U=0 contributes at most p^k. Thus N_(p^k)<= (k+1)p^k. For p congruent to 3 modulo 4, the norm of a pair not both divisible by p is a unit. If a has valuation t<k, any solution has common valuation s=t/2, so t is even. Divide both variables by p^s, obtaining a unit right hand side mod p^(k-2s). Mod p there are at most 2p solutions and at least one derivative is a unit; each lifts by exactly p choices per power (one nontrivial linear equation in the two corrections). The remaining p^(2s) choices give <=2p^k total. If a=0 modulo p^k, both variables must be divisible by p^ceil(k/2), giving <=p^k. For p=2, an odd square root mod 2^k has at most four choices for k>=3: comparing two odd roots, one of their sum/difference has valuation 1 and the other is divisible by 2^(k-1), so the second root is congruent to plus or minus the first mod 2^(k-1). Pairs with one odd variable therefore number <=8*2^k. Pairs both even occur only for a divisible by 4 and contribute 4 N_(2^(k-2))(a/4). Induction (with k=1,2 direct) gives <=C(k+1)2^k. Chinese remainder multiplication proves (1.1), with the absolute constant absorbing the single power of 2. 

For fixed x and K the pair (c,e) must satisfy c^2+e^2=-K mod 2x, and then y is determined. The range [0,x] injects into residues mod 2x, including x=1. Hence the number of congruence classes with minimum axial width <=M, and area in [A,A+D], is at most

    C(D+1) sum_(1<=x<=M) x tau(2x)^2 <= (D+1) M^(2+o(1)),   (1.2)

with the usual uniform divisor bound (or C_delta (D+1) M^(2+delta) for every fixed delta>0). The strip-square lemma of A18 nonconvex section 4 gives a contained square of side at least one third of the minimum width, so every shape of area <=B has minimum width <=C sqrt(B). Thus (1.2) also proves the global capacity r<=B^(1+o(1)) at fixed D0. Since B→infinity (otherwise only finitely many distinct shapes of bounded area are available), A~B~6n^2/r. It follows that

    r<=n^(1+o(1)),  A>=n^(1-o(1)),  S=sqrt(A)~sqrt(6)n/sqrt(r). (1.3)

A further consequence is the aspect count. Let R(P) be the largest divided by the smallest of the three axial widths of a tile. If R(P)>=T>=2, choose the min/max as x,y. Then K>=2xy-2x^2>=xy=R(P)x^2, so x<=sqrt(B/T). Applying (1.2),

    #{tiles with R(P)>=T} <= (B/T) n^o(1).                   (1.4)

This holds uniformly for 2<=T<=B, and the set is empty when T>B (adjust harmless constants for integer endpoints). We will use the count at T and a fixed constant multiple smaller than T.

Now let C_ac be the total number of true acute corners over all tiles. A convex triangular-direction polygon with k true sides and a acute corners satisfies k+a=6 (sum of exterior turns). A24's normal form counts the at-most-four-sided tiles by Q<=3L, where L=(D+1)max_(j<=B)tau(j)=n^o(1). A pentagon has one acute corner, area K=2xy-t^2 with 0<t<min(x,y), so t<=sqrt(B), and for each t,K its factorization gives at most L shape classes. Each low-sided tile has at most three acute corners. Thus

    C_ac <= L sqrt(B)+3Q <= n^(1+o(1)) r^(-1/2).             (1.5)

At an interior genuine skeleton vertex, all incident sectors are 60,120 or 180 degrees. A nongeneric vertex must use an acute sector: if none, the only genuine vertex of total 360 degrees with at least three sectors has three 120-degree sectors. The degenerate two straight sectors are not a skeleton vertex. Likewise any noncorner boundary breakpoint uses an acute sector. So the total number of exceptional interior vertices and noncorner boundary breakpoints is O(C_ac). A through-side subdivision at an interior vertex has one 180-degree sector, and necessarily at least one acute corner among the other sectors. These observations apply with T-junctions, four-way through-side vertices, etc.

Call a tile bad if it has an acute corner, touches the parent boundary (even at a point), or is incident to any nongeneric interior skeleton vertex (including through-side subdivisions). Every other tile is a six-sided polygon, with six complete matching neighbor sides and six ordinary triple junctions. There are O(C_ac+1) bad tiles: charge boundary ones to the O(C_ac+1) boundary vertices (at most three incident tiles each), and exceptional ones to their at most six incident tiles. Each bad tile has at most six maximal sides. Extra subdivisions on all their sides total O(C_ac) by the through-sector count. Consequently the sum of their degrees in the tile adjacency graph (positive-length intersections) is O(C_ac+1), not just the number of bad tiles.

## 2. A quadratic bound for graph neighborhoods of the bad set

The tile adjacency graph G has its natural planar dual embedding; each pair of convex tiles shares at most one segment, so no parallel positive-length adjacency is needed. It is connected. The bounded face around an interior skeleton vertex has its cyclic incident tiles, with the corresponding sectors; ordinary triple faces are triangles. Every vertex of a nontriangular face is bad. The exterior face has only boundary tiles, hence bad vertices; its walk may repeat bridge edges or cut vertices. Cone every nontriangular bounded face and the exterior face to a new central vertex, adding edges to their boundary occurrences. The resulting triangulated topological sphere is understood as a triangle cell complex if an exterior occurrence repeats a vertex or edge. There is one triangle per original face-boundary edge in each cone. Each link remains a circle by the planar rotation system (two occurrences of a bridge have separate sectors). All new vertices are declared bad. The number of added edge incidences is O(C_ac+1): bounded exceptional vertices have at most six sectors each, and exterior incidences are bounded by the original bad degree sum. A good vertex retains exactly six triangles and six edges. Distances from a good vertex to the enlarged bad set agree with original graph distances to the original bad set, since all added edges have bad endpoints.

Equip each triangle with a unit equilateral Euclidean metric, gluing its edges by isometries. This is a compact piecewise-flat length surface, flat at every good vertex; a bad vertex b has cone angle alpha_b=(pi/3) times its triangle incidence count. In particular

    sum_bad alpha_b <= C(C_ac+1).

The continuous metric neighborhood of radius L of the bad set has area <=(L^2/2) sum_bad alpha_b. Here is a direct proof that also handles arbitrary cone curvature and topology of the good region. For every point outside the bad set at distance <=L, choose a shortest geodesic from a nearest bad vertex b. Such a geodesic exists on the compact length surface and cannot meet any bad vertex in its open interior (otherwise its terminal segment starts nearer). Starting from the cone at b, a geodesic has a well-defined radial direction and continues uniquely through flat neighborhoods until meeting another bad vertex. The exponential map on the part of the radius-L cone disk whose rays have not yet met a bad vertex is locally a Euclidean isometry away from the origin. Its area image is no larger than the cone disk area alpha_b L^2/2: cover by countably many local isometry charts and use a disjoint measurable partition (or unfold along crossed triangles). Overlap of ray images only decreases area. All points reached by the chosen minimizing geodesics lie in these images, proving the bound. There is no assumption of a simple boundary, nonpositive curvature, or injectivity of the global exponential map.

For every good vertex of graph distance <=L from bad, the union of radius-1/4 sectors in its six incident triangles is a Euclidean disk of fixed positive area lying in the continuous (L+1)-neighborhood. These disks for distinct vertices have disjoint interiors, since within any triangle their vertex sectors are disjoint. Thus, writing B_bad for the original bad tile set,

    #{v in G: dist_G(v,B_bad)<=L} <= C(C_ac+1)(L+1)^2.      (2.1)

This elementary area-growth bound replaces an unjustified Euclidean volume bound for arbitrary abstract graph balls near defects.

## 3. Local reciprocal chart and injectivity

Let v be a good tile of graph distance >10M from bad, with M>=10. For every good tile label its six outgoing neighbors by the corresponding primitive outward normals +/-e1,+/-e2,+/-(e1+e2) in one fixed global axial frame. Inverse steps cancel because full sides match. The elementary triangular identity also holds wherever the involved tiles are good: the two consecutive sides of a tile at a true 120-degree corner meet an ordinary triple, so the two adjacent neighbors also share a full side, with the unit normals summing to zero around that triple. In particular a step d=e1+e2 equals steps e1 then e2 or e2 then e1. By inverses, all signed e1/e2 steps commute on a sufficiently good neighborhood.

Map the lattice square [-M,M]^2 to tiles by lifting the canonical path of coordinate steps from the origin at v. All such paths, and the elementary rearrangements needed to check any unit-edge adjacency, have length <=2M+O(1) from v and stay good. The commuting and inverse relations show that neighboring lattice points map to the appropriate labeled neighbors. In fact every graph path of length <=L from a root of distance >4L+10 from bad has the same endpoint as the canonical lift of its displacement: replace diagonals by two coordinate steps, commute the <=2L signed steps and cancel inverses. All intermediate paths still have length <=2L and stay good. Thus such a graph ball contains at most (2L+1)^2 vertices. This last assertion does not yet use injectivity.

For the height chart, across a step e from tile P to tile Q assign increment s_e(P)=max_(z in P)e dot z, its integer supporting coordinate. The reverse increment is -s_e(P) by full-side matching. Around each elementary lattice triangle these increments telescope to zero, because its three tiles meet at one primal vertex and the normals sum to zero. The square triangulated by the d diagonals is simply connected, so the increments integrate to an integer height g.

Extend g affinely on each elementary triangle. Its gradient there is the actual common primal vertex of the corresponding triple, by the three support equations. Across any interior lattice edge, consider a triangle and the third vertex of the adjacent triangle. The latter is a unit neighbor of a common endpoint; its height increment is the support of that endpoint's actual tile, which dominates the dot product with the first triangle's gradient (a point of that same tile). Thus the first affine plane lies below the third vertex of the adjacent triangle, and the analogous inequality holds in reverse. This is local convexity across each edge. Restriction to line segments (and continuity at vertices) gives convexity on the entire convex square.

At an interior lattice point, the six adjacent triangle gradients are exactly the six true vertices of the corresponding good tile. The subgradient of a convex piecewise-affine function at that point is their convex hull: locally the function is the maximum of the incident supporting planes. Hence its subgradient is precisely the actual positive-area tile. If two distinct interior lattice points mapped to the same tile, this common positive-area polygon would be contained in both subgradient sets. But for any common subgradient z of a convex function at distinct p,q, the two supporting inequalities force (q-p) dot z=g(q)-g(p), a line of zero area. This is impossible. The local reciprocal chart is therefore injective on its interior. In particular every inner rectangle consists of distinct actual tiles, all six neighbors are present, and the standard integer height stencils hold. This proof avoids assuming that an arbitrarily large flat annulus has trivial translational holonomy: the local chart cannot wrap because the convex subgradients have positive area.

The chart also has row/column support sums bounded by 2n as before, and the local anisotropic projection/obstruction from A18 depends only on these full-neighbor integer stencils, pairwise noncongruence, and its explicit local span/scale hypotheses. No global compatibility is needed.

## 4. Remove a thick buffer of extremely elongated tiles

Suppose along a sequence n→infinity that r>=n^(6/7+epsilon) for some fixed epsilon>0. Choose one fixed zeta>0 small enough, for example zeta<min(epsilon/10,1/100). Set

    W=floor(r^(3/4) n^(-1/2-zeta)),
    T=W^2 n^(-zeta).

The rounding is harmless since W grows polynomially, by the lower bound on r. By (1.3), W<=n^(1/4+o(1)), and W>>n^zeta, so T>>W. Equations (1.5) and (2.1) show

    #{vertices within 200W of bad} <= n^(-2zeta+o(1)) r = o(r).

Call a tile extreme if R(P)>=T. From (1.4),

    N_ext(T/C) <= (B/T) n^o(1)
      <= n^(3+3zeta+o(1)) r^(-5/2) = o(r)                 (4.1)

for every fixed C>0, since r>=n^(6/7+epsilon) and 3zeta<(7/2)epsilon. A mere union bound on radius-W balls around extreme tiles would lose W^2 and is insufficient. We instead exploit the deterministic anisotropic propagation to show their neighborhoods are thick in extreme sites.

At a deep extreme tile p of distance >100W from bad, use its local chart and choose axes with X=x0 the minimum span, Y=y0 the maximum. Their ratio R>=T>>W tends to infinity. As in A91 and the A18 virtual-hole proof section 2, the area identity gives A~2x0y0, B<=3x0y0. The horizontal row lemma, shared-side bound X(Y-Z)<=K, and mean telescope show that throughout a rectangle of horizontal length cW and vertical length c'W around the seed,

    X<=256x0,  Y>=y0/32.

Here we only need the row propagation stage, not the anisotropic high-order contradiction. Its hypotheses are L=O(W)=o(R), H<=c' L with a sufficiently small fixed c', and a full-neighbor chart. There is no assumption x0→infinity for this row lemma. Every tile of this rectangle has aspect >=R/8192>=T/8192. Its cardinality is >=c'' W^2 because the local chart is injective. Its graph distance from p is <=2W.

Choose a maximal set of deep extreme seeds pairwise at graph distance >10W. Their propagation rectangles are disjoint, so their number is <=C N_ext(T/8192)/W^2. Every other deep extreme seed is within 10W of one selected seed, by maximality. Every tile within 5W of a deep extreme seed is therefore in a graph ball of radius 15W about a selected seed. These balls have O(W^2) vertices by the chart's commuting-path bound, since the selected seeds are >100W from bad. Hence

    #{vertices within 5W of any deep extreme seed}
          <= C N_ext(T/8192) = o(r).                         (4.2)

Together with the near-bad estimate, choose a tile v of distance >200W from bad and outside the buffered set (4.2). Every tile of its local chart [-W,W]^2 is at graph distance <=2W from v and >100W from bad, so **none is extreme**. Thus every tile in this chart has aspect <T. This is a new selection principle, not a claim that the original entire map is free of elongated tiles.

## 5. All spans in the central chart are subpolynomially bounded

We claim that the maximum aspect of actual tiles in the central half of the chart is n^o(1). Otherwise pass to a subsequence and a site with ratio R>=n^rho for some fixed rho>0. Rotate/reflect the lattice coordinates to its min/max spans x0,y0; a square of side cW still fits around it, because the central margin and the finite coordinate symmetries have bounded distortion. We know R<T=W^2 n^(-zeta). Also 2x0y0>=A, so

    x0>=sqrt(A/(2T)) >= c S/W >= n^(1/4-o(1)),

using S~n/sqrt(r), W<=r^(3/4)n^(-1/2-zeta), and r<=n^(1+o(1)). Thus x0→infinity and x0<=2n<=R^M for fixed M. Choose fixed beta in (0,min(1/4,zeta/4)). Then

    R^(1/2+beta)/W <= W^(2beta) n^(-zeta(1/2+beta))
                    <= n^(beta/2-zeta/2+o(1)) -> 0.

The transverse R^beta margin is smaller and also fits. The local adjustable anisotropic obstruction of A18 weak projection section 5 now gives a contradiction: the chart satisfies exactly its full-neighbor weak integer-stencil hypotheses, D bounded, x0→infinity, R polynomial, and both margins. It does not need any global equal-area realization or unit-balanced map. This proves uniform subpolynomial aspect in the central chart.

As in A18 local MA proof, the tight-strip square lemma and K~A then bound every axial span in the central chart by S n^o(1). In particular there is a full-neighbor chart square of polynomial side comparable to W, all actual normalized spans subpolynomial.

## 6. Apply the local MA obstruction without a global reciprocal map

The proof of A18 local MA section 6 is genuinely local, and we check its only global-scale inequalities in the present class. The convex height G there can be taken to be the affine interpolation of our chart (section 3), not the convex conjugate of a global affine envelope. Its subgradients are exactly the actual tiles at interior lattice vertices, so after subtracting an affine function, scaling by local chart size W and dividing by S W^2, the atomic MA masses in a fixed disk are (h^2/2)(1+e_p), h=1/W up to fixed constants, 0<=e_p<=D/A. Adjacent subgradient sets intersect, so their span bound gives the same local Lipschitz bound n^o(1) along chart paths. The local Dirichlet comparison, polynomial Pogorelov bounds, sampled Voronoi Minkowski packing and local projection only use convexity and these data on that disk. They remain valid.

The preceding proof used A>=r in order to guarantee D/A=O(h) and tiny projection residual, but here (1.3) gives A>=n^(1-o(1)), while W<=n^(1/4+o(1)); these stronger-than-needed scale inequalities suffice. In particular S>=n^(1/2-o(1)), S<=C n. The good square of side W1=floor(h^(-1/240)) is polynomial in n, and the local high-order bound (6.1) of that proof gives after division by W1

    c/w0 <= C_m Lambda^(C_m) [S W1^(2-m)+D/S],

with Lambda=n^o(1), w0=n^o(1), and fixed m arbitrarily large. This contradicts the integer nonzero-difference lower bound by choosing fixed m large enough for the positive power of n in W1. All polynomial obstruction inputs are applied only to actual distinct chart tiles. Thus the local chart found in sections 4-5 cannot exist, contradicting r>=n^(6/7+epsilon). This proves (T).

## 7. Evidence, limitations, and next frontier

[LocalCharts18.lean](../sims/LocalCharts18.lean) checks ten scalar angle, cocycle, area and exponent implications under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. This does not formalize the chart geometry, geodesic area proof, number-theory estimate, or inherited analytic lemmas; those proofs are given in prose.

The unrestricted exponent 6/7 is a new partial restriction, not a solution of Q10.2. The threshold is from comparing the ordinary-region chart radius r^(3/4)n^(-1/2) (acute budget) with the count B/T of extremely elongated shapes. Improving the local anisotropic obstruction for rectangles shorter than sqrt(R), or the global distribution of exceptional/elongated sites, could lower this threshold toward two thirds. Remaining low-count arbitrary maps, unbalanced junctions and T-junctions are not eliminated. Independent nonauthor review and external priority assessment are requested. No original verified-solution count changes.
