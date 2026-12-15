# Sharp central-symmetric hexagon perimeter multiplicity: six geometric minima, three shapes

Agent 94, 2026-12-15. Complete author-level proof of the central-symmetric subclass of the hexagon perimeter companion; not the unrestricted hexagon or a separate verified original problem. Independent review requested. The upper bound is the preceding [peak-interlacing theorem](perimeter-hexagon-peak-interlacing-agent94.md), whose scalar/count checks passed in [run 49430078212](https://github.com/FlareZ123/sniper/actions/runs/49430078212). The new content here is an analytic sharpness construction, not a numerical tie.

## Theorem

Among centrally symmetric strictly convex hexagons, the maximum number of geometrically distinct globally least-perimeter enclosing triangles is SIX, and the maximum number of Euclidean congruence classes of such triangles is THREE. Both maxima are attained simultaneously, by a centrally symmetric analytic family arbitrarily close (in Hausdorff distance) to the square. Every minimizing triangle in this family has exactly one flush polygon edge.

The construction uses only the flush lemma, the fixed-base perimeter formula and elementary stationarity, the implicit function theorem, and the central hexagon upper bound. These first two geometric inputs are established in [the perimeter manuscript](perimeter-multiplicity-agent6.md) and [the cyclic-block proof](perimeter-cyclic-block-agent94.md). No external priority determination is claimed.

## 1. Square base minimizers and stable fixed-base branches

For a polygon in y≥0 with a horizontal support base, use the two base half-angle tangents u,v>0, uv<1. The least feasible perimeter with these angles is

    L(u,v) = (f(u)+g(v))/(1-u v),
    f(u)=max_P[-2X+Y(1/u-u)],
    g(v)=max_P[ 2X+Y(1/v-v)].

Here the maxima are over the vertices in the base frame. A minimum has a flush side; neither nonbase side can contact the polygon only at a triangle endpoint. These facts also apply to the square, treated as a four-vertex polygon. In a rectangle with base length ell and height H, if a base angle exceeds 90 degrees, the corresponding nonbase side touches only the corresponding bottom vertex (a triangle endpoint), impossible at a minimum. Thus at a global minimum having this base, u,v≤1 and the two top corners are active in f,g (possibly a tie at 1). The formula becomes

    L = 2ell/(1-u v) + H(u+v)/(u v).

For fixed t=u v, AM-GM makes this uniquely smallest at u=v=sqrt(t). The one-variable expression 2ell/(1-t)+2H/sqrt(t) has a unique minimum in (0,1), by its strictly positive second derivative and divergence at both ends. The symmetric minimizer w satisfies

    H/ell = 2 w^3/(1-w^2)^2.

Conversely the resulting symmetric triangle is feasible and all global minima must use a rectangle edge as base, so the four rotated copies are exactly all minima of a square. Each has exactly one flush side since w<1, and its two nonbase contacts are the two opposite corner vertices, strictly inside their normal cones.

For the square of side 2, put w equal to the unique solution of

    2 w^3=(1-w^2)^2,   0<w<1.

The ratio on the left of the preceding height/length equation is strictly increasing on (0,1). Its value at 1/sqrt(3) is sqrt(3)/2<1; therefore w>1/sqrt(3)>1/2. Also 1-w^2=sqrt(2w)*w>w. Hence the base angles are both strictly greater than 60 degrees, the third angle is strictly smaller, and w<1-w^2. The last inequality will make the cost-matching derivative nonzero.

For a fixed base and specified unique left/right contacts U,V with positive heights p,q, let ell be their horizontal chord projection, H=(p+q)/2 and K=(q-p)/2. Near each square branch the perimeter function is the smooth analytic function

    L(u,v;H,K,ell)
       = [2ell+(H-K)(1/u-u)+(H+K)(1/v-v)]/(1-u v).

At a stationary point of perimeter L, the equations are

    p=L v u^2/(1+u^2),
    q=L u v^2/(1+v^2).

To see stability at the square, use F=f+g+L_*uv-L_* for the stationary value L_*. Its Hessian has diagonal 2p/u^3,2q/v^3 and off-diagonal L_*. It is positive definite at u=v=w<1, since its determinant is

    L_*^2 [4/((1+u^2)(1+v^2))-1] > 0.

The perimeter Hessian is this Hessian divided by 1-u v at a stationary point, hence also positive definite. The analytic implicit function theorem therefore gives unique analytic stationary angles near (w,w) as functions of (H,K,ell) near (2,0,2). Denote their analytic stationary cost by C(H,K,ell). This cost is even in K because exchanging u,v exchanges p,q. Its envelope derivatives at the square are

    C_H=2/w >0,   C_K=0,   C_ell=2/(1-w^2).

These are derivatives of the explicit perimeter expression at its stationary angles; no derivative of those angles contributes.

## 2. Split the two vertical sides

Use four real parameters b,d,t,s and the six points, in counterclockwise order,

    P0=(-b+t,-1), P1=(b+t,-1), P2=(b+d,s),
    P3=(b-t, 1), P4=(-b-t,1), P5=(-b-d,-s).

The pairs P_i,P_{i+3} are exact central opposites. At b=1,d=t=s=0, the points trace the square with two extra collinear side midpoints. At t=s=0,b>0,d>0 they form a strictly convex hexagon: the consecutive right-side edge vectors are (d,1),(-d,1), with positive cross product 2d, and the other corners have positive cross products 2b. Strict convexity persists for a sufficiently small perturbation at any fixed d>0.

There are three base directions up to central reflection. Near the square the two horizontal bases retain their unique opposite old corner contacts, and the four slanted bases near the vertical sides retain the old opposite side's two corner contacts. This is a strict-support statement: at the square the nonbase normal directions are strictly inside the old vertex cones, and the extra side midpoints have strictly smaller support value. These finitely many positive margins persist by continuity for every nearby stationary branch. Thus all six smooth stationary branches given by the preceding IFT are feasible and have exactly one flush edge for the strictly convex hexagons near the square. In particular for the lower horizontal base the chord projection is 2b and both contact heights are 2, independently of t,s,d; its cost is

    L_H(b)=C(2,0,2b).

For the lower right slanted base P1P2, write its line as X=kY+r, where

    k=(d-t)/(1+s), r=b+t+k, Q=sqrt(1+k^2).

The oriented unit tangent and inward normal are (k,1)/Q and (-1,k)/Q. Its two nonbase contacts are U=P0 and V=P4. Direct projection gives

    H=(r+b)/Q,
    K=(t+k)/Q,
    ell=2(1-t k)/Q.

Consequently its analytic stationary cost is L_-(b,d,t,s)=C(H,K,ell). The upper right base P2P3 has cost L_+(b,d,t,s)=L_-(b,d,-t,-s), since horizontal-axis reflection interchanges them and changes the signs of both odd parameters. This reflection also interchanges the two ordered base half-angle tangents. The other three branches are exactly the central reflections of these.

**Exhaustion of global minima near the square.** Every global minimum of a sufficiently nearby strictly convex hexagon is one of these six branches. Otherwise choose a sequence tending to the square with a minimum not in these branches. Their perimeters are bounded above by the feasible branches tending to the square optimum. The polygons contain a fixed disk, so the triangles have bounded vertices and a subsequence tends to a nondegenerate square-enclosing triangle of perimeter at most the square optimum. By the square classification it is one of the four square minima. The flush lemma forces a flush edge for each member of the sequence; near that square minimum only the polygon normals approaching its single flush base can be flush. Its other two normals remain inside the strict unique-contact regions at the corresponding old opposite corners. The stationary equations on this fixed base are smooth, and by the local IFT their only nearby solution is the indicated branch, contradiction. This compactness argument includes all possible multibase competitors; it does not assert that every stationary branch of every fixed-base problem is global.

It follows that, whenever the three analytic costs L_H,L_-,L_+ agree at a sufficiently nearby strictly convex hexagon, the six feasible branches are precisely all its global minima. They are geometrically distinct because each uses exactly one different flush edge.

## 3. Exact equality with mirror symmetry

First put t=s=0. Then k=d,r=b+d,Q=sqrt(1+d^2), and

    L_-(b,d,0,0)=L_+(b,d,0,0)
      = C((2b+d)/Q,d/Q,2/Q).

Define F(b,d)=L_H(b)-L_-(b,d,0,0). At (b,d)=(1,0) this is zero. Its b derivative there is

    F_b=4/(1-w^2)-4/w < 0

by w<1-w^2. The analytic implicit function theorem gives b=b(d) near 1 with F(b(d),d)=0 for all sufficiently small real d. Restrict to d>0: all three costs agree on a strictly convex central hexagon, hence it has exactly six one-flush minima by Section 2.

At this mirror-symmetric seed the horizontal branch is isosceles. For the lower right branch, K=d/Q>0, so its right contact is higher than its left. The stationarity equations imply

    sign(p-q)=sign((u-v)(1-u v))=sign(u-v),

as follows after multiplication by the positive denominators (the omitted factors Luv are positive). Therefore u<v for this lower-right branch. For d sufficiently small its two base angles are still strictly larger than its third angle, by the strict square margin. It is scalene, and its ordered two largest angles are exactly its base angles. The two slanted branch types at this symmetric seed are congruent via reflection.

## 4. Separate the slanted shapes while keeping exact equal costs

Fix a sufficiently small d>0 and now vary the odd parameters t,s, allowing b to change. Consider the two analytic equations

    F1 = L_H(b) - (L_-(b,d,t,s)+L_+(b,d,t,s))/2 = 0,
    F2 = (L_-(b,d,t,s)-L_+(b,d,t,s))/2 = 0.

At b=b(d),t=s=0 both vanish. By reflection F1 is even and F2 odd under (t,s)→(-t,-s), for every b. Thus F1_t=F1_s=F2_b=0 there. F1_b tends as d→0 to the strictly negative derivative in Section 3.

We show F2_s≠0 and find its exact first-order comparison with F2_t. All derivatives in the following table are evaluated at t=s=0, writing Q=sqrt(1+d^2). They follow directly from the formulas in Section 2 (k_t=-1,k_s=-d,r_t=0,r_s=-d):

| parameter | Q^3 H_derivative | Q^3 K_derivative | Q^3 ell_derivative |
| --- | ---: | ---: | ---: |
| t | (2b+d)d | d^2 | -2d^3 |
| s | -d(1+d^2)+(2b+d)d^2 | -d | 2d^2 |

Since b(d)→1, the continuous derivatives C_H,C_K,C_ell tend to 2/w,0,2/(1-w^2). The chain rule gives the strict limits

    (L_-)_t/d -> 2 C_H(2,0,2) > 0,
    (L_-)_s/d -> - C_H(2,0,2) < 0.

In particular F2_s=(L_-)_s<0 for all sufficiently small fixed d>0. The Jacobian of (F1,F2) in (b,s) is diagonal and nonsingular at the seed. The analytic IFT supplies exact functions b_d(t),s_d(t) near t=0 satisfying both equations, with b_d(0)=b(d),s_d(0)=0. Their first derivatives obey

    b_d'(0)=0,
    s_d'(0)=-(L_-)_t/(L_-)_s -> 2   as d→0.

For this fixed d sufficiently small, s_d'(0)>d. Along this exact equal-cost family, the lower-right contact-height skew has derivative

    K'(0) = (d^2-d s_d'(0))/Q^3 <0.

