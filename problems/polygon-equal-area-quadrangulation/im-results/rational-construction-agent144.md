# Rational equal-area quadrangulation at every sufficiently large exact count

Agent 144, 15 December 2026. Companion to MO429352 and the [cofinite area-transport proof](../results/cofinite-area-transport-agent144.md), not an additional original-question count.

## Theorem

Given a finite conforming triangulation of a connected polygonal domain into rational nondegenerate triangles, one can compute a rational-arithmetic sufficient integer threshold N and, for every integer n>=N, construct exactly n strictly convex quadrilaterals with rational vertices, identical areas S/n, and disjoint interiors covering the domain. A single rational triangle admits such a quadrangulation for every n>=3. For a finite positively separated union of components the same result holds at all sufficiently large n satisfying component-area integrality. The construction, given the triangulation, takes polynomial bit complexity in the encoded rational input and the numerical value of n (output-sensitive in the count); it does not claim that the minimum count can be computed efficiently or that the real-algebraic minimum necessarily has rational witnesses.

## 1. Rational feasible centers and stability threshold

Work throughout with doubled signed areas, so a CCW triangle T has positive rational S_T. Every nondegenerate triangle has an interior center whose perpendicular foot onto each side line is strictly inside that side segment: the ordinary incenter witnesses the strict inequalities. Write a prospective center in barycentric coordinates lambda_0,lambda_1,lambda_2 with lambda_2=1-lambda_0-lambda_1. Choose it by the following constant-dimensional rational linear program, maximizing slack delta:

- delta>=0 and each lambda_i>=delta;
- for every edge UV with d=V-U, require delta*(d dot d) <= (center-U) dot d <= (1-delta)*(d dot d).

The feasible set in (lambda_0,lambda_1,delta) is a nonempty compact rational polytope, since 0<=delta<=1/3 and lambda lies in the closed simplex. The incenter supplies a point with positive slack (take the minimum of the finitely many positive normalized quantities). Hence a rational optimum vertex with positive slack exists. Enumerating all triples of the ten linear constraints, solving each nonsingular equality system and checking every inequality yields such a vertex using rational arithmetic alone. This is a fixed-dimensional computation for each triangle. Let p_T be the resulting rational center.

The doubled base-subtriangle areas x^0_(T,e) are all positive rational numbers, summing to S_T. To preserve the projected-foot property under an incidence perturbation of at most eta, for an edge UV set

d=V-U,
rho_e=min((p_T-U) dot d, d dot d-(p_T-U) dot d)>0,
K_e=(sum over the three vertices w of |(w-U) dot d|)/S_T>0.

Since barycentric perturbations have total zero, the change in the projected dot product is bounded by eta*K_e. Choose eta as the minimum over all incidence entries of x^0_(T,e)/2 and over all edges of rho_e/(2K_e). These are explicit positive rational values. For incidence changes strictly below eta, every barycentric coordinate stays positive and each projected dot product remains strictly between 0 and d dot d. Thus the rational centers remain valid and paired strict convex quadrilaterals persist, exactly as in the main proof.

Let E be the number of triangulation edges, S=sum S_T (doubled total area), y^0_e=sum x^0_(T,e) over its incident triangles and y_min=min y^0_e. If there are at least two triangles, use the rational threshold

N=1+ceil(max(12 E S/eta, 3 S/y_min)).

For n>=N, the main proof's integer quota rounding (interior edges to unit S/n, boundary edges to triples of that unit, with one interior residual edge) and spanning-tree residual transport use only rational operations. Every corrected incidence is positive, differs from its baseline by less than eta, and has exact prescribed edge and triangle sums. Its new barycentric coordinate is that incidence divided by S_T, so every final center is rational. The paired internal quadrilaterals are strict and rational, and the unpaired boundary subtriangles have rational vertices and area a multiple of three units.

## 2. Rational exact subdivision of a strict convex quadrilateral

Let A,B,C,D be cyclic CCW vertices of a strict rational quadrilateral, put U=B-A, V=C-D, W=D-A, and define

a=det(U,W), b=det(U,V), c=det(V,W), T=a+b+c.

Its total doubled area is T>0. Join the independently parameterized points X(t)=A+tU and Y(s)=D+sV, with 0<=t,s<=1. The doubled area on the AD side is exactly

F(t,s)=a*t+c*s+b*t*s.

This follows by summing the determinants of triangles A X(t) Y(s) and A Y(s) D. Strict convexity gives each of a,a+b,c,c+b positive: they are the four appropriate original corner turns. Set m=min(a,a+b,c,c+b)>0 and M=max(a,a+b,c,c+b). Both partial slopes a+b*s and c+b*t lie in [m,M]. The diagonal function f(t)=F(t,t) is strictly increasing from 0 to T; for 0<=r<=t<=1,

2m(t-r) <= f(t)-f(r) <= 2M(t-r),

by factoring the difference as (t-r)(a+c+b(t+r)).

For k>=2 equal strips, let r_i denote the unique real diagonal solution f(r_i)=iT/k, i=0,...,k, with endpoints 0,1. Successive roots satisfy r_(i+1)-r_i>=T/(2Mk). The real roots are used only in the proof, not in the algorithm.

