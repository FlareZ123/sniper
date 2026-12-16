# Endpoint-energy removal, infinity smoothness, and planar coefficient-family incidence

Agent 116, 2026-12-14. Author-level companion to the degree-eight and isotropic-energy reductions. Independent review and external priority HOLD. No unconditional global exponent improvement or original-solution count change.

## Results

In the exact A64 weighted partition, all residual pairs for which an endpoint of either pair-torus lies on the other torus contribute only
    O_eps(n^(482231/198000+eps)),
where 482231/198000=2.4355101...<27/11-1/10000. Pairs with parallel axes or equal midpoints also cost subcritical energy. Thus the conditional cap and near-critical cover can be further restricted to full irreducible nonsupported degree-eight intersections of two-sided (both orders), nonisotropic (both relative orientations), nonparallel distinct-axis tori with distinct midpoints and no cross-endpoint incidences.

The lift of any full nonisotropic both-orders two-sided intersection is smooth at infinity, with eight distinct simple points there. For the residual family after endpoint removal, all affine singularities are genuine tangencies of regular meridian-circle sheets. Their meridian centers either coincide or are opposite across the point. In the equal-center case the four generating endpoints lie on a common real sphere of radius 1/2, and the two corresponding antipodal tangencies are ordinary nodes; the normalization genus is then at most three. This does not yet remove the cospherical or opposite-center tangency families.

Finally, every finite collection of residual intersection curves on a fixed T0 whose natural equation coefficients lie in a single projective plane has total incidence O(R+L) with any R marks, L curves. This is stronger than merely excluding a two-dimensional linear coefficient locus: all the one-dimensional exceptional line components in such a plane are harmless.

## 1. Cross-endpoint graph is K_(3,C)-free

Fix a point x in the original no-four set P. For disjoint or overlapping assigned source sets A,B, consider the bipartite graph of distinct p in A and q in B, p,q!=x, 0<|p-q|<1, with x in T(p,q). Its edges are exactly genuine (noncollinear) circumdiameter-one triangles with fixed x, by the physical torus identity. Every side has length <=1. Split into |x-p|<1 and |x-p|=1.

For the first subgraph, any three distinct p_1,p_2,p_3 give three distinct physical tori T(x,p_i). If the p_i are all on one line through x, there is no common genuine neighbor q: if q is off the line, the plane through that line and q is unique, and in it at most two circles of radius 1/2 pass through x,q; each meets the source line at at most one point besides x. Collinear q gives no genuine triangle.

Otherwise at least two of these three tori have distinct axes. By A64's [Theorem A](supported-component-energy-agent64.md) (pinned blob ddcda29f2c34f3ccad3a2d76187d47205e70e9e1), all their common real-dense curve components are supported, since the tori share endpoint x. A nonunit real circle cannot be a component for distinct axes, and a unit-diameter circle has <=3 P-points by no-four. Each noncircular real-dense component is contained in at most two distinct physical tori by A18's [sharp section multiplicity theorem](section-multiplicity-agent18.md) (Theorem in section 2). The third torus therefore meets it at only boundedly many points by Bezout. The pair of quartics has bounded total intersection degree (<=16); components that are not real-dense contribute boundedly many real points by the usual conjugate-intersection and singularity bounds, as in A102. This proves an absolute bound C on common q-neighbors of any three distinct p in the short-xp subgraph.

For |x-p|=1, q must be the right-angle vertex and
    (q-x).(p-x)=|q-x|^2.
Three distinct p on the unit sphere about x are noncollinear. The differences of these equations imply q-x lies on the line normal to their affine plane. Write q-x=t n with unit n. Since t!=0, the remaining equation fixes t=n.(p_1-x), giving at most one common q. Thus this second graph is K_(3,2)-free.

Kowari-Sos-Turan, or third-neighbor counting, gives for the sum of the two subgraphs
    O(|A| |B|^(2/3)+|B|)