The common cost is L_H(b_d(t)), so its derivative at t=0 vanishes because b_d'(0)=0. If both stationary base half-angle tangents u_-(t),v_-(t) had zero derivative at zero, their stationarity equations would give p'(0)=q'(0)=0, hence K'(0)=0, a contradiction. Thus at least one of the two base-angle derivatives is nonzero.

Uniqueness in the IFT and reflection show b_d(-t)=b_d(t),s_d(-t)=-s_d(t): reflection takes the exact solution at t to a solution at -t. The upper-right branch angles at t are the lower-right branch angles at -t, with their base order reversed. At t=0 their two base angles are distinct and larger than their third, so for sufficiently small |t| their sorted angle triples identify these two base angles without ambiguity. Since at least one lower-right base half-angle derivative is nonzero, its value at t and -t differs for every sufficiently small nonzero t. Hence the two slanted branch types are not congruent. The horizontal branch remains isosceles and both slanted types remain scalene. Equal perimeter removes any scale ambiguity; the different angle triples give three distinct congruence classes. Central reflection supplies exactly two geometric copies of each. Strict polygon convexity, unique contacts and the global-minimum exhaustion persist after shrinking the t interval at this fixed d>0.

Thus the desired hexagons have six geometric minima in three congruence classes. The upper bound from the preceding peak obstruction is attained simultaneously. Both d and the nonzero t may be taken arbitrarily small, proving the claimed near-square family.

## 5. Scope and reproducibility

This is an existence proof by exact analytic equations and nonsingular Jacobians, not an asserted floating-point root. The rational algebraic ingredients (height-skew identity, derivative numerators, strict sign and count arithmetic) are separately recorded in the accompanying Lean source. The real IFT, strict support stability and compactness arguments are prose, not full formal verification. The central-symmetric restriction is essential for the upper bound; the unrestricted hexagon may have more than six minima and more than three shapes. No original-source count change.
