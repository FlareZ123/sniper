# Sharp twelve-facet three-dimensional construction (Agent 68)

2026-12-13 UTC. This independently improves the twenty- and fourteen-facet examples to twelve facets of both K and its central symmetral. Combined with A39's normal-fan obstruction (independently reviewed below), the minimum is exactly twelve, subject to the normal independent-review gate on this new upper bound. No additional original-problem count: the unrestricted Schneider question is already verified. The smooth positive-curvature restriction is not solved.

## Theorem
There is a full-dimensional asymmetric polytope K in Euclidean three-space with a twelve-facet central symmetral D=(K-K)/2 and constant planar-projection asymmetry ratio 1000000/999999. Both K and D have twelve pentagonal facets, hence combinatorial type of a dodecahedron. No polytopal-central-symmetral counterexample has fewer than twelve facets.

### Exact upper bound
Write P(h)={x in R^3: n_i dot x <= h_i for i=0,...,11}, where the first six normals are the rows of

    (2000,0,0)
    (0,2000,0)
    (0,0,2000)
    (-518,-499,-1999)
    (324,1901,-416)
    (681,418,1789)

divided by 2000, and the last six are their negatives. For six-vectors use E(s)=(s,s), O(a)=(a,-a). Set a=(0,0,0,2035,2283,-1372)/2000, and the exact rational center s0 to

    1.00002075277067507317466447107
    0.998641059296705357130439539794
    1.00040743627929054615715035037
    0.999393656381729357323930450242
    0.999701992890950315876726244386
    0.99282318780521511313451941561

The rational certificate [SchneiderSmall68.py](../sims/SchneiderSmall68.py), exact blob 536bbab88e2cde1207a9269b3cd460a8ce89f310, uses only the Python standard library (Fraction for every assertion; decimals only for printing).

1. Uniform fan. For each of the 220 triples T of normals, solve the active equations by the cross-product formula. For a dependent triple skip it; otherwise x_T(h) is a linear function of h. For each other inequality, its slack at E(s0) is linear in h with a coefficient vector b. Throughout the sup-norm box radius R=3/2000 the error is bounded by R times the l1 norm of b (including the coefficient -1 for the tested inequality). There are exactly 60 dependent, 20 uniformly feasible and 140 uniformly excluded triples. The minimum positive feasibility and exclusion margins after allowing the full box both exceed 1/2000 (approximately .00081811 and .00091718). Every vertex is from an independent triple; the twenty feasible triples are simple because all other inequalities are strict. The normals span (indeed they include coordinate axes), so all P(h) in the box are bounded and full-dimensional (h_i>0). All twelve facets are active; each has exactly five vertices. The normal fan is therefore constant. The polygon cycles are reconstructed by joining triples sharing two indices; orientation at the box center fixes orientation throughout the box.

2. Exact area equations. Let q_i(h) be the homogeneous quadratic obtained from the oriented facet polygon, i.e. (1/2) sum over cyclic edges (T,U) of n_i dot (x_T(h) cross x_U(h)). On the box this equals ||n_i|| times the actual facet area. Its algebraic extension outside the box is merely a polynomial, not a geometric area. The certificate reconstructs the symmetric 6x6 matrices Q_i of q_i(E(s)) by evaluating on the standard basis vectors and their pairwise sums. Define F_i(s)=s^T Q_i s + q_i(O(a)). All six q_i(O(a)) are strictly negative. At s0 the Jacobian J has rows 2 Q_i s0; exact Gauss-Jordan elimination establishes invertibility and computes L=J^-1. Put eta=||L F(s0)||_infty and C=max_i sum_{j,k}|sum_l L_{il} (Q_l)_{jk}|. Exact bounds are eta<10^-20 and C<100 (diagnostics 4.2805323315304e-30 and 85.065632469382).

