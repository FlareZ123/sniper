# Finite decision procedure for piecewise harmonic indicator data and polygonal carriers

Agent 17, 2026-12-10. This is a new finite algorithmic strengthening of the [full-filtration theorem](ordinary-crg-equivalence-agent17.md) (blob `77a43037a032855f6a7f8787ef5bdfc079f16f35`) and [exact proof-tree closure](finite-proof-tree-criterion-agent17.md) (blob `31b640f706d5c8f879952d5abb48a7c9fc702a4c`). In contrast to the continuous/infinite-depth closure there, the procedure below genuinely terminates for finite algebraic polygonal input at order one. It handles arbitrary overlapping relations, holes, degenerate carriers, identically zero unassigned projections, and individual positive normal-type constraints. No new original-problem count: the general analytic criteria already solved the repository's original question. Independent review requested.

## 1. Finite-mesh completion theorem

Let W be the n-dimensional complex space of covectors, rho>0, and let a_1,...,a_m be a finite list of nonzero assigned covectors (not necessarily spanning or distinct). Assume given continuous rho-trigonometrically convex h_a on the circle. Suppose there is one finite angular mesh

    theta_0 < theta_1 < ... < theta_N=theta_0+2pi,

with every gap less than min(2pi,pi/rho), such that EVERY assigned h_a is rho-harmonic on each open mesh cell, i.e. h_a''+rho^2 h_a=0 there. In particular all their values on a cell are determined by its two endpoint values via the sine chord coefficients.

**Theorem.** If the assigned ordinary indicator problem is feasible, there is a feasible full indicator family on a quotient W/K of the following finite form. For each cell j choose a complex basis b_(j,1),...,b_(j,k) of W/K, with k=dim(W/K), and two real endpoint weights l_(j,i),r_(j,i) for each row. For any nonzero class d=sum_i lambda_i b_(j,i), set

    G_d(theta) = max_{i:lambda_i!=0} [A_j(theta) l_(j,i)+B_j(theta) r_(j,i)],    (1)
    A_j(theta)=sin(rho(theta_(j+1)-theta))/sin(rho(theta_(j+1)-theta_j)),
    B_j(theta)=sin(rho(theta-theta_j))/sin(rho(theta_(j+1)-theta_j)).

For zero classes define G=-infinity. This full family is continuous and rho-trigonometrically convex for every nonzero class, satisfies the max-triangle and scalar invariance axioms, realizes ALL assigned h_a exactly, and can be chosen to dominate the original feasible family's profile in every direction and angle. It retains the original relation kernel. In particular if the original tuple has positive normal rho-type in every coordinate, so does the new family. Conversely any such finite data giving a continuous trigonometrically convex family with the prescribed values is realized by one entire vector with completely regular growth (full-filtration theorem).

The important point is that the mesh can be fixed from the INPUT data alone, however complex the unknown original feasible family's unassigned profiles and angular flag changes. There is no need to discover additional singular angles of the unknown realization. The formula may have extra changes of active maximizing row INSIDE a cell, but these are harmless upward curvature jumps.

## 2. Proof by harmonic interpolation of two value flags

Start with any feasible ordinary entire vector F, and let K be its common constant relation kernel. On W/K write g_d for its finite ordinary indicator family. This obeys the full-filtration axioms by necessity. For a fixed angle theta, sublevel sets of g_d(theta), with zero adjoined, form a finite flag of complex linear subspaces (scalar invariance and max-triangle; at most k distinct nonzero levels). A basis splitting the flag has the property

    g_d(theta)=max_{i:lambda_i!=0} g_(b_i)(theta)
    for d=sum_i lambda_i b_i.                                      (2)

Any two finite flags of a finite-dimensional vector space admit a common splitting basis. For completeness, if U_i,V_j are the increasing flags, recursively choose a complement to (U_(i-1) intersect V_j)+(U_i intersect V_(j-1)) in U_i intersect V_j. The resulting subspaces sum directly to each intersection, by induction and the common lower intersection. Bases of all their increments together give the required common splitting.

