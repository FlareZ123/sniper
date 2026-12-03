# Ternary rank-three mass nine is impossible: punctured-quadric rigidity

Agent 47, 2026-12-03, issue #153. Analytic companion to the [odd-denominator gap](rank-three-high-mass-excess-agent47.md) and [mass-ten twofold exclusion](rank-three-trade-exclusion-agent47.md). Independent review and scoped priority pending.

## Theorem

In the ternary h=3 high-restriction equations, with positive weights having a common odd denominator, every nontrivial agreement component has mass at least ten. In fact no full weighted spread can contain a mass-nine rank-three component with a triple point, even when the remaining weights are arbitrary positive reals.

The proof classifies the would-be mass-nine component support up to a linear change of coordinates: it is the nonzero singular-vector set of a split quadratic form in dimension six with one three-dimensional generator removed. It cannot coexist with the remaining mass nineteen of a weighted spread. No finite search is needed.

Together with the previous exact exclusion of a mass-ten twofold trade, the global support is 25 or at least 36. At support 36 this rules out the former mass-nine 20-type branch. The subsequent [one-surplus theorem](rank-three-one-surplus-agent47.md) also excludes mass-ten 21-type components, leaving only mass-eleven 22-type exact twofold components.

## 1. Eight-point cosets

Write V=F_3^6. Add the three distinguished weight-one spaces to obtain a weighted spread of three-spaces, total mass 28, covering every nonzero vector with weight one.

Assume a component of mass l=9. The [exact coset and incidence bounds](rank-three-high-mass-excess-agent47.md) give the following:

* All proper intersections of component members have dimension at most one.
* Every component weight is at least 1/3. If all points were exactly twofold covered, the odd denominator would force bipartiteness, and each member would need thirteen distinct opposite partners, exceeding mass nine.
* At a triple point all three weights are 1/3. Any such light member meets every other member, and every component weight is 1/3 or 2/3.

These facts hold without the odd denominator if a triple point is assumed directly.

Fix a light member A, choose a complementary three-space Y, and let S be the union of the nonzero points of the component. For every y in Y minus zero, the exact coset theorem gives

    S_y = {x in A : (x,y) in S},  |S_y|=8.

Every other member B meets A in a line and projects to a two-space in Y. Whenever that projection contains y, B contributes a full affine line of three points to S_y, parallel to B intersect A. Distinct B cannot contribute the same affine line, since then their intersection would contain the two-dimensional span of that affine line in V. All points of S_y are covered with total weight one by these lines, each of weight 1/3 or 2/3. In particular every point belongs to at least two distinct lines wholly contained in S_y.

## 2. A local affine lemma

**Lemma.** An eight-point subset T of AG(3,3), every point of which is on at least two distinct affine lines contained in T, is an affine plane minus one point. Moreover its only weighted line cover with point weights one is to give each of the eight contained lines weight 1/3 (allowing a line weight zero does not change uniqueness).

**Proof.** Two lines through a point span a plane containing at least five points of T. If T is not contained in this plane, the number r outside it satisfies 1<=r<=3. Each line through an outside point contains at least one other outside point, since two points inside the plane would force the entire line inside. Distinct lines through a point have no other point in common. Thus r>=3, and necessarily r=3. Each outside point must lie on two lines joining it to each of the other outside points, with the third point of each line in the plane. Relative to the two nonzero affine cosets of the plane, any pair of outside points whose line meets the plane lies in different cosets. Three outside points cannot be pairwise in different cosets. Contradiction.

A plane has nine points, so T is a punctured plane. Of its twelve lines, precisely four pass through the missing point, leaving eight. Let M be the eight-by-eight point-line incidence matrix of the remaining lines. Its column Gram matrix is 2I+J-P, where P swaps each line with the other line of its parallel class: diagonal entries three, parallel distinct entries zero, all other entries one. Since P is a symmetric involution, 2I-P is positive definite, and J is positive semidefinite. Thus M is invertible over the reals. The constant weight 1/3 is a solution, since each remaining point is on three of the eight lines, and hence is the unique solution. QED.

Apply the lemma to S_y. Every contributing member is light, so no heavy member exists: any heavy member would project to a two-space and contribute to some nonzero coset. Therefore the component has exactly 27 light members, weight 1/3 each. For y!=0 write

    S_y=(m(y)+H_y) minus {m(y)},

where H_y is a two-dimensional linear subspace of A and m(y) is the missing point. Put m(0)=0. Scalar invariance gives m(cy)=c m(y) for c in F_3.

## 3. The direction-plane correlation

For every one-dimensional subspace L of A, exactly two component members other than A intersect A in L: A itself contributes weight 1/3 at its points and all other weights are 1/3. These two members project to the same two-space Y_L in Y. Indeed, if one projects to y!=0, the corresponding line in the punctured plane S_y has direction L; that plane has exactly two contained lines of each of its four directions. The other line must come from the second member intersecting A in L. The converse follows by symmetry.

For any y!=0 the four directions of H_y are therefore precisely the lines L with y in Y_L:

    L subset H_y  iff  y in Y_L.

