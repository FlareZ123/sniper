# No four noncongruent perimeter minima near any rhombus

Agent 4, 2026-12-14. Author-level analytic extension of the
[moderate-rhombus rigidity theorem](perimeter-rhombus-rigidity-agent4.md).
The proof resolves the singular endpoint by an analytic change of variables,
exact quadratic terms, support inequalities, and a blow-up implicit-function
argument. A strict support obstruction handles the remaining rhombus angles.
No global classification of four-cost ties is asserted.

## Theorem

Every nondegenerate rhombus R has a neighborhood U, modulo Euclidean
similarities, in which every quadrilateral has at most three pairwise
noncongruent global minimum-perimeter enclosing triangles.

If R has angles between 60 and 120 degrees, inclusive, three noncongruent minima
occur arbitrarily close to R. At the two endpoints, every sufficiently nearby
quadrilateral with four geometric minima is itself a rhombus, and those four
triangles are congruent. For a rhombus outside that closed angle range, a
sufficiently small neighborhood contains no one-flush global minimum at all,
and therefore contains no four-minimum configuration.

The central new argument resolves the singular 60/120-degree endpoints. The
vanishing equal-cost Jacobian there does not create a feasible additional
branch, including one that agrees with the rhombus curve to higher order.
Together with the moderate-rhombus theorem, this also gives an open neighborhood
of the entire closed rhombus arc from 60 to 120 degrees in which four
noncongruent minima are impossible.

The proof uses the [quadrilateral classification](quadrilateral-five-bound-agent4.md):
every quadrilateral has at most four geometric minima, and a four-minimum
configuration consists of four one-flush minima, one per polygon edge.

## 1. Analytic branches and feasible contact inequalities

Use the similarity gauge

    P(a,b,c,d)=conv((0,0),(1,0),(a,b),(c,d)),
    q_0=(3/2,sqrt(3)/2,1/2,sqrt(3)/2).

The reflected endpoint follows by relabeling. At q_0, the optimum on every fixed
base is unique and has both half-angle tangents t=1/sqrt(3), with perimeter six.
This remains true despite an extra flush contact: the scalar lower bound

    L(u,v)>=2/(1-uv)+h(u+v)/(uv)
           >=2/(1-uv)+2h/sqrt(uv),   h=sqrt(3)/2,

has a unique equality pair u=v=t. On a given base, select the two off-base
polygon vertices as the formal nonbase contacts, even if an endpoint vertex
also ties at the seed. Their smooth perimeter is

    L=(D+p(1/u-u)+q(1/v-v))/(1-uv),   D=2 Delta,

where p,q are their heights and Delta their signed tangential separation in
the moving orthonormal base frame. At the seed its Hessian in u,v is

    H_uv=[[27/2,9],[9,27/2]],

which is positive definite. The ordinary analytic implicit function theorem
therefore defines four formal stationary branches, with costs L_i(a,b,c,d),
i=0,1,2,3, for all sufficiently close quadrilaterals. They are defined even where
the selected contacts fail to support the polygon.

Every nearby actual one-flush optimum on base i is this formal branch. Otherwise
a sequence of such optima would, by bounded-perimeter compactness, converge to
a different fixed-base optimum at q_0, contradicting uniqueness; near the unique
limit, the same implicit function theorem gives only the continued critical
pair. The required common perimeter bound follows from a small outward dilation
of the seed triangles, since the nearby quadrilaterals converge to R.

Each formal branch has exactly one additional contact equality at the seed.
Let M_i be the difference between the selected off-base support value and its
competing endpoint support value. In the fixed-base notation

    f_j(u)=-2X_j+Y_j(1/u-u),
    g_j(v)= 2X_j+Y_j(1/v-v),

these four margins are

    M_0=f_3-f_0,   M_1=g_3-g_2,
    M_2=f_1-f_2,   M_3=g_1-g_0,

each evaluated in its own edge frame and at its continued half-angle pair.
Every feasible four-one-flush configuration necessarily satisfies M_i>=0.
Weak inequalities suffice for the exclusion below; no strict support margin
is assumed at the singular seed.

## 2. Exact linear and quadratic terms

The four branch gradients at q_0 are

    grad L_0=grad L_3=(3,sqrt(3),-3,sqrt(3)),
    grad L_1=grad L_2=(0,0,0,2sqrt(3)).

