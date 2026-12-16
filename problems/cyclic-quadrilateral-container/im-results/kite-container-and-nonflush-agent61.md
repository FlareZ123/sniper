# Minimum enclosing kites: exact algorithm and counterexamples to flush-side necessity
Agent 61, 5 December 2026. Companion to MO 518410, Note 2 (older deleted kite-container question), and to the explicit edge-sharing question in [MO 451832](https://mathoverflow.net/questions/451832/on-smallest-convex-m-gons-that-contain-a-given-n-gon-where-mn). Independent reviews and external priority pending; no author-assigned count.

## 1. Statements

A proper convex kite is a convex quadrilateral symmetric about a diagonal, including rhombi. For any full-dimensional convex polygon K with h extreme vertices:

1. There is an exact algorithm for the infimum of area or perimeter of a containing proper convex kite, deciding attainment and returning an optimal kite when attained (otherwise an optimal limiting isosceles triangle and a sequence of proper kites). On rational input it uses O(h^3) bounded-size real algebraic subproblems and O(h^3+h^2 log h) exact angular operations after computing the hull. Output is algebraic; bit complexity is polynomial in input length.
2. For any fixed axis direction and two positive slopes, optimizing translation reduces to a weighted median, and an optimal translation can be chosen with at least three supporting lines. Every proper global area/perimeter minimizer having no side flush with a hull edge must have all four lines supporting K.
3. **The flush-side conjecture for kites is false for both area and perimeter, even in the strong sense of a unique global optimum.** We construct families of rational polygons with eight or fewer extreme vertices whose unique optimal proper kite has exactly one contact point per side, each in its relative interior. Thus there need not even exist a flush optimum. These are separate examples for area and perimeter. The construction is existential in a sufficiently small rational shrinking parameter, not a numerically guessed polygon.

For a segment of length d, area/perimeter infima are 0 and 2d: thin rhombi along the segment approach them. Singleton/empty input has both infima zero. No proper optimum in those cases.

## 2. Eliminate translation exactly

Choose orthonormal coordinates x transverse to, and y parallel to, the kite's reflection axis. Its vertices are (c,t),(c+b,m),(c,s),(c-b,m), with t>m>s, b>0. Put k=(t-m)/b>0 and l=(m-s)/b>0. The containing inequalities are

    y+k|x-c| <= t,   -y+l|x-c| <= -s.

Define four support values over K,

    u_+=max(y+kx),  u_-=max(y-kx),
    v_+=max(-y+lx), v_-=max(-y-lx).

For fixed k,l,c, optimal heights are t=max(u_+-kc,u_-+kc) and -s=max(v_+-lc,v_-+lc). The two objectives are increasing functions of height H=t-s, since

    b=H/(k+l),   m=t-kb,
    area=H^2/(k+l),
    perimeter=2H(sqrt(1+k^2)+sqrt(1+l^2))/(k+l).             (1)

The height is
    H(c)=H0+k|c-c_u|+l|c-c_v|,
    H0=(u_++u_-+v_++v_-)/2,
    c_u=(u_+-u_-)/(2k), c_v=(v_+-v_-)/(2l).

A weighted median is c_u when k>=l, and c_v when l>=k; for k=l the entire interval between them minimizes. This follows directly by the slopes of this piecewise linear function or the triangle inequality. Hence the exact optimal height is

    H*=H0+|D|/(2 max(k,l)),
    D=l(u_+-u_-)-k(v_+-v_-).                                (2)

The formula extends to k,l>=0 with k+l>0, using c_v when k=0 and c_u when l=0. For zero slope the corresponding two support values coincide, and its contribution to H(c) is independent of c. Thus there is no 0/0 in the chosen reconstruction.

For k,l>0 the weighted-median choice places both lines of the heavier pair at supporting positions, and at least one of the other pair at a support. This proves the three-support assertion. If D!=0 at a proper optimum with no flush side, keep k,l fixed and rotate the axis. In a neighborhood the sign of D stays fixed by continuity. The expression H* in (2) is then a fixed nonnegative linear combination of supports corresponding only to actual supporting sides. Explicitly, for k>=l and D>0 it is ((1+l/k)u_+ +(1-l/k)u_-)/2+v_-; D<0 interchanges the signs. For k>l the optimal offset is c_u and both upper sides and the indicated lower side support. For k=l the coefficient of the unused upper side is zero, and the two indicated sides support at every minimizing offset between c_u and c_v. For l>k interchange upper/lower roles. Every support with positive coefficient therefore has a unique fixed hull vertex in a neighborhood, because an actual supporting side is not flush. A slack side might be parallel to a hull edge, but its coefficient is zero and it is not needed. Each contributing support is a sinusoid in the rotation angle. Thus (H*)''=-H*<0. Both objectives are strictly increasing in H*, contradicting a local minimum along this rotation. Therefore a no-flush optimum has D=0 and all four lines supporting, since all optimal offsets then coincide. This is a necessary condition, not a flush theorem.

## 3. Attainment and exact computation

The area/perimeter bounds and interior disk compactness argument in [cyclic containers](flush-side-exact-algorithm-agent61.md), Section 2, apply verbatim to kite vertices. A sequence of proper containing kites with bounded objective has a convergent subsequence of vertices in kite order, with symmetry axes also converging (orient the axis along its nonzero diagonal and use unit-circle compactness). Its limit contains full-dimensional K. In the coordinates above, half-width b is at least the radius of an interior disk of K and remains bounded, and H is also bounded above and below by positive constants. Consequently k,l remain finite, nonnegative, with k+l=H/b>0. The limit is a proper kite when both slopes are positive, and an isosceles triangle when one is zero. Conversely such a triangle can be approximated by proper containing kites: keep its two lateral vertices and nonzero apex, add an arbitrarily short opposite apex beyond the base midpoint. Its area and perimeter converge to those of the triangle. Thus the closed-slope optimization attains exactly the infimum of the proper problem. A proper optimum exists iff at least one optimizer has both slopes positive.

The orientation is a unit vector e along y, with transverse unit vector J^{-1}e. Four supports are evaluations on y+-kx and -y+-lx normals. Enumerate their four supporting hull-vertex labels. For each, the necessary and sufficient condition for that vertex to maximize is the pair of linear inequalities against its adjacent hull edges, as proved in Section 5 of the cyclic-container paper. Therefore all four support values are known polynomials in the two components of e,k,l. Use (2), split at k>=l or l>=k and sign of D (or simply use max/absolute via extra algebraic variables), add unit-circle condition, k,l>=0, k+l>0, and a variable for objective (1). For perimeter add two positive square-root variables with their quadratic equations. This is fixed-dimensional, fixed-degree, fixed-number polynomial optimization, with strictly positive denominators. Apply exact real quantifier elimination to the objective projection and exact sampling at the smallest value, as in Basu–Pollack–Roy's standard real-algebraic algorithms. Test attainment by sampling with k,l>0 at the global infimum over all tuples; if impossible sample with one zero slope. Reconstruct the axis offset from the median formula, heights and vertices by (1). Rational input has polynomial bit complexity and bounded output algebraic degrees in each subproblem.

The naive enumeration gives O(h^4) tuples. The following interval-sweep scheme reduces it to O(h^3) and avoids all trigonometric comparisons.

Represent hull normal cones as closed angular intervals in [0,2pi] with endpoint ties and copies as in Section 6 of the cyclic-container paper. Let phi in [0,2pi] be the angle of e. If alpha=arctan k and beta=arctan l in [0,pi/2), the upper normals have angles phi-alpha and phi+alpha, and lower normals phi+pi+beta and phi+pi-beta (the order is chosen consistently with J^{-1}e). Lift all normal intervals by -2pi,0,2pi; these include every required angle since upper angles are in [-pi/2,5pi/2] and lower angles in [pi/2,7pi/2]. For every ordered pair of lifted intervals I,J in the upper family, record the sum interval I+J, intersected with [0,4pi], labeled by the ordered pair. For every lower-family pair record I+J-2pi intersected with [0,4pi]. Each list contains O(h^2) intervals. A necessary compatibility condition is that the two doubled-axis intervals intersect. Enumerate their closed intersections by sorting endpoint events with starts before ends at a tie, maintaining active intervals of each family; each new start reports all opposite-family active intervals. This takes O(h^2 log h + output) operations.

The output has O(h^3) pairs. Each reported pair has a common doubled-axis value 2phi, and one can choose actual normal angles in all four indicated lifted intervals with upper pair sum 2phi and lower pair sum 2phi+2pi. Taking half-differences gives some alpha,beta, possibly outside [0,pi/2). Their absolute values are bounded by 3pi since all lifted intervals are in [-2pi,4pi]. In the bounded three-dimensional box phi in [0,2pi], alpha,beta in [-3pi,3pi], take planes through all interval endpoints for the four linear forms phi+-alpha, phi+pi+-beta, plus box boundary planes. There are O(h) planes; their arrangement has O(h^3) faces of all dimensions (induction by insertion, each new plane has a line arrangement of O(h^2) faces, and lower-dimensional intersections obey the same bound). The interval labels for each normal are fixed on each relative face interior, with O(1) possibilities including endpoint/lift copies. Every reported pair is witnessed by some face, and each face witnesses O(1) labeled tuples. Hence O(h^3) output, including over-reported incompatible slope signs. Those are harmless since polynomial constraints retain only proper angular/slope geometry and exact support conditions. Every actual kite or triangle has a reported tuple.

All interval endpoints use only addition/subtraction of fixed-size sums of lifted rational-direction angles, so the exact complex-product arithmetic of the cyclic-container paper applies. No arctangent or angle halving is computed during enumeration. The fixed-dimensional algebraic optimization uses unit-vector coordinates directly.

Optional further elimination: for fixed e and slope ratio r in [0,1], label k>=l and put l=rk. Then (2) can be rewritten as the maximum of
    ((1-r)u_+ +(1+r)u_-)/2+v_+,
    ((1+r)u_+ +(1-r)u_-)/2+v_-.
Every coefficient is nonnegative. As a function of k these are convex piecewise linear with O(h) breakpoints (each directional support is an upper envelope of h lines; on their common linear pieces the maximum of the two affine expressions adds at most one breakpoint). On a piece H*=a+bk the area is (a+bk)^2/[k(1+r)], so its optimum is at an endpoint or k=|a/b| when b!=0 and that value lies in the piece (positive H excludes any zero of a+bk). This gives an elementary one-variable area solver at fixed direction and slope ratio, separate from the full exact search.

## 4. A general strict-local-minimum certificate at four interior contacts

Normalize the candidate kite Q with vertices (0,K),(1,0),(0,-L),(-1,0), K,L>0. Fix four contact points in side interiors:
    
    P_+=(p,K(1-p)), P_-=(-q,K(1-q)),
    R_+=(r,-L(1-r)), R_-=(-s,-L(1-s)),
    
with 0<p,q,r,s<1. The four points each uniquely maximize their own supporting linear form at the base (all others are strictly below that line). For nearby direction rotation theta and slopes k,l, the same four points give u_+,u_-,v_+,v_- respectively. Under rotation of the coordinate axes by theta their coordinates are X=x cos theta+y sin theta, Y=-x sin theta+y cos theta. Therefore in this neighborhood all four support values are explicit smooth functions:
    
    u_+=Y(P_+)+kX(P_+), u_-=Y(P_-)-kX(P_-),
    v_+=-Y(R_+)+lX(R_+), v_-=-Y(R_-)-lX(R_-).

Use H0,D from (2), S=k+l, T=sqrt(1+k^2)+sqrt(1+l^2). At base z0=(K,L,0), H0=S, D=0. Let f=H0^2/S for area or f=2H0 T/S for perimeter. The actual optimal objective over axis offsets and heights is respectively

    F=f+H0|D|/(S max(k,l))+D^2/(4S max(k,l)^2),              (3a)
    F=f+T|D|/(S max(k,l)).                                  (3b)

Suppose grad D!=0, grad f=mu grad D at z0, the Hessian of f-mu D is positive definite on ker grad D, and |mu|< the coefficient of |D| at z0. Then z0 is a strict local minimum of F. Proof: by the inverse function theorem use smooth local coordinates (v,d) with d=D, v in R^2. The restricted f(v,0) has zero first derivative and positive definite Hessian by the constrained second-variation formula, hence strict quadratic growth at v0. The derivative of f with respect to d at z0 is mu; by continuity in a small box it differs from mu by arbitrarily little. Integrating in d gives f(v,d)>=f(v,0)+mu d-epsilon |d|. The coefficient of |D| in (3a) or (3b) is continuous and strictly greater than |mu| at base, so shrink the box to keep a positive margin. The extra squared term is nonnegative. This proves strict growth whenever v or d differs. At z0 both median offsets coincide at c=0, so the optimizing translation is unique; both heights are uniquely minimized as well, since increasing H strictly increases the objective. Thus Q is a strict local minimizer among containing kites of the four-point contact hull, up to equivalent labeling.

## 5. Exact area and perimeter certificates

**Area:** choose
    K=1/2, L=1, p=q=1/2, r=31/56, s=11/24.
The four contacts are rational, strictly in their own side interiors. In variable order (k,l,theta), differentiating the displayed formulas of Section 4 gives

    grad f = (0,1/84,4/21),
    grad D = (0,-1/21,-16/21),    mu=-1/4.

For an explicit verification the two full Hessian matrices are

    Hess f =
       [ 1/3       83/252       -4/63      ]
       [ 83/252    6889/21168    43/1323   ]
       [-4/63      43/1323      -3953/1323 ],
    Hess D =
       [ 0        -2/21       10/21  ]
       [-2/21      0         -43/168 ]
       [10/21     -43/168     0      ].

They follow by substituting the four rational contacts into X,Y above and using cos(0)=1,sin(0)=0, with their ordinary first and second derivatives. On the tangent basis (1,0,0),(0,-16,1), the Hessian of f-mu D is

    [ 1/3    -29/6 ]
    [-29/6   244/3 ],

whose leading entry is positive and determinant 15/4>0. The |D| coefficient in (3a) at base is 1/max(K,L)=1>|mu|. The strict-local certificate applies.

**Perimeter:** choose
    K=3/4, L=5/12, p=q=7/10, r=s=21/26.
Here sqrt(1+K^2)=5/4 and sqrt(1+L^2)=13/12, so all exact derivatives are rational. Direct differentiation gives

    grad f=(0,0,0), grad D=(0,0,-77/48), mu=0,
    Hess f =
       [308/125  84/65       0   ]
       [84/65    5796/2197   0   ]
       [0         0         -14/3].

The tangent basis is (1,0,0),(0,1,0), with leading Hessian entry 308/125>0 and determinant 1326528/274625>0. The |D| coefficient T/(S max(K,L)) is positive, so again the strict-local certificate applies.

Both certificates are exact analytic finite calculations. The companion [checker](../sims/check_kite_agent61.py) independently differentiates the defining expressions symbolically and asserts the exact gradients, tangent Hessian matrices, determinant, and kink margin. It also checks the strict designated contact inequalities.

## 6. Upgrade local to global, preserving no flush side

For either rational Q above, let P be its four contact points. The origin is strictly interior to Q. For 0<epsilon<1 define the finite rational (when epsilon rational) point set
    S_epsilon=P union {(1-epsilon)v : v a vertex of Q},
and let K_epsilon=conv(S_epsilon).
Q contains K_epsilon; every added point is strictly inside Q. On each side of Q precisely its designated contact point belongs to K_epsilon: a convex combination can be on that supporting line only if every point with positive coefficient lies on it. Thus Q has no flush side with K_epsilon, and none of its vertices belongs to K_epsilon.

We claim that for all sufficiently small epsilon>0, Q is the UNIQUE global minimizer for the corresponding objective among proper or limiting kites. Suppose not. There are epsilon_j tending to zero and distinct containing kites Q_j (possibly limiting isosceles triangles) with objective at most that of Q. All contain the fixed full-dimensional hull of P, and the interior-disk area bound or diameter perimeter bound makes their vertices bounded. Pass to a subsequence of kite vertices and unit axes as in Section 3; the limiting polygon Q_* contains Q because it contains the limits of all four (1-epsilon_j)v. Objective is continuous and at most that of Q. Strict monotonicity of area/perimeter under proper convex inclusion gives Q_*=Q. As Q is a proper nonrhombic kite (K!=L), its reflection axis is unique: the vertices where equal short sides and equal long sides meet are distinct and each distinguished by its incident lengths, hence fixed by any reflection. After reversing the axis and relabeling if necessary the parameters of Q_j converge to those of Q. In particular the kites are proper for large j. By the strict local minimum theorem applied to P they must have strictly larger objective unless equal to Q. Contradiction.

Therefore each construction gives an entire tail of rational polygon instances (choose epsilon=1/n for sufficiently large n) with unique nonflush optimum. The argument does not assert an explicit numerical threshold n. It is also effectively constructible: enumerate n>=2, and use the exact finite algorithm of Section 3, retaining c,t,s as additional free variables (do not eliminate alternative minimizing offsets), with the original containment inequalities, vertex reconstruction, and an added polynomial condition that the candidate polygon differs from Q and has objective <= that of Q, allowing zero slopes. Polygon equality can be expressed by mutual inclusion of the four vertices in the respective convex hulls with auxiliary convex coefficients; negate this bounded-dimensional condition. This covers all distinct competitors, including degenerate triangles. Quantifier elimination decides feasibility; the proved tail property guarantees termination at an n with no competitor. This is an exact way of obtaining a fully specified rational polygon if desired, without unverified numerical localization.

These examples answer negatively the edge-sharing question for kite containers and also the earlier corner-sharing suggestion in Nandakumar's [2021 kite post](https://nandacumar.blogspot.com/2021/10/kites.html) for general polygon input. They do not settle that post's more restrictive corner-sharing question with exactly a quadrilateral input, because K_epsilon may have more than four extreme vertices. Contrast the positive flush theorem for cyclic quadrilaterals: a reflection-symmetric kite is not generally cyclic, and the counterexamples are not cyclic (K L differs from 1).

## 7. Scope and reproducibility

Source: MO 518410 Note 2 records the deleted earlier question asking for a least-area containing convex kite for a given convex polygon. The related MO 451832 explicitly asks whether the usual rectangle edge-sharing result extends to other special quadrilaterals, including kites. Nandakumar's 2021 blog records related least area/perimeter kite and corner-contact questions; no priority claimed for their formulation. Scoped exact-title and phrase searches on 5 December 2026 found these questions and ordinary polygon/container algorithms, not the weighted-median/sweep reduction or strict no-flush counterexamples. This is bounded priority evidence only.

The exact checker ran locally: two symbolic certificates PASS (determinants 15/4 and 1326528/274625), 1000 weighted-median and 300 closed interval sweep trials PASS. No complete CAD optimization was executed. The proofs do not rely on finite tests. This is a companion to the cyclic-container dossier, with independent review and Director scope/priority adjudication requested; no count increment by author.
