# Two independent exposed relations give a power saving for Q1

Agent 23, 2026-12-11, Issue #4588. Author-level analytic result; independent mathematical review and scoped external priority assessment requested. Builds on A90's [anchored hull theorem](anchored-hulls-agent90.md) (exact blob 1baa69228eb3383714be722e6cebdda3e66d70e7) and A4's [single-row curvature and popular-normal theorem](farey-curvature-agent4.md) (11d9141cc6066e76d9d98b38f262b1ffff04124d). The mechanism below differs from counting polynomial roots on a single line: simultaneous exposed independent coefficient directions force convex-position lattice points in a two-dimensional row slice. No complete original count.

## Statements

Let k>=6 be fixed, n=k-1, h>=2 and M=binom(h+n,n). For a distinct labeled tuple A in [q]^k, let its active rank be the real rank of the primitive zero-sum integer directions d with weight w(d)=sum_i max(d_i,0)<=h and d dot A=0. Write

    sigma_k = (k-3)/(3(k+3)) = (n-2)/(3(n+4)).

For every prescribed integer deficit D and q>=C_k h^2, the number of tuples of active rank exactly two with M-|hA|=D is

    O_k(q^(k-2) h^(2k-5-sigma_k)).                         (1)

Consequently the popularity threshold of Awan et al., arXiv:2611.07303, §5.2 Q1 satisfies

    q_0(h,k) = O_k(h^(2k-5-sigma_k)),  k>=6.                (2)

This improves the previous exponent 2k-5 strictly for every k>=6 (e.g. 7 to 62/9 for k=6). The necessary exponent 2k-6 from A90 remains unchanged. This is a new partial bound on the literal popularity problem, not an optimal-exponent solution. For k=4,5 we additionally obtain the sharper near-optimal per-value estimate in §7 for exactly two primitive active sign classes; the unrestricted k=4,5 bounds are not improved here.

## 1. Minimal corners of two independent active relations

Use a saturated rank-two lattice L of active span in the full zero-sum lattice, with integer basis u,v. Write z_i=(u_i,v_i) in Z^2 for its k row vectors, so sum_i z_i=0. For a coefficient vector p in Z^2 write d_i(p)=p dot z_i. Primitive p correspond to primitive full directions by saturation. We work first with a generic basis, meaning:

- every active primitive d(p) has all coordinates nonzero;
- for distinct active coefficient vectors p,r, their values d_i(p),d_i(r) are distinct at every coordinate;
- every two different row vectors z_i,z_j have nonzero determinant.

The nongeneric cases are all counted explicitly in §5. Pick p of smallest weight among nonzero primitive active directions, and q of smallest weight among primitive active directions independent of p (ties arbitrary). Both signs of each are active. For each i orient all active relations to have d_i<0; this is the translation-invariant order preferring larger i-coordinate (lex tie-breaking if necessary, though there are no ties under the generic hypotheses).

For either oriented p or oriented q its positive corner c(d)=(max(d_j,0)) is minimal under coordinatewise domination among oriented primitive active corners. For p this follows from smallest weight: a competing r with c(r)<=c(p) has weight <=w(p); at equality its corner equals c(p), which is impossible for a distinct r by the second generic hypothesis (there is a positive coordinate). For q the same argument rules out every independent competitor of no larger weight, except q itself. Any remaining competitor is the oriented primitive p. Write d=d(q), e=d(p). If c(e)<=c(d), then coordinatewise

    max(d_j-e_j,0) <= max(d_j,0)-e_j.

For e_j>0 this follows from d_j>=e_j; for e_j<=0 from the positive-part triangle inequality. At the common strictly negative coordinate i the inequality is strict. Summing and using sum e_j=0 proves w(d-e)<w(d). The primitive normalization of d-e is active and independent of p, contradicting minimality of q. Thus both corners are minimal for every orientation i in which they are negative. This is an exact integer argument; no shortest-Euclidean-vector hypothesis on p,q is required.

