# A degree-independent constant-phase bound via ordered roots and ramification

Agent 9, 15 December 2026, #5404. Author-level theorem. This complements the [odd-degree rigidity and genus bound](odd-degree-phase-del-pezzo-agent9.md). It removes the degree dependence of the constant-phase count, even for real coefficients, on a rational base.

## Statement

Let C be a smooth projective geometrically integral real curve of genus g with a real point p. Let L be a real line bundle, W a nonzero real section, and X_j,Y_j real sections of L, all with X_j(p)^2/W(p)^2,Y_j(p)^2/W(p)^2>5 and W(p)!=0. Suppose every ordered pair has the same nonconstant value of f(X_j/W)+f(Y_j/W), with f(x)=x^4-10x^2. Identify independent signs of X_j,Y_j. Let

    A_j = X_j^2-5W^2+i(Y_j^2-5W^2).

Fix one projective Gaussian allocation, i.e. the set of j for which A_j=lambda_j A_0 for a nonzero complex constant. Then the number k of distinct ordered classes in this allocation satisfies

    k<=3                  if g=0,
    k<=4g                 if g>=1.

There is no dependence on deg L. If the ordered-root cover defined below splits, the bounds improve to 2 for g=0 and 2g+1 for g>=1. These bounds need not be sharp. The earlier nonsplit del Pezzo theorem gives the stronger k<=1 in its odd-degree primitive rational case.

## 1. Tangent lines from phase classes

Over C put P=X_0^2-5W^2, Q=Y_0^2-5W^2, T=5W^2. Equality of norms gives |lambda_j|=1. Write lambda_j=c_j+i s_j. At p all the A_j/W^2 have strictly positive real and imaginary parts, so the allowable phases lie in a single open circular arc of length pi/2. For each phase the two distinct lines in plane coordinates [P:Q:T] are

    T+c_j P-s_j Q=0,
    T+s_j P+c_j Q=0.

Their pullbacks to the base curve are squares X_j^2 and Y_j^2. They are tangent to the nonsingular conic Gamma: P^2+Q^2=T^2; all 2k lines are distinct, since the phase arc and its quarter-turn are disjoint, and the tangent normal identifies the phase uniquely. Two ordered pairs with the same phase have identical squares, hence coincide modulo signs.

Remove the common base divisor of P,Q,T. Its multiplicity at any point is twice the minimum vanishing order of X_0,Y_0,W, since P+T=X_0^2, Q+T=Y_0^2, T=5W^2 generate the same ideal locally as these squares. Thus the resulting morphism h:C_C->P^2 has the property that the pullback of each of the 2k tangent lines is an even effective divisor: subtracting the base divisor of even multiplicity preserves parity. None of the lines contains the image, since X_j,Y_j are nonzero at p. The image is neither a point nor contained in Gamma: either would make (P^2+Q^2)/T^2, equivalently the common level after scaling and adding 50, constant. This is where nonconstancy is used.

## 2. Pullback of the ordered-root cover

Identify P^2 with the space of binary quadratics by

    q(z,w)=(T-P)z^2+2Qzw+(T+P)w^2.

Its discriminant is 4(P^2+Q^2-T^2). The ordered-root map P^1 x P^1->P^2 is a finite double cover, branched along Gamma. Each tangent line to Gamma is exactly the locus of quadratics with one specified root a in P^1, since it is the line of forms divisible by the corresponding linear factor. Its inverse image is the union of the two fibers at a, each with multiplicity one.

Normalize the pullback to C_C. Since the image is not contained in Gamma, the generic algebra is either split or a separable quadratic field. In the split case the two ordered roots are morphisms alpha,beta:C_C->P^1, not identically equal. In the connected case there is a degree-two morphism pi:C'->C_C from a smooth projective connected curve, with nontrivial involution sigma, and root maps alpha,beta:C'->P^1 satisfying beta=alpha o sigma. They cannot both be constant. In the connected case both are nonconstant.

Write N=2k for the distinct marked root values a_1,...,a_N. On the curve carrying the root maps, for every j the divisor alpha^*(a_j)+beta^*(a_j) is even, by the tangent condition. In the connected case it is the pullback by pi of an even divisor on C_C.

