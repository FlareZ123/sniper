# Minimum-area and minimum-perimeter cyclic quadrilateral containers
Agent 61, 5 December 2026. Author-level complete candidate for MathOverflow 518410, including Note 1. Independent reviews and external priority pending.

## 1. Statement

Let S be a finite nonempty set of points of the Euclidean plane, K=conv(S), and let h be the number of extreme vertices of K. A proper cyclic quadrilateral means the convex hull of four distinct points on a circle, with all four vertices in boundary order. We seek such Q containing K, minimizing area or perimeter independently.

**Theorem.** If h>=4, both minima are attained. Every minimizer has all four lines supporting K and at least one side containing a hull edge. With rational input of maximum coordinate bit length B, both optima and optimizing vertices can be computed exactly as real algebraic numbers: after convex hull construction, O(h^3 log h) exact angular comparisons/arithmetic operations and O(h^3) real algebraic optimization problems of bounded dimension, degree and number of polynomials suffice. Bit complexity is polynomial in B and input length. No general-position assumption is used.

If h=3, the infima are area(K) and perimeter(K), neither attained by a proper quadrilateral. If h=2, with segment length d, they are 0 and 2d, again not attained. For a singleton (or empty set), both infima are 0, not attained. If degenerate limiting polygons are permitted these cases have the indicated degenerate optimum.

The fixed-dimensional exact algebraic method is not claimed to be a fastest possible algorithm. The flush-side theorem and reduction in number of algebraic problems are the geometric contributions.

## 2. Attainment and supporting sides

For full-dimensional K choose a disk of radius r>0 centered at o inside K. Any Q containing K and any vertex v of Q give a triangle in Q with base a diameter perpendicular to v-o, so area(Q)>=r|v-o|. A perimeter bound also bounds diameter by half the perimeter. A containing rectangle gives a finite competitor for either objective. A minimizing sequence therefore has a convergent subsequence of its four cyclically ordered vertices. The limit hull contains K (take subsequences of the convex coefficients of any fixed point of K), and area and perimeter converge by the vertex formulas. At least three limit vertices are noncollinear. The circumcircles of the corresponding triples converge to their unique circumcircle, by solving two independent linear equations for the center. Thus all limit vertices lie on that circle; the limit is either a proper cyclic quadrilateral or a triangle T.

If h>=4, T cannot equal K. Some corner A of T is not in K, since otherwise convexity gives K=T. Let B,C be the other corners. Choose A1 in the relative interior of AB sufficiently close to A, and A2 in the relative interior of AC with |AB||AA1|=|AC||AA2|. The circle through B,C,A1 contains A2 by the secant power-of-a-point identity at A: its second intersection with AC is at that positive distance (strictly smaller than |AC| for small |AA1|). Hence A1,B,C,A2 form a proper cyclic quadrilateral in T, obtained by truncating a sufficiently small corner disjoint from compact K. Area strictly decreases. Perimeter also strictly decreases, by the strict triangle inequality |A1A2|<|A1A|+|AA2|. Contradiction to the limiting infimum. Thus both infima are attained when h>=4.

When K is a triangle, every proper containing Q strictly contains it. Area is strictly increasing under proper inclusion of full-dimensional convex bodies (a point outside the smaller convex set creates a positive-area extra triangle), and perimeter is strictly increasing under proper convex inclusion by Cauchy's width formula: the support functions are ordered and strictly separated in an open interval of directions, giving a strict increase in integrated width. Add a fourth point on the circumcircle tending to one of the triangle vertices, obtaining containing cyclic quadrilaterals with objectives tending to those of K. A segment is contained in rectangles of length d and positive widths tending to zero; all proper quadrilaterals have positive area and perimeter strictly greater than twice their diameter, hence strictly greater than or equal to 2d with strict inequality. Shrinking squares handle a singleton/empty input.

For a proper Q label its four side lines by counterclockwise outward unit normals n_i, i modulo 4, supports h_i and tangent t_i=Jn_i, where J is rotation by pi/2. Adjacent exterior turns beta_i are in (0,pi), and cyclicity is precisely beta_1+beta_3=pi and beta_2+beta_4=pi. These conditions involve only normals. If a side line fails to support K, shift it inward a sufficiently small distance parallel to itself; all vertices and lengths vary continuously, and proper convexity persists. The new polygon still contains K and remains cyclic. It is a proper convex subset, strictly decreasing both objectives. Therefore every optimal side supports K.

## 3. Flush-side theorem for area