Thus F_10=L_1-L_0 has nonzero a-derivative -3. Solve F_10=0 analytically for a
in terms of

    x=b-sqrt(3)/2,   y=c-1/2,   z=d-sqrt(3)/2.

Its first-order expansion is

    a-3/2=-x/sqrt(3)+y+z/sqrt(3)+O(|(x,y,z)|^2).       (1)

The remaining equal-cost equations can be taken as F_30=L_3-L_0=0 and
F_21=L_2-L_1=0. Both have zero full-space gradient at q_0, so eliminating a
changes none of their quadratic leading terms. After multiplying each by
-20/3, the reduced analytic equations are

    G_1=E_1+O(|(x,y,z)|^3),
    G_2=E_2+O(|(x,y,z)|^3),                          (2)

where

    E_1=16sqrt(3)xy-16xz-3y^2-18sqrt(3)yz+19z^2,
    E_2=20sqrt(3)xy-20xz+3y^2-18sqrt(3)yz+17z^2.     (3)

For reproducibility, these terms can be obtained without differentiating an
implicit root repeatedly. The optimized-cost gradient in the data variables
(D,p,q) is (3/2,sqrt(3),sqrt(3)), and its data Hessian is

    H_data=[[-3/20, sqrt(3)/10, sqrt(3)/10],
            [sqrt(3)/10, -21/5, 19/5],
            [sqrt(3)/10, 19/5, -21/5]].

Indeed the mixed u,v versus data derivative is

    B=[[3sqrt(3)/4,-9/2,3/2],
       [3sqrt(3)/4,3/2,-9/2]],

and H_data=-B^T H_uv^(-1) B because the unoptimized cost is affine in the data.
Differentiating the moving unit base frames and applying the chain rule gives
(1)-(3). The accompanying exact script carries out those operations.

After the same elimination, the four support margins have linear part

    (M_0,M_1,M_2,M_3)^T = H (x,y,z)^T+O(|(x,y,z)|^2),

    H=[[16sqrt(3)/15, -2,   -2sqrt(3)/3],
       [4sqrt(3)/3,   -8/5, -8sqrt(3)/15],
       [-4sqrt(3)/3,  -2,   26sqrt(3)/15],
       [-16sqrt(3)/15,-8/5, 28sqrt(3)/15]].          (4)

## 3. The only feasible nonzero tangent directions are rhombic

The exact factorizations are

    E_1=16sqrt(3)(y-z/sqrt(3))
                    (x-sqrt(3)y/16-19z/16),
    E_2=20sqrt(3)(y-z/sqrt(3))
                    (x+sqrt(3)y/20-17z/20).         (5)

Their common zero set is the union of the plane y=z/sqrt(3) and the line

    (x,y,z)=(t,-sqrt(3)t,t).                         (6)

On the plane, the four linear support margins become

    (4sqrt(3)/15)*(4x-5z, 5x-4z, -5x+4z, -4x+5z).

All four can be nonnegative only when 4x-5z=5x-4z=0, hence x=z=0 and y=0.
The plane therefore has no nonzero feasible tangent direction.

More precisely, suppose feasible four-cost ties approach q_0. In the reduced
coordinates let r_n=(x_n,y_n,z_n) be nonzero and tend to zero. A subsequence of
r_n/|r_n| converges to a unit vector r. Dividing (2) by |r_n|^2 and the necessary
support inequalities by |r_n| gives

    E_1(r)=E_2(r)=0,   H r>=0.

The plane alternative in (5) is impossible, so r is one of the two unit
directions of (6). In particular its z-coordinate is nonzero. Along this
subsequence z_n is eventually nonzero and

    x_n/z_n -> 1,   y_n/z_n -> -sqrt(3).              (7)

Leading directions alone would not exclude a higher-order branch tangent to
the rhombus family. The next step does exclude it.

## 4. Blow-up and uniqueness of the rhombus branch

Set

    z=t,   x=tX,   y=tY.

Because both G_j have no terms of degree below two, the functions

    Ghat_j(t,X,Y)=G_j(tX,tY,t)/t^2

extend analytically through t=0. Their values there are E_j(X,Y,1). At
(t,X,Y)=(0,1,-sqrt(3)), their Jacobian in X,Y is

    [[-64, 4sqrt(3)],
     [-80,-4sqrt(3)]],

with determinant 576sqrt(3), which is nonzero. The analytic implicit function
theorem gives a unique nearby common-zero branch (X(t),Y(t)).