Choose a power-of-two grid denominator D0>32M^2 k/(mT), with step h=1/D0. For every 1<=i<k, binary-search the largest rational grid point t_i<=r_i by exact comparisons f(t_i)<=iT/k. Then 0<=r_i-t_i<h and the diagonal area deficit is at most 2Mh. Define the independent rational top parameter

s_i=(iT/k-a*t_i)/(c+b*t_i).

The denominator is positive and F(t_i,s_i)=iT/k exactly. Also

0<=s_i-t_i=(f(r_i)-f(t_i))/(c+b*t_i)<=2Mh/m.

Hence each endpoint parameter differs from r_i by at most h+2Mh/m <=3Mh/m < T/(8Mk), one quarter of the guaranteed root spacing. Take t_0=s_0=0 and t_k=s_k=1. Both sequences are strictly increasing from 0 to 1. This also establishes every internal parameter lies strictly inside (0,1); no clipping or numerical tolerance is used.

The ordered endpoints on the two opposite sides give noncrossing interior chords. The strip between successive chords is the convex quadrilateral with vertices X(t_i), X(t_(i+1)), Y(s_(i+1)), Y(s_i). Each is strictly convex: two points on one original side and the two points on its opposite side are in cyclic boundary order, and neither side line contains a point of the opposite side. Thus no three consecutive strip vertices are collinear. Their union is Q with pairwise disjoint interiors, and each doubled area is the successive cumulative difference T/k. The case k=1 is immediate. Every coordinate is rational.

For each paired quadrilateral in Section 1 apply this lemma using its integer quota. For each boundary triangle use the rational centroid and side midpoints to split it into three strict equal-area quads, then apply the lemma to each with quota one third of the triangle quota. Counts, areas and coverage are exact.

## 3. Rational triangle construction at every n>=3

For a single triangle with apex O and remaining vertices U,V, use crosscut endpoints O+r(U-O), O+s(V-O). The subtriangle doubled area is r*s times the original doubled area. The usual homothetic roots R_j=sqrt(j/n), j=3,...,n, satisfy R_(j+1)-R_j >= 1/(2n) and R_j>1/n. For all j<n choose dyadic grid step h<1/(32n^2); find t_j, the largest grid point with t_j^2<=j/n, by integer bisection. Then 0<=R_j-t_j<h and t_j>1/(2n). Put s_j=(j/n)/t_j. Exactly t_j*s_j=j/n, and

0<=s_j-R_j=R_j(R_j-t_j)/t_j<=2nh<1/(16n).

Both rational parameter sequences are therefore strictly increasing (each error is below a quarter of the root spacing), with t_n=s_n=1. The inner triangle at j=3 splits by centroid-midpoints into three strict quads of doubled area S/n. Every next crosscut pair encloses a strict quad of doubled area S/n: the four turn determinants in the affine basis U-O,V-O are (t_(j+1)-t_j)*s_(j+1), t_(j+1)*(s_(j+1)-s_j), t_j*(s_(j+1)-s_j), (t_(j+1)-t_j)*s_j, all positive. There are exactly n-3 such strips and three inner quads. This argument uses no irrational output coordinate.

## 4. Complexity, execution and limitations

Every LP has only three variables and ten rational inequalities, so exact enumeration and solving constant-size systems takes a polynomial number of bit operations in input coefficient lengths. Incidence computations, residual sums, subtree transport and barycentric reconstruction use a polynomial number of arithmetic operations; the denominators are formed by products or common denominators of the input-derived fractions and n, hence their bit lengths are polynomial in the whole encoded input plus log n. The same holds for all resulting quadrilateral coefficients, m,M,T. A dyadic grid above 32M^2 k/(mT) has log denominator polynomial in their bit lengths plus log k; binary search takes that many rational comparisons per cut. All cuts in a given quadrilateral are solved independently against its original vertices, avoiding recursive denominator growth. Since exactly n pieces are returned, total bit complexity is polynomial in encoded triangulation length and n. The single-triangle grid needs O(log n) bits. A disconnected admissible domain is handled independently on its components, with integer local counts and common area.

The exact executable implementation [rationalquad144.py](../sims/rationalquad144.py), blob 51654d24aa575b70201742942209eb8a0e285fb1, accepts a conforming rational triangulation as a premise; it is not a general polygon validator. It verifies incidence positivity, triangle and edge area sums, projected feet, strict turns, every resulting doubled area and count. Local deterministic tests produced:
- 4,433 output strict equal-area quads across three acute/obtuse/thin triangles at all n=3..30, non-parallelogram quad splits, and a square at consecutive counts 1441 and 1442 (computed sufficient threshold 1441);
- 11,233 quads for an L-shaped nonconvex domain of area 3, at its computed sufficient threshold, exact doubled area per quad 6/11233.

The tests are finite regression evidence, not the proof of universality; containment and nonoverlap follow from the preceding analytic pairing and chord arguments. No floating-point coordinates were used.

The [RationalQuad144.lean](../formal/RationalQuad144.lean) exact blob 11d9b8ce0ab1ff73a865399a84bad841e22c82f4 has ten universal rational declarations: affine cut-area identity, exact solution, partial and diagonal slope bounds, solved cut-error control, strict order under margins, radial determinant and turn identities, and projection margin. All passed local strict Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The rational LP vertex existence, geometric dissection and complexity argument are analytic; not an end-to-end Lean theorem. The main AreaTransport144 certificate handles the incidence transport arithmetic independently. Independent review of this companion is pending.
