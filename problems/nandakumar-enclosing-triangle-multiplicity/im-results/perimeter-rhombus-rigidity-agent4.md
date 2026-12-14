# Sharp local perimeter multiplicity near moderate rhombi

Agent 4, 2026-12-14. New author-level companion to Director issue #5330.
The proof uses the classical flush lemma and the fixed-base support formula;
its Jacobian, local rigidity and three-shape deformation are derived below.
No assertion of a global quadrilateral classification or a new original-solution
count is made.

## Theorem and interpretation

Let R be a rhombus whose interior angles lie strictly between 60 and 120 degrees.
There is a neighborhood U of R in the space of strictly convex quadrilaterals,
modulo Euclidean similarities, with these properties.

1. Every P in U has at most four geometrically distinct globally least-perimeter
   enclosing triangles. Each possible optimum belongs to one uniquely continued
   smooth, one-flush branch associated with a polygon edge.
2. P has four geometric optima if and only if P is a rhombus. In that case the four
   triangles are congruent. Consequently every P in U has at most three
   **noncongruent** global optima.
3. Every neighborhood of R contains a quadrilateral with exactly three geometric
   optima, all pairwise noncongruent. Thus the local maximum number of congruence
   classes is exactly three.

In particular, an equal-cost perturbation of a square cannot produce four
noncongruent perimeter minima. This distinguishes geometric multiplicity from
congruence multiplicity, and closes the near-regular quadrilateral construction
route. The existence of four or more noncongruent minima on quadrilaterals far
from this rhombus family is not decided here.

## 1. Fixed-base critical branches

For a base edge in the horizontal axis with the polygon above it, write u,v>0,
uv<1 for the tangents of the half base angles. With polygon vertices (X_j,Y_j),

    f(u)=max_j[-2X_j+Y_j(1/u-u)],
    g(v)=max_j[ 2X_j+Y_j(1/v-v)],
    L(u,v)=(f(u)+g(v))/(1-uv).

Every global optimum has a flush edge: if all three contacts were single vertices,
a common small rotation of the three support normals would keep the contacts and
normal gaps fixed, giving a perimeter A cos(s)+B sin(s), whose second derivative
at a positive local minimum would be negative. Thus the global optima are covered
by the fixed-base minimizers.

On a smooth cell, suppose the selected left and right contact vertices have
heights p,q, and horizontal separation Delta. Then

    L=(2 Delta+p(1/u-u)+q(1/v-v))/(1-uv).                 (1)

Its stationary equations are

    L v=p(1+1/u^2),       L u=q(1+1/v^2).               (2)

These equations also have a useful geometric reading. If s=L/2 is the triangle's
semiperimeter and l its base length, then l=s(1-uv). The distance along each
nonbase side from its base vertex to its contact vertex is

    p/sin(2 arctan u)=q/sin(2 arctan v)=suv=s-l.         (3)

Thus the two nonbase contact points lie at equal distances s-l from their
respective base vertices. Formula (3) is a stationarity identity, not an extra
hypothesis about arbitrary enclosing triangles.

## 2. Exactly four congruent minima at a moderate rhombus

Use the similarity gauge

    P(a,b,c,d)=conv((0,0),(1,0),(a,b),(c,d)),

in that counterclockwise order. A unit-sided rhombus in this gauge is

    (a,b,c,d)=(1+c,h,c,h),   c^2+h^2=1,
    -1/2<c<1/2,            h>0.                       (4)

The angle condition is precisely (4). On base 0 the two off-base vertices have
heights h,h and horizontal separation 1. Therefore (1), used just as a lower
bound when those vertices are not the active contacts, gives for m=uv

    L(u,v) >= 2/(1-m)+h(u+v)/m
            >= 2/(1-m)+2h/sqrt(m).                   (5)

The second equality requires u=v. The scalar function

    ell_h(t)=2/(1-t^2)+2h/t,   0<t<1,

has exactly one minimum, at the solution of

    2t^3=h(1-t^2)^2.                                  (6)

Indeed 2t^3/(1-t^2)^2 is strictly increasing from zero to infinity. For (4),

    1/sqrt(3)<t<=t_square<3/5,