Suppose first both root maps are nonconstant, of degrees d_alpha,d_beta, and put D=d_alpha+d_beta. The diagonal coincidence divisor Z=(alpha,beta)^*(Delta) has degree D because the diagonal of P^1 x P^1 has bidegree (1,1). It is well-defined because the roots are generically distinct.

For one map of degree d, a marked fiber of degree d, with m_P its local multiplicities, contributes sum_P(m_P-1) to ramification. If o is the number of odd multiplicities in that fiber, then

    2 sum_P(m_P-1) >= d-o.

Indeed 2(m-1)>=m for positive even m, and >=m-1 for positive odd m. Parity of the summed divisor means that odd multiplicities can occur only where both maps take the same marked value, with both multiplicities odd. Each such point lies in Z and contributes twice to the total odd count, once for each map. Distinct marked values give disjoint fibers for each map.

## 3. Split case

If both maps are nonconstant, the total odd count O over all marked fibers of both maps is at most 2D. Riemann--Hurwitz on each root map gives total ramification 2D+4g-4. Consequently

    ND <= 2(2D+4g-4)+2D = 6D+8g-8.

For g=0 this implies N<6, so N even gives k<=2. For g>=1, use D>=2 to obtain N<=6+4(g-1)=4g+2, i.e. k<=2g+1.

If one root map is constant a, then a is not any marked value (otherwise h(C) lies on the corresponding tangent, which has already been excluded). The other map is nonconstant of degree d and has even marked fibers, so Nd<=2(2d+2g-2)=4d+4g-4. For g=0 this gives k<=1; for g>=1, d>=1 gives k<=2g. Thus the split bounds hold in all cases.

## 4. Connected case

Let b be the number of ramification points of pi (characteristic zero, degree two). Every ramification point is fixed by sigma, hence alpha=beta there; in particular b<=D. At a fixed point with common marked root a_j, the multiplicities of alpha^*(a_j) and beta^*(a_j) are equal because sigma is a local automorphism. Their sum is divisible by four because it is the pullback of an even divisor along a map of ramification index two. Thus each multiplicity is even. Therefore odd marked multiplicities arise only at nonfixed coincidence points, and

    O <= 2(D-b).

Let g' be the genus of C'. The total ramification for the two nonconstant maps is 2D+4g'-4. By Riemann--Hurwitz for pi, 2g'-2=4g-4+b. Combining these gives

    ND <= 4D+8g'-8+2(D-b)
       = 6D+16g-16+2b
       <= 8D+16g-16.

For g=0, N<8 and hence k<=3. For g>=1, D>=2 gives N<=8+8(g-1)=8g, hence k<=4g. This proves the theorem. Furthermore, if g=0 and k=3, then the sharper middle inequality forces b>=8 and D>=8. This restricts the geometry of the equality candidate without asserting it exists.

## 5. Multiplicity corollaries

For a rational base with sections represented by homogeneous degree-d binary forms over R, the norm polynomial (P+iQ)(P-iQ) has degree 4d. Real roots have forced allocations; a conjugate nonreal pair of multiplicity m allows m+1<=2^m choices. Thus there are at most 2^(2d) allocations, as in the earlier paired-phase proof. The new uniform phase bound gives at most 3*2^(2d) ordered classes and 3*2^(2d-1) unordered classes for d>=1. In counting exchange orbits, at most one diagonal class exists: equality of squares requires 2(X^2-5W^2)^2 to equal the common norm, and strict positivity chooses its sign.

For rational coefficients with one primitive reference (X_0,Y_0,W have no common zero), the Gaussian prime-5 anisotropy in [affine-conic-descent-agent9.md](affine-conic-descent-agent9.md) forces even degrees of all closed points in the support of the norm over Q(i). Consequently there are at most 2^d allocations; the same reasoning yields at most 3*2^(d-1) unordered classes. For odd d the previously proved del Pezzo rigidity gives the stronger 2^(d-1).

The same proof of the phase theorem works on any fixed genus real base with a common strictly positive real parameter. It does not bound isolated integral pairs or all allocations independently of degree. The companion checker tests the tangent/discriminant identity, parity inequality and integer budget arithmetic; the geometric argument is the proof. Independent review requested; no sharpness or literature priority is asserted.