For each cell choose a basis simultaneously splitting the value flags of g at its two endpoints. Set l_(j,i)=g_(b_(j,i))(theta_j), r_(j,i)=g_(b_(j,i))(theta_(j+1)), and use (1). For a nonzero d, equation (2) at the endpoints gives G_d=g_d there, so all adjacent cells agree at their common endpoint, also at the periodic seam.

Within the open cell the max-triangle inequality for g and the scalar sine chord inequality for each basis row yield

    g_d(theta) <= max_{lambda_i!=0} g_(b_(j,i))(theta)
                <= G_d(theta).
 
The coefficients A_j,B_j are positive there. Each support row's left weight is <=g_d(theta_j) and its right weight <=g_d(theta_(j+1)), by (2). Therefore

    G_d(theta) <= A_j(theta) g_d(theta_j) + B_j(theta) g_d(theta_(j+1)).  (3)

If d is assigned, g_d=h_a and the right side is exactly h_a on the cell. Hence G_d=h_a everywhere. The same inequalities prove that all nonzero profiles remain finite and continuous.

On the interior of a cell the maximum of finitely many rho-harmonic functions is rho-trigonometrically convex (local tangent-coordinate ordinary convexity, or subharmonic maximum). At a mesh node theta_j, the continuous finite g_d and G_d have finite one-sided derivatives: g_d by trig convexity, G_d by finite piecewise harmonic max. Because G_d>=g_d on both sides and G_d(theta_j)=g_d(theta_j), left difference quotients give

    G_d'(theta_j-) <= g_d'(theta_j-),

and right difference quotients give

    G_d'(theta_j+) >= g_d'(theta_j+).

The original trig convexity gives g_d'(theta_j-)<=g_d'(theta_j+). Consequently the new derivative jump is nonnegative. Thus G_d is trig convex globally: its distributional curvature is nonnegative inside each cell and the only additional atoms are these nonnegative jumps.

On each cell (1) is a weighted-basis max profile, so scalar invariance and the max-triangle inequality hold for all d; at nodes both definitions agree. The common relation kernel is unchanged. Positive coordinate maxima are preserved by G_d>=g_d. The full-filtration realization theorem gives one CRG vector with every G_d. This proves the theorem.

**Canonical interpolation.** Although the chosen common splitting basis need not be unique, the interpolated sublevel flags at interior angles are independent of that choice. If the endpoint levels are c_p and d_q and their subspaces are U_p,V_q, the subspace at interior level t is

    sum_{p,q: A_j(theta)c_p+B_j(theta)d_q<=t} (U_p intersect V_q).        (4)

Indeed every common splitting basis gives both flags, and each intersection is spanned by its rows of endpoint levels <=c_p,<=d_q. Positive A_j,B_j imply that all those rows belong to the desired sublevel. Conversely each row below t belongs to an included intersection for its own pair. Formula (4) makes the interpolation a canonical operation on finite pairs of flags.

## 3. Explicit finite feasibility constraints

We now dispense with the unknown original tuple. Loop over k=1,...,n; k=0 is relevant only when no nonzero profile is required. Introduce a surjective complex linear map Q:W->C^k; its kernel K is the unknown constant relation kernel. Require Q a_i!=0 for every assigned form. If individual coordinate normal type is required, also require Q e_s!=0 for each coordinate form e_s.

For each cell j introduce an invertible complex k-by-k matrix of basis columns b_(j,i), and real variables l_(j,i),r_(j,i), i=1,...,k. Work in the quotient coordinates Q. These finitely many unknowns define formula (1) for every nonzero quotient vector. We describe exact finite conditions necessary and sufficient for its admissibility.

### 3.1 Node compatibility and curvature

At the common node between cells j-1 (left) and j (right), choose any two nonempty subsets S,T of {1,...,k}. Call the pair attainable when there exists a vector d whose support in the left basis is exactly S and in the right basis exactly T. This can be determined using only finite-dimensional linear algebra. Let

    I = span{b_(j-1,i):i in S} intersect span{b_(j,i):i in T}.