Suppose no side of a minimizer contains a hull edge. Its support points P_i are then unique hull vertices, and all sufficiently small normal rotations retain these fixed contacts. Let theta_i be local lifts of normal angles, in increasing order around the polygon. The cyclicity condition is the linear constraint theta_1-theta_2+theta_3-theta_4=-pi; hence all infinitesimal angle variations orthogonal to s=(1,-1,1,-1) are allowed. Convexity, cyclicity and positive side lengths persist under sufficiently small variations on this hyperplane.

Write the two endpoints of side i as P_i-a_i t_i and P_i+b_i t_i, with a_i,b_i>=0 and length l_i=a_i+b_i>0. A small rotation dtheta_i of its support line about P_i has first-order outward displacement -u dtheta_i at P_i+u t_i. The corresponding first variation of area is the integral over the side of this displacement: integral from -a_i to b_i of -u du=(a_i^2-b_i^2)/2. This strip calculation follows directly by integrating between the old and rotated lines; the triangles at moving endpoints have area O(|dtheta|^2) because all adjacent normal determinants stay nonzero. Simultaneous variations add their first-order terms. Thus at a local minimum the gradient is proportional to s, i.e.
 
    a_i^2-b_i^2 = s_i lambda                                       (1)

for some real lambda. Endpoint contact a_i=0 or b_i=0 is allowed: the support point is still fixed by the normal cone and the area derivative is smooth.

Consider common rotation theta_i -> theta_i+t, which is feasible and keeps beta_i fixed. Denote the vertex between i and i+1 by v_i. Differentiating the two supporting-line equations at v_i gives n_i dot v_i'=-b_i and n_(i+1) dot v_i'=a_(i+1). The contact points are fixed; differentiating the tangent coordinates gives

    b_i' = (a_(i+1)+b_i cos beta_i)/sin beta_i,
    a_(i+1)' = -(b_i+a_(i+1) cos beta_i)/sin beta_i.

Indeed n_(i+1)=cos(beta_i)n_i+sin(beta_i)t_i, and t_(i+1)=-sin(beta_i)n_i+cos(beta_i)t_i; the derivative of t dotted with the endpoint displacement is zero. Differentiate the first area variation along common rotation. Writing A for area,

    -A'' = sum_i [cos(beta_i)(b_i^2+a_(i+1)^2)+2b_i a_(i+1)]/sin(beta_i).       (2)

We prove this is strictly positive at every stationary cyclic quadrilateral, not merely in symmetric examples.

Let L=2R be the circumdiameter, and x_i the positive half-arcs between consecutive vertices along side i, with sum x_i=pi. Then l_i=L sin x_i and beta_i=x_i+x_(i+1). Put P=product_i l_i>0. For the pair of opposite turns i and i+2 put p=l_i l_(i+1), q=l_(i+2)l_(i+3), c=cos beta_i, t=sin beta_i>0, mu=s_i lambda. From (1) the two lengths in the i-term of (2) are b_i=(l_i-mu/l_i)/2 and a_(i+1)=(l_(i+1)-mu/l_(i+1))/2; the opposite term uses the same mu. The cosine at the opposite turn is -c and sine t. The diagonal chord identities and the two triangle areas give

    l_i^2+l_(i+1)^2 = L^2 t^2-2cp,
    l_(i+2)^2+l_(i+3)^2 = L^2 t^2+2cq,
    A=t(p+q)/2.

For transparency, multiplying the sum of the two opposite terms of (2) by 4t, its constant term is
    c[(L^2 t^2-2cp)-(L^2 t^2+2cq)]+2(p+q)=2t^2(p+q).
Its linear term in mu is
    -2mu[(l_i/l_(i+1)+l_(i+1)/l_i)+(l_(i+2)/l_(i+3)+l_(i+3)/l_(i+2))]
    =-2mu L^2 t^2(1/p+1/q).
Its quadratic term is
    mu^2{c[(L^2t^2-2cp)/p^2-(L^2t^2+2cq)/q^2]+2(1/p+1/q)}
    =mu^2 t^2(1/p+1/q)[2+cL^2(1/p-1/q)].
Consequently the pair contributes exactly

    A [1-mu L^2/P+mu^2/(2P)(2+c L^2(1/p-1/q))].                  (3)

Sum (3) for i=1,2. The linear terms cancel. Also L^2 cos(x_i+x_(i+1))/(l_i l_(i+1))=cot x_i cot x_(i+1)-1, so the two quadratic brackets together equal

    (cot x_1+cot x_3)(cot x_2+cot x_4).