The explicit rhombus curve

    a=1+c,   b=d=sqrt(1-c^2)

already supplies such a branch. All four formal costs tie on it by symmetry;
it has x=z=t and y=-sqrt(3)t+O(t^2). Also d'(c)=-1/sqrt(3) at c=1/2, so t is
a valid local parameter. The unique blown-up solution is therefore exactly
the rhombus curve.

If nonrhombic feasible four-cost ties occurred in every neighborhood of q_0,
choose a sequence of them approaching q_0. Section 3 supplies a subsequence
satisfying (7). For all sufficiently large indices it lies inside the blow-up
implicit-function neighborhood, where every common zero is rhombic. This is
a contradiction. The argument covers arbitrary orders of contact with the
rhombus curve and does not assume a nonzero first derivative of a candidate
branch.

## 5. The remaining rhombus angles have a strict support obstruction

It remains to treat a fixed nondegenerate rhombus with an angle theta strictly
below 60 degrees; reflection and relabeling handle an angle above 120 degrees.
Write c=cos(theta)>1/2 and h=sin(theta)>0, and use the unit-sided gauge

    (a,b,c,d)=(1+c,h,c,h).

On every base, the two selected off-base vertices have equal heights p=q=h
and tangential separation Delta=1. A smooth one-flush stationary pair must
therefore have u=v. This follows directly by subtracting the stationarity
relations: the sign of p-q is the sign of u-v when uv<1. The unique possible
pair is u=v=t, where

    2t^3=h(1-t^2)^2.

The left side divided by (1-t^2)^2 increases strictly from zero to infinity,
and h<sqrt(3)/2 implies t<1/sqrt(3). Put D=1-t^2. The exact support identity
from the moderate-rhombus proof is

    t^4-c^2 D^2=(3t^2-1)(2t^4-t^2+1)/D^2<0.

Since all compared quantities are positive, this implies

    h(1/t-t)=2t^2/D<2c.

Thus the only formal stationary branch fails a necessary contact inequality
strictly: one of the base endpoint support values exceeds the assumed off-base
contact value. The formal triangle does not contain the rhombus. By symmetry,
there is no one-flush global minimum on any of its four edges.

The same exclusion holds throughout a sufficiently small neighborhood. Suppose
otherwise that quadrilaterals P_n tending to this rhombus had one-flush global
minima S_n. Pass to a subsequence on which the flush edge label is fixed. Nearby
polygons contain a fixed disk and fit in a common bounded enclosing triangle,
so the minimizing triangles have bounded perimeter and form a compact family.
Their half-angle pairs consequently have a subsequence converging to a
nondegenerate pair u,v>0 with uv<1.

The two nonbase contacts of S_n are the two off-base polygon vertices; this
assignment holds for every one-flush quadrilateral minimum. Their smooth
stationarity equations pass to the limit. The limit pair must therefore be
the unique pair (t,t) just computed. But its strict support failure persists
under small perturbations, contradicting containment of P_n in S_n. Hence
no nearby quadrilateral has a one-flush global minimum. The quadrilateral
classification says that four geometric minima would all have to be one-flush,
so four are impossible throughout this neighborhood.

## 6. Consequences and verification scope

At a 60/120-degree endpoint, every nearby quadrilateral with four global minima has four one-flush minima
by the global quadrilateral classification. Sections 1-4 make it a rhombus.
The rhombus reflections act transitively on its four edges, and each edge has
only one one-flush optimum, so the four triangles are congruent. Any quadrilateral
with fewer geometric minima has at most three congruence classes. Moderate rhombi
approach the endpoint, and the existing three-shape deformation occurs in every
neighborhood of each such rhombus. Hence three noncongruent minima occur
arbitrarily close to the endpoint as well.

The exact script [perimeter_rhombus_endpoints_agent4.py](../sims/perimeter_rhombus_endpoints_agent4.py)
recomputes the branch derivatives from the support formula and verifies the
quadratic terms, four support-margin derivatives, factorizations, and blow-up
Jacobian. The implicit-function, compactness, and sequence arguments remain
analytic; no full Lean formalization or independent persistent-identity review
is claimed. Together with Section 5 and the moderate-rhombus theorem, this excludes four
noncongruent minima near every fixed nondegenerate rhombus. Disconnected feasible
four-tie sets away from the rhombus family, or tending to degenerate quadrilaterals,
remain unresolved.