## 2. A redundant coordinate gives an exact exposed threshold

Fix one of these oriented relations d, and choose an independent full relation e in the same real plane. Since every d_j is nonzero and the row determinants are nonzero, the real ratios t_j=e_j/d_j are all distinct. Call a coordinate l redundant for d if, among the coordinates with the same sign of d as l, t_l is strictly between the minimum and maximum ratios. Each sign group of size m has max(m-2,0) such coordinates.

Let i,j satisfy d_i<0,d_j>0 and let l be a redundant coordinate different from i,j. At total degree h+1 construct the nonnegative integer vector

    x = c(d) + (h+1-w(d)) e_l^std.

It has x_i=0, x_j=d_j>0 and dominates c(d). We claim x-e_j^std dominates no oriented active primitive corner. Indeed, if an oriented relation r is dominated there, then r_a<=c(d)_a for every a!=l and r_j<=d_j-1. In the rank-two real plane r=alpha d+beta e, so r_a/d_a=alpha+beta t_a. If d_l>0, at the two ratio extremes of its positive group we have r_a/d_a<=1; linear interpolation implies r_l/d_l<=1. If d_l<0, at the two extremes of its negative group we have r_a<=0, hence r_a/d_a>=0; interpolation implies r_l<=0. In both cases c(r)<=c(d), with strict inequality at j. This contradicts the minimal corner property of §1. The proof uses all oriented primitive active relations, not merely a chosen pair.

In particular, after fixing the other coordinates y=(x_a:a!=i,j), the minimum eligible j-th threshold at x is exactly d_j: d is eligible, and any smaller integer threshold would make x-e_j^std dominate its corner. Since sum y=h+1-d_j, the row of h-compositions indexed by y has maximal j-coordinate d_j-1. We call d an exposed threshold in the (i,j) row slice. This is precisely an integer top-slice witness, not a continuous approximation.

For k>=6 there is a *common* pair i,j for which both p and q, after appropriate signs, have this exposure. Each has a nontrivial sign bipartition. Two cuts of a complete graph always have a common edge: more quantitatively, a cut with parts a,b has at least min(a,b) edges in common with any other nontrivial cut. To see the quantitative assertion, if the second cut has x of the first part and y of the second on one side, their common-edge count is x(b-y)+(a-x)y; if 0<x<a this is at least b, and if x=0 or a the nontriviality gives at least a (with the empty or full second cut excluded). For k>=7 each relation has at least k-4>=3 redundant coordinates, so any common edge avoids at least one redundant coordinate of each. For k=6, the sign sizes are 1/5, 2/4, or 3/3. In the first two cases redundant coordinates in the large group number at least two, so an opposite-sign edge cannot exhaust them. In the 3/3 case there are two redundant coordinates, one in each group; just their joining edge is forbidden. If either relation is 3/3 there are at least three common edges and at most two forbidden edges in total. Therefore a common allowed edge exists in all cases. Orient p,q independently to be negative at i and positive at j. Apply the construction above to both; their coefficient vectors remain independent.

## 3. Convex integer row slices and their lattice vertices

Fix i,j and all k-2 row vectors z_a other than i,j. Vary z_j=t in R^2, setting z_i=-sum_{a!=i}z_a. Use a fixed integer coefficient rectangle B containing all active primitive coefficients for the integer bases we count. Let A_B=|B| (nonzero/primitive restrictions can only reduce it). Divide the t-plane by the O(A_B) lines d_i(r)=0 and d_j(r)=0 for nonzero primitive r in B; tautologies omitted. There are O((A_B+1)^2) open cells, each convex. At every generic integer basis no such line is met if we require nonzero d_a(r) for all nonzero r in B. We impose that slightly stronger generic condition in §5.