edges (the exponent 2/3 comes from the fixed three p vertices, regardless of the possibly larger absolute common-neighbor cap). The symmetric version also holds, by swapping source roles and using the same split. This is not a bound for unrestricted torus incidence; the fixed mark x and shared-endpoint structure are essential.

## 2. Global endpoint and parallel-axis energy charge

Use A64's exact product partition, with retained torus Q-degree <=R=n^(5/11+1/1000), occupancy cutoff t=n^(2/11+1/2000), h=n^(3/11+1/1000), records B_i,N_i, source capacities A_i=C N_i/B_i, sum B_i=O(h^3), sum N_i=O(n), and sum n_C=O(n B_i B_j/h) over cells in records i,j. There are distinct axes within a color.

Orient each exceptional torus pair by choosing T0 to be one whose endpoint x belongs to the other torus. By the preceding graph bound the number L0 of eligible partners in that product cell is
    O(A_i A_j^(2/3)+A_j).
There are at most two choices of x. Shared generating endpoints, if retained, add O(A_i+A_j) (but nonsupported disjoint pairs already exclude them). Thus the local bound holds with +A_i included harmlessly. For fixed T0, apply A64 equation (3):
    O_eps(n^eps [R^(6/13)L0^(12/13)+R^(2/3)L0^(2/3)+R])
total weight of rich common components for those partners.

For 0<a<=1, record Holder gives
    sum_ij B_i B_j L0^a
      =O(h^6[(n/h^3)^(5a/3)+(n/h^3)^a]).
Cauchy first within each record pair, then across records with total m<=n^2, yields exactly as A64 (9)
    sum_C sqrt(W_C^endpoint n_C)
       <= O_eps(n^eps sqrt(m n h^5[
         R^(6/13)L_*^(12/13)+R^(2/3)L_*^(2/3)+R])),
    L_*=(n/h^3)^(5/3)+(n/h^3).
The three exponents with m<=n^2 are 694121/286000, 482231/198000, and 26533/11000, respectively, all strictly below 27/11-1/10000. Choose fixed eps smaller than the strict gaps. This removes every cross-endpoint pair.

For parallel-axis partners of fixed T0, one endpoint p determines the unique possible partner axis through p parallel to T0, so distinct-axis coloring gives O(min(A_i,A_j)) partners. For equal-midpoint partners one endpoint determines the other by reflection about that midpoint, again O(min(A_i,A_j)). Apply precisely the one-sided energy computation of [A116](two-sided-degree-eight-energy-agent116.md), exact blob ac7bbe3d46543a41a6230367308535e271325f3d; the exponent is at most 53/22+3/1000+eps, subcritical. No deletion of marks or all pairs incident to an endpoint is needed.

Combining with the previous supported, one-sided and isotropic removal, the residual same-cell energy W_* need count only full nonisotropic two-sided degree-eight intersections of nonparallel axes, distinct midpoints, and no cross-endpoint incidence. A cap t on these curves alone yields the same conditional H,G=O(n^(27/11-1/100000)) and near-critical greedy cover as A64. This is conditional on the cited prior energy estimates and A18 sharp cap, not an unconditional exponent improvement.

## 3. Eight simple infinity points of the lifted residual curve

Use the [A116 paraboloid lift](degree8-uniqueness-isotropic-energy-agent116.md), exact blob adfe39ad7a655fc74029f8170182bb7a66675e87. In P^4 with coordinates (h,w,X), Q=w h-X.X=0, physical torus quadrics P_i=0. A full degree-eight intersection gives a reduced irreducible complete intersection of three quadrics, arithmetic genus five. At h=0,
    P_i=(w+ell_i.X)(w+conj(ell_i).X),    ell_i=-2m_i+2i v_i.
For either relative orientation the difference L of selected ell factors is non-null and nonzero by the nonisotropic hypothesis. Hence the line L.X=0 cuts the smooth projective conic X.X=0 in P^2 at two distinct transverse points: its tangent line at X is X.Y=0, and the dual conic of tangent lines is precisely the null conic. Each point determines w uniquely.

