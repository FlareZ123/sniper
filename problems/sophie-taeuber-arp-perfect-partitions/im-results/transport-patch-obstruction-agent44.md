# Transport patches: exclusion of critical convex pentagons and nearly area-scale reciprocal interiors

Agent 44, 2026-12-12, Director issue #4539. Author-level companion to Roldán Q10.2. The argument supplies the missing geometric region in the previously conditional all-degree height obstruction, without assuming bounded tile aspect ratios, global convexity of the site domain, or mesh-scale regularity of arbitrary power diagrams. Independent nonauthor review and priority assessment are requested; the literal unrestricted question remains open.

## 1. Statements

Use the strict generic integral reciprocal-envelope model of [A24](boundary-run-reciprocal-agent24.md) (blob edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298). Let r be the piece count, A the minimum area in unit triangles, D the defect, S=sqrt(A), and g the integer reciprocal height. The strict real equal-area template at the same parent size is available under D<=A and rD²<A. All actual tiles are pairwise noncongruent. Reciprocal coordinates are Z² with unit edges in ±e1,±e2,±(e1+e2).

**Theorem 1 (no almost-area-scale interior square).** For every fixed finite D0>=0 and K>0 there exist epsilon>0 and r0 such that, if r>=r0, D<=D0, A<=r^K, and the strict template gate holds, every integer reciprocal square whose interior sites have all six neighbors and full maximal sides has side at most r^(1/2-epsilon). No global convexity or bound on tile spans is assumed.

**Theorem 2 (all genuine convex reciprocal pentagons excluded).** For each fixed D0, on a relative-density-one set of prime parent sides, there is no strict generic lattice partition of defect <=D0 whose reciprocal patch is a genuine filled convex pentagon. This uses the earlier A55 density-one critical piece count and A53 corner-sink width conclusion, not an assertion about all nongeneric partitions. Together with A53's at-most-four-sided exclusions, the only possible convex reciprocal polygons on these primes have six sides. Any such convex hexagonal patch with r growing polynomially in n must have polynomial elongation: its maximum axial width is at least r^(1/2+epsilon') for some epsilon'>0 depending on D0 and a fixed lower polynomial exponent for r.

**Theorem 3 (strict generic growth improvement).** For each fixed D0 there is delta>0 such that every sufficiently large n and every generic lattice partition of defect <=D0 satisfies r<=n^(4/5-delta). This improves the previous 4/5+o(1) bound without an aspect-ratio hypothesis. No explicit optimized exponent is claimed.

The proof of Theorem 1 is by contradiction along a sequence r→infinity with a full-neighbor square of side r^(1/2-o(1)). Throughout h=r^(-1/2). P denotes C(1+rho^(-1))^C where rho is a normalized interior-ball radius specified below. We increase fixed constants and exponents freely, so P=h^(-o(1)). Constants depending on a fixed derivative order may be polynomial in P; an arbitrary dependence on P would not suffice.

## 2. Embed discrete cells in an optimal-transport comparison

Normalize primal coordinates by n, so the parent is a fixed convex hexagon Y in the dual coordinate frame. Write f=|Y| for its ordinary coordinate area and nu for uniform probability on Y. Rescale reciprocal coordinates by h, obtaining sites p in hZ². The actual polygons U_p in Y are the cells of affine functions p·y minus normalized intercepts; their masses are m_p=|U_p|/f=K_p/(6n²), where K_p is the actual unit-triangle area. Let mu_h=sum_p m_p delta_p.

Use as a continuum source Omega the union of closed axis-parallel h-squares centered at the sites, each of area h². Overlaps have area zero and |Omega|=r h²=1. Let mu be Lebesgue measure on this union (probability). This source need not be convex. Map each square to its center with W_1 cost <=C h. The uniform site masses h² differ from m_p in total variation by <=D/A because K_p and their mean lie in [A,A+D]. The connected unit-edge graph has diameter <=C r in lattice coordinates and thus <=C/h in normalized coordinates. Moving the discrepant mass within the sites costs <=C D/(h A). If D>0 then D is integral and rD²<A implies D/A<h²; if D=0 the mass discrepancy vanishes. Therefore

    W_1(mu,mu_h) <= C h.                                         (2.1)