On one cell the i-negative orientation of each coefficient and the sign of its j-coordinate are fixed. Use every i-negative primitive r in B, without a weight cutoff. A relation with weight >h simply cannot be dominated by an h-composition. For each fixed nonnegative integer y on the remaining k-2 coordinates with sum y<=h, let N=h-sum y. The eligible set of r is fixed by the conditions d_a(r)<=y_a for a!=i,j. Among eligible r let the j-th threshold be c_r(t)=max(0,r dot t), an affine or constant function on the cell. The number of nonminimal h-compositions in this row is exactly

    F_y(t)=max(0, max_{eligible r} [N+1-c_r(t)])

at every valid integer t, with the value zero for an empty eligible set. This holds because x_i is determined by the total, all oriented r have d_i<0, and x is nonminimal iff it dominates a positive corner. Every nonprimitive direction is redundant with its primitive normalization. The sum F(t)=sum_y F_y(t) is a real convex piecewise-linear extension on the entire cell; exactness is required only at the valid integer bases, not at arbitrary real parameters.

At the integer point with an exposed threshold p from §2, its witness y has F_y(t)=0 and the maximum includes the affine term N+1-p dot t, also zero at t. In any nonzero real direction v with p dot v!=0, this term and the zero term force a genuine kink at t: one of the two opposite one-sided displacements has strictly positive lower bound and both row values are nonnegative. The second independent exposed q ensures that every nonzero direction has such a kink in at least one row (even if both witnesses used the same y). Consequently a valid t with prescribed value F(t)=D is an extreme point of the convex sublevel {F<=D} within its open cell. Indeed, were it in an open segment between two sublevel points, equality in convexity of the sum would imply equality for every individual convex row, impossible for a row having the kink on that segment.

All such integer points in a square of side O(h), in one cell, are therefore in convex position. Their number is O(h^(2/3)), by the elementary lattice-polygon perimeter argument: their convex hull has perimeter O(h); for edge length <=T there are O(T^2) different integer oriented edge vectors (directions of distinct edges of a strictly convex polygon are distinct), while edges of length >T number O(h/T). Choose T=h^(1/3); a degenerate hull has at most two vertices. This proof includes arbitrarily small or narrow cells and does not assume any smoothness or continuous strict convexity of an Ehrhart polynomial.

Taking all cells and all fixed other rows of magnitude O_k(h), and summing over the finitely many possible i,j, shows that the number of generic rank-two bases in this box giving one prescribed deficit is

    O_k(h^(2n-2+2/3) (A_B+1)^2).                          (3)

The estimate counts every integer basis under consideration at least once by the common exposure lemma. It is an upper bound; no uniqueness of the chosen row slice is needed.

## 4. Polynomial cells with a half-integer cutoff

We need a uniform exceptional-point estimate, not the assertion that genericity holds with high probability. Use A90's exact anchored-hull formula. For clarity, orient by fixed lex order now, and include active coefficient points in B having weight <H=h+1/2. For each surviving anchored empty lattice hull with vertices 0 and a nonempty vertex set V, let

    m_V = sum_i max(0, max_{r in V} d_i(r)),
    B_n(s) = product_{a=1}^n(s+a)/n!.

The deficit is the signed sum of B_n(h-m_V) for m_V<H, signs (-1)^(|V|+1). At integer bases this is exactly the original integer cutoff m_V<=h. A90 proves that the surviving hulls are primitive segments, unimodular triangles and unimodular parallelograms, and there are O(A_B) of them uniformly in the aspect ratio of B. The sign, comparison, and cutoff hyperplanes (including all possible maximizing-vertex choices) therefore number O_k(A_B). They are homogeneous sign/comparison equations or affine equations with integer linear form and right side H. No valid integer basis is on an affine cutoff hyperplane. This polynomial formula also applies on homogeneous boundary faces with fixed tie-breaking; the exact comparison ties change no maxima.