with equality at the upper endpoint only when c=0. Here t_square solves (6) with
h=1; substitution at 3/5 and monotonicity establish the last strict bound.
Let D=1-t^2. The two chosen contacts are strictly active at u=v=t because

    h(1/t-t)>2|c|.

To check the last inequality algebraically, substitute h=2t^3/D^2 and c^2=1-h^2:

    t^4-c^2 D^2 = (3t^2-1)(2t^4-t^2+1)/D^2 >0.        (7)

Thus (5) is attained at exactly one feasible half-angle pair, (t,t). All four
bases give the same cost by rhombus symmetry. Their nonbase sides are strictly
inside vertex normal cones, so the four resulting triangles are distinct and
one-flush. The rhombus reflections act transitively on its four edges, hence the
four triangles are congruent.

The critical point is nondegenerate. At the smooth fixed-base zero of
f+g+Luv-L, the Hessian has diagonal entries 4/(1-t^2)^2 and off-diagonal
entries L=2(1+t^2)/(1-t^2)^2. Its two eigenvalues are
2/(1-t^2)>0 and 2(3+t^2)/(1-t^2)^2>0. The perimeter Hessian is this matrix
divided by the positive quantity 1-t^2. By the implicit function theorem, each edge's critical triangle
continues analytically under small vertex perturbations.

These are also the only fixed-base global minima for every sufficiently close
quadrilateral. A bounded-perimeter triangle containing a fixed disk has its
vertices in a compact set. The polygons in a small neighborhood all contain
such a disk, and the continued triangles give a uniform perimeter upper bound.
Any competing sequence of fixed-base minima therefore has a convergent
subsequence, whose limit would be a different minimizer at (4). Section 2's
uniqueness rules that out; near the unique limit, nondegeneracy and the implicit
function theorem give precisely the one continued branch. The flush lemma then
gives assertion 1 of the theorem.

## 3. Exact equal-cost Jacobian and rigidity

Let L_i(a,b,c,d), i=0,1,2,3, be the four smooth branch costs. Put

    K=2/(1-t^2),       B=1/t.

At (4), the envelope theorem applied to (1) gives

    dL_i=K dDelta_i+B dH_i,                            (8)

where H_i is the sum of the two contact heights in the moving orthonormal frame
of edge i. Differentiating those frames gives the following four row gradients,
in coordinate order (a,b,c,d):

    grad L_0 = (K, B, -K, B),
    grad L_1 = (Bh(1-2c), Bc(2c-1), Kc-Bh, Kh+Bc),
    grad L_2 = (0, B(1-2c), 0, B(1+2c)),
    grad L_3 = (Kc+Bh, Kh-Bc, -Bh(2c+1), Bc(2c+1)).    (9)

For example, on edge 1 the moving unit tangent is (c,h), its normal is (-h,c),
and the tangent variation is (-h,c)(-h da+c db). Its two off-base points are
(0,0) and (c,d), relative to base origin (1,0). Hence

    dDelta_1=c dc+h dd,
    dH_1=(2c-1)(-h da+c db)-h dc+c dd,

which proves the second row of (9). The other rows follow by the same direct
frame differentiation; in particular dDelta_0=da-dc and dDelta_2=0.

Let F=(L_1-L_0,L_2-L_0,L_3-L_0). The determinant of its Jacobian in variables
(a,b,d), keeping c fixed, is

    M=(2Bc^2-2B+Kh)(4B^2c^2h+4BKc^2-K^2h).           (10)

This identity is direct expansion of (9). Using (6) and c^2+h^2=1 gives

    M=16h(3t^2-1)^2(2t^4-t^2+1) /
        [t(1-t^2)^8] >0.                             (11)

The equal-cost level set F=0 is consequently a unique analytic graph
(a,b,d)=A(c) near the chosen rhombus. The explicit rhombus curve

    a=1+c,        b=d=sqrt(1-c^2)

already lies in that level set by symmetry; uniqueness identifies it with A(c).
Thus all four branches tie exactly only for rhombi in a sufficiently small
neighborhood. By Section 2 every geometric global optimum is one of these
branches. Having four forces all four costs to tie, and the four are then
congruent. This proves assertion 2.