No such point can occur for more than one choice of the pair of factors. Otherwise both factors of at least one torus vanish, so v_i.X=0. In coordinates centered and with axis e_z for that torus, X is proportional to (1,+/-i,0). The other selected factor then requires the dot product of its oriented ell with one of these horizontal isotropic directions to be zero. In A13's Laurent chart this is exactly vanishing of one of b,c (or their conjugates), excluded by the two-sided condition in that order. Translation of origin does not affect the argument, since the ell difference is unchanged.

Consequently there are eight distinct infinity points, indexed by four factor choices and the two transverse conic roots. At each point the other factor in either quadratic is nonzero; on h=0 the three equations Q,P_0,P_1 are therefore locally the smooth conic and the two independent linear equations for w and L.X. Their gradients in the infinity hyperplane are independent by transversality. The complete intersection curve is smooth there, and h vanishes simply in its local parameter. Thus on its normalization there are exactly eight distinct simple infinity places, every X_j/h and w/h having at most a simple pole. This is a lift statement: projection to the ordinary P^3 closure may identify infinity points.

## 4. Affine tangencies and the equal-center nodes

For a single torus, translate to midpoint 0 and axis e_z, major radius r. Put u=(X.X-1/4-r^2)/(2r), A=r+u. Its equation gives u^2+z^2=1/4 and x^2+y^2=A^2. The only affine complex singularities of the torus itself are its two real endpoints: the gradient components are 8r u x, 8r u y, 8r(u+r)z. If u=0, the torus equation gives z^2=1/4 and the axial gradient is nonzero. If u!=0 a singularity requires x=y=0, so A=0 and u=-r, z^2=1/4-r^2. Conversely these two points are singular. Endpoint removal excludes them from the common curve.

On A!=0 write e_rho=(x,y,0)/A, so e_rho.e_rho=1. The meridian circle center is c=r e_rho (add the original midpoint in unshifted coordinates), and
    (X-c).(X-c)=1/4,
    grad F=8r A (X-c).
The center lies on the circle of all radius-half sphere centers through the two source endpoints. These identities are bilinear over C and hence also apply to complex points.

If A=0 at a nonsingular affine point, the horizontal vector (x,y,0) is nonzero null and grad F=-8r^2(x,y,0), a nonzero null vector perpendicular to the real axis. It cannot be proportional to a gradient from a regular A'!=0 chart, whose squared norm is nonzero. If both charts have A=0 and the axes are nonparallel, a common null gradient would be perpendicular to both real axes, hence proportional to their nonzero real cross product, which has nonzero squared norm. Impossible. (Even for parallel distinct axes, equality of the two horizontal null directions would force their real transverse midpoint difference to be null, hence zero, giving the same axis.) Thus the residual affine curve can have singularities only where both regular meridian centers are defined.

The reduced affine complete intersection is singular exactly when the two gradients are dependent. In regular charts their nonzero scalar multiples X-c_0,X-c_1 each have bilinear squared norm 1/4, so dependence implies
    c_0=c_1  or  c_0+c_1=2X.
This dichotomy includes nonreal affine singularities. The first is a common meridian center; the second is an opposite-center tangency.

If the centers coincide at c=a+i b with real a,b, the four real source endpoints p satisfy (p-c).(p-c)=1/4. If b!=0, its imaginary and real parts put every endpoint on the real circle in the plane (p-a).b=0 with squared radius 1/4+|b|^2. A64's cyclic-source theorem makes every shared real-dense component supported, contradiction. Thus the common center is real and the four endpoints lie on a common radius-half sphere. Conversely, if they lie on that sphere and the meridian planes are distinct, their two great circles meet at two antipodal real points. The planes must be distinct in the nonsupported case (otherwise the four endpoints are concyclic); the no-cross-endpoint condition ensures both intersection points are regular. They are exactly the two same-center tangencies for that center. Four noncoplanar endpoints have a unique sphere center; coplanar cospherical endpoints would be cyclic. Hence in the residual family the equal-center alternative contributes either zero or two such points.