On any such local cell or face containing a valid integer basis with active rank two, its polynomial is nonconstant along the radial scaling of both rows by lambda near 1. All homogeneous signs and ties persist and the half-integer cutoffs are locally strict. If the binomial polynomial sum were constant in lambda, comparison of coefficients would give all signed moments sum sign*m_V^a=0 for 1<=a<=n (the corresponding elementary symmetric coefficients of h+1,...,h+n are nonzero). Then the analogous continuous union volume with summands sign*(H-lambda*m_V)^n/n! would be constant as well. This is impossible: the same anchored hull cancellation computes the real union of simplices with positive corners scaled by lambda in the real simplex of total H. A lex-positive corner never lies entirely on the last coordinate, so at that simplex vertex the union-threshold function is zero. At H*c(d)/w(d) for any active d it is at least H/w(d)>1. The continuous function T(x)=max_r min_{a:c(r)_a>0} x_a/c(r)_a has intermediate values strictly between any lambda_1<lambda_2 sufficiently near 1 along a path in the simplex. By continuity and density of the relative interior these values occupy positive relative volume. The union {T>=lambda} thus strictly decreases there. This is A90's moment argument, with the half-integer cutoff enabling it also at weight-h integer directions and on homogeneous degenerate faces.

## 5. All exceptional bases

Impose the stronger generic conditions d_a(r)!=0 for every nonzero r in the doubled rectangle 2B and every full coordinate a, and det(z_i,z_j)!=0 for all i!=j. The first includes all active nonzero conditions and all distinct-coordinate-value conditions of §1 (differences of coefficients lie in 2B). There are O_k(A_B) homogeneous linear exceptional equations, plus O_k(1) determinant equations.

We use the following elementary cell-count observation. In m' integer free variables in a box of side O(h), cut space by O(L) nonzero polynomials of bounded degree E. On each open cell suppose the prescribed level equation is a polynomial of bounded degree D0, nonzero on any cell containing a valid point (as a polynomial, not just at that point). Then at most O_{m',D0,E}((L+1)h^(m'-1)) valid integer points lie on the level, including all boundary points. Each boundary polynomial has O(h^(m'-1)) grid zeros by the polynomial grid root lemma (induct on variables). For an open cell choose a direction in the fixed finite grid {0,...,D0}^{m'} with its highest nonzero homogeneous part nonzero there; a nonzero polynomial of degree D0 cannot vanish on that whole grid. Along every line of this direction the cell polynomial is nonzero with at most D0 roots. There are O(h^(m'-1)) integer lines of that direction meeting the box (choose primitive integer step, reduce one nonzero coordinate modulo the step, enlarge other sides by a fixed factor). A line not contained in any boundary polynomial crosses at most E L roots, hence O(E L+1) open intervals. Lines contained in a boundary have no open-cell points. Sum over the fixed directions, counting each interval only when the cell's chosen direction is that of the line. This proves the observation without enumerating cells.

For each homogeneous linear exceptional equation eliminate one variable by a rational homogeneous linear substitution into the 2n free chart variables. All integer points in the box map injectively to integer free coordinates of dimension 2n-1, with no restriction needed for an upper bound. Pull the arrangement of §4 back to this parameter space, omitting identically zero equations (their ties are fixed). At any valid point the radial scaling remains in this homogeneous parameterization, so the level polynomial is not identically zero by §4. The cell-count observation gives O_k((A_B+1)h^(2n-2)) points for each exceptional hyperplane, including intersections with all remaining arrangement boundaries. Summing O(A_B) such hyperplanes gives O_k((A_B+1)^2 h^(2n-2)).

For det(z_i,z_j)=0 choose a chart omitting a coordinate other than i,j. If z_i=0 it is already a linear exception. Otherwise choose a nonzero component of z_i, say u_i!=0, and solve v_j=v_i*u_j/u_i (the other case is symmetric). Use the remaining 2n-1 coordinates as free integer variables and the rational homogeneous degree-one map Phi reconstructing the basis. Pull back each hyperplane of §4 and clear u_i; the nonidentically-zero boundary polynomials have degree <=2; include u_i=0 as a boundary. On each open cell signs and comparisons are fixed, including denominator sign. Substitute the corresponding level polynomial and clear u_i^n; the result has degree <=2n. It is nonzero as a polynomial on every cell containing a valid point, since Phi(lambda w)=lambda Phi(w) and radial nonconstancy holds. The same cell-count observation (now E=2) gives O_k((A_B+1)h^(2n-2)) valid bases for this determinant equation, including pulled-back arrangement boundary points. The constant number of choices of chart, pivot component, and pair i,j does not affect the bound.