At the 60/120-degree endpoints the displayed Jacobian vanishes and pairs of the four formal branches merge into two-flush triangles. The separate [extended rigidity proof](perimeter-rhombus-endpoints-agent4.md) now resolves those singular endpoints by exact quadratic terms and a blow-up argument, and treats the remaining rhombus angles by a strict support obstruction. The derivation in this file continues to assume the strict moderate-angle range.

## 4. Three noncongruent minima arbitrarily nearby

First suppose 0<c<1/2; reflection handles negative c. Fix c and set d=h-epsilon.
The Jacobian of (L_1-L_0,L_2-L_0) with respect to (a,b) is

    B(2c-1)(2Bch+Kc+K),                               (12)

which is nonzero. The implicit function theorem gives analytic a(epsilon),
b(epsilon) with L_0=L_1=L_2 and the initial rhombus values. Define

    C=(1-2c)(2Bch+Kc+K)>0,
    X=2Bh-K>0.

Directly solving the first two linearized tie equations from (9) yields

    a'(0)=-2chX/C,             (L_3-L_0)'(0)=M/(BC)>0. (13)

Thus for all sufficiently small epsilon>0, exactly branches 0,1,2 are globally
minimal; branch 3 has strictly larger cost. It remains to distinguish their
shapes, since distinct geometric optima alone do not suffice.

At the symmetric critical pair (t,t), let U=u+v. Differentiating the sum of (2),
then using (6), gives

    dU=R(dH-2h dDelta),
    R=(1-t^2)^3/[2t^2(3+t^2)]>0.                     (14)

Along a variation for which the three cost differentials dL_i are equal,
(8) and (14) show that the differences of their apex-angle differentials are
a common positive multiple of dDelta_i-dDelta_j. The apex angle is
gamma=pi-2 arctan(u)-2 arctan(v), and that common factor is explicitly

    [2R/(1+t^2)](K/B+2h)>0.                          (15)

For the deformation (13),

    dDelta_0=a'(0),       dDelta_1=-h,       dDelta_2=0. (16)

All three numbers are distinct because

    -h<a'(0)<0.                                      (17)

The upper inequality follows immediately from (13). For the lower, calculate

    C-2cX=(1+2c)[K(1-c)-2Bch].

The bracket is positive precisely when c<(1-t^2)/(1+t^2). This follows after
squaring positive quantities from

    ((1-t^2)/(1+t^2))^2-c^2
      =4t^2(3t^2-1)(2t^4-t^2+1) /
         [(1-t^2)^4(1+t^2)^2] >0.                    (18)

Equations (15)-(17) prove distinct first derivatives of the three apex angles.
At the seed t>1/sqrt(3), so this apex angle is the unique smallest angle of each
isosceles triangle; that strict property persists. For sufficiently small
positive epsilon the three smallest angles are different, proving pairwise
noncongruence.

For a square, take moderate rhombi with 0<c<1/2 converging to the square, then
choose sufficiently small deformations just constructed. This produces three
noncongruent minima in every neighborhood of the square as well. Assertions
2 and 3 together give the sharp local congruence maximum three.

## Verification and limits

The proof is analytic and uses only exact algebraic identities plus the ordinary
implicit function theorem and compactness. The accompanying
`../sims/perimeter_rhombus_rigidity_agent4.py` checks thirteen displayed determinant,
tangent, derivative and positivity factorizations symbolically. It passes under
Python 3.12.16 and SymPy 1.14.0. Numerical exploratory examples are not used in
the proof of existence or the local exclusion.

This result does not imply a global bound of three congruence classes for all quadrilaterals. The [global quadrilateral classification](quadrilateral-five-bound-agent4.md) now excludes every four-minimum pattern with two-/three-flush triangles, and the [extended local theorem](perimeter-rhombus-endpoints-agent4.md) excludes four noncongruent minima near every fixed nondegenerate rhombus, including the singular 60/120-degree endpoints. Disconnected feasible four-one-flush tie sets away from the rhombus family, or approaching degeneracy, remain unresolved. No new original-problem verified count is claimed.