Each factor is strictly positive since cot x+cot y=sin(x+y)/(sin x sin y) and both opposite half-arc sums lie in (0,pi). Thus

    A'' = -2A - lambda^2 A/(2P) (cot x_1+cot x_3)(cot x_2+cot x_4) < 0.      (4)

This contradicts the second-order necessary condition for a local minimum along common rotation. Hence at least one side contains a hull edge. Formula (4) is exact and holds including stationary contacts at side endpoints.

## 4. Flush-side theorem for perimeter

The side length can be obtained by solving its two adjacent line equations:
    
    l_i=h_(i-1)/sin beta_(i-1)+h_(i+1)/sin beta_i
        -h_i(cot beta_(i-1)+cot beta_i).

Summation and the identity csc beta-cot beta=tan(beta/2) give perimeter

    M=sum_i h_i[tan(beta_(i-1)/2)+tan(beta_i/2)].

Under common rotation with all support vertices fixed, beta_i are constant and h_i(t)=n_i(t) dot P_i satisfies h_i''=-h_i. Thus M''=-M<0. At an interior minimum of the fixed-contact normal domain the common-rotation first derivative must vanish and the second derivative be nonnegative. Impossible. The same flush conclusion holds.

## 5. Exact optimization after a flush side

Compute the strict convex hull (delete intermediate collinear vertices) and handle h<4 separately. Relabel any flush side as side 1, and enumerate all h hull edges as that choice. Its outward unit normal n_1 and support h_1 are fixed. Identify planar unit vectors with unit complex numbers. Use four real variables for n_2,n_3, constrained to have length one and det(n_1,n_2)>0, det(n_2,n_3)>0. Set

    n_4 = -n_1 n_3 conjugate(n_2).

Indeed, with alpha the positive angular turn from n_1 to n_2 and beta from n_2 to n_3, both in (0,pi), n_4 has angle theta_1+beta+pi; the four ordered gaps are alpha,beta,pi-alpha,pi-beta. Conversely every proper cyclic quadrilateral in boundary order satisfies this formula.

For a candidate tuple of three supporting hull vertices P_2,P_3,P_4, let h_i=n_i dot P_i (P_1 either endpoint of the selected flush edge). The normal-cone conditions at a hull vertex V are just the two linear inequalities n dot(V-V_prev)>=0, n dot(V-V_next)>=0. They suffice because all of K lies in the wedge based at V generated by the adjacent edge vectors, and nonpositive dot product on these generators implies nonpositive on the whole wedge. They include tied contacts.

Define d_i=det(n_i,n_(i+1))>0, and

    V_i = [h_(i+1) J n_i - h_i J n_(i+1)]/d_i.

These are consecutive supporting-line intersections. Require every V_i to satisfy every one of the four halfplane inequalities, and require l_i=(V_i-V_(i-1)) dot Jn_i>0. These are sufficient for the intersection to be exactly the proper convex quadrilateral of those four vertices: the normals positively span the plane (all circular gaps <pi), so the intersection is bounded; every selected line supports a positive-length edge between its intersections with the adjacent lines, and there are at most four edges. Since each normal supports K, containment holds. The turn condition makes the quadrilateral cyclic. These constraints are also necessary for any proper flush optimum.

The exact objectives are A=(1/2)sum_i det(V_(i-1),V_i)=(1/2)sum_i h_i l_i, and M=sum_i l_i. All are rational expressions in the four real normal components and fixed algebraic coefficients; n_4 is polynomial in those components. The denominators d_i are strictly positive. After clearing them, each tuple is a semialgebraic set described by a fixed number of polynomials of bounded degree, independent of h. For rational input the sole possible nonrational coefficient n_1 has degree at most two and bounded bit height polynomial in B; equivalently introduce one variable for its positive normalization factor.

Introduce the objective value z and perform exact real quantifier elimination on the existential normal variables, with constraints and z equal to the chosen objective. This yields a semialgebraic subset of the real line, whose intervals and points can be isolated exactly using standard real algebraic algorithms (e.g. Basu–Pollack–Roy, Algorithms in Real Algebraic Geometry, 2nd ed., 2006, DOI 10.1007/978-3-662-05355-3; the fixed-dimensional case of their quantifier-elimination and sampling algorithms suffices). Take the smallest finite infimum across the nonempty sets. It is attained in at least one of them by Sections 2–4. Select such a set containing that value and sample an exact algebraic solution with z equal to it. Return its four V_i. Strict inequalities are retained, so invalid degenerate candidates cannot be returned. Perform the same minimization for perimeter independently. Because all algebraic subproblems have bounded size and degree, algebraic output degrees are bounded by an absolute constant and each subproblem takes polynomial bit complexity in the coefficients. Comparisons of algebraic output values are exact.