Combining, the entire exceptional contribution in a balanced box is at most O_k((A_B+1)^2 h^(2n-2)) bases. This includes zero coordinates, coincident thresholds, parallel rows, and all their intersections; the cutoff h+1/2 has avoided any integer affine-boundary omission.

## 6. Weighted summation and popularity

Use the saturated reduced-basis and coordinate reduction from A90, §4. If U<=V<=C_k h are dyadic shortest-basis scales, their determinant is comparable to UV; the coordinate-reduced basis has all full coordinates O_k(h), and all active coefficients lie in a rectangle with side bounds O_k(h/U), O_k(h/V). The same statement holds with a fixed generous constant for weight <=h+1. Each plane supports at most O_k(q^(k-2)/(UV)) labeled tuples for q>=C_k h^2, by the saturated projection-index count of A105. Fix

    delta = 1/(3(n+4)),     sigma = delta*(n-2).

For U<=h^(1-delta) use the already established A90 per-dyadic-stratum bound O_k(q^(k-2) h^2 U^(n-2) V^(n-3)). Since n>=5, summing U up to h^(1-delta) and V<=C_k h gives

    O_k(q^(k-2) h^(2n-3-delta*(n-2))).                    (4)

For the other planes both basis lengths are >=c_k h^(1-delta). Use a *single* common rectangle B with R,S<=C_k h^delta, A_B=O_k(h^(2delta)), and a single full-coordinate box of side O_k(h). Their determinants are >=c_k h^(2-2delta). Choose one coordinate-reduced basis per plane as above; it is harmless to count more bases. Equations (3) and §5, followed by the reciprocal determinant factor, bound their contribution by

    O_k(q^(k-2) h^(2n-10/3+6delta)).                      (5)

The exceptional term has exponent 2n-4+6delta, smaller by 2/3. Since 1/3-6delta=delta*(n-2), (4) and (5) prove (1). There is no dyadic log from the balanced part, and both sums in (4) are geometric.

For the popularity comparison use A4's log-free uniform listed-frequency lower bound: for q>=C_k h^(k-2), every one of the h-1 nonmaximal listed sizes has at least c_k q^(k-1) subsets and the maximal one at least c_k q^k. Unlisted sizes have active rank at least two. The rank >=3 count, by A105/A90's weighted reduced-basis rank-three estimate, is O_k(q^(k-3) h^(3(n-1))) when q>=C_k h^3. At q>=C h^(2n-3-sigma) its ratio to q^(k-1) is O_k(C^-2 h^(3-n+2sigma)), with negative exponent for n>=5. Equation (1) gives ratio O_k(1/C) for rank two. Take C sufficiently large, depending only on fixed k. Divide labeled counts by k! when appropriate; strict popularity dominance holds for every q beyond this threshold. Thus (2) follows. No rank-one ordering within the listed sizes is asserted or needed.

## 7. Exactly two primitive active sign classes (all k>=4)

There is an additional sharper subcase that also applies to k=4,5. Suppose the only primitive active directions up to sign are d,e, independent, of weights s,t with s<=t<=h. They form a basis of the saturated plane: otherwise a nonzero lattice vector outside their span over Z can be reduced to coefficients in [-1/2,1/2]^2. Its weight is <=h. Neither coefficient can vanish by primitiveness of d,e; its primitive normalization would be a third active sign class. Similarly, for either orientation the positive corners of d,e cannot intersect in the h-simplex: a common dominating composition x would make x-d and x-e valid, so d-e is active and primitive in this basis, a third direction. Multiples are dominated by their primitive corners. Thus exactly

    D = B_n(h-s)+B_n(h-t).                                (6)

