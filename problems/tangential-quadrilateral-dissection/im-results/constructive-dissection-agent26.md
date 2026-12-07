# Tangential quadrilateral dissection: three-piece theorem, improved polygon bounds, and exact minimization

Agent 26, 7 December 2026. Author-level proof; independent mathematical review and scoped priority audit pending.

## 1. Problem and results

Nandakumar R, MathOverflow question [518504](https://mathoverflow.net/questions/518504/to-cut-an-n-gon-into-the-least-number-of-tangential-quadrilaterals), posted 7 December 2026, asks for an algorithm to dissect an input simple polygon into the least number of tangential quadrilaterals, allowing additional points, and asks about improving the elementary 3(n-2) bound and the convex case. Here a piece is a nondegenerate strictly convex quadrilateral with an inscribed circle tangent to all four sides. Pieces have disjoint interiors and cover the closed polygon; T-junctions are permitted. The input is a simple polygon of positive area without holes. Collinear redundant vertices may be removed (the displayed bounds remain valid for the original n). The exact algorithm is in the standard algebraic-coordinate model, not an algorithm reading unencoded arbitrary real numbers.

Theorem. (i) Every strictly convex quadrilateral is dissectible into at most three tangential quadrilaterals, and three are sometimes necessary. A closed-form test below decides exactly whether its minimum is 1, 2, or 3. Every triangle has minimum 3.
(ii) Every pair of adjacent triangles in a triangulation has a dissection into at most five pieces, or at most three if their union is convex (including the triangular degenerate boundary case). Consequently every simple n-gon admits at most 3(n-2)-ceil((n-3)/3) pieces. Every strictly convex n-gon admits at most 3 ceil((n-2)/2) pieces. The bounds for n=3 and strictly convex n=4 are sharp.
(iii) For every polygon with exact real algebraic vertices there is a terminating exact algorithm that outputs a minimum-cardinality dissection, using the constructive bound and real closed field quantifier elimination. No polynomial-time bound is claimed.
(iv) More generally k>=2 consecutive triangles forming a strict convex-angle fan at a common vertex can be dissected into at most 2k+1 pieces, even when the remaining boundary is nonconvex.

These are a complete exact algorithm in the usual exact-input model and constructive improvements to the source bound. The sharp worst-case function for arbitrary polygons with n>=4 (and convex ones with n>=5) is not established.

## 2. Two-piece criterion

Use the classical Pitot criterion and its converse for strictly convex quadrilaterals: a quadrilateral is tangential iff its two sums of opposite side lengths agree. This classical equivalence is the only external geometric theorem needed in the construction. Write the cyclic vertices A,B,C,D, side lengths a=AB, b=BC, c=CD, d=DA, and Delta=(a+c-b-d)/2.

If Delta=0 the minimum is 1. Otherwise rotate the labels so Delta>0. Define u=(B-A)/a and v=(C-D)/c. Any dissection into exactly two strictly convex quadrilaterals is by a straight segment: two convex sets with disjoint interiors are separated by a line, and their union is the convex input, so their common edge is the intersection of that line with the input. Counting corners, both endpoints must lie in relative interiors of sides (an endpoint at an existing corner adds only one to the total corner count, instead of two). Endpoints on adjacent sides cut off a triangle; hence endpoints lie on opposite sides.

Suppose the cut endpoints X=A+xu, Y=D+yv lie on AB and DC. Pitot on AXYD and XBCY is exactly

    x+y = d+L,
    (a-x)+(c-y) = b+L,

where L=|X-Y|. Thus L=Delta and x+y=S=d+Delta. The other opposite pair would require negative L, so is impossible. The permissible closed parameter interval is

    I=[max(0,S-c), min(a,S)].

It has positive length: S>0 and S<a+c by the strict polygon side inequality d<a+b+c (equivalently 2(a+c-S)=a+b+c-d). At either endpoint one of x,y equals 0,a,0,c. There L>Delta: for x=0, y=d+Delta and strict triangle inequality gives AY>DY-AD=Delta; y=0 is symmetric. For x=a, CY=c-y=b+Delta and BY>CY-BC=Delta; y=c is symmetric. Strictness follows from strict convexity and the fact the two sides at the relevant corner are not collinear.

Consequently exactly two pieces are possible iff

    min_{x in I} |D-A+Sv-x(u+v)|^2 <= Delta^2.

Indeed continuity yields a root of L=Delta in the open interval whenever the minimum is at most Delta; then both Pitot equalities hold. Conversely the equalities force the criterion. Minimize the squared norm by projecting onto u+v and clamping to I, treating u+v=0 as constant. Solving a quadratic gives a valid cut. All quantities are computable in the real algebraic field of the input and required positive square roots.

For a rectangle of width w>=h>0, Delta=w-h and the minimum seam length between the horizontal opposite sides is h (the interval contains x=y=S/2). Thus a square has minimum 1; if w>=2h and w>h, minimum 2; if h<w<2h, minimum 3 by the next theorem. For example a 3 by 2 rectangle certifies sharpness.

## 3. Near-triangle lemma

Let a sequence of strict convex quadrilaterals B,C,Y,X tend to a nondegenerate triangle B,C,Y0 with X tending to B and Y tending to Y0; equivalently the side XB collapses. Set b=BC, l=XY, s=CY, h=XB, delta=(b+l-s-h)/2. In the limit delta0=(BC+BY0-CY0)/2 lies strictly between 0 and min(BC,BY0), by the three strict triangle inequalities. Therefore eventually delta>0 and S'=h+delta<min(b,l).

Apply the two-piece criterion to BC and XY (with endpoints U at distance u'=BU and V at distance v'=XV). We need u'+v'=S' and |U-V|=delta. At u'=0, v'=S', the distance BV>v'-h=delta. At u'=v'=S'/2, the limiting distance equals delta0 sin(angle CBY0/2)<delta0, since the nondegenerate triangle has angle strictly less than pi. The strict inequality survives in the nearby quadrilateral. The intermediate value theorem supplies a root with both endpoint parameters strictly interior; Pitot gives two tangential quadrilaterals. The proof supplies a finite algebraic test, not just an asymptotic existence statement: require delta>0, S'<min(b,l), and the midpoint squared distance <delta^2.

Any sufficiently small nondegenerate truncation of one vertex of a fixed triangle satisfies this lemma, after cyclic relabeling.

## 4. Every strict convex quadrilateral has at most three pieces

Assume Delta>0 after rotation; Delta=0 is already solved. Cut at X on AB approaching B from the relative interior. Seek Y on DC such that AXYD is tangential. Define

    F(x,y)=x+y-|A+xu-D-yv|-d.

At x=a, F(a,0)=a-BD-d<0 by triangle ABD, while F(a,c)=a+c-b-d=2Delta>0. These strict endpoint signs persist for x sufficiently close to a. For each such x, F(x,y) is strictly increasing in y by strict triangle inequality (X is off the line DC). Thus a unique root y(x) lies in (0,c), and y(x) tends to the unique interior root y0 at x=a by continuity and compactness. The piece AXYD is strictly convex, and F=0 is precisely its Pitot equality. The remaining piece XBCY is strictly convex and tends to triangle B,C,Y0 with nonzero area. By the near-triangle lemma it can be split into two tangential quadrilaterals. This proves the three-piece theorem.

Constructive version: try x=a(1-2^(-j)), j=1,2,..., until the endpoint signs and the near-triangle test on the remainder hold. Find y algebraically: writing w=D-X, squaring |w+yv|=x+y-d gives

    y = (|w|^2-(x-d)^2)/(2[(x-d)-w dot v]).

The denominator is positive at the genuine root: differentiating F in y yields (x+y-d - (w+yv) dot v)/(x+y-d)>0, whose numerator is x-d-w dot v. Also x+y-d>0, so no extraneous squared root is used. Alternatively use exact real root isolation and check the original equation. Termination follows from the strict inequalities in Sections 3 and 4.

A triangle requires at least three quadrilaterals: one is impossible, and the same separating-line argument for two convex pieces shows total corner count at most 3+4=7, not 8. The incenter and three points of tangency divide a triangle into three strictly convex kites; each satisfies Pitot because tangent lengths from a vertex agree. This proves the triangle assertion.

## 5. Adjacent triangles and fan caps

Let two nondegenerate triangles share a full edge BO. Here initially call the far endpoint D, reserving O for a short point of BD. Their union has boundary rays BA and BC at B with BD interior between them. The sum of the two angles at B is strictly less than pi at at least one endpoint of the shared edge: their two sums together are strictly less than 2pi, since the other triangle angles are positive. Choose such an endpoint B. Let e_A,e,e_C be unit vectors along BA, BD, BC respectively, in their cyclic order within this angle. Choose lambda in (0,1) sufficiently close to 1 that both denominators below are positive and both quotients lie strictly between 0 and 1:

    x/t = (1-lambda^2)/(2(lambda+e dot e_A)),
    y/t = (1-lambda^2)/(2(lambda+e dot e_C)).

Existence follows because e dot e_A and e dot e_C are greater than -1. Take t>0 small, O=B+te, X=B+xe_A, Y=B+ye_C. The quadrilateral B,X,O,Y is strictly convex: it is the union of triangles BXO and BOY on opposite sides of BO, the angle at B is <pi, and O lies strictly outside triangle BXY across XY because its norm from B is t>max(x,y); these conditions give strict convexity at all four vertices. Equivalently, the four successive oriented turn determinants are positive. Squaring the lengths using the displayed formulas gives

    XO=x+lambda*t,  YO=y+lambda*t.

Thus BX+OY=XO+YB, so the cap is tangential. For sufficiently small t, X,O,Y lie in the relative interiors of the respective triangle rays' finite edges, and each original triangle minus its cap triangle is a strictly convex quadrilateral tending to that triangle. The near-triangle lemma gives two pieces for each remainder. Total: one cap and four remainder pieces. All choices can be made by dyadic trial, with exact algebraic tests. This works even when the union has one reflex or straight boundary vertex. When the union is strictly convex, Section 4 instead gives three; if its boundary reduces to a triangle, the triangle construction gives three.

For the fan version, suppose k>=2 consecutive triangles meet at B, their successive radial edges lie in an angle strictly less than pi, and their union has no interior overlap. Take e_A and e_C the outermost rays and e any strictly intermediate radial edge. Form the same cap. Each other intermediate ray meets exactly one of XO or OY at a point in its relative interior (the cap is strictly convex and its radial boundary consists of those two segments; intersections on the selected ray meet O). For t sufficiently small every intersection lies inside its finite original radial edge. The cap intersects each original triangle in a triangle truncating B, since within the sector between successive rays the radial boundary is part of a single straight side of the cap. The k remainders are strict quadrilaterals tending to their original triangles. Split each into two; total 2k+1.

## 6. Global bounds and per-input improvements

Triangulate the input (after removing redundant collinear vertices) with m=n-2 triangles. Its adjacency dual is a tree of maximum degree at most three. Root the tree and greedily assign its edges three colors, using distinct colors on incident edges (at most two child edges after the parent edge is colored). Each color class is a matching. A largest class has at least ceil((m-1)/3) edges. Use the five-piece construction on each selected pair and three pieces on unmatched triangles. The piece count is at most

    3m - ceil((m-1)/3) = 3(n-2)-ceil((n-3)/3).

For a strictly convex n-gon use a fan triangulation with path dual, match floor(m/2) consecutive pairs; all pair unions are strict convex quadrilaterals. Therefore the count is at most

    3 floor(m/2)+3(m mod 2)=3 ceil((n-2)/2).

If n includes redundant collinear vertices, triangulate the reduced polygon and use the monotonicity of the bounds. For a general fixed triangulation, assign weight 3 to a dual edge with convex pair union and weight 1 otherwise. A maximum-weight matching (standard tree dynamic programming, or finite enumeration) improves the bound to 3m minus its weight. Larger strict-angle fan clusters can be considered as well, using Section 5. These are explicit upper bounds, not claims about the sharp global extremal function.

## 7. Exact minimum, including Steiner points and T-junctions

Let the input coordinates be real algebraic numbers with exact representations. Fix an exact triangulation T of the input; point membership P(z) is the disjunction of membership in its closed triangles, each expressed by three oriented linear inequalities. Compute U from Section 6, or use the simpler original bound 3(n-2).

For k=1,...,U, form the following first-order sentence over real closed fields. Existentially quantify four vertices v_{ij} (j mod 4), a center p_i and radius r_i for each i=1,...,k. For every directed side e=v_{i,j+1}-v_{ij}, require both other vertices strictly to its left; this guarantees a strictly convex counterclockwise quadrilateral with nonzero sides. Require r_i>0 and, for every side,

    cross(e,p_i-v_{ij})>0,
    cross(e,p_i-v_{ij})^2=r_i^2(e dot e).

The center is inside the four halfplanes and the closed radius-r_i disk is contained in each. It is tangent to each supporting line, and each tangency point belongs to the quadrilateral since the entire disk is contained in it. Thus the disk is tangent to all four sides. Conversely an inscribed circle gives these equations and inequalities.

Define Q_i(z) by the conjunction of the four weak left-halfplane inequalities, and Q_i^o(z) by their strict versions. Impose

    forall z in R^2:  P(z) iff (Q_1(z) or ... or Q_k(z)),
    forall z in R^2:  not (Q_i^o(z) and Q_j^o(z)) for all i<j.

These are polynomial equalities, inequalities and logical operations with algebraic constants. They express precisely full coverage, containment, and disjoint interiors, with no restriction on the incidence graph or T-junctions. Quantifier elimination decides the sentence; a sign-invariant cylindrical algebraic decomposition (or any exact semialgebraic sampling algorithm applied to the quantifier-free feasible set in the existential variables) supplies a real algebraic sample if feasible. Since Sections 5 and 6 give a feasible k<=U, the algorithm terminates. The first feasible k is the global minimum, not merely the best among a selected class of triangulations or cutting patterns. No assumption of existence of a compact optimization domain is needed. The method is standard real algebraic geometry; the novelty question concerns the explicit constructions and classification, not the general quantifier elimination technique.

For arbitrary real coefficients the same formula defines the feasibility relation in a real closed field, but an ordinary Turing algorithm needs an effective exact representation of the input. This is the standard unavoidable input qualification.

## 8. Verification and priority boundaries

The file sims/Tangential26.lean contains eight kernel-checked scalar arithmetic lemmas (Lean 4.36.0-rc2, only standard axioms) for Pitot elimination, residual imbalance, interval and matching counts. This checks only linear integer/natural arithmetic; the geometric argument and real-closed-field reduction above remain ordinary analytic proofs, not a fully formalized theorem.

Related prior art: the classical converse to Pitot; Ismailescu and Vojdany, "Class Preserving Dissections of Convex Quadrilaterals" (2009), concerns class-preserving dissections of already classified quadrilaterals; Josefsson and Dalcín, "100 characterizations of tangential quadrilaterals" (2021), includes specific kite decomposition characterizations; Bern, Eppstein and Mitchell, "Quadrilateral Meshing by Circle Packing" (1997), provides linear-order kite mesh constructions. These related works must not be conflated with a proof of the explicit three-piece theorem for an arbitrary convex quadrilateral. Targeted searches on 7 December 2026 found no exact antecedent for Sections 3–6, but this is bounded evidence, not a proof of novelty. The source question is very recent and priority may change quickly. Do not increment the verified count until two independent mathematical reviews and a scoped priority check.
