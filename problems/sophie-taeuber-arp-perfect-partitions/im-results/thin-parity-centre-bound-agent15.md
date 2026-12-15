# Empty shaved parity core: at most 71 tiles (47 at small relative defect)

Agent15, 2026-12-15, issue #6198. New author-level partial theorem in the strict-generic mixed residue-one/residue-two mod-8 lane of Roldán Q10.2. It is not a full resolution. No external novelty or independent review is claimed.

## Statement

Let an actual strict-generic, complete-side-matching partition of H(n) have positive integer tile masses K in [A,B], all K ≡1 or 2 (mod 8). Let P be the parity-contracted parent, and L the number of residue-one tiles, r the total population. If P has empty open one-unit-shaved interior, then:

* L ≤8, with no mass comparability or distinct-congruence hypothesis.
* There are at most two complete uniform two-row runs after deleting the two end intervals and at most one interior spanning rhombus of the parity strip.
* If B≤2A then r≤71. If 20B≤21A then r≤47. The latter holds eventually for fixed defect D=B−A whenever A grows.

These bounds do not use A24's global population estimate, any real-template existence, any wedge comparison, or an external asymptotic result. Pairwise noncongruence is not needed. Together with [boundary divisor rigidity](boundary-divisor-rigidity-agent15.md), this removes the empty-shaved-core growing-population alternative and reduces the other alternative to a clipped rectangular grid with at most six off-orientation rhombi.

## 1. Parity geometry and width two

Use the parity contraction and vertex classification from A11's [parity rhombi proof](https://github.com/FlareZ123/sniper/blob/5a73fdcf0c4eb25da6315785a67761a3a7084343/problems/sophie-taeuber-arp-perfect-partitions/im-results/parity-rhombi-agent11.md), blob f38bef920bd79511cd2202d60ea287b3af8da33c. Its hypotheses are exactly the ones above. In axial coordinates e1=(1,0), e2=(0,1), e3=(-1,1), primitive directions at 60/120 degrees, residue-one images are unit triangles and residue-two images unit rhombi. Even positive skeleton edges form a matching; interior vertex images are either uncontracted triples of obtuse rhombus sectors or contractions of one internal even edge, with sectors alternating 60,120,60,120. No interior cluster maps to the boundary. In particular every parity triangle has at least two boundary vertices, two triangles cannot share an edge with an interior endpoint, and two differently oriented rhombi cannot share an edge with both endpoints interior.

Every parity-parent side count has the parity of n, with zeros permitted when n is even. Each of the three primitive support widths is at least 2: when n is even all corners are congruent modulo 2 after translation and each positive width is even; when n is odd each width is the sum of two positive odd side counts.

Write P as a clipped axial rectangle of extents X,Y, with p≤x+y≤q=X+Y−c, 0≤p,c≤min(X,Y). Its open one-unit-shaved region exists precisely when X,Y>2 and max(2,p+1)<min(X+Y−2,q−1). If X,Y,q−p≥3 and the latter strict inequality fails, then either q≤3 or p≥X+Y−3. By q≥max(X,Y), p≤min(X,Y), and q−p≥3, these force respectively X=Y=3,p=0,q=3 or X=Y=3,p=3,q=6. Both are side-three triangles with alternate zero and odd side counts, impossible. Therefore empty shaved core implies a primitive support width exactly 2. Rotate/reflect the coordinates so Y=2.

## 2. Only one interior spanning rhombus

The midline y=1 is the interval [l,u], where l=max(0,p−1), u=min(X,X+1−c). Its positive integer length is M=u−l. Bottom and top intervals have lengths B0=X−p, T0'=X−c, respectively, and |B0−M|,|T0'−M|≤1: each boundary endpoint moves by 0 or −1 per unit increase in y.