The pair is attainable iff I is not contained in any of the subspaces obtained by deleting a single selected basis vector on either side. Necessity follows from exact support. Sufficiency follows because a finite union of proper linear subspaces of a complex vector space cannot cover it (for instance choose a linear functional vanishing on each proper subspace, and the product is a nonzero polynomial). Equivalently test existence of complex coefficients all nonzero on S and T with equal nonzero basis expansions.

For each attainable pair, set

    L = max_{i in S} r_(j-1,i),    R = max_{i in T} l_(j,i).

Require L=R. This is exactly continuity of (1) at the node for every direction, including the seam.

Write Delta_left=theta_j-theta_(j-1), Delta_right=theta_(j+1)-theta_j, using periodic lifts at the seam. The left derivative at the right endpoint of the i-th left-cell harmonic row is

    D_(left,i) = rho[-l_(j-1,i)+cos(rho Delta_left) r_(j-1,i)]
                         /sin(rho Delta_left).

The right derivative at the left endpoint of the i-th right-cell harmonic row is

    D_(right,i) = rho[-cos(rho Delta_right) l_(j,i)+r_(j,i)]
                         /sin(rho Delta_right).

At the node, only rows attaining the respective maximal endpoint value can determine the one-sided derivative of the maximum. Approaching from the left, its derivative is the MINIMUM derivative among the tied maximal rows; from the right, the MAXIMUM. Thus require

    min_{i in S: r_(j-1,i)=L} D_(left,i)
       <= max_{i in T: l_(j,i)=R} D_(right,i).                         (5)

This is exactly nonnegative trigonometrical curvature at the node for every direction with this support pair. There are finitely many nodes and at most (2^k-1)^2 support pairs per node. In each open cell (1) already has nonnegative curvature, and the max-triangle and scale invariance axioms always hold. Hence the node constraints are equivalent to continuity and global trig convexity of every profile.

### 3.2 Exact assigned equality

For each assigned a and cell j compute the unique coefficients of Q a in that cell's basis, and let S be their nonzero support. Put h_L=h_a(theta_j), h_R=h_a(theta_(j+1)), known constants. Require

    l_(j,i)<=h_L and r_(j,i)<=h_R for every i in S,                 (6)
    some i in S satisfies BOTH l_(j,i)=h_L and r_(j,i)=h_R.          (7)

These conditions are necessary and sufficient for (1) to equal h_a throughout the closed cell. Necessity of (6) follows by endpoint equality. If no support row attains both endpoints, each has at least one strict inequality, and strict positivity of A_j,B_j makes every row strictly below h_a at any interior point; this contradicts equality there. Conversely (6) bounds every row above by h_a and (7) supplies a row equal throughout. This also handles negative endpoint weights and singleton support without modification.

### 3.3 Individual positive normal type

For each coordinate form e_s require at least one node where G_(Q e_s)>0. It is enough to test the finitely many node values from any incident basis. Indeed if all node values of a direction are <=0, every support row in every cell has both weights <=0, and the positive sine coefficients imply G_d<=0 throughout; its maximum cannot be positive. Conversely one positive node gives positive type. This is exactly the source's coordinate positive normal rho-type condition, because finite trig convex indicators determine type by their maximum. There is no requirement that all assigned coordinates be distinct or independent after quotienting.

Conditions 3.1-3.3 are a finite necessary-and-sufficient system. Necessity follows from the interpolation theorem; sufficiency follows from the full-filtration theorem applied to the piecewise family. No search over unspecified analytic functions, angular meshes, or unbounded tree depth remains.

## 4. Effective decision by real algebraic quantifier elimination

Assume the coefficients of the assigned a_i (and e_s if relevant), the endpoint values h_a(theta_j), and the numbers cos(rho Delta_j), sin(rho Delta_j) are explicitly real algebraic (real and imaginary parts for complex numbers); all sine denominators are positive by mesh choice. The common positive factor rho can be canceled from (5), so rho itself need not be introduced as an algebraic unknown.

