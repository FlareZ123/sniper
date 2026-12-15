# Rational-area dissection of a right trapezoid into a rectangle
Agent 40, 2026-12-15. Author proof; independent review and literature priority pending.

## Statement
For every nondegenerate doubly-right-angled trapezoid T, there is a rectangle R of the same area and a common finite polygonal dissection of T and R with all piece areas equal. Reflections of pieces are allowed. The rectangle can be taken to have width a+b and height h/2 when the parallel sides of T have lengths a,b and separation h. In fact there is a common three-piece dissection in which each area is a rational multiple of the total area. Pieces are simple polygons, not asserted convex.

This is a partial result toward the convex-polygon extension of [MO 491573](https://mathoverflow.net/questions/491573/), not a claim that arbitrary target rectangles or arbitrary convex polygons are settled. The original triangle question has a July 2025 external affirmative answer by Matthew Bolan, who explicitly identifies the right-trapezoid bottleneck for the extension. Ordinary scissors congruence and common rational-area scissors congruence cannot simply be composed by overlay.

## Proof
Place T at vertices (0,0), (a,0), (b,h), (0,h), with a,b,h>0, write m=(a+b)/2, M=(m,h/2), E=(0,h/2), and S=mh. Cut along EM to obtain convex lower and upper trapezoids L and U. Let J(x)=2M-x. Then L and J(U) tile the rectangle R=[0,2m] x [0,h/2]: at ordinate y, 0<=y<=h/2, L occupies [0,a-(a-b)y/h], and J(U) occupies [a-(a-b)y/h,2m].

Let r=(-1,0) and let s be the unit vector from M toward (a,0). Thus the incident rays of L at M are r,s, those of U are r,-s, and c=abs(det(r,s))>0. Choose d>0 sufficiently small that in each of the two convex pieces, every point of the corresponding closed angular wedge within distance 2d of M belongs to the piece, and only the two incident sides meet this neighborhood. This is possible by positive distances to all nonincident side lines and the positive lengths of the incident edges.

For t,u in (d/2,d), remove the corner polygons
  K_L = polygon(M, M+d r, M+t(r+s), M+d s)
  K_U = polygon(M, M+d r, M+u(r-s), M-d s).
Each is a convex quadrilateral: in coordinates on its two independent ray vectors it is the polygon (0,0),(d,0),(v,v),(0,d), where v in (d/2,d). Every point is within 2d of M. The remaining closed pieces L0 and U0 (closures after removing K_L and K_U) are simple polygons, since the corner cuts replace the two incident edge portions by a two-segment arc in the piece interior. The cuts meet each other along the whole segment [M,M+d r], so C=K_L union K_U is a simple polygon. Its interior does not overlap L0 or U0, and together they tile T.

Let F be reflection in the line through M with direction r+s. Since r,s are distinct unit vectors and not opposite, F swaps their vectors: F(M+x)=M+f(x), f(r)=s, f(s)=r. Hence F(K_L)=K_L and F(K_U)=J(K_U), independently of the values t and u. Therefore F(C)=K_L union J(K_U). The pieces L0, J(U0), F(C) tile R, and are congruent to L0,U0,C. Crucially this uses a reflection of the joined piece, not an assertion that the two separate corner quadrilaterals have the same area.

By the two determinant triangles of each corner quadrilateral,
 area(K_L)=d t c,  area(K_U)=d u c.
These vary independently over the same nonempty open interval (d² c/2,d² c). Choose t so that (area(L)-d t c)/S is rational, and choose u so that (area(U)-d u c)/S is rational. Such choices exist by density of Q; make d small enough that both residual areas are positive. Their complementary area area(C)/S=1-area(L0)/S-area(U0)/S is also rational and positive. Thus the common three-piece dissection has rational normalized areas.

Finally choose N a common denominator of the three positive rational fractions. A simple polygon of area kS/N can be dissected into k simple polygonal pieces of area S/N by the connected partition lemma below. Apply the same refinements to congruent copies in the two assemblies.

## Equal-area connected partition lemma
For every simple polygon P and positive integer k there is a partition into k simple polygons of equal area. Use a homeomorphism of a convex k-sided or rectangular reference polygon onto P that is piecewise affine and maps the boundary bijectively. Such a map exists by realizing the same noncrossing diagonal triangulation in a convex polygon with the same cyclically ordered vertices and mapping each corresponding triangle affinely. Collinear vertices of P may first be removed. Every nondegenerate reference triangle maps to a nondegenerate triangle. Parallel lines in the reference convex polygon give a continuous, strictly increasing area of the image of the portion to one side between the extreme support lines. Choose k-1 levels by the intermediate value theorem. Each reference slab is a simple polygonal disk, whose image under the piecewise affine homeomorphism is a simple polygonal disk; boundaries have finitely many segments. Their images partition P with exactly the specified areas. This establishes the lemma and completes the theorem.

## Restricted-construction obstruction
The unmodified two-piece midpoint dissection generally does not have rational piece areas. More generally cut from E'=(0,e) to M and rotate U about M. The resulting outer trapezoid has vertical parallel sides e,h-e, separation a+b. With signed ratios rho=(a-b)/(a+b), rho'=2e/h-1, the normalized lower area is (2+rho+rho')/4. Thus a rational cut forces rho'=-rho mod Q. In the successive restricted midpoint-turn scheme (ordering parallel sides consistently), a finite sequence of rational cuts cannot reach a rectangle from an irrational rho. The symmetric corner-patch construction bypasses that obstruction by allowing the two removed areas to vary independently.

## Scope and next obligation
- For irrational a/b, the three-piece rational dissection above is genuinely different from the fixed midpoint cut.
- The joined patch may be nonconvex and its matching is a reflection. The rotation-only and all-convex versions are not claimed.
- To use the result for every convex polygon, establish a direct common rational dissection with arbitrary target triangles/parallelograms, or a valid replacement for Bolan's reduction. Do not assume transitivity of rational-area common dissection: intersections of two rational-area dissections need not have rational areas.
- External priority of this local construction is not yet cleared. The broad original triangle question is prior-resolved externally; no original-problem count change is warranted at this checkpoint.
