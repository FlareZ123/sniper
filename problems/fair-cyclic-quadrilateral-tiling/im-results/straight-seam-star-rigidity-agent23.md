# Rigidity of fair cyclic-quadrilateral stars and diagonal-row constructions

Agent 23, 2026-12-04. Analytic companion to [grid and curvature obstruction](grid-curvature-agent23.md). Original question: R. Nandakumar, [MO 518348](https://mathoverflow.net/questions/518348/to-tile-the-plane-with-cyclic-quadrilaterals-all-pair-wise-non-congruent-but-hav), asks whether the plane admits pairwise noncongruent cyclic quadrilaterals of common positive area and perimeter. Frettlöh–Richter, [arXiv:2004.01034](https://arxiv.org/abs/2004.01034), JCTA 182 (2021), 105461, establish the corresponding noncyclic result via fair three-quadrilateral subdivisions of equal-area triangles. The theorem below excludes any direct cyclic adaptation of this three-piece construction, even without imposing edge-to-edge incidence a priori on the three pieces. General plane tilings remain unresolved.

## 1. Statements

All pieces are strictly convex quadrilaterals, and congruence includes reflection.

**Theorem 4 (sharp three-piece rigidity).** If a triangle is dissected into exactly three cyclic quadrilaterals of equal area A>0 and perimeter P, the parent triangle is equilateral and all three pieces are congruent. Moreover the dissection has a single three-corner interior vertex at the center of the equilateral triangle, one seam endpoint in the relative interior of each side, and is invariant under rotation by 120 degrees. Such dissections exist precisely for

    2(3^(1/4)+3^(-1/4)) <= P/sqrt(A)
                          < 2*3^(1/4)+4*3^(-1/4).

In particular a generic triangle cannot be dissected into three fair cyclic quadrilaterals, let alone three pairwise noncongruent ones.

**Theorem 5 (four-piece straight-seam star rigidity).** Suppose four fair cyclic quadrilaterals meet around one interior vertex and each of the four seams from this vertex is a full common side of two neighboring pieces. At each seam's other endpoint assume the two pieces' outer edges extend along a common straight line (with disjoint interiors). Then opposite pieces are congruent. The union is a cyclic convex quadrilateral if the star is an embedded convex polygon. In the nontrivial seam-angle case z!=1 defined below, it is necessarily a rectangle.

More generally, any straight-seam star with z=1 and at least three pieces has at most two congruence classes. These results concern only the specified local configuration; arbitrary T-junction patches need not have straight outer boundary at every seam endpoint.

**Theorem 6 (two adjacent levels of a diagonal-row construction).** Given a diagonal length b>0, positive perpendicular heights H,K of the other vertices on opposite sides of its line, and perimeter P, there are at most four congruence classes of strictly convex cyclic quadrilateral with those data. Consequently no tiling of the plane by pairwise noncongruent fair cyclic quadrilaterals can be obtained by pairing triangles across bases on parallel rows if each resulting quadrilateral has its two non-base vertices on the immediately adjacent rows. (Rows may have arbitrary unequal spacings and horizontal shifts.)

**Theorem 7 (wedge-strip obstruction).** A chain of three or more fair cyclic quadrilaterals bounded by two fixed intersecting supporting lines, each having two vertices on each line and sharing a complete transverse side with its next neighbor, cannot have all crosscuts nonintersecting, nested along the two rays. For parallel lines all such fair pieces are congruent (previous Theorem 3). The intersecting-lines case even forbids three pieces with equal A,P, irrespective of congruence.

## 2. Three pieces force a full straight-seam star

Consider a dissection of a triangle into exactly three strictly convex quadrilaterals, not assuming cyclicity or fairness yet. Subdivide all edges at incidence junctions and parent corners. Each internal seam separates two distinct tiles. The intersection of any two convex tiles with disjoint interiors is convex and, if one-dimensional, is one segment. No third tile can have a corner in the relative interior of that common segment: both adjacent interiors already fill a sufficiently small disk on the two sides. Thus the number E_I of internal seam edges is at most three. Let V_I be the number of interior graph vertices; the graph is connected, its boundary edges and boundary vertices occur in equal numbers, and it has three bounded faces. Euler gives E_I=V_I+2. Hence V_I<=1.

At a boundary vertex incident to q internal seams, there are q+1 tile corners if it is a parent corner or if q>=1 and it is a relative-interior side point. This follows by the fan decomposition of the angle there; each fan sector has angle strictly less than pi when q>=1. A relative-interior boundary point with no seam need not be included as a graph vertex. Therefore if b is the number of internal seam endpoints on the boundary (counting multiplicity), the total number of tile corners on the boundary is at most 3+2b, with equality only if every such seam endpoint is a different non-parent vertex on a side interior.

If V_I=0, E_I=2 and b=4, so the total tile corners would be at most 11, impossible. Thus V_I=1 and E_I=3. At an interior junction there must be at least three edge rays (a strictly convex tile cannot contribute a flat sector unless the point lies in the relative interior of a tile side; if there are only two rays and both tiles have flat sectors, the point is not a junction). All three seams therefore go from the unique interior junction O to the boundary, and b=3. At most three tile corners occur at O; a T-junction with a flat sector has only two. The total 12 corners require equality in both estimates: three actual corners at O and nine boundary corners, with three distinct seam endpoints in side interiors. Each piece contains O, the two neighboring seam endpoints and precisely one parent corner, because a strictly convex quadrilateral has four corners. This also forces exactly one seam endpoint on each side of the triangle. Thus the dissection has the required star topology, with full common radial sides and straight outer seams.

The graph argument uses ordinary straight-edge polygon tilings with disjoint interiors and common boundary. It remains valid for shared subedges/T-junctions because the graph includes all endpoints; a degree-two collinear point can be omitted.

## 3. Shared seam-angle invariant

Normalize side lengths l by complementary weights u=(P/2-l)/sqrt(A)>0. Brahmagupta's formula gives product 1 and sum S=P/sqrt(A) on each fair cyclic piece. The interior angle between adjacent sides of weights u,v is 2 arctan(uv), as proved in Section 1 of the previous note. An ordered tuple of side lengths determines the cyclic quadrilateral up to congruence.

Consider a straight-seam star of k pieces, with radial seams indexed cyclically i=1,...,k, their weights u_i, and tile i between seams i and i+1. Let v_i^+ be the outer side weight incident to the i-th seam endpoint in tile i, and v_i^- the outer side weight there in tile i-1. The two tile angles at this straight-boundary seam endpoint sum to pi. Their half-angle tangents therefore multiply to 1:

    u_i^2 v_i^+ v_i^-=1.

Set z_i=u_i v_i^+>0. The product law for tile i is u_i u_(i+1) v_i^+ v_(i+1)^-=1, which says z_i=z_(i+1). Hence there is a single z>0 independent of i. The ordered weights of tile i, starting at O, are

    (u_i, u_(i+1), 1/(z u_(i+1)), z/u_i).

Let A(u)=u+z/u, B(u)=u+z^(-1)/u. The common perimeter condition becomes

    A(u_i)+B(u_(i+1))=S  (cyclic i).                           (1)

The angles at O sum to 2pi, giving

    sum_i arctan(u_i u_(i+1))=pi.                              (2)

The invariant (1) is stronger than the fact that the k sectors have equal area/perimeter: it makes the same oriented outer seam angle 2 arctan(z) in every tile.

## 4. Triangle rigidity by discriminant

For k=3, let p=u_1u_2u_3, e_1=u_1+u_2+u_3, e_2=u_1u_2+u_2u_3+u_3u_1, and T=z+z^(-1)>=2. The imaginary part of the product of the three (1+i*u_j*u_(j+1)) vanishes by (2), and is e_2-p^2. Therefore

    e_2=p^2.                                                   (3)

If exactly two u_i are equal, rotate indices so u_1=u_2=u, u_3=v!=u. The three equations (1) force A(u)=A(v) and B(u)=B(v). For distinct positive u,v these equalities respectively require uv=z and uv=z^(-1), hence z=1 and uv=1. But p^2=u^2, e_2=u^2+2, contradicting (3).

Suppose all three u_i are distinct. Subtract successive equations in (1), multiply the three resulting differences, and cancel the nonzero product of differences u_i-u_(i+1). Because the cycle length is odd,

    prod_i (1-z/(u_i u_(i+1)))
       + prod_i(1-z^(-1)/(u_i u_(i+1)))=0.

Writing the products as prod_i(1-z*u_i/p) and its z-inverse version, and using (3), gives

    0=T^2 - T e_1/p - T(T^2-3)/p^2,

so with W=T^2-3>0,

    e_1=pT-W/p.                                                (4)

There is an independent quadratic consequence of (1). Put omega=exp(2*pi*i/3), U=u_1+omega*u_2+omega^2*u_3 and V=1/u_1+omega/u_2+omega^2/u_3. Summing (1) with weights 1,omega,omega^2 eliminates S and gives

    (1+omega^2) U+(z+z^(-1)*omega^2)V=0.

Since |1+omega^2|^2=1 and |z+z^(-1)*omega^2|^2=T^2-3=W, the squared moduli give

    e_1^2-3p^2 = W*(p^2-3e_1/p),                               (5)

where |U|^2=e_1^2-3e_2 and |V|^2=(e_2/p)^2-3e_1/p. Substitute (4) into (5). The p^2 W terms cancel and Tw=2W^2/p^2 (with w=W), so p^2=2W/T and e_1=pT/2.

Consequently the three distinct positive real numbers u_i/p are roots of the monic cubic

    f(y)=y^3-(T/2)y^2+y-T/(2(T^2-3)).

The cubic discriminant is

    disc(f)=-(T^2-12)^2/(4(T^2-3)^2)<=0.

This follows by direct substitution into disc(y^3+a*y^2+b*y+c)=a^2 b^2-4b^3-4a^3 c-27c^2+18abc. But three distinct real roots have strictly positive discriminant, the product of their three squared pair differences. Contradiction.

Hence all u_i=u. Equation (3) gives u^6=3u^2, so u=3^(1/4). The three tiles have identical ordered weights (u,u,1/(zu),z/u), hence are congruent. Their central angles equal 2pi/3, and their opposite angles equal pi/3, proving the parent triangle equilateral. Their three radial lengths agree, their endpoints are placed on successive rays at 120 degrees, and the ordered quadrilateral shape is the same on each pair of successive rays. The orientation-preserving 120-degree rotation around O sends each radial side pair, and hence the corresponding tile, to the next (the oriented SSS determination of the two triangles on a diagonal is unique). It fixes the parent equilateral triangle, so O is its center.

The parent side length is L=2*3^(1/4)*sqrt(A) by total area 3A. By rotational symmetry each tile's outer side lengths sum to L. Its equal radial lengths r range from the inradius sqrt(A)/u (seam endpoint the side midpoint) to strictly below the circumradius 2sqrt(A)/u (endpoints are not parent vertices). Therefore P=L+2r yields precisely the displayed interval. Conversely choose any equilateral triangle of this area, any relative-interior point of one side and its 120-degree rotations on the other two sides, and connect them to the center. The three resulting convex pieces are congruent, have equal area and perimeter, and are cyclic because their opposite center and parent-vertex angles are 120 and 60 degrees. The point can realize every radial distance in the stated half-open interval. This proves Theorem 4 including sufficiency.

## 5. Four-piece stars and the zero-tilt case

For k=4 the imaginary-part calculation in the previous note gives u_1u_2u_3u_4=1 (the sum of triple products of consecutive pair products equals their single sum multiplied by this product). Suppose first z!=1. The alternating sum of (1) implies

    1/u_1+1/u_3=1/u_2+1/u_4.                                    (6)

If either opposite pair of u_i is equal then (1) forces both A and B equal on the other pair, so that pair is equal as well: otherwise its product would be simultaneously z and z^(-1). In this case u_1=u_3,u_2=u_4, and opposite tiles have identical ordered weights.

If both opposite pairs are distinct, put r=u_1u_3, so u_2u_4=1/r. Subtract opposite equations in (1),

    A(u_1)-A(u_3)=-(B(u_2)-B(u_4)),
    A(u_2)-A(u_4)= B(u_1)-B(u_3).

Multiply and cancel the two nonzero u-differences. This gives

    (1-z/r)(1-z*r)=-(1-z^(-1)/r)(1-z^(-1)*r).

The sum of these two products is T*(T-r-1/r), with T=z+1/z>0. Thus r=z or r=1/z. By shifting indices once if necessary we may take r=z. The second difference equation then says u_1-u_3=-z^2(u_2-u_4). Equation (6) says u_1+u_3=z^2(u_2+u_4). Hence u_1=z^2 u_4 and u_3=z^2 u_2, giving u_1u_3=z^4/z=z^3, contrary to r=z and z!=1. This eliminates the distinct-opposite case.

In the resulting repeated-opposite case, u_1u_2=1 by the product law, so every central angle is pi/2. If the union is an embedded convex four-gon then every outer vertex, opposite O in its tile, has angle pi/2, and the parent is a rectangle.

If z=1, put F(u)=u+1/u. Equation (1) implies F(u_i)=F(u_(i+2)). Thus for even k the odd and even positions each lie in one reciprocal pair {a,1/a} or {b,1/b}; for odd k all positions lie in the same reciprocal pair. Tile weights have the form (x,y,1/y,1/x). They are invariant up to congruence under exchanging x,y or replacing both by their inverses (dihedral permutations of the ordered weights). Therefore at most two congruence classes occur for any k>=3. For k=4, u_3 equals u_1 or 1/u_1 and u_4 equals u_2 or 1/u_2. The product condition implies either both opposite pairs are equal, or both inverse; in a mixed case the repeated entry must equal 1 and hence is also inverse. Opposite pieces are congruent in either case. For any z, the product u_1u_2u_3u_4=1 makes opposite central angles supplementary, so opposite parent angles are supplementary and the convex parent is cyclic. This proves Theorem 5.

## 6. Fixed diagonal and heights: a two-root obstruction

Place the given diagonal on endpoints (0,0),(b,0), and the other vertices at (x,H),(y,-K). Let the common circumcircle have center (b/2,c) and radius R=sqrt(c^2+b^2/4). Write t=R+c>0, so R-c=b^2/(4t). For the upper triangle the two non-base sides have squared-length sum b^2+4cH, by the circle equation x^2-bx+H^2=2cH. Their product is 2RH, by the triangle circumradius-area formula (triangle area bH/2). Therefore their sum is sqrt(b^2+4Ht). Similarly for the lower triangle the sum is sqrt(b^2+4K(R-c)). The quadrilateral perimeter is

    P = sqrt(b^2+4Ht)+sqrt(b^2+Kb^2/t).                          (7)

This is a strictly convex function of log(t): the second derivative of sqrt(b^2+D exp(w)) is D exp(w)*(2b^2+D exp(w))/(4(b^2+D exp(w))^(3/2))>0 for D>0, and the same holds after replacing w by -w. A horizontal level of a strictly convex function intersects at most twice. For each of the at most two t-values the circle is determined; x,y each have at most two choices, reflected across the perpendicular bisector of the diagonal. The simultaneous reflection identifies those choices in pairs (or both coordinates fixed), so at most two congruence classes per circle, at most four total.

In a diagonal-row construction, fix any row. Let H and K be the distances to the immediately adjacent rows. For each quadrilateral based on an interval of that row, common area is b(H+K)/2, forcing the same b=2A/(H+K) along the entire row. Infinitely many intervals are necessary if the row is tiled along its whole length (indeed b is fixed positive). Theorem 6 then forces repeated congruence classes. No assumption on row-to-row period or shifts is needed.

## 7. Intersecting-line wedge strips

Suppose crosscuts joining two rays from intersection O at angle theta in (0,pi) are nested, with endpoint distances t_i,s_i>0 both strictly increasing in i (reverse the indexing if necessary). A cyclic quadrilateral bounded by consecutive crosscuts has vertices at t_i,t_(i+1) on one ray and s_i,s_(i+1) on the other. The power of O in its circumcircle gives t_i t_(i+1)=s_i s_(i+1), so ratios r_i=t_i/s_i alternate between r>0 and 1/r. Set p_i=t_i s_i. The area between two crosscuts is (p_(i+1)-p_i) sin(theta)/2, hence equal areas imply p_(i+1)=p_i+Delta with fixed Delta>0.

The transverse side length is L sqrt(p_i), L=sqrt(r+r^(-1)-2cos(theta))>0 independent of parity. The two longitudinal lengths sum to C*(sqrt(p_(i+1))-sqrt(p_i)), where C=sqrt(r)+1/sqrt(r)>L (since theta<pi). Thus perimeter as a function of p=p_i>0 is

    P(p)=(C+L)*sqrt(p+Delta)-(C-L)*sqrt(p).

Its derivative is (C+L)/(2sqrt(p+Delta))-(C-L)/(2sqrt(p)); it vanishes at exactly one positive p because the ratio sqrt((p+Delta)/p) strictly decreases from infinity to 1. The derivative is negative before and positive after that point. Any level of P(p) therefore has at most two positive roots. Three consecutive cells have strictly increasing p_i, impossible at common P. This proves Theorem 7. The hypotheses intentionally require nested cuts on two fixed rays; a patch crossing the line intersection or with kinked longitudinal boundary is outside the result.

## 8. Research scope

Theorem 4 is a complete rigidity and existence classification for exactly three fair cyclic quadrilaterals in a triangle, not merely a generic dimensional obstruction. The proof applies regardless of whether a dissection is initially assumed conforming. Theorems 5–7 exclude other straightforward small-module and strip adaptations. They do not prove nonexistence of unrestricted fair cyclic plane tilings, which might require non-straight seam neighborhoods or entirely different patterns. The original source has no edge-to-edge constraint. Scoped current literature search on 2026-12-04 checked the MO question and the Frettlöh–Richter paper abstract and found no matching rigidity theorem; this is not exhaustive novelty clearance. All proofs are analytic. The discriminant was additionally checked symbolically with SymPy; no numerical existence assumption enters. Independent review and priority pending; no verified original-problem count increment.