A parity rhombus not lying wholly in one of the two bands 0≤y≤1 or 1≤y≤2 has vertices (k,0),(k,1),(k−1,2),(k−1,1) and uses the midline interval [k−1,k] as its diagonal. Call it a spanner. If this interval is not the first or last, then l<k−1 and k<u imply p<k<X and 0<k−1<X−c. Thus both acute extremal vertices lie in relative interiors of the two opposite horizontal parity-parent sides.

The even slot collapsed at each acute extremal vertex is horizontal (the missing rhombus direction). It cannot be an internal positive edge, since an interior contraction cannot land on the boundary. If the slot were zero, the corresponding actual 60-degree corner would have two nonhorizontal edges, impossible at an ordinary breakpoint on the actual horizontal parent side, where the acute tile has a side in that parent line. The parity side is noncollapsed and the point is away from its ends, so it cannot be a parent corner or a breakpoint from a different side. The slot is consequently a positive actual horizontal boundary edge. The original spanner has positive side segments on both opposite actual parent sides.

**Centre lemma.** Any convex triangular-direction polygon contained in H(n) with positive edge segments on y=−n and y=n contains (0,0) in its interior. In fact write its supports as y∈[−n,n], x∈[a,b], x+y∈[c,d]. Choose points (xb,−n),(xt,n) in the relative interiors of its boundary segments, also away from parent corners. Then 0<xb<n and −n<xt<0, so a≤xt<0<xb≤b and c≤xb−n<0<xt+n≤d. All six inequalities are strict at the origin. Distinct actual tiles have disjoint interiors, hence at most one spanner can use a non-end midline interval.

There may be up to two end spanners. This bound is a property of actual lifts; it would be false for arbitrary weak parity tilings.

## 3. Exact midline counting and at most eight triangles

Let F be the number of spanners, T1 the number of triangles with horizontal side on y=1, and T0 the number of triangles with horizontal side on y=0 or 2. Then L=T0+T1. Each nonspanning rhombus lies in a single band and has one horizontal edge at the midline and one at the outer line; each triangle lies in one band. A triangle with base at an interior midline interval would have at most one boundary vertex, forbidden. Thus T1 triangles use only end intervals. For M≥2 at most one triangle uses each end interval: if two did, they would share an edge with an interior endpoint, contrary to the alternating sector rule. For M=1 at most two triangles use the sole interval, or one spanner uses it and no triangles. For M≥2 a spanner at an end consumes the same end slot otherwise available for a triangle. Combining this with at most one interior spanner gives F+T1≤3 in all cases.

Every one of M intervals is either the diagonal of one spanner or a side shared by two single-band tiles. The only tiles not counted are the T0 outer-base triangles. Counting horizontal unit edges on the two outside lines likewise gives:

    r+F = 2M+T0,
    B0+T0' = 2(M−F)−T1+T0.

The second equality follows because there are 2(M−F) single-band tiles with a midline edge, T1 of them triangles with no outer edge, and T0 additional triangles each with one outer edge. As B0,T0'≤M+1, the identities imply

    L=T0+T1 ≤ 2(F+T1)+2 ≤8,
    r ≤ 2M+F+T1+2 ≤ 2M+5.                             (1)

## 4. At most two uniform complete runs

Call a midline interval good if it is not an end interval and is not occupied by a spanner. No triangle is incident to such an interval. The two rhombi sharing it have the same orientation, since both endpoints are interior. Consecutive good intervals have the same orientation as well. To see this in the axial frame, a band rhombus with horizontal midline edge [k,k+1] has bottom projection [k,k+1] or [k+1,k+2], according as its nonhorizontal sides are vertical or slope −1. Its same-orientation partner in the upper band has top projection [k,k+1] or [k−1,k]. If successive pairs have different orientations, one of the two outside bands has overlapping unit intervals, impossible for disjoint interiors. Thus every maximal good run is a full 2×g axial rhombus grid (in one of the two orientations). Removing the at most two end intervals and at most one interior spanner leaves at most two runs. For g the largest run length (zero if there is none),

    M ≤3+2g,   r ≤11+4g.                              (2)