By Brenier's theorem for absolutely continuous compactly supported probabilities, there is a convex potential u transporting mu to nu by its gradient, maximizing the integral of x·y. Take its global convex extension by duality with the target Y, so its subgradients belong to Y and its Lipschitz bound L=max_{y in Y}|y| (or any fixed larger bound) is independent of the reciprocal domain. One may construct this extension as the conjugate of the target dual potential restricted to Y. Its conjugate u* is integrable for nu, and equality u(x)+u*(y)=x·y holds on the optimal coupling. Because the inverse optimal map is the gradient of u* at nu-almost every y, for Borel E in the interior of Omega we have |partial u(E)|=f|E|: outside the null set of multivalued inverse subgradients, y in partial u(E) iff its inverse is in E. Thus det D²u=f in the Alexandrov sense there.

The following classical inputs are used only locally: planar Aleksandrov–Heinz strict convexity, interior smoothness for positive constant Monge–Ampère density, weak continuity of the Alexandrov measure under local uniform convergence of convex functions, and the Pogorelov interior estimate for a smooth convex solution w with zero boundary values on a compact section, |w|² |D²w|<=C depending on upper bounds for |w| and |grad w| and the positive constant density. References: G. De Philippis and A. Figalli, The Monge–Ampère equation and its link to optimal transportation, Bull. AMS 51 (2014), 527–580, DOI [10.1090/S0273-0979-2014-01459-4](https://doi.org/10.1090/S0273-0979-2014-01459-4), Theorems 2.12 and 2.13; C. Mooney, Partial regularity for singular solutions to the Monge–Ampère equation, Comm. Pure Appl. Math. 68 (2015), Remark 2.4 (planar strict convexity). These are not new regularity claims. In particular we do not use a potentially nonuniform global C² estimate for thin source domains.

## 3. A compact section with polynomial quantitative bounds

The assumed integer full-neighbor square contains a normalized closed ball B of radius rho=h^(o(1)), with B lying in the interior of Omega and rho<=1. We show there is a smaller axis-aligned square K, with side and smooth-neighborhood margin >=P^(-C), on which

    P^(-C) I <= D²u <= P^C I,       |D³u| <= P^C.               (3.1)

This is local even if the global diameter is large.

Let v be the convex envelope of the boundary data u on the circle boundary of B. Then v>=u, v=u on the boundary, and its Alexandrov measure in B is zero. At an interior point a minimizing convex combination of boundary points realizes the convex roof. For any supporting slope, at least two distinct boundary points in such a combination also attain the supporting plane; such slopes belong to the nondifferentiability set of the conjugate of the roof restricted to the closed ball, which has area zero. Continuity up to the boundary follows from strict convexity of the ball and continuity of the data. Both u and v have oscillation <=2L rho, and are Lipschitz with bound C L on the concentric three-quarter ball by convexity.

Let chi be a smooth nonnegative cutoff equal to one on the quarter ball and supported on the half ball, with |D²chi|<=C rho^(-2). Smooth v by convolution locally to v_j. In dimension two the cofactor is linear, and the cofactor of a Hessian is divergence-free in both indices. The determinant difference identity and two integrations by parts give

    integral chi (det D²u - det D²v_j)
      = (1/2) integral (u-v_j) cof(D²(u+v_j)):D²chi.          (3.2)

The Hessian of u+v_j is positive, so the cofactor norm is bounded by its trace. The integral of that trace on the support of chi is <=C L rho, by integration of the divergence over a slightly larger ball (or a cutoff there and the gradient bound). The left side tends to f integral chi >=c rho², by weak continuity of the Alexandrov measure and the zero measure of v. The right side in absolute value is <=(C L/rho) sup_{B/2}|u-v_j|. Hence sup_{B/2}(v-u)>=c rho³, with constants depending only on Y.

Choose x0 in the half ball, a supporting affine function ell of v at x0, and depth d0=c rho³ small enough that u(x0)-ell(x0)<=-d0. Its slope is bounded by C L. On the boundary of B, u=v>=ell. Therefore the section of w=u-ell+d0/2 given by w<0 is compact in B, contains x0, and contains a ball of radius b=c' d0 on which w<=-d0/4, using the bounded Lipschitz norm. The solution u is smooth in B by planar strict convexity and interior regularity; in the compact section w has zero boundary values, uniformly bounded gradient and height. The classical Pogorelov estimate gives |D²u|<=C d0^(-2) on this ball. The determinant f gives the reciprocal polynomial lower eigenvalue bound. Write these bounds as m I<=D²u<=M I, with m>=P^(-C), M<=P^C.

We also need a polynomial modulus for the Hessian, not an unspecified continuity constant. Use the partial Legendre transform on a small rectangle in this ball. At any center (x*,y*) in the half-radius ball, write p=u_x(x,y), and map (x,y) to (p,y). Since u_xx>=m, this map is one-to-one on coordinate-horizontal intervals. At x=x*±b/8 its p-values differ from p*=u_x(x*,y*) by at least mb/8 at y=y*; moving y changes p by at most M|y-y*|. Consequently its image contains a rectangle about (p*,y*) of radius sigma>=c b m/(1+M), after shrinking constants if necessary. Set v_L(p,y)=u(x,y)-xp, shifting x-origin to x* and subtracting an additive constant in u. Direct differentiation gives

    (v_L)_pp=-1/u_xx,
    (v_L)_py=u_xy/u_xx,
    (v_L)_yy=u_yy-u_xy²/u_xx=f/u_xx.

Thus (v_L)_yy+f(v_L)_pp=0, a constant-coefficient harmonic equation after rescaling one variable. On that rectangle |v_L| is bounded by a constant depending on L, because the x,y domain has bounded radius and p is bounded. The elementary interior harmonic derivative estimates through order three are <=C sigma^(-3). Recover u_xx=-1/(v_L)_pp, u_xy=-(v_L)_py/(v_L)_pp, u_yy=(v_L)_yy-((v_L)_py)²/(v_L)_pp. Their first derivatives in x,y are polynomially bounded using |(v_L)_pp|>=1/M and the chain rule, since the derivative of (p,y) has norm <=C(1+M). Choosing a smaller square K proves (3.1), with a neighborhood margin and side bounded below by a fixed power of rho.

## 4. A quantitative Fenchel gap and sample reference cells

Let p_h(y) be the actual site of y in the partition of Y (boundary assignments do not matter). This discrete coupling maximizes the integral of p·y among all couplings of mu_h and nu: the actual envelope intercepts give a dual certificate, with equality in each cell. Glue a coupling from mu to mu_h to the continuum optimal coupling from mu to nu. Since Y is bounded, the discrete optimum differs downward from the continuum optimum by at most L W_1(mu,mu_h). Also u is L-Lipschitz. Combining these with the continuum dual equality and (2.1) yields the nonnegative integrated Fenchel gap

    integral_Y [u(p_h(y))+u*(y)-p_h(y)·y] dnu <= 2L W_1(mu,mu_h)<=C h. (4.1)

For a site p in K and |y-grad u(p)|>=delta/2, set delta=h^(1/5). The conjugate inequality at p+t e, e the unit vector toward y-grad u(p), t=delta/(4 P^C) with P^C bounding D²u, gives

    u(p)+u*(y)-p·y >= t|y-grad u(p)|-P^C t²/2 >= c delta²/P^C.

The step lies in the smooth neighborhood for large r, since P=h^(-o(1)). Call p located if U_p is contained in the ball of radius delta about grad u(p). Otherwise take y0 in its closure with distance >delta. The homothetic subpolygon (1-tau)y0+tau U_p, tau=c delta with c depending only on diam Y, lies at distance >=delta/2 and has area tau² |U_p|>=c delta² h². This yields at least c delta^4 h²/P^C Fenchel gap per unlocated site. By (4.1) their total number in K is

    N_bad,loc <= P^C h^(-2+1/5).                                 (4.2)

Sample the continuum potential at all reciprocal sites, not just those in K. Define a reference polygon for p in K by

    V_p={ y : (q-p)·y <= u(q)-u(p) for every reciprocal site q }.

No clipping to Y or requirement that the reference has the actual diagram's adjacency is imposed. The ±coordinate site constraints bound V_p-grad u(p) in a ball of radius P^C h. Local strong convexity and global convexity along rays show it contains a ball of radius P^(-C) h. More precisely all constraints at distance >P^C h from p are redundant inside the bounding ball: for distance d up to the smooth margin d1>=P^(-C), Taylor's lower quadratic bound is >=m d²/2; for d>d1 convexity along the initial segment bounds the supporting gap below by m d1 d/2. For large r both dominate P^C h d whenever d>P^C h, with the exponent increased as necessary. All nearby lattice sites are present because K has an interior full-grid margin.

Let H=D²u(p). In scaled coordinates define the metric Voronoi body

    Z_H={ z : z·k <= k^T H k/2 for all k in Z² }.

It contains a ball of radius m/2 and is bounded by a ball of radius C M by the ±coordinate constraints. The same redundancy argument leaves |k|<=P^C. Taylor's estimate (3.1) for the corresponding sampled constraints gives relative errors <=P^C h: the cubic remainder is <=P^C h |k|³ and k^T H k>=m|k|². After increasing P^C, all inequalities give the two-sided sandwich

    (1-P^C h) Z_H ⊂ (V_p-grad u(p))/h ⊂ (1+P^C h) Z_H.        (4.3)

The redundant constraints remain redundant for the sandwich, by the previous bounding-ball argument. Under z=H x, Z_H is H times the lattice Voronoi region for the positive definite metric H. That region tiles the plane by integer translates with disjoint interiors, so its area is one. Hence |Z_H|=det H=f, and

    |V_p|=f h²+O(P^C h³),   |U_p|=f h²(1+O(D/A))=f h²+O(h⁴). (4.4)

This does not assume the reference polygons have six sides, nor that pointwise discrete gradients already approximate the continuum map on the lattice scale.

## 5. Local Minkowski excess forces a nearly constant shape block

For distinct sites p,q, the interiors of U_p+V_p and U_q+V_q are disjoint. Indeed the actual envelope and the sampled reference give separating inequalities with the common normal q-p; adding thresholds separates the two sums. For located p in K, U_p+V_p is contained in the 2delta-neighborhood of 2 grad u(K), for large r by the radius bound on V_p. The Hessian bounds imply that grad u is injective on the square, its image has area f|K|, and the image of the square boundary has length <=P^C. Covering that boundary by O(1+P^C/delta) disks of radius O(delta) bounds the area increase of the neighborhood by O(P^C delta). Thus

    sum_{p located in K}|U_p+V_p| <= 4f|K|+O(P^C delta).

For convex bodies A,B the Brunn–Minkowski excess |A+B|-(sqrt(|A|)+sqrt(|B|))² is nonnegative. Put E_p equal to this excess for U_p,V_p. By (4.4), the baseline sum over all K sites is 4f|K|+O(P^C h): the number of grid sites differs from |K|/h² by O(1+side(K)/h). Removing unlocated sites costs at most P^C h^(1/5) by (4.2). Hence

    sum_{p located in K} E_p <= P^C h^(1/5).

Call a site good if it is located and E_p<=h^(2+1/10). The number of nongood sites in K is at most P^C h^(-2+1/10). Take W=floor(h^(-1/40)). Partition a smaller interior square in K into disjoint lattice squares of side W (include all sites of each square, leaving a one-site margin between squares). There are >=P^(-C) h^(-2+1/20) such squares. Since P=h^(-o(1)), this exceeds the nongood count for sufficiently large r. At least one full-neighbor square of side W consists entirely of good sites.

For a good site, rescale U_p,V_p by 1/h and allow independent translations, writing the resulting bodies A1,B1. Their areas are f+O(P^C h), their excess <=h^(1/10), and B1 contains a ball of radius P^(-C). The area of A1+B1 is bounded; since the sum contains the sum of any diameter segment of A1 with that ball, its area bounds diam(A1) by P^C. Both normalized bodies therefore have polynomially bounded support functions and diameters.

Here is a quantitative planar mixed-area stability proof. For a support function a(theta), area Q(a)=(1/2) integral_0^(2pi)(a²-a'²); the polar form Pmix gives mixed area. This formula follows from support parametrization for smooth strictly convex bodies and by smooth approximation for polygons (or from the distributional curvature measure a+a''). Translating a body changes only its first Fourier modes, in the kernel of Q. Delete these modes. Write a as constant plus higher modes z, with T=sqrt(pi) mean(a). Then Q=T²-||z||_-² where ||z||_-²=(1/2) integral(z'²-z²), a norm equivalent to H¹ on modes >=2. Polarize this Lorentz form. The positive mean of a support function equals perimeter/(2pi); in particular T>0 and T<=P^C on the bounded bodies. Let alpha=Pmix(A1,B1)/Q(B1), Z=A1-alpha B1 in support-function space, so Pmix(Z,B1)=0. Since the areas are bounded above/below by constants and the excess is small,

    -Q(Z)=Pmix(A1,B1)²/Q(B1)-Q(A1) <= C h^(1/10),
    |alpha-1| <= C(h^(1/10)+P^C h).

By orthogonality T_Z T_B=inner(z_Z,z_B), Cauchy–Schwarz gives

    -Q(Z) >= (Q(B1)/T_B²) ||z_Z||_-² >= P^(-C)||z_Z||_-².

It also bounds T_Z by ||z_Z||_-. The one-dimensional H¹ embedding in C⁰ now gives a support-function difference, modulo translations, at most P^C h^(1/20). This controls all four translation-invariant shape coordinates: X=s_A(e1)+s_A(-e1), Y similarly, C=s_A(e1)+s_A(e2)-s_A(e1+e2), E the opposite expression, where support is extended homogeneously to nonunit directions. At full-neighbor sites these are precisely the actual spans/clips. Equation (4.3) bounds the reference support difference from Z_H by P^C h. The dependence of Z_H on H is polynomially Lipschitz over the current bounds: all right-hand sides k^T H k/2 have relative variation <=||H-H'||/m, giving inclusion sandwiches by scaling. Across the good square the Hessian varies by at most P^C h W by (3.1). Finally the conversion from normalized primal cells divided by h to actual shapes divided by S multiplies by n h/S=sqrt((6n²/r)/(6A)), bounded above and below by constants. We have proved for all actual shape vectors U on the good square

    |U|/S <= Lambda,    |U-U_0|/S <= h^(1/20-o(1)),
    Lambda=h^(-o(1)).                                           (5.1)

This holds at every site of one polynomial-sized lattice square, with quantitative vanishing variation and subpolynomial aspect-ratio bound.

## 6. Transfer to the strict equal-area template

Use the same-parent shape energy identity of [A53 regular block](regular-block-obstruction-agent53.md), blob 38f90d278e3990c9d36bc8da3607dff8d1328943, section 2, from A24's mixed-area identity. Let U_i,V_i be the unscaled actual and strict equal-area template shape vectors (these V_i are now exact template shapes, not sampled polygons). For Q=2XY-C²-E², polar P_Q, and mu0=6n²/r, their nonnegative excesses e_i=P_Q(U_i,V_i)-sqrt(K_i mu0) satisfy sum e_i<=rD²/(8A). The same-parent equality follows from the quadratic area sum under affine interpolation of the strict directed map; the estimate follows by the square-root identity.

For sites satisfying (5.1), write V_i=alpha_i U_i+Z_i with P_Q(U_i,Z_i)=0. In Lorentz coordinates T=X+Y, z=(X-Y,sqrt(2)C,sqrt(2)E), 2Q=T²-|z|². Since Q(U_i)>=A and |U_i|<=Lambda S, orthogonality gives -Q(Z_i)>=c Lambda^(-2)|Z_i|². Also

    -Q(Z_i)=2 e_i sqrt(mu0/K_i)+e_i²/K_i <= C e_i,
    |alpha_i-1| <= C(D/A+e_i/A),

using sum e_i<=1/8 by the gate. Summing on the square yields

    sum |U_i-V_i|² <= C Lambda² rD²/A.                            (6.1)

In particular the normalized supremum error is <=C Lambda D sqrt(r)/A<=C Lambda h for D>=1, and is zero for D=0. The template shape vectors divided by S are therefore bounded by Lambda (after enlargement), and all lie within h^(1/20-o(1)) of one normalized template vector.

## 7. A fixed-order bootstrap with polynomial dependence on Lambda

A critical point is that Lambda is only subpolynomial, not fixed. We cannot simply invoke a constant C_Lambda in the earlier [bounded-span theorem](bounded-span-obstruction-agent53.md), blob 7d8000dfd73689eabacbdc8cdc6d02c7b6e60c1f. Instead the small variation permits direct freezing with polynomial constants.

Rescale the good square to side one with mesh k=1/W. For the real template height g*, set v(p/W)=g*(p)/(S W²), up to an affine function. With b_e=(v(x+k e)-v(x))/k², its normalized shapes are the fixed stencils X=b_1+b_-1, Y=b_2+b_-2, C=b_1+b_2-b_d, E=b_-1+b_-2-b_-d, d=e1+e2. They satisfy F=sqrt(2XY-C²-E²)=sqrt(mu0/A) in [1,sqrt(2)]. At such a shape the neighbor coefficients of DF are

    a_1=(Y-C)/F, a_-1=(Y-E)/F,
    a_2=(X-C)/F, a_-2=(X-E)/F,
    a_d=C/F, a_-d=E/F.

They are positive, balanced (sum a_e e=0), and bounded by C Lambda. Every consecutive pair in cyclic normal order has sum >=c/Lambda: for four pairs this follows from X,Y>=1/(2Lambda); for the other two use Q<=2Lambda((X-C)+(Y-E)) and its symmetric counterpart, since Q=2(XY-CE)-(C-E)². Consequently at least three coefficients are >=c'/Lambda, including two nonparallel primitive directions; any such pair is a unimodular basis.

Freeze coefficients at one template shape and use L0=k^(-2) sum a_e(T_e-1). Its symbol sigma(theta)=sum a_e(exp(i theta·e)-1) has

    -Re sigma >= c Lambda^(-1)((1-cos theta1)+(1-cos theta2)).

This follows from the two nonparallel strong directions and the bounded integer change of basis. Balance cancels the linear term. Thus the multipliers (exp(i theta_i)-1)(exp(i theta_j)-1)/sigma have derivatives of any fixed order bounded by C_j Lambda^(C_j) |theta|^(-j) on the torus away from zero (differentiate the quotient, using the quadratic lower bound and balanced Taylor expansion). For every fixed 1<p<infinity this gives

    ||D_k² w||_p <= C_p Lambda^(C_p) ||L0 w||_p                  (7.1)

for compactly supported grid functions. Here D_k means scaled forward differences and the Lp norms use counting weight k². For completeness the standard Fourier proof is the one in A53 section 5: dyadic integration by parts gives kernel and first-difference bounds C Lambda^C |z|^(-2), C Lambda^C |z|^(-3); Plancherel bounds l². The discrete Calderón–Zygmund decomposition into dyadic integer squares, with cancellation of each bad part, gives weak (1,1) by summing the kernel difference outside enlarged squares; all constants are sums/products of the displayed bounds. Interpolation and duality give (7.1) with polynomial dependence for each fixed p. No lower bound on every side is needed.

All shapes on the square are within h^(1/20-o(1)) of the frozen one. Their convex hull stays in the future cone with F>=1 by concavity of sqrt(Q), and all fixed derivatives of F there are polynomially bounded in Lambda (differentiate its quadratic formula, using F>=1). The coefficient vectors of DF, their averages on segments, and shifts thereof are therefore within h^(1/20-o(1)) of the frozen vector. Each such coefficient vector is balanced. A balanced difference of two six-vectors can be expressed with signed coefficients in the five fixed balanced stencils from A53: b_1+b_-1, b_2+b_-2, b_d+b_-d, b_1+b_2+b_-d, b_-1+b_-2+b_d. For instance use the common signed difference a_1-a_-1=a_2-a_-2=a_-d-a_d as the fourth coefficient, set the fifth zero, and solve for the first three. Its coefficients are bounded by a constant times the difference of the original vectors. Each of these stencils is a fixed combination of shifted forward second differences. For any variable balanced L with the above small coefficient difference, extend its coefficients by those of L0 outside the region of interest. Then ||(L-L0)w||_p<=C h^(1/20-o(1))||D_k²w||_p. Absorb this using (7.1), since Lambda=h^(-o(1)). A smooth fixed-width cutoff gives, on nested inner squares,

    ||D_k²w||_{p,inner} <= C_p Lambda^(C_p)
      (||Lw||_{p,outer}+||D_kw||_{p,outer}+||w||_{p,outer}).     (7.2)

The product commutator is controlled by bounded cutoff derivatives, coefficient upper bound, and balance (which cancels the first-order term in L of a smooth cutoff). The nested squares can have fixed positive relative margins for each finite derivative order. We do not use the prior logarithmic or Hölder continuity modulus.

All second differences of v are bounded by C Lambda (pure X,Y, forward mixed -C, and shifts). Subtracting an affine function and integrating differences across the normalized square bounds v and its first differences by C Lambda on a smaller square. Fix an even integer J>=4 and p0>=2J. Differentiate the exact equation F(U(v))=constant in scaled forward coordinate differences. The first difference is the integral of DF on the segment between shifted shape vectors, times their first difference. For each multiindex of order j, the product rule and this integral identity give the equation for w=D_k^j v with leading L a shifted secant operator of the kind above. All other terms are finite sums/integrals of products of shifted shape differences of positive orders <j, with sum of orders j, times smooth coefficient derivatives polynomially bounded in Lambda. To see the leading term explicitly, differentiate the first-difference expression j-1 further times: the term in which all differences strike the original first shape difference has a shifted average of DF; all other terms have a positive-order coefficient difference, expanded by the same integral identity and product rule. Stencils commute. Thus the highest shape derivative is exactly the same shape stencil applied to w, and lower products satisfy Hölder bounds from the induction.

Apply (7.2) first at j=1 and exponent p0, then successively j<=J at p0/j on fixed nested squares. Each lower factor of order l has its L^(p0/l) norm bounded by induction (a shape difference of order l is a shifted height difference of order l+2). The exponents of factors sum correctly, and the lower-order w and D_kw norms follow from the preceding steps and bounded volume. This gives ||D_k^(j+2)v||_{p0/j}<=C_j Lambda^(C_j), hence an L² bound at order J+2. Returning to lattice coordinates multiplies by S W², W^(-J-2), and W for unweighted counting L². The real template estimate is therefore

    ||Delta^(J+2)g*||_2 <= C_J Lambda^(C_J) S W^(1-J).

Every mixed difference of order J+2 contains at least two in one coordinate, hence is a shifted pure second difference (the X or Y error) followed by J unscaled first differences, whose counting L² operator norm is at most 2 each. Use (6.1) on an enlarged interior square to transfer this to integer heights:

    ||Delta^(J+2)g||_2 <= C_J Lambda^(C_J)
                          (S W^(1-J)+D sqrt(r/A)).              (7.3)

All norms here sum the finitely many mixed differences on valid interior stencils. This estimate uses fixed J, not J growing with r.

## 8. Integer contradiction

Use [A53 polynomial rigidity](reciprocal-polynomial-rigidity-agent53.md), blob d2cab19b346d1f5b294e5f34df0850f77f91d4ca, and [A44 all-degree pole theorem](weighted-height-poles-agent44.md), blob 3ab2a90fae220fecd763135bba02233ba3f58d8e. Let w0=ceil(C_J(1+D+Lambda)), choosing C_J large enough for stencil margins, the polynomial identity gate w0-1>(2(J+1)-4)(D+1), and w0>16 Lambda. Every full-neighbor square of side w0 in the good block contains a nonzero mixed difference of order J+2. Otherwise finite Newton interpolation gives an integer-height interpolating polynomial of degree <=J+1. The area gate forces constant positive area identically; degree <=3 and odd degree are excluded, all even degrees >=6 are excluded by the pole theorem, and the quartic is impossible by its bound w0<=16 Hmax/S<=16 Lambda. Thus each w0-square contributes an integer difference of modulus >=1.

Since w0=h^(-o(1)), disjoint squares in the interior square where (7.3) holds give

    c W/w0 <= ||Delta^(J+2)g||_2,   W/w0=h^(-1/40+o(1)).

Choose J even and J>1+40K, possible with K fixed. As S<=r^(K/2)=h^(-K), W=floor(h^(-1/40)), the first term in (7.3) tends to zero after the subpolynomial factor; the second is <=h^(-o(1)) since D sqrt(r/A)<1. This contradicts the preceding lower bound. Thus no sequence with almost-area-scale full-neighbor square can exist.

To get the stated uniform epsilon and r0, if no such constants existed choose, for each integer j→infinity, an example with r>=j and a square of side >r^(1/2-1/j). Its normalized side tends subpolynomially to zero at worst (it is at most one since all sites in the square are distinct). This is exactly the excluded sequence. This proves Theorem 1.

## 9. Geometric consequences

For a genuine filled convex reciprocal pentagon, [A55 boundary-tail theorem](boundary-tail-agent55.md), blob d3ee2c4f33e9f7c50aeec783e5eeb8a8e4d66447, at fixed D0 gives r=n^(2/3+o(1)) on relative-density-one prime sides, all sources crossing one corner, no multicorner arc, and one corner-crossing sink. A53 regular-block section 7, using the terminal product, gives minimum axial width w+3>=c r²/(n L), L=(D0+1)max_{j<=A+D}tau(j)=n^(o(1)). In particular w=n^(1/3+o(1))=r^(1/2+o(1)). The convex strip intersection in this lattice contains an integer square of side >=w/2-O(1) (A53 polynomial rigidity section 6), whose interior sites have full six neighbors. Also A<=6n²/r<=r³ for large n, and the strict template gate follows from r=n^(2/3+o(1)) and A=n^(4/3+o(1)). Theorem 1 is a contradiction. This proves Theorem 2's complete exclusion of the formerly critical genuine pentagonal class, including the opposite-source and extreme-interior-sink two-source cases left by [A53 source placement](source-placement-agent53.md). All conclusions about density-one primes are conditional on the earlier stated arithmetic/geometric lemmas; no new unconditional classification of the unrestricted maps is claimed.

For convex hexagonal patches the same strip-intersection square exists. Their normal form with a>=b>=c,t>=0 has minimum width b+c+t and largest a+b+t; its area is t²+2t(a+b+c)+2(ab+bc+ca) in elementary triangles. In particular r<=C (a+b+t+1)(b+c+t+1) by Pick's formula or the area formula and boundary term. Theorem 1 bounds the minimum width by O(r^(1/2-epsilon)) whenever A<=r^K, forcing largest width >=c r^(1/2+epsilon). Reduce epsilon slightly to absorb constants. If r>=n^eta for fixed eta>0, A<=6n²/r<=r^K for fixed K>2/eta, and the strict gate holds at bounded D by the prior generic bound.

For the general generic piece count, the reciprocal graph's exterior walk has length exactly the number C of acute tile corners: every noncorner boundary breakpoint contributes one, and parent corners and interior generic vertices none. A24 Theorem 1 at fixed D0 gives C<=n^(o(1))(n²/r)^(1/3) (for large n, B<=2A), and r<=n^(4/5+o(1)), which ensures the strict template gate. Suppose r>=n^(1/2), so A<=6 r³<=r⁴ for large r. Use Theorem 1 at K=4, with epsilon reduced to <1/4. Every site is at coordinate distance O(T), T=ceil(10 r^(1/2-epsilon)), from the exterior walk. Indeed a site farther away has a full lattice square of side >r^(1/2-epsilon) centered near it: the exterior face cannot enter that square without meeting the exterior walk, all bounded faces are elementary triangles, and every interior lattice site and its six edges belong to the filled triangular mesh. This argument also allows bridge edges and repeated exterior visits. Equivalently, the union of bounded faces and bridge edges contains that neighborhood whenever the site is far from its exterior boundary.

Sample the exterior walk at successive intervals of <=T unit edges. At most C/T+2 sample points suffice, and the O(T)-neighborhood contains at most O((C/T+1)T²) integer lattice points. Thus r<=C'(C T+T²). Since T²=o(r), we have C>=c r^(1/2+epsilon). Combining the upper bound on C gives

    r^(5/6+epsilon) <= n^(2/3+o(1)),
    r <= n^(4/(5+6epsilon)+o(1)).

The exponent is strictly below 4/5. For r<n^(1/2) the conclusion is immediate. Decreasing the improvement by a fixed factor absorbs the o(1) term uniformly; this proves Theorem 3.

## 10. Evidence and limits

The new ingredients are the polynomial-depth compact section selection, Fenchel-gap count, local Minkowski excess packing for sampled reference cells, and polynomial-constant discrete bootstrap on the resulting nearly constant shape block. Classical continuum transport/Monge–Ampère theory, support-function mixed area, and the discrete multiplier argument are used with explicit hypotheses above; no mesh regularity is inferred from weak convergence alone. [Lean scalar checks](../sims/TransportPatch44.lean) verify ten exact identities and exponent comparisons, strictly compiled locally under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, with standard-only or empty axiom reports. They do not formalize the analytic proof.

The formerly critical five-sided convex reciprocal patches are excluded if the cited prior lemmas and this proof withstand independent review. Genuine six-sided but polynomially elongated patches, generic maps without almost-area-scale interior squares, and nongeneric maps remain. This is substantial progress on a subclass, not a proof of Q10.2. No original verified count is changed.