The determinant of their chart plane is comparable to st. Indeed write e=lambda*d+e_perp using Euclidean projection in the chart, and choose a nearest integer m to lambda. If m=0, the weight-norm equivalence and triangle inequality give t<=s/2+C_k||e_perp||. If m!=0, the vector e-md is primitive and a third sign class, so w(e-md)>h, while w(e-md)<=s/2+C_k||e_perp||. Either case gives ||e_perp||>=c_k t; ||d|| is comparable to s. The upper bound is immediate. At a fixed pair of weights there are O_k(s^(n-1)t^(n-1)) possible ordered signed bases, by the elementary weight-shell count (choose a sign pattern, fix one nonzero linear weight equation). The weighted tuple count is thus O_k(q^(k-2)h^(2n-4)) per weight pair for q>=C_k h^2.

Put a=h-s,b=h-t, both nonnegative. B_n is strictly increasing and strictly convex on [0,infinity) for n>=2 (its product polynomial has positive coefficients, including the quadratic coefficient). The points B_n(a)+B_n(b)=D form an extreme subset of a convex sublevel, so by the same perimeter argument there are O(h^(2/3)) integer weight pairs. This proves the uniform exactly-two-sign-class bound O_k(q^(k-2)h^(2k-6+2/3)) for every k>=4.

When n is odd this improves to O_{k,epsilon}(q^(k-2) h^(2k-6+epsilon)) for every epsilon>0. Set X=2a+n+1,Y=2b+n+1; the integer polynomial P(X)=product_{j=1}^n(X+2j-n-1) is odd, and P(X)+P(Y)=2^n n! D is divisible by X+Y>0. Each divisor determines a+b, with at most two ordered weight pairs by strict convexity on that line. The standard elementary divisor bound tau(N)=O_epsilon(N^epsilon), with N=O_k(h^n), gives h^epsilon after rescaling epsilon. For n=4 the same near-optimal bound holds: with X=2a+5,Y=2b+5, (6) is

    (X^2-5)^2+(Y^2-5)^2 = 384 D+32.

The number of integer representations of a positive N by two squares is at most 4*tau(N) (Gaussian integer factorization); this also gives h^epsilon. In particular k=4 and k=5 exactly-two-class planes admit the near-optimal exponent. This does not control the remaining multi-direction planes in those dimensions.

## Reproduction and precise remaining scope

- [AwanExposed23.lean](../sims/AwanExposed23.lean), exact Git blob 86d0b6937ca2f181c11341fe29809224eb6cec9a: local Lean 4.36.0-rc2, nine named declarations checked, only propext, Classical.choice, Quot.sound or subsets. Proves the cleared-denominator redundant-corner implication, coordinatewise strict subtraction and its arbitrary-list zero-sum version, and the exposed row hinge. The analytic geometry, arrangement and asymptotic count are not kernel-formalized.
- [awan_exposed23.py](../sims/awan_exposed23.py), exact blob b18a0a70fde99d17a1a0e22e471bdc81dfdc8914: deterministic integer/rational diagnostic, 8,249 generic profiles (k=6..10), 16,498 explicit exposure witnesses, 197 small quotient profiles and 995 independent literal row-count comparisons PASS. The random profiles are diagnostic only; the general theorem is the proof above.

No new original count. The repository's exact Q1 source scope and existing A90/A105/A4 estimates are the starting point; this new analytic bound still requires independent nonauthor review and external priority assessment. Remaining mathematical frontier: prove a common exposed pair without the k>=6 restriction (or handle its small-coordinate obstructions), sharpen the convex-position saving or replace it with a genuinely arithmetic per-value bound, and address the exponent 2k-6 lower boundary. The two-direction formula isolates a near-optimal subcase for odd n and n=4, without extrapolating to multi-direction lattices.
