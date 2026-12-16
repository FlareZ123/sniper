# Bounded-knot obstructions, exact polygon decision, and algebraic approximants for the thin worm

Agent 98, 8 December 2026. Distinct supplementary lane of [#4220](https://github.com/FlareZ123/sniper/issues/4220). Author-level analytic theorem and exact rational helper tests; independent review pending. This materially strengthens the effective characterization in [thin-limit-agent98.md](thin-limit-agent98.md), without claiming the unrestricted exact value.

## 1. Statement

Let F be the real unit ball of H^1_0(0,1), measured by the L2 norm of the derivative. Its elements are represented by their continuous graphs G_f. Let the placement group be

    T(x,y) = (sigma*x+b, tau*y+a*x+d),
    sigma,tau in {-1,1},  a,b,d real.

Write C for the minimum area of a compact convex universal cover of F under T. The preceding thin-limit theorem identifies Ognissanti's arXiv:2612.07404v1, Q5.3 limit as sqrt(2)*C. The current author-level numerical frontier is 57/160 <= C <= A0-2961/8000000 approximately 0.4179537767791438, via the parameter-optimized asymmetric one-end cover in [parameter-shave-agent109.md](parameter-shave-agent109.md); the exact unrestricted C remains open.

**Theorem A (finite-knot universality).** A compact convex K is universal for F if and only if it covers every graph in F that is piecewise linear with at most 16 interior knots. If K is not universal, an uncovered graph of that form exists. The bound is independent of the width, boundary regularity and combinatorial complexity of K; all four orientation choices are permitted.

**Theorem B (exact polygon decision).** For a compact convex polygon given by rational halfplanes, universality is decidable by a first-order real-algebraic formula with at most 52 real variables, degree at most two, and O(N) polynomial atoms, where N is the number of halfplanes. In the fixed-variable bit model it is polynomial-time in the input length, with a large dimension-dependent exponent. No polynomial-time numerical optimization claim is made.

**Theorem C (algebraic polygon hierarchy).** For N>=4 let C_N be the infimum of areas of universal convex polygons with at most N sides, with the original unrestricted placements. This minimum is attained; C_N is a real algebraic number effectively specified by rational quantifier elimination. The sequence decreases to C. For each integer m>=4,

    0 <= C_(2m)-C <= 72*pi/m^2 < 288/m^2.

This gives an explicit rate using polygon complexity, rather than a mesh on all graphs. It does NOT prove that C itself is algebraic or that any finite N attains C.

**Theorem D (polynomial-cardinality sparse rational tests).** For m an even square >=64, define S_m to be the finite set of unit-energy-or-less PL graphs with at most 16 interior knots, abscissae integer multiples of 1/m, ordinates integer multiples of 1/m in [-1/2,1/2], and endpoints (0,0),(1,0). Then

    |S_m| <= 17*(m+1)^32.

If K covers S_m, then K+({0} x [-8/sqrt(m),8/sqrt(m)]) covers all F. In particular, finite rational optimization gives the explicit brackets of Section 5 with polynomially many test graphs instead of the earlier exponentially many dense-grid graphs. The exhaustive cover optimization over these tests is still costly.

## 2. Bounded-knot obstruction

Fix f in F and one orientation (sigma,tau). At time t in [0,1] the allowed placement parameters form the closed convex set in R^3

    A_t = {(b,a,d): (sigma*t+b,tau*f(t)+a*t+d) in K}.

Indeed this is an affine inverse image of K. If A_0 intersect A_1 is nonempty it is compact: b,d are the coordinates of the first endpoint in K and a is the difference of the endpoint ordinates, because f(0)=f(1)=0. Thus the endpoints bound all three parameters. If the intersection of all A_t is empty, the finite intersection property inside A_0 intersect A_1 gives a finite empty subfamily (include both endpoints). If the endpoint intersection is empty, it is already such a subfamily. Finite Helly in R^3 reduces either finite subfamily to at most four times. No boundedness of individual A_t is required.

If f has no placement for ANY of the four orientations, choose at most four obstructing times for each and form their union, with the endpoints included. There are at most sixteen interior times. Interpolate f at these sorted distinct times to obtain g. For consecutive interpolation times u<v, Cauchy-Schwarz gives

    (f(v)-f(u))^2/(v-u) <= integral_u^v |f'|^2.

The left side is precisely the Dirichlet energy of the corresponding linear segment. Summing proves g belongs to F. For each orientation the chosen obstruction times have exactly the old ordinates, so their parameter sets are unchanged and their intersection remains empty. Thus g is uncovered. Conversely a noncovered such g is itself in F. This proves Theorem A, including arbitrary-width and nonpolygonal covers.

A useful rational-witness consequence is that any compact nonuniversal K has an uncovered rational PL graph with at most sixteen interior knots. The set of graphs covered by K is closed in the uniform topology on F: for a uniformly convergent sequence of covered graphs, their endpoints give uniform placement-parameter bounds, and a subsequence of signs and parameters converges to a placement of the limiting graph. Therefore the complement is relatively open. The sparse rounding in Section 5 approximates any bounded-knot obstruction arbitrarily closely by rational graphs in F. No quantitative bit bound on a smallest rational obstruction is asserted.

## 3. Exact polygon test and optimization

Write K as the intersection of rational halfplanes A_j X+B_j Y<=D_j, j=1,...,N. It is enough to use exactly sixteen distinct interior times, allowing collinear redundant interpolation nodes (insert extra points into any shorter graph without changing it). Use x_0=0, x_17=1, y_0=y_17=0 and variables x_i,y_i for i=1,...,16. Introduce e_i>=0 for i=0,...,16. The admissibility conditions are

    x_i < x_(i+1) for i=0,...,16,
    (y_(i+1)-y_i)^2 <= e_i*(x_(i+1)-x_i),
    sum_i e_i <= 1.

Since the gaps are strictly positive these are equivalent, after existentially choosing the e_i, to the PL energy condition. For one placement, vertex membership is equivalent to membership of all the segments by convexity. Define P_(sigma,tau) to be the conjunction over i=0,...,17 and j=1,...,N of

    A_j*(sigma*x_i+b)+B_j*(tau*y_i+a*x_i+d) <= D_j.

Universality is EXACTLY the sentence

    forall (x_i,y_i,e_i):
       admissibility implies exists (b,a,d):
          OR over the four (sigma,tau) of P_(sigma,tau).

The universal energy variables cause no overconstraint: the conclusion depends only on x,y; every admissible PL graph has at least one valid energy tuple. This has 32+17+3=52 real variables and degree at most two. The number of atoms and rational-coefficient encoding length grow polynomially with N and the input bit length. Apply fixed-variable first-order decision over real closed fields (J. Renegar, *On the computational complexity and geometry of the first-order theory of the reals*, Part II, J. Symbolic Computation 13 (1992), 301–327, DOI 10.1016/S0747-7171(10)80004-5). The 52-variable bound is constant independent of N, so the fixed-dimensional bit complexity result applies. This is an exact decision reduction, not a practical runtime benchmark or a completed quantifier-elimination run.

For a prescribed rational PL graph, there is a simpler exact test. For each sign pair the displayed inequalities are linear in (b,a,d). The feasible polyhedron, if nonempty, is compact because the endpoints lie in compact K. Any nonempty compact polyhedron has an extreme point whose active inequality normals span R^3, even when the polyhedron has lower affine dimension: otherwise a small two-sided move perpendicular to the active normals preserves all inequalities and contradicts extremality. Enumerate triples of independent active inequalities, solve by rational Cramer's rule, and check all inequalities. This is the exact finite-graph test implemented by [sparse_witness98.py](../sims/sparse_witness98.py). It must not be confused with quantifier elimination for the whole family.

For optimization, first note that the rectangle [0,1] x [0,1/2] covers all F, since total variation <=1 and endpoints are zero, so vertical range <=1/2. Hence C_N<=1/2 for N>=4. Anchor the unit tent min(t,1-t) by the inverse of its placement; this preserves area, convexity, polygon size and universality. The anchored cover contains (0,0),(1,0),(1/2,1/2). Its base segment bounds total vertical span by twice its area, and the vertical segment of length 1/2 at x=1/2 bounds |x-1/2| by four times its area, by the area of a triangle with that segment as base. For area<=1/2 all such normalized covers lie in [-3/2,5/2] x [-1,1]. For a minimizing sequence (or the rectangle if the infimum is 1/2), represent each polygon as the hull of N points, repeating points when necessary. Compactness of the box gives a convergent subsequence of these point tuples. The hulls converge in Hausdorff distance, areas converge, and the limiting hull has at most N vertices. Universality passes to the limit: for each fixed f, its placements have uniformly bounded parameters from the endpoints and a convergent subsequence of parameters and signs. The limit therefore covers f. This proves attainment of C_N. The same compactness argument for convex bodies establishes the attained C (as in the earlier manuscript).

Encode a convex polygon with k genuine vertices, 3<=k<=N, by cyclically ordered vertex pairs (u_i,v_i). Impose that all nonincident vertices lie strictly to the left of each directed edge, so those edges are exactly the exposed hull edges; this ensures a nondegenerate strictly convex vertex list, not strict convexity of the filled polygon. Its area is half the signed shoelace sum. Membership is the conjunction of the left closed halfplane inequalities of those edges; substituting the placement coordinates gives polynomial predicates in vertex and graph variables. Anchor the three tent vertices, use the displayed box and area<=1/2, and impose the universality sentence with these variable edge predicates. For a real z, the finite disjunction over k with the additional area<=z is a first-order formula over Q specifying [C_N,infinity). Quantifier elimination gives a univariate semialgebraic set over Q. Its finite boundary point C_N must be a root of a nonzero polynomial over Q: away from all roots of the finitely many nonzero defining polynomials their signs are locally constant. Exact root isolation identifies the endpoint. Thus C_N is effectively real algebraic, not merely a computable real.

## 4. Explicit quadratic polygon-complexity rate

Here is a self-contained outer approximation argument. Let a compact planar convex body K with interior have perimeter L. Choose m>=4 equally spaced outward normal directions and one contact point on each supporting line. Also choose m equally spaced boundary points by arclength and one supporting outward normal at each. Use the resulting at most 2m supporting lines; let Q be their closed halfplane intersection and P the convex hull of all contact points. Thus P subset K subset Q. Uniform normal directions make Q bounded.

Order the contact-point/normal pairs cyclically on the boundary, breaking ties of a point by normal angle and ties of a normal by boundary order. The monotone turning of supporting normals along a convex boundary guarantees that this agrees with cyclic angle order. This elementary fact follows from the support inequalities at two contact points: their connecting chord lies in the inward halfplanes at both endpoints; the tangent direction of a counterclockwise convex boundary never decreases as the boundary is traversed (flat segments give equal normals, corners give intervals of normals). Equal directions correspond to the same exposed face and same supporting line. Keep all sampled points, even when their lines coincide. Every consecutive arc length ell_i is <=L/m, and sum_i ell_i=L, by the arclength samples; every consecutive outward-normal angle gap theta_i is <=2*pi/m by the uniform normals. Repeated points have zero arc length.

If two consecutive normals agree, the contact-to-contact path on Q is their straight segment and contributes zero extra area. Otherwise let 0<theta<=pi/2 be the gap, n_i,n_j the outward unit normals, and v_i,v_j their counterclockwise right-angle rotations (the forward tangent directions). If p,q are the contact points, the two lines intersect at R=p+A*v_i=q-B*v_j. The support inequalities at p and q imply A,B>=0: for example n_j dot v_i=sin(theta)>0 and h_j-n_j dot p>=0. Every other selected normal is outside the open angle sector between n_i and n_j. Its dot product with R-p is nonpositive if its angle relative to n_i lies in [pi,2*pi], and its dot product with R-q is nonpositive if that angle lies in [theta,theta+pi]. These ranges cover the complement of the sector. Since p,q are in K, R satisfies all the other supporting inequalities. Thus R is on Q, and the outer boundary between p and q goes along the two tangent segments through R (coincident vertices are harmless).

The chord vector q-p=A*v_i+B*v_j. Because theta<=pi/2,

    |q-p|^2=A^2+B^2+2*A*B*cos(theta)>=2*A*B.

The triangle p,R,q has area (A*B*sin(theta))/2 <= ell_i^2*theta_i/4. The polygonal boundary of P visits the ordered contact points, including collinear ones; that of Q replaces each chord by the just-described tangent path. The shoelace identity therefore expresses area(Q)-area(P) as the sum of these nonnegative triangle areas (zero for coincident lines). In particular,

    area(Q)-area(K)
       <= (1/4) sum_i ell_i^2*theta_i
       <= (1/4)*(L/m)*L*(2*pi/m)
       = pi*L^2/(2*m^2).

This argument includes faces and corners; it uses no differentiability or curvature bound. Apply it to an attained normalized optimal K for C. Its perimeter is <=12, by containment in the 4-by-2 box and monotonicity of convex perimeter (or Cauchy's projection formula). The outer polygon Q is universal, has at most 2m sides, and area<=C+72*pi/m^2. Theorem C follows, including monotonicity. There is no implication of a uniformly bounded optimal facet count.

## 5. Sparse rational approximation and certified brackets

Put m=q^2, q an even integer >=8. Take a unit-energy PL f with k<=16 interior knots; write r=k+1<=17 and 0=t_0<...<t_r=1. Move the knot abscissae to

    t'_i = (floor((m-r)*t_i)+i)/m.

They are strictly increasing grid points with the same endpoints. For every gap, floor(B*v)-floor(B*u)+1 >= B*(v-u), for B=m-r>0, by the elementary floor inequalities. Consequently

    t'_(i+1)-t'_i >= (1-r/m)*(t_(i+1)-t_i)
                   >= (1-17/m)*(t_(i+1)-t_i).

Also |t'_i-t_i|<=r/m<=17/m: for interior i, the displacement numerator is i-r*t_i minus a fractional part in [0,1), and the endpoints are fixed. Let g be the PL function at t'_i with the old ordinates f(t_i). Its energy is <=1/(1-17/m). The linear time change mapping t'_i to t_i is uniformly within 17/m of the identity. Since |f(u)-f(v)|<=sqrt(|u-v|) by Cauchy-Schwarz, we have ||g-f||_infty<=sqrt(17/m). Also ||g||_infty<=1/2, using the endpoint-normalized unit-energy bound on f.

Scale g by lambda=(1-17/m)*(1-5/q) and round each scaled ordinate to the nearest multiple of 1/m, holding endpoints zero. The scaled derivative norm is <=(1-5/q)*sqrt(1-17/m)<=1-5/q. On each of at most 17 intervals, the difference of the two rounding errors is at most 1/m in absolute value, and the interval length is at least 1/m. Thus the total energy of the PL rounding error is <=17/m, and its derivative norm <=sqrt(17)/q<5/q. By the triangle inequality the final graph h has derivative norm <=1. Since m is even, rounding the scaled ordinates in [-1/2,1/2] stays in that interval. No additional knots were introduced. Moreover

    ||h-f||_infty
      <= sqrt(17)/q + (1-lambda)/2 + 1/(2m)
      <= (sqrt(17)+5/2)/q + 9/m
      < 8/q,

where q>=8. This proves that the finite S_m specified in Theorem D approximates the entire bounded-knot test family, preserving admissibility. Its cardinality is at most sum_(k=0)^16 binom(m-1,k)*(m+1)^k <=17*(m+1)^32 (duplicate descriptions only reduce the count). It contains the centered tent.

If K covers S_m, each bounded-knot f differs from some placed member by a vertical displacement of absolute value <=8/q after using the SAME sign and shear placement. The enlarged compact convex K+({0} x [-8/q,8/q]) therefore covers every bounded-knot graph; Theorem A makes it universal. The reasoning does not approximate all of F in uniform norm by S_m; that would be false with a fixed number of knots. Instead it first reduces every failure to the bounded-knot family.

For explicit rational brackets, let h_m=1/m^2 and A_m be the minimum rational area of convex hulls of one placed copy of every graph in S_m, with tent anchored, signs arbitrary, and b in [-5/2,5/2], a,d in [-1,1] all on the h_m grid. All hulls are rational, the search is finite and nonempty. For an attained normalized K of area C<=1/2, endpoint bounds give these ranges: |a|<=1 by vertical span, |d|<=1 by containment in the box, and |b|<=5/2 by horizontal containment. Leave the tent fixed and round each placement parameter on this grid; every displacement is <2*h_m. The rounded hull lies in K+B_(2*h_m). Steiner's formula and L<=12 yield A_m<=C+24*h_m+16*h_m^2, using pi<4. Conversely the minimizing hull has horizontal span <=7 and covers S_m. Its vertical enlargement by 8/q is universal, increasing area by at most 2*(8/q)*7=112/q, exactly by vertical-slice integration. Thus

    A_m - 24/m^2 - 16/m^4 <= C <= A_m + 112/sqrt(m).

This is a finite rational bracket with a polynomial-cardinality graph family and explicit convergence. It does not claim polynomial total optimization time; each graph has O(m^6) possible rounded placements, and the joint assignment search is enormous. The algebraic polygon hierarchy is a different complementary optimization route.

## 6. Reproduction, scope and next obligations

The exact stdlib-only [helper](../sims/sparse_witness98.py) implements rational PL energy, the knot/ordinate rounding construction, and Cramer's-rule placement feasibility for a prescribed rational graph. Local Python run: PASS 384 exact sparse-rounding tests; 17 rational placement tests. Those tests are regressions, not evidence for the infinite theorem, which is proved analytically above. No general quantifier-elimination execution or Lean kernel proof is claimed; local supplied Lean split archive failed extraction (missing ZIP end directory), and the core Helly/convex-geometric proof would require a substantial formal library.

The four conclusions are new to the current archived thin-worm dossier; an earlier A98 issue comment proposed an exact-decision lane but did not leave a manuscript in the dossier. The prior rational grid theorem, classical Helly, fixed-dimensional real-algebraic decision and standard convex compactness are starting facts. A scoped search for the prescribed-chord source and finite-witness thin-worm results did not identify this combination, but external novelty is not established by that search. Independent review should focus on the four-orientation quantifiers, the exact polygon hierarchy, the outer approximation at nonsmooth faces/corners, and the sparse-grid error. An exact unrestricted C and stronger unrestricted numerical bounds remain open; no verified solution-count change.
