# Exact boundary martingale capacity for every tetrahedron

Agent 88, 2026-12-09; #4066. Author-level complete fixed-body tetrahedral classification. The new two-positive theorem and the previous A77 three-positive theorem, together with the moment-determinant and affine-bridge arguments below, cover every positive reference weight vector, including every all-distinct physically realizable tetrahedral area vector. This is a companion to §47, not an additional complete original-problem count. Independent review and scoped literature priority remain pending.

## Main theorem and computation

Let K be a tetrahedron of volume V, with positive facet areas A_i opposite vertices i=0,1,2,3. Write x_i for barycentric coordinates. With the established A20/Critic convex dual, the exact capacity is

    Lambda(K) = max_{ell in R^4, max ell_i>0}
      int_K (sum ell_i x_i)_+ / int_boundary (sum ell_i x_i)_+ .

In particular **one affine hinge always suffices**, with no restrictions on the four areas. This theorem also holds with arbitrary positive abstract reference facet weights; Euclidean realizability is unnecessary. The following is an exact algebraic prescription, not an approximation or an upper bound conditional on finding an optimizer.

1. The best affine value is L_aff=3V/[4(sum_i A_i-max_i A_i)]. Use the [A18 affine-phase theorem](simplex-affine-phase-agent18.md) (exact proof blob ca1cfe8e6fbb68616b8cebd0d5183a350ae12345), or the equivalent capped-centroid support criterion in §1 below. In the affine phase the capacity is L_aff, and the continuous nonnegative extremizers are precisely nonnegative affine combinations of barycentric coordinates corresponding to largest-area facets.
2. Otherwise there is a unique extremizing ray of continuous nonnegative convex functions, an affine hinge with exactly two or three positive coefficients and at least one negative coefficient. Sort facets in decreasing area order; their hinge coefficients are in the same order, strictly for strictly unequal areas, and equal for equal areas. Thus only three cases need to be solved: 2+ and 2-, 2+ and 1- with the third-largest coefficient zero, or 3+ and 1-.
3. For 2+ and 2- use the rational weight formulas of [A88's global prism theorem](two-positive-tetra-prism-agent88.md) (exact blob e44224cee40713bcec5d823ed10c9fae673a9074): for hinge (a x0+b x1-c x2-d x3)_+, a,b,c,d>0, let
       A=a/(a+c), B=b/(b+c), C=a/(a+d), D=b/(b+d).
       w0=(1+(1+a/b)((1-A)+(1-C))+(a/b)^2(1-A)(1-C))/2,
       w1=(1+(1+b/a)((1-B)+(1-D))+(b/a)^2(1-B)(1-D))/2,
       w2=AB/2, w3=CD/2.
   Solve A_i=rho*w_i with rho>0, and set Lambda=V/(2rho). One common scale of a,b,c,d can be fixed. For the zero-coefficient case set d=0 in this formula (and permute indices so that c is the single negative coefficient). The proof below explicitly covers that limit.
4. For 3+ and 1- use the [A77 three-positive theorem](three-positive-tetrahedron-agent77.md) (exact blob 281e5265c997c46b5773fbe12bd043b848f8f639), relabeling the single negative vertex as 0. For a,b,c in (0,1) and r=(1-a,1-b,1-c) the hinge is (sum_{i=1}^3 x_i/r_i-1)_+. Its weights are the explicit rational P0/(2Q), P(a,b,c)/(2Q), P(b,a,c)/(2Q), P(c,a,b)/(2Q) in A77's theorem; solve A_i=rho*w_i and again Lambda=V/(2rho).

Outside the affine phase, exactly one of these sign cases gives a solution, unique projectively. This covers the previously unresolved all-distinct-area sector. In particular for algebraic area data the prescription is a finite real-algebraic system with a unique feasible root across the nonaffine cases. It gives exact algebraic capacity in volume units. No asserted explicit radicals for the generic system are needed.

## 1. Normalization and the affine bridge (including extremizers)

Work in the standard barycentric simplex with ordinary coordinate volume chart and face charts. Their constant integrals are 1/6 and 1/2 respectively. Put

    D_w(f)=sum_i w_i int_{F_i}f - 6 int_Delta f,
    w_i=2L A_i/V.

Then D_w(f)>=0 for all continuous nonnegative convex f is exactly the desired physical inequality at cap L. An affine nonnegative test is a nonnegative linear combination of x_i, and D_w(x_i)=(sum_{j!=i}w_j)/6-1/4. Hence the best affine cap is as stated. Relabel a largest area as 0 and take L=L_aff, so sum_{i>0}w_i=3/2.

Here is a self-contained bridge from hinge sufficiency at the affine cap to the full convex inequality, using the anchor criterion underlying A18's affine theorem. Suppose D_w>=0 for all affine hinges. For arbitrary t=(t1,t2,t3), let T(x)=sum_{j>0}t_j x_j. For epsilon>0 the hinge (x0+epsilon*T)_+ is admissible. At epsilon=0, D_w(x0)=0. Its right derivative is

    w0 int_{F0} T_+ - sum_{j>0} t_j w_j/6 >=0.

Indeed volume and every other face have x0>0 almost everywhere, so their directional derivative is T by dominated convergence; on F0 the derivative is T_+. The displayed inequality follows from the affine moments.

The compact convex set of moment vectors
    { (int_{F0} y_j g(y)dy)_{j>0} : 0<=g<=w0 }
has support function w0 int_{F0} (sum t_j y_j)_+. Compactness follows from weak-* compactness of the bounded density set in L-infinity and continuity of the moment functionals. Separation and the displayed inequalities therefore provide a density g on F0 with moments w_j/6 for j>0. Its mass is 1/4, since sum y_j=1 and sum_{j>0} w_j=3/2.

Draw an anchor y on F0 independently of the interior point x, with probability density 4g(y). Let z be the far boundary endpoint on the ray from y through x, and split x=(1-t)y+tz with probabilities 1-t,t. For fixed y, the cones to the three other facets have normalized volume fractions y_i (by the barycentric height formula). Within such a cone, the far endpoint is uniform in its facet chart and the radial t has density 3t^2. The anchor mass is therefore 1/4, giving density g on F0. The mass delivered to Fi, i>0, is (3/4) E[y_i]=(3/4)*4*w_i/6=w_i/2, uniformly in its face chart. This is exactly the cap measure on that face. Thus Jensen proves D_w>=0 for every continuous nonnegative convex f.

This bridge also proves affine-phase extremizer rigidity, including threshold cases. If equality holds for a continuous nonnegative convex f, the nonnegative slack and Jensen deficits of the anchor splitting must vanish. For almost every interior x and almost every anchor y (under 4g dy), equality holds along the ray split. Choose any affine supporting plane l_x to f at such an x. The nonnegative differences f(y)-l_x(y), f(z)-l_x(z) have positively weighted sum zero, so l_x(y)=f(y) for anchor-almost every y. The anchor law has a positive-area support in F0 because it is absolutely continuous and has mass one. For any two such x, their affine supports thus coincide on a positive-area subset of F0 and hence on all of F0. Fix one affine extension l of this common restriction; all the supporting planes from this full-measure set have form l+k_x*x0. Their supremum equals f on the interior: they are supporting minorants attaining f on a dense set, and the supremum is convex, finite there, and continuous there. Since x0>0 on the interior, the supremum is l+x0*sup k_x, an affine function (the supremum of k_x is finite because f is finite). Continuity extends to the boundary. The affine equality conditions D_w(x_i)=0 now give exactly the claimed cone of extremizers. This argument works for an arbitrary positive-area weighted simplex in any dimension, with the corresponding n-dimensional normalization.

## 2. A hinge maximum exists; its sign possibilities

The hinge quotient is invariant under positive scaling of ell. Normalize max_i |ell_i|=1. Extend the quotient by zero on the compact set where max ell_i<=0. This extension is continuous. The only possible issue is approaching a nonpositive vector; along any such sequence with positive maximum epsilon tending to zero there is an index j with ell_j<=-delta<0 uniformly. The positive hinge h vanishes when x_j>=eta=epsilon/(epsilon+delta). On the slice x=(1-t)y+t e_j, y in F_j, convexity and h(e_j)=0 give h(x)<=(1-t)h(y). Normalized volume integration therefore bounds

    6 int_Delta h <= 3 eta E_{F_j} h = 6 eta int_{F_j}h.

Since the reference weight of F_j is positive, the quotient tends to zero. This proves compact attainment; the maximum is positive by any affine vertex test.

If an attaining hinge has no negative coefficients, its ratio is at most the best affine value. If exactly one coefficient is positive (at vertex i), the positive region is a simplex cut along the incident edges with intercept fractions r_j in (0,1] for j!=i, and the ratio is

    3V/[4 sum_{j!=i} A_j/r_j].

This follows by affine change of variables from the small simplex and its incident faces: the linear hinge has normalized means ell_i/4 in the volume and ell_i/3 on each such facet, and the chart volume and face scaling factors are product r_j and product excluding r_j, respectively. If there is a negative coefficient, some r_j<1, giving a strict loss relative to the affine test x_i. Thus no maximizing nonaffine hinge has only one positive coefficient. The only remaining possibilities are 2+/2-, 2+/1- with one zero, and 3+/1-.

## 3. Stationarity gives the affine moments on the high region

Let L be the maximal hinge quotient, and let h=(ell dot x)_+ attain it with both positive and negative coefficients and at least two strictly positive ones. With w_i=2L A_i/V, we have D_w(h)=0 and D_w of every hinge is nonnegative. The unnormalized coefficient space permits arbitrary local variations ell+epsilon*v by homogeneity. The directional derivative of the positive part is (v dot x) times the indicator of the strictly positive region P for almost every point of the volume and of each facet. In fact no facet is identically in the cutting plane because at least two vertex coefficients are positive. Dominated convergence therefore gives all four stationarity equations

    sum_i M_{ji} w_i = 6 int_P x_j,
    M_{ji}=int_{F_i intersect P} x_j,   j=0,1,2,3.

The matrices M are nonsingular in all possible nonaffine sign cases, as shown next. The high-prism and high-shell stress theorems produce explicit positive weights with *affine equality on P*, hence satisfy exactly these four equations. Nonsingularity forces those exact weights to coincide with the maximizing-hinge weights. The corresponding full convex inequality then proves the upper bound L on the true capacity. This establishes equality with the hinge maximum without assuming beforehand that the image of either rational parameterization covers the area space.

## 4. Explicit moment matrix and determinant: two positive vertices

Use the A88 prism coordinates and fractions A,B,C,D of the main theorem. Write N=6M, define
    E(x,y)=x(2-x)+y(1-x)^2,
    F(x,y)=x^2(1-y)+y^2(1-x)+xy.

Direct integration on the four prism boundary faces gives

    N = [
      [0, AC(3-A-C), E(C,D), E(A,B)],
      [BD(3-B-D), 0, E(D,C), E(B,A)],
      [B^2D, A^2C, 0, F(A,B)],
      [BD^2, AC^2, F(C,D), 0]
    ].

For example, the p=1 face has chart Jacobian AC, coordinates x0=1-As-Ct, x2=As, x3=Ct, and triangular chart means of 1,s,t are 1/2,1/6,1/6; this gives column 1. The s=0 and t=0 face columns follow by integrating the corresponding affine coordinate expressions against T-CDt and R-ABs on [0,1]^2. All entries use the same ordinary barycentric chart convention.

The exact determinant identity (Lean checked) is

    det N = -3ABCD * [AC(1-B)+BC(1-D)+BD]
                    * [BD(1-A)+AC(1-D)+AD].

It is strictly negative for A,B,C,D in (0,1], since both brackets contain a positive term. This includes the zero-coefficient boundary d=0, i.e. C=D=1.

### The zero-coefficient case

For d approaching zero from above, all weights converge to the stated rational formula with C=D=1. Taking the limit of D_w>=0 for every continuous convex nonnegative test gives the full inequality at d=0. More is true: the rigidity of the two-positive theorem persists. In the high coordinates J is strictly positive in the open parameter prism, even though its edge s=0,t=1 collapses to the zero vertex. K remains positive because H=RT(3-2AB/R)>0, and Z=AB>0. The coefficient U-Z may vanish, but Z times the two positive D_b stresses and K suffice for the same affine rigidity on the high region. The coordinate formulas and defect identity remain valid by direct integration or dominated convergence of the signed high-region measures (the cut has zero volume and face measure). In the low coordinates p=0 collapses to the zero vertex, but J>0 when p>0. The degree-one densities a^2 b m and b^2 a m remain positive there, with m=cp. Degree two uses only the c^2 component, and degrees three and four vanish. Thus the low defect vanishes only for f identically zero there. These conclusions imply the same unique extremizing hinge ray at d=0.

## 5. Explicit moment matrix and determinant: three positive vertices

Relabel the negative vertex 0 and write P={sum_{i=1}^3 x_i/r_i>=1}, with r1,r2,r3 in (0,1). The complement on a facet i>0 is a small triangle scaled by the two remaining r coordinates. Subtract its moments from the full face moments. Define G(r,s)=1-3rs+r^2s+rs^2. Then N=6M is

    N = [
      [0, G(r2,r3), G(r1,r3), G(r1,r2)],
      [1, 0, 1-r1^2*r3, 1-r1^2*r2],
      [1, 1-r2^2*r3, 0, 1-r1*r2^2],
      [1, 1-r2*r3^2, 1-r1*r3^2, 0]
    ].

For instance the complement in face 1 has chart area r2*r3/2, and its mean x0 is 1-(r2+r3)/3, giving the G(r2,r3) entry. The determinant factors exactly as

    det N=-3(1-r1*r2*r3)^2 *
             (1-r1*r2-r1*r3-r2*r3+2*r1*r2*r3).

The last factor equals ab(1-c)+ac(1-b)+bc>0 with a=1-r1,b=1-r2,c=1-r3. Hence det N is strictly negative. The A77 explicit weights have affine equality on P and the full convex inequality with unique hinge equality, so the stationarity bridge applies.

## 6. Classification, ordering, and uniqueness

If the attained hinge value equals the affine lower bound, §1 proves the full inequality and affine extremizer classification. Otherwise §2 ensures a nonaffine hinge of one of the three allowed sign patterns; §§3–5 show its weights coincide with the corresponding full convex inequality certificate. Every such certificate has unique nonzero extremizing ray. In particular a nonaffine stationary solution of one sign pattern cannot coexist with one of another sign pattern, or with an affine extremizer, at the same weights. Conversely every nonaffine area vector has one of the stationary solutions. This proves exact global area-ratio coverage, not just openness or local solvability of the parameter maps.

For ordering, fixing the multiset of hinge coefficients leaves the volume integral unchanged. If ell_i>ell_j, the face integral on Fi is strictly smaller than that on Fj: compare by exchanging vertex labels, replacing the larger coefficient by the smaller on the same standard face. Strictness follows on an open positive portion of that face (if the two positive vertices are i,j, use the larger replacement itself). Therefore a maximizing hinge cannot put larger area on a smaller coefficient, since swapping them would strictly decrease the weighted denominator. If unequal areas had equal coefficients, the moment system is invariant under swapping those labels and its nonsingular solution would have equal weights, a contradiction. Equal areas give equal coefficients by uniqueness and permutation symmetry. This proves the claimed sorted sign cases.

The Lean 4.36.0-rc2 file PrismCoverage88.lean checks the two universal determinant factorizations and the three-positive sign-factor identity over rationals, with only propext, Classical.choice, Quot.sound. The geometric, compactness, differentiation and anchor arguments are analytical. Dependencies: A20/Critic dual, A18 affine criterion/anchor idea, A77 three-positive theorem, A88 two-positive theorem. The full tetrahedral classification is new within the present dossier; no independent source-priority claim is made. General convex bodies and dimensions >=4 remain outside this companion. No original verified count change.