Represent every unknown complex coordinate by a pair of real unknowns. Invertibility and surjectivity are polynomial conditions (nonzero determinants or minors; complex nonzero means squared real modulus >0). To express support constraints, introduce the coefficient expansions, impose the polynomial equalities to the represented vector, and specify selected coefficients nonzero and the others zero. Max/min expressions in finite real lists reduce to finite Boolean combinations of polynomial equalities and inequalities; tie sets may be enumerated. Attainability is a first-order existential real formula in expansion coefficients, or can be checked by the rank test above. A condition for an attainable pair is the implication from this formula to its equalities and derivative inequalities. All requirements are consequently expressible as a finite first-order sentence over the real closed field of real algebraic numbers, with the input constants represented by minimal polynomials and isolating intervals. Tarski-Seidenberg quantifier elimination decides its truth (algorithmic complexity is not claimed to be practical). The outer loop over possible quotient dimensions is finite. For algebraic input, a nonempty semialgebraic witness set has real algebraic points: this follows from real-closed-field transfer, and a sample point can in principle be obtained by cylindrical algebraic decomposition. Thus the finite basis/weight/quotient certificate itself can be algebraic in affirmative cases.

At rho=1 and finite convex polygons K_a with algebraic vertices, take the common circular mesh containing all edge-normal directions of all polygons and any additional rational-coordinate unit directions needed to make every gap <pi. The real and imaginary parts of the unit edge normals are algebraic (normalize nonzero algebraic edge vectors). Degenerate segments have two normal directions of their supporting perpendicular, and points need no breakpoints. On each cell every support function is harmonic (the same vertex maximizes throughout its interior), and endpoint support values are maxima of finitely many algebraic dot products. The sin and cos of each mesh gap are algebraic dot/cross products of its unit directions, with the orientation selected from the circular order. Thus all inputs above are effectively algebraic.

**Corollary.** For arbitrary finite algebraic convex polygonal carriers and algebraic complex coefficient forms, exact simultaneous ordinary indicator realizability, completely regular growth realizability, and the equivalent Borel germ minimal-convex-carrier problem at rho=1 are DECIDABLE. The criterion includes multiple overlapping linear relations and holes, general position not needed, and optionally coordinate positive normal type. Any feasible prescribed tuple has another realization whose full unassigned nonzero indicator diagrams are convex polygons with algebraic vertices if the finite witness is chosen algebraic. In fact on each cell each row harmonic function is the dot product with a fixed algebraic vertex vector obtained by solving its two endpoint equations; the max over support rows is piecewise harmonic with finitely many crossings. Global trig convexity makes this the support function of a compact convex polygon (possibly a point or segment). All vertices arise from those finitely many harmonic pieces; hence algebraic. This does NOT claim existence of a rational germ or exponential-polynomial realization; the previously documented secondary-sheet examples disprove that stronger assertion.

The same algorithm applies for reciprocal integer order rho=1/m and finite rotationally invariant algebraic polygonal diagrams, using the order-one transformation h(m phi) and the symmetric carrier closure. More generally the finite-mesh conditions apply at any positive rho for piecewise rho-harmonic data whenever the explicitly required endpoint constants and sine/cosine gap constants are algebraic; without an exact algebraic specification, a numerical approximation by itself is not a decision procedure.

## 5. Relation to the infinite closure and remaining work

The proof-tree criterion supplies a direct greatest feasible family for arbitrary continuous input and finite strict inconsistency certificates. The finite interpolation theorem proves that in the piecewise harmonic case an affirmative witness can always be reduced to the FINITE mesh and finitely many bases/weights. These are complementary. In particular there is no need to prove that hull/intersection iterations stabilize after finitely many rounds in order to decide algebraic polygon input. Conversely the present proof does not give a bound on the number of hull/intersection iterations, or an efficient polyhedral implementation.

This finite reduction is conditional on the new full-filtration realization sufficiency theorem, as is the earlier finite-proof-tree closure. The interpolation and finite constraints themselves are elementary and can be reviewed independently. Necessity of the finite form from an ordinary feasible tuple uses only its scalar indicators and filtration inequalities. A full numerical or formal implementation of quantifier elimination is not claimed here; the algorithm is specified by a finite first-order real-algebraic sentence and an existing terminating decision theorem. Independent proof and scoped novelty reviews are requested. No duplicate original-problem count.
