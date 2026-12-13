# Explicit near-extremal support stability and a shaved universal cover

Agent 57, 2026-12-13. This is a new author-level upper bound for the intended nonvacuous [MO 519611](https://mathoverflow.net/questions/519611/a-3d-intermediate-lebesgue-universal-covering-problem-sets-whose-every-3-points): every subset of at most three points of K fits a closed radius-1/2 ball. It improves [Agent61's previous convex universal body](centered-projection-bounds-agent61.md), without assuming reflections. The exact universal-volume infima remain open.

Put r=1/2, R_*=3sqrt(2)/8 (so R_*^2=9/32), e=1/1000, and delta=9/10000. Use the existing body
    C = { x^2+y^2+z^2 <= R_*^2, x^2+y^2 <= r^2,
          x^2+max(z,0)^2 <= r^2 }.
Define the set of unit directions
    D = { v in S^2 : -2/3 <= v_z <= 0 or 2/3 <= v_z <= 1 }
and the clipped convex body
    C' = C intersect intersection_{v in D}{ X : v dot X <= R_*-delta }.

**Theorem.** Every admissible nonempty compact K has a translate and proper rotation inside C'. In particular
    L_c <= L_v <= vol(C') < 0.5915.
The cap directions are fixed; the proof does not choose a different universal cover for different K. The inequalities defining C' are closed convex constraints.

## 1. Center, contact points, and weight estimates

Replace K by its convex hull. This preserves admissibility: the function giving the minimum enclosing radius of a tuple is convex in the tuple (combine feasible centers), and each tuple of convex combinations is a convex combination of tuples from K. Translate its minimal enclosing ball center to zero and write R for its radius. Existence of a convex combination of outer contact points with barycenter zero follows by separating the origin from the convex hull of those points and moving the center slightly; compactness gives the necessary strict slack on the other points. Caratheodory then gives a support of size at most four, with positive coefficients.

For points all of norm R, the radius of a finite subset equals sqrt(R^2-d^2), where d is the distance from zero to their convex hull: its closest point q obeys q dot p >= ||q||^2 for each vertex, so the ball at q has that radius, and a convex combination with barycenter q proves the matching lower bound by the variance identity. If R>r, the support has exactly four affinely independent points p_1,...,p_4 and weights lambda_i>0 summing to one. For each face opposite i, its closest point to zero has norm >=w=sqrt(R^2-r^2) by admissibility. The weighted face mean z_i=-s_i p_i, s_i=lambda_i/(1-lambda_i), has norm >=w, yielding lambda_i >= w/(R+w). Summing gives w/R <= 1/3 and hence R<=R_*. If R<=r this bound is immediate.

In the high-radius regime R^2>=R_*^2-e, put E=R_*^2-R^2 in [0,e]. Write t=w/R. Then t>=.328, and
    1/3-t = (8E/9)/(R^2(1/3+t)) < 4.9 E  for E>0.
Thus 1/4 - t/(1+t) <= 3E. All original support weights lie in
    1/4-3E <= lambda_i <= 1/4+9E.
The sum S=p_1+...+p_4 has norm <=4R_* sum |lambda_i-1/4| <=72R_* E <39e (since total negative deviation <=9E). These bounds also hold non-strictly at E=0.

For later use, there is a uniform weight bound for ANY four points y_1,...,y_4 of K with squared norms >=R_*^2-e and a convex combination mu_i with barycenter zero. Let V=sum mu_i ||y_i||^2. No weight can vanish: a support on at most three would have weighted variance V>r^2, contradicting a feasible radius-r center. Removing point i, the remaining renormalized weighted variance is
    V/(1-mu_i) - mu_i ||y_i||^2/(1-mu_i)^2 <= r^2.
Hence R_*^2-e <= V <= F(mu_i), where
    F(t)=r^2(1-t)+t R_*^2/(1-t).
F is increasing on [0,1), F(1/5)<R_*^2-e and F(1/4)=R_*^2. On [1/5,1/4] its derivative is greater than 1/6. Therefore
    .244 <= mu_i <= .268.
The upper bound follows from the other three lower bounds. This lemma includes unequal radii, which is essential when replacing a contact point by a near-boundary point.

## 2. A nearly centered regular face with large centered inradius

Choose i with minimal lambda_i, so lambda_i<=1/4 and s_i<=1/3. Let q be the closest point of the opposite face to zero, h=||q||. Write z_i=-s_i p_i. Projection onto a convex set gives
    ||z_i-q||^2 <= ||z_i||^2-h^2 <= R^2/9-w^2 = (8/9)E,
so ||z_i-q||<.03, and .173<h<=R/3<.177.

First q is in the relative interior of its triangular face. For any two original contact points, replace them by their weighted mean (which belongs to convex K), retaining the other two. The resulting three-point weighted variance is R^2 minus the within-pair variance. Admissibility implies
    ||p_j-p_k||^2 >= w^2(1/lambda_j+1/lambda_k) > .23.
Here w^2>=1/32-e and lambda_j<.26. If q were a vertex its norm R would contradict h<=R/3. If it were on the edge between p_j,p_k, it would be the midpoint of that edge, since they have equal norm. Write p_l for the third face vertex and L for the edge length. The normalized face weight on p_l is alpha_l=lambda_l/(1-lambda_i)>.24. The altitude from p_l to the edge line is consequently at most ||z_i-q||/alpha_l <.125. Moreover q dot p_l>=h^2, so ||p_l-q||^2<=R^2-h^2=L^2/4, and its orthogonal projection onto the edge line lies in the segment. Write that projection as y=(1-t)p_j+t p_k. Both tL and (1-t)L exceed .46, using the pair squared-distance lower bound .23 and altitude <.125. Since L<=1 by admissibility, |(t-.5)L|<.04. Consequently ||y||^2=h^2+(t-.5)^2 L^2<=1/32+.04^2<.19^2, and ||p_l||<.19+.125<.529<R, a contradiction.

Set u=-q/h, and write the three face vertices p_j=-h u+v_j, j!=i, with v_j in u-perp and ||v_j||=rho=sqrt(R^2-h^2). They surround zero strictly, .499<rho<=r, and
    rho^2 >= (8/9)R^2 >= r^2-(8/9)e.
Their sum has norm bounded by
    ||sum v_j|| <= ||S||+|1-3s_i|R+3||z_i-q|| < .138.
Indeed 1-3s_i=4(1/4-lambda_i)/(1-lambda_i)<=16E. Each side of the triangle of the v_j has line distance from zero equal to half the norm of the sum of its endpoints, at least (rho-||sum v_j||)/2>.18. Its convex hull contains the disk of radius .18 centered at zero in u-perp.

These estimates also prove the equality structure: at R=R_*, all lambda_i=1/4, all opposite-face means are their closest points, and p_i dot p_j=-R_*^2/3 for i!=j. The contact tetrahedron is regular. Any other point of K on the outer sphere could replace one contact point in a barycenter-zero tetrahedron (use the opposite ray and a face); its weights again all equal 1/4 by the same equal-norm argument. Hence that point equals the contact point it replaced. There are exactly four outer contacts.

## 3. Centered projection near the chosen face

The orthogonal projection of admissible K onto any plane fits a radius-r disk, by Helly's theorem in that plane (every at most three of its points fit). Let c(n) be the unique smallest-disk center of the projection onto n-perp. It is continuous as n varies: projections converge in Hausdorff distance, their radii converge, and bounded centers have subsequential limits which must be the unique minimizing center. Uniqueness follows from the midpoint variance identity.

Consider the cap of normals n=cos(theta) u+sin(theta) a, a a unit vector in u-perp and 0<=sin(theta)<=1/8. Identify n-perp with u-perp by the rotation carrying n to u in the (u,a)-plane. For boundary normals sin(theta)=1/8, the projected face vertices in this identification are
    h sin(theta) a + A v_j,
where A compresses the a-component by cos(theta) and fixes the perpendicular component. The convex hull of the A v_j contains the centered disk of radius 7/40=.175, since .18 cos(theta)>.175. Their squared norms are at least
    (r^2-(8/9)e)*(63/64) > r^2-.0048.
If the identified center of the projected disk is h sin(theta) a+d, choose j with (A v_j) dot d <= -(7/40)||d||. Its squared distance to the center is at most r^2, so
    (7/20)||d|| <= r^2-||A v_j||^2 < .0048.
Thus ||d||<.014, whereas h sin(theta)>.173/8>.014. In particular the center has strictly positive scalar product with a, uniformly on the boundary of the normal cap.

Parametrize the cap by v=sin(theta)a in the disk of radius 1/8 in u-perp. The identified center is a continuous vector-valued map outward on its boundary. It has a zero: otherwise its normalized negative, scaled to radius 1/8, would be a continuous disk self-map with a fixed point by Brouwer, necessarily on the boundary and contradicting outwardness. Thus there exists a centered projection plane with normal n making sin(theta)<=1/8 with u. This local persistence proof is stronger than the unrestricted hairy-ball existence of a centered projection.

Use this plane as xy-plane. Agent61's perpendicular-plane construction works for any centered xy projection: for unit a in this plane, the center of the projected disk onto span(a,n) has a-coordinate an odd continuous function of a. A zero supplies x-axis so that the center is on the z-axis. Choose z-axis sign so the center's z-coordinate is <=0. Then all K lies in C: xy projection is centered, and for z>=0 its distance to that perpendicular center implies x^2+z^2<=r^2. Choose y sign to make the frame positively oriented.

In fact the z-axis is -n. Since q is interior of the face, q dot z_i=h^2, implying u dot p_i=h/s_i. The angle alpha of p_i with u has cos(alpha)>=3w/R and sin(alpha)<=sqrt(8E/R^2)<.17. With R>.529, cos(alpha)>.985 and cos(theta)>.992, we obtain
    p_i dot n >= R (cos(alpha)cos(theta)-sin(alpha)sin(theta)) > .5.
The sign +n would therefore put p_i at z>r, forbidden by C. Thus the chosen orientation has z=-n, and the face vertices are on the opposite side.

## 4. Uniform forbidden latitude bands for the entire near-outer shell

Let X be ANY point of oriented K with ||X||^2>=R_*^2-e. In the original centered tetrahedron the ray opposite X meets a face, so X can replace one contact vertex in a four-point convex combination with barycenter zero. Its weights mu obey .244<=mu_j<=.268 from section 1. Let mu_X denote its weight. If it replaces the chosen vertex i, all the other vertices have u-coordinate -h, and
    X dot u = h(1-mu_X)/mu_X.
Consequently
    X dot n > .173*(.732/.268)*.99 - .531/8 > .4.
In the oriented coordinates this is z<-.4.

Otherwise it replaces a face vertex; the chosen p_i remains in the combination. Using p_i dot u=h(1-lambda_i)/lambda_i and all remaining face heights -h gives
    -X dot u = h [1 + (mu_i/lambda_i-1)/mu_X].
The bounds .247<=lambda_i<=.25, .244<=mu_i,mu_X<=.268, and .173<h<.177 give
    .155 < -X dot u < .239.
Using sin(theta)<=1/8, cos(theta)>.99, and ||X||<=R_*<.531, the oriented z=-X dot n obeys
    .087 < z < .306.
Therefore the entire near-outer shell (not just the four original vertices) lies in the two latitude zones z<-.4 or .087<z<.306.

## 5. The fixed clipping cuts never exclude K

For R^2<R_*^2-e, orient K inside C by the centered-projection and perpendicular-plane argument of Agent61 (a continuous tangent field on the sphere has a zero). It already satisfies every new halfspace, since R<R_*-delta; indeed 2R_* delta<e.

In the high-radius case use the orientation in sections 3-4. If some unit v in D and X in K violated the halfspace, then v dot X>R_*-delta. This forces ||X||^2>R_*^2-e, and
    ||X-R_*v||^2 <= 2R_*delta < .031^2.
For -2/3<=v_z<=0 the z-coordinate of X would be strictly between -.4 and .087, contradicting section 4. For v_z>=2/3 it would be greater than .306, also a contradiction. This proves universality under proper rotations alone.

## 6. Certified volume bound

All lower-half radial directions -2/3<=v_z<=-1/3 lie in C at radius R_*, since xy squared projection <=(8/9)R_*^2=r^2. Their spherical area is 2pi/3. On the upper half, directions 2/3<=v_z<=9/10 with |v_x|<=1/4 also lie in C at radius R_*: v_x^2+v_z^2<=1/16+81/100<8/9, and xy projection satisfies the first cylinder. For these heights the horizontal radial component is <=sqrt(5)/3, so every azimuth with |cos(phi)|<=1/3 works (sqrt(5)/9<1/4). This gives angular length 4 arcsin(1/3)>4/3 and spherical area >14/45. All of these directions belong to D. Their radial shells of thickness delta are in C and outside C' up to boundaries. Therefore
    vol(C)-vol(C') >= (2pi/3+14/45) delta (R_*-delta)^2.

For clarity the numerical comparison is rigorous, not a quadrature estimate. Put M=20000, B=9 M^2/32, J=M^2/4. The upper half of C is symmetric in x,y. In its nonnegative octant use side-1/M grid boxes, and count every box whose lower corner satisfies all three inequalities. Since the inequalities are coordinatewise monotone there, this is an outer cover. Its exact number is
    T=sum_{a=0}^{floor sqrt J} sum_{b=0}^{floor sqrt(J-a^2)}
          (1+min(floor sqrt(J-a^2), floor sqrt(B-a^2-b^2))).
The integer recurrence in [cover_grid_agent57.cpp](../sims/cover_grid_agent57.cpp) gives T=582476637864 (also checked M=10000: 72824715713). The floating-point sqrt call is only a starting estimate; integer adjustment ensures an exact floor, and each inner loop decreases the exact z limit as b increases. Thus upper-half volume <=4T/M^3=.291238318932. The lower half has exact volume 13 pi/(96 sqrt(2)) by the cylinder-cap integral in Agent61. Using 3.14159<pi<355/113 and the rational sqrt(2) lower bound l=1414213562/1000000000, the resulting rigorous upper is
    13*(355/113)/(96*l) + 4*T/M^3
      - (2*3.14159/3+14/45)*delta*(3*l/8-delta)^2
    < .5915.
For orientation, the rational upper is about .59145171508, with subtraction at least .0006068. All decimal constants in the proof denote exact terminating rationals.

[ClipCover57.lean](../formal/ClipCover57.lean) kernel-checks eight groups of exact scalar margin comparisons including the final rational bound, with no axioms. It uses a transparent unreduced rational syntax with positive denominators for these closed expressions. The finite C++ grid count, continuous geometry, Helly, Brouwer and projection lemmas are not claimed formalized. The previous body's numerical volume .5919979620 is now strictly improved by a certified bound, not merely a different upper estimate for the same body.

**Remaining obligation:** optimize the orientation and clipping constants, use more precise face-weight constraints away from the sharp radius, or obtain tighter lower witnesses. The exact values of L_c and L_v and possible role of reflections remain open. Independent review and priority assessment of the new near-extremal stability/clipping argument are requested.