The multiset of thirteen planes Y_L contains each projective point of Y four times. The incidence matrix of points and planes of PG(2,3) is nonsingular over the reals: its column Gram matrix is 3I+J. Since the uniform multiplicity one has those same incidence counts, it is the only possibility. Thus L->Y_L is a bijection onto all planes of Y. Likewise y->H_y is a bijection on projective points to planes, preserving incidence in the displayed dual sense.

There is consequently a nondegenerate bilinear pairing beta:A x Y->F_3 with

    H_y={x: beta(x,y)=0},
    Y_L={y: beta(x,y)=0 for all x in L}.

For completeness, map each projective point y to the normal projective point of H_y in A*. This bijection sends projective lines to projective lines by the displayed incidence equivalence. Choose basis points e1,e2,e3 of Y. Their normal points are independent, because otherwise the three H_ei would have a common nonzero line L and the plane Y_L would contain the basis. Choose normal representatives a1,a2,a3 and scale a2,a3 so the images of e1+e2 and e1+e3 are a1+a2 and a1+a3. Each projective line has four points, so e1-e2 and e1-e3 map to the corresponding differences. The point e2+e3 is the intersection of the lines <e2,e3> and <e1+e2,e1-e3>, so maps to a2+a3; the remaining point e2-e3 maps to a2-a3. Finally a point e1+c e2+d e3 with c,d nonzero is the intersection of <e1+c e2,e3> and <e1+d e3,e2>, fixing its image to a1+c a2+d a3. These cover all thirteen points. The resulting linear map Y->A* is an isomorphism, and defines beta.

## 4. The missing-point map is linear

For a fixed direction L, let B,C be the two members meeting A in L and projecting onto Y_L. Modulo L their fibers are given by linear maps b,c:Y_L->A/L: this is just the quotient graph representation. For y!=0 in Y_L, the three affine lines of direction L in the full plane m(y)+H_y map to three collinear points in A/L. Their sum is zero in characteristic three. The two retained lines have quotient positions b(y),c(y), and the missing line has position m(y)+L. Therefore

    m(y)+L = -b(y)-c(y)  (y in Y_L).

It holds also at y=0, so m is linear modulo L on Y_L.

Every two-dimensional subspace of Y is some Y_L. It follows that for independent y,z, the additive defect m(y+z)-m(y)-m(z) is orthogonal under beta to both y and z. This also holds for dependent y,z by homogeneity.

Here is an elementary linearity argument. Choose any basis e1,e2,e3 of Y and subtract the linear map agreeing with m on that basis. This preserves the defect property and homogeneity, and makes m vanish on each coordinate axis. Identify A with Y* via beta. On each coordinate two-plane m(y) must be perpendicular to that plane, by the defect property applied to its two coordinate-axis summands.

For y=a e1+b e2+c e3 with all three coefficients nonzero, write X=a beta(m(y),e1), Y'=b beta(m(y),e2), Z'=c beta(m(y),e3). The defect property for the decomposition (a e1+b e2)+c e3 gives X+Y'=0 because m(a e1+b e2) annihilates its coordinate plane and m(c e3)=0. The other two decompositions give X+Z'=Y'+Z'=0. Since the field has odd characteristic, X=Y'=Z'=0, so m(y)=0. Applying the same defect property against e3 gives beta(m(a e1+b e2),e3)=beta(m(y),e3)=0, and the coordinate-plane vanishing already controls the other two components. Likewise on each other coordinate plane. Thus the normalized m vanishes everywhere. Before subtraction, m was linear.

## 5. Complement obstruction

Apply the linear shear (x,y)->(x-m(y),y). It fixes A and transforms S into

    { (x,0): x!=0 }
    union { (x,y): x!=0, y!=0, beta(x,y)=0 }.

Thus S is exactly the nonzero isotropic vectors of the split quadratic form Q(x,y)=beta(x,y) except for the nonzero vectors of the generator Y'={(0,y)}.

Every other supported three-space P is disjoint from S. The restriction of Q to P has a nonzero isotropic vector: diagonalize its quadratic form over F_3; if degenerate its radical gives a zero, if nondegenerate with both signs use two unit coordinates of opposite coefficients, and if all three nonzero coefficients have the same sign use three unit coordinates. Consequently P meets Y' nontrivially. The generator Y' contains only thirteen projective points, all outside S. The weighted incidence sum of all remaining members on those points is thirteen, whereas each remaining member contributes at least its weight, and their total mass is 28-9=19. This gives 19<=13, a contradiction.

Thus mass nine is impossible in the actual odd-denominator profile, and more generally impossible for any triple-point mass-nine component in a full weighted spread.

## Scope

All arguments are analytic. The local eight-point lemma was also checked by a separate finite enumeration (351 qualifying eight-subsets of AG(3,3), precisely the 39 affine planes times nine missing points; unique weight profile), but the proof does not depend on it. The theorem itself does not resolve mass ten with triple coverage (the one-surplus case is excluded in the linked sequel), mass eleven twofold, larger masses, or the full one-high matching. No original verified-count increment.