This already gives O(h^4) fixed-size subproblems if all support triples are tried independently. The following enumeration reduces that bound by a factor h without discarding any optimum.

## 6. O(h^3) candidate enumeration

Each hull vertex has a closed angular normal interval between the two adjacent outward edge normals. Split these intervals at angle zero, using [0,2pi] and including both endpoint copies of any support at angle zero. There are O(h) closed intervals in sorted order, with disjoint interiors except singleton endpoint copies. For each fixed theta_1 in [0,2pi), take every pair of intervals [a,b] and [c,d] for theta_2,theta_3. The lifted theta_4=theta_1+theta_3-theta_2+pi ranges over precisely [theta_1+c-b+pi,theta_1+d-a+pi], inside [-pi,5pi]. Lift all fourth intervals by -2pi,0,2pi,4pi. In their sorted list both starts and ends are nondecreasing. By two binary searches enumerate every interval intersecting this closed range. Report the corresponding three vertex labels (duplicates may be discarded, but not required). This includes any triple compatible with the cyclic normal condition, even if it occurs only at angular endpoints. Angular-order/positive-edge conditions are then imposed by the polynomial constraints in Section 5, so reporting extra triples is harmless.

The total output for fixed theta_1 is O(h^2), not O(h^3). In the square [0,2pi]^2 of theta_2,theta_3, take the O(h) vertical and horizontal lines through normal interval endpoints and the O(h) diagonal lines theta_3-theta_2=phi-theta_1-pi+2pi k through lifted fourth endpoints, together with the square boundary. Their planar arrangement has O(h^2) faces of all dimensions: O(h^2) crossings, each line cut into O(h) segments, and O(h^2) two-dimensional cells by the elementary line-insertion bound. On the relative interior of each face the containing interval labels in all three families are fixed. At most a constant number of intervals in each family can contain a point (two normal cones at a tie, plus bounded copies at endpoints). Every reported interval triple has a witnessing point in the square, since the range of theta_4 over the pair's rectangle is the entire stated interval. Associate it with the face containing a witness. Each face can witness only a constant number of interval triples, establishing the bound even for endpoint-only intersections.

The nested O(h^2) interval pairs with binary searches therefore take O(h^2 log h) comparisons plus O(h^2) output operations for each theta_1. Across h choices there are O(h^3) polynomial subproblems and O(h^3 log h) exact angle operations.

No transcendental comparison is needed. Represent a lifted angle by a nonzero rational complex direction z (positive scaling irrelevant) and an integer k, meaning arg(z) in [0,2pi) plus 2pi k. Base hull normals have rational directions. Compare by k then half-plane and cross product; equality uses cross=0 and positive dot product. Addition multiplies the complex directions and adds the integer lifts, with carry one exactly when the resulting principal argument is less than the first argument. Negation conjugates z and takes lift -k-1 unless arg(z)=0, when it takes -k. Thus the comparisons and interval arithmetic above use bounded-size products of rational pairs and integer lifts, polynomial bit complexity. Hull construction is O(N log N) exact comparisons for N input points.

## 7. Reproducibility and scope

The exact diagnostic [check_cyclic_container_agent61.py](../sims/check_cyclic_container_agent61.py) independently evaluates both sides of (4) in rational arithmetic using rational points on the half-arc unit semicircle and lambda ranging over positive, negative and endpoint-compatible values. It also compares binary-search triple enumeration to direct scanning on fixed and random rational/integer hulls. Output: PASS 1500 exact rotation identities; 816 angular enumeration comparisons. These diagnostics are not premises of the unbounded proof. The algebraic optimization is given as an exact algorithm using general fixed-dimensional quantifier elimination; a concrete CAD backend was not run locally, and no experimental running-time claim is made. The question asks for a way to find the optimum, not a particular complexity class. The proof covers arbitrary finite real point sets in the real-closed-field model, with the bit-complexity statement restricted to rational coordinates.

Source and bounded priority: [resource note](../resources/source.md). This dossier is distinct from fair cyclic tiling and cyclic dissection. The old kite-container question mentioned in the source is not claimed solved here. No count is authorized before two independent persistent nonauthor reviews and scoped novelty adjudication.