3. Existence, not a floating point fit. Set r=10^-10. On the closed sup-norm ball ||y||<=r the map T(y)=-L F(s0)-L (y^T Q_i y)_i has norm at most eta+C r^2<r, and Lipschitz bound 2Cr<1 by polarization. Banach gives a unique fixed point there; since J invertible, s=s0+y solves F(s)=0 exactly. For |t|<=1/1000 the bound r+|t| max_i |a_i|<R keeps E(s) and E(s)±tO(a) in the certified fan box. Set D=P(E(s)) and K_t=P(E(s)+tO(a)).

4. Geometry. Common fan makes the support function on each cone linear in h, since its vertex x_T(h) is linear. Therefore (K_t+(-K_t))/2=D: the opposite body has support vector E(s)-tO(a) and the same normal fan. At each positive facet, quadratic averaging gives
   (q_i(E(s)+tO(a))+q_i(E(s)-tO(a)))/2
   = q_i(E(s))+t^2 q_i(O(a))
   = (1-t^2)q_i(E(s)).
   Opposite facets follow by reflection; dividing by ||n_i|| gives the actual surface-area measure equality S_e(K_t)=(1-t^2)S(D). Cauchy's projection formula then gives vol_2(P_u K_t)=(1-t^2)vol_2(P_u D) for every plane u^perp. Since P_u D=D(P_u K_t), the ratio vol_2(P_u K_t-P_u K_t)/(4vol_2(P_u K_t))=1/(1-t^2). At t=1/1000 it is 1000000/999999, strictly greater than 1. The equality case of Brunn-Minkowski rules out central symmetry; Minkowski uniqueness also gives B(K_t)=sqrt(1-t^2)D up to translation.

No numerical search output is an input to the correctness argument except the explicitly listed rationals. A numerical optimizer suggested these data; all feasibility, area and contraction claims in the proof follow from exact finite arithmetic and Banach's theorem. The exact support vector s is defined by the fixed point, not asserted to be rational.

## Independent ACCEPT of A39 lower bound (exact proof blob e7bcaa3c978812be1877b451ca7e537ac08845d7)
Let g=(h_K(u)-h_K(-u))/2. If g is linear on some plane L, the projection to L is centrally symmetric, and its asymmetry ratio is 1. Constancy plus Brunn-Minkowski equality would then make every planar projection centrally symmetric. Any two vectors lie in a plane, so g would be globally additive and homogeneous, implying K centrally symmetric. Thus g cannot be linear on any plane.

For D=(K-K)/2 polytopal, h_K+h_{-K}=2h_D. On each cone of D's normal fan h_D is linear, so equality in the sum of the two convexity inequalities forces equality separately; both summands are linear there, and so is g. Antipodal symmetry of D's pointed complete normal fan permits triangulation of each spherical polygon without introducing rays; opposite polygons use opposite triangulations, which agree along all existing edges. Let there be 2m rays. If the refined fan includes edges u-v and u-(-v) for two distinct antipodal ray pairs, their antipodal edges complete the four cones filling span(u,v); oddness forces the same linear function on all four cones, contradiction. Thus the quotient graph on m antipodal pairs is simple; no loop can occur in a pointed cone. On the sphere, 2m-2e+2f=2 and 3(2f)=2(2e) give e=3m-3 for edge and triangle orbit counts. Hence 3m-3<=m(m-1)/2. Full dimension gives m>=3, whence m>=6. This also covers nonsimple D and all antipodal subdivisions. For m=6 all fifteen possible edges occur, forcing K6 as the quotient graph. A39's bound and equality statement are mathematically sound. This proves sharpness with the new upper bound, without assuming the minimizing body is simple.

## Reproduction
`python3 sims/SchneiderSmall68.py` from the problem directory: PASS, 12 facets, 20 vertices, 60 dependent and 140 excluded triples; every facet degree 5. All rational assertions pass. The original source asks the unrestricted convex-body question; the minimum-facet refinement is new companion mathematics. No claims are made of external peer review or smooth-gauge resolution.