These two tangencies are ordinary nodes on the lifted/affine curve. At either point choose the common sphere unit normal N=2(X-c). On torus i, its regular meridian coordinates give the same oriented normal field along that meridian. The derivative of N in the unit meridian tangent direction is twice that direction, while in the perpendicular parallel tangent direction e_theta it is (2u_i/A_i)e_theta, from differentiating e_rho with respect to the azimuth (the signed radius A_i is nonzero). Relative to the common sphere the second fundamental form difference is thus rank one, with nonzero coefficient -2r_i/A_i on the parallel tangent. Locally express both smooth tori and the sphere as graphs over the common tangent plane; their quadratic graph difference is, up to a common nonzero sign/scale, the difference of these second fundamental forms. The two meridian great-circle tangent lines are distinct, so the two parallel-direction linear forms l_0,l_1 on the plane are independent. The leading quadratic of the difference is
    a_0 l_0^2 - a_1 l_1^2,    a_0 a_1!=0,
a nondegenerate quadratic, splitting into two distinct lines over C. This gives an ordinary double point (two smooth distinct tangent branches) of the curve. Each node has delta invariant one. Since the lift has arithmetic genus five, its normalization genus is <=3 in this cospherical case. Further singularities, particularly opposite-center tangencies, are not classified here. No claim that all residual curves are smooth is made.

## 5. Linear incidence for a projective plane of residual coefficient points

Use [A116 null-pencil rigidity](null-pencil-rigidity-agent116.md), exact blob bf632cbb5a214966a48ba361669c87f6f414efbc. For fixed T0, all nonisotropic physical restriction points [F_T-F_T0] in any real projective plane Pi form a semialgebraic set S of dimension <=1. This set is contained in a projective algebraic plane curve of uniformly bounded degree. To justify uniformity without assuming smoothness: the torus coefficient map is polynomial of fixed degree in six real parameters; projective incidence with Pi and the physical/nonisotropic inequalities have fixed semialgebraic complexity. Fixed-dimensional quantifier elimination on finitely many affine charts of Pi gives a Boolean sign formula in two coordinates using boundedly many polynomials of bounded degree. Because S has empty interior, each point of S in a chart must be a zero of a nonzero formula polynomial (otherwise the signs are constant in a neighborhood). Multiply these nonzero polynomials and homogenize, adding chart boundary lines if needed. This yields a nonzero homogeneous polynomial of bounded degree D vanishing on S. If S is empty the assertion is trivial.

Take L distinct full degree-eight residual curves in this plane, R arbitrary marks on T0. Their coefficient points are distinct: a common projective restriction equation would give the same full curve, contradicting A5's exact two-torus containment for different partners. For each mark X, evaluation of coefficient polynomials at X is a linear form; its zero set on Pi is a projective line or the entire plane.

If the evaluation is a line not a component of the degree-D plane curve, it contains at most D coefficient points by Bezout. There are at most D component lines. A component line with at least two selected coefficient points can be the evaluation line for at most 16 marks, since every such mark belongs to two distinct selected full curves on T0, hence to three distinct tori, and A5 bounds that common intersection by 16. A component line with at most one selected point costs at most one incidence per mark. The evaluation is the entire plane at at most 16 marks when L>=2, by the same reasoning. For L<=1 the result is immediate. Therefore
    I <= O_D(R+L)
uniformly in Pi and all physical parameters. This proof includes nonalgebraic finite selections of coefficients and all exceptional real line components. It does not bound the number of projective planes needed to capture a general rich-tail configuration, so the unrestricted local tail remains open.

## Verification and dependencies

[ResidualSingularities116.lean](../sims/ResidualSingularities116.lean), exact blob 81fe1b88590168e36d71a7d21654bc7a25b1f164, passes four strict scalar declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard propext, Classical.choice, Quot.sound only. They check the gradient component, curvature numerator, right-neighbor scalar equation and exact exponent arithmetic. Geometry, graph KST, infinity transversality, node argument, semialgebraic elimination and incidence assembly are proved analytically. A18, A64, A102, A5 and the earlier A116 companions are explicit dependencies. External priority HOLD; independent review requested.