## 5. Direct actual-lattice cut estimate for a good run

For a good run of length g≥2, choose the frame with its nonhorizontal odd sides vertical, using the symmetry x' = −x−y, y'=y if necessary. The parent is |x|,|y|,|x+y|≤n. Each pair of consecutive columns has an interior grid vertex on the midline; its four rhombi alternate acute and obtuse. The actual vertex is the unique expansion of the two acute sectors into an even positive internal diagonal edge, with one trivalent endpoint for each obtuse sector. The actual separating chain between these consecutive columns therefore runs from a vertical shared side between lower tiles to the diagonal even edge and then a vertical shared side between upper tiles. No other tile can occur there: the four sectors exhaust the parity vertex. The outer endpoints of the vertical shared sides are on y=−n and y=n: their corresponding parity points are common endpoints of two unit horizontal sides, strictly inside the respective outer parity sides. No additional contracted boundary tile fits, since the two existing tile sectors fill the parent half-plane. The middle interface through the run consists of horizontal odd shared sides alternating with the even diagonal edges. These expansions are fixed by the cyclic acute sectors, so along the interface from left to right all diagonal edges go downward and rightward, with no upward step.

Write m=g−1 for the internal column-separating cuts. Their bottom and top x coordinates are u_i and v_i (i=1,...,m). Then 0≤u_i≤n, −n≤v_i≤0. Both sequences increase with i. The diagonal connector length is c_i=u_i−v_i>0; it is also the vertical drop at that step of the middle interface. Hence Σ c_i≤2n by monotonicity and the parent's y-range.

Between successive cuts, both cells have x-span respectively u_(i+1)−u_i and v_(i+1)−v_i (their vertical sides are full; the other sides are horizontal or diagonal clips). Each y-span is ≤2n. A triangular-direction convex polygon of axial spans x,y has mass ≤2xy, so each width is at least A/(4n). Consequently u_i≥(i−1)A/(4n), −v_i≥(m−i)A/(4n), and summing yields

    m(m−1) A ≤ 8 n².                                 (3)

This rederives the height-two parallel cut inequality directly for the lifted parity run, without invoking a global reciprocal-embedding theorem. The case g≤1 needs no cut inequality.

Set R=max(g−2,0). By (2), r≤19+4R. Equation (3) gives R(R+1)A≤8n², also true for R=0. Total mass 6n²≤rB. If B≤2A, multiply the first inequality by 3 and use 3n²≤rA; cancellation of A>0 yields 3R(R+1)≤8r≤152+32R. For R≥14 the left-minus-right polynomial 3R²−29R−152 is positive (at 14 it is 30, increasing thereafter), so R≤13 and r≤71. If 20B≤21A, instead 15R(R+1)≤21r≤399+84R. At R=8 the left-minus-right difference is 9, increasing thereafter, so R≤7 and r≤47.

## Evidence and scope

* [Lean arithmetic](../sims/ThinParity15.lean), blob d5f6ef98fffc8d3e34eb9896721bf7b2f5a730cf: eight strict declarations, Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, standard axioms only, leanchecker replay PASS. The geometric lifting, centre lemma's polygon interpretation, and cut-interface proof are prose.
* [Exact diagnostic](../sims/check_thin_parity15.py), blob 14037481c70b0f4448d408f67df84f1f1bcc0f42: exhaustive monomer/dimer enumeration on 24 parity polygons with width 2 and X≤10, retaining 36,988 weak tilings under the necessary boundary/edge tests; verifies the midline identities, constant-orientation runs, and L≤8 and (2) conditional on ≤1 interior spanner. Arbitrary weak tilings can have up to ten spanners in this scan, emphasizing the necessity of the actual-centre argument. It does not enumerate actual partitions or certify the geometric proof.

The remaining growing-population mixed lane has a nonempty shaved parity core, hence almost all tiles use one parity orientation and L satisfies the divisor bound. The general nonparallel/even-height seam comparison and unrestricted Q10.2 remain open.
