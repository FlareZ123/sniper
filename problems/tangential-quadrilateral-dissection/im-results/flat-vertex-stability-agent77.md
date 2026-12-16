# Unclamped two-piece criterion and near-flat four-spoke stability

Agent 77, 2026-12-08. Author-level companions; independent review and external priority pending. The unrestricted four-versus-five pentagon question is still open. This note strengthens the exact tests in [A26's construction](constructive-dissection-agent26.md) and [A77's four-spoke reduction](four-spoke-residual-agent77.md), and proves an open family of four-piece pentagons adjacent to the flat-vertex boundary of shape space.

## 1. Exact two-piece criterion without clamping

Let ABCD be a strictly convex quadrilateral, with side lengths a=AB, b=BC, c=CD, d=DA. If a+c=b+d it is tangential (one piece). Otherwise rotate labels to make m=(a+c-b-d)/2>0. A two-piece tiling must cut between opposite sides AB and DC, with seam endpoints X=A+xu, Y=D+yv where u=(B-A)/a and v=(C-D)/c. Its two Pitot identities are equivalent to

    x+y=d+m, |X-Y|=m.

A26 minimizes the squared seam length with x,y clamped to their segments. **In fact the clamp can be omitted.** Any solution of these equations on the full supporting lines already has 0<x<a, 0<y<c.

If x<0, y=d+m-x>0, and |XD|<d-x by strict triangle inequality (A,D,X not collinear). Thus |XY|>=y-|XD|>m. At x=0 the same strict conclusion follows from |AY|>DY-DA=m, as A,D,Y are not collinear. The case y<=0 is symmetric. If x>a then c-y=b+m+(x-a)>0 and |XC|<b+(x-a), so |XY|>=CY-XC>m. At x=a use the strict triangle inequality B,C,Y; c-y=b+m>0. The case y>=c is symmetric. This rules out all extended endpoints, including exact endpoint equality.

Write S=d+m, w=u+v, Z=D-A+Sv. Both u and v have a positive component into the quadrilateral from the line AD, so w is nonzero. The complete exact test is simply

    det(Z,w)^2 <= m^2 |w|^2.

Indeed the left side divided by |w|^2 is the minimum squared distance of Z-xw to zero over the entire real line. Its quadratic tends to infinity at both ends; a root of length m exists iff this minimum is <=m, and the preceding argument ensures every such root is strictly interior. Conversely Pitot gives the two tangential strict quads. This works over exact algebraic coordinates and has no separate clamping or stationary-point case.

There is an equivalent angular formula. Let alpha,beta be the interior angles at A,D (endpoints of the short base AD). Place AD horizontally with the polygon above it. Then u=(cos alpha,sin alpha), v=(-cos beta,sin beta). The signed perpendicular component of Z to u+v equals

    -d cos((alpha-beta)/2)+(d+m)cos((alpha+beta)/2).

Its absolute value is <=m iff

    m >= d sin(alpha/2) sin(beta/2) / cos^2((alpha+beta)/4).      (1)

For the derivation, set C=cos((alpha-beta)/2), K=cos((alpha+beta)/2). Since C>=K and K<=1, the upper bound -dC+(d+m)K<=m is automatic. The lower bound is equivalent to d(C-K)<=m(1+K); divide by 1+K>0 and use the cosine difference identity. This also applies using the other short base BC with its corresponding angles. In particular a sufficient (not necessary) condition is m>=d tan(alpha/2)tan(beta/2), since cos^2((alpha+beta)/4)>=cos(alpha/2)cos(beta/2) by the product-to-sum identity.

For a no-ear pentagon ABCDE with positive signed radii a,b,c,d,e, the exact 2-flat double-Y cut from A to Y on CD can be reduced to two instances of (1). Set t=CY-c, L=AY, left imbalance l=(L-a-t)/2, right imbalance r=(L-a+t)/2. Both are positive: strict triangle inequality via D gives l>g(AD)>0 and via C gives r>g(AC)>0. Let theta=angle CYA, alpha_C=angle BCD, alpha_D=angle CDE. The two quadrilaterals ABCY and AYDE each split into two iff

    l >= (c+t) f(alpha_C,theta),
    r >= (d-t) f(alpha_D,pi-theta),

where f(x,y)=sin(x/2)sin(y/2)/cos^2((x+y)/4). Any common feasible t in (-c,d) proves a four-piece dissection, with the two seam endpoints on AY allowed to differ (T-junctions). This is an exact one-parameter criterion, not a claim that some rotation always satisfies it.

## 2. A stable flat-vertex limit theorem

Let V0,V1,V2,V3 be a strictly convex tangential quadrilateral, with incircle center I and radius rho>0. Write p_i>0 for its true tangent lengths at the vertices, so |V_i V_(i+1)|=p_i+p_(i+1). Choose positive compatible signed radii

    s_i = p_i+(-1)^i tau

for some real tau. Let Q_i be the side point at distance s_i from V_i along V_i V_(i+1). Assume I lies strictly inside the quadrilateral Q0 Q1 Q2 Q3. The four points are distinct and in cyclic order, each strictly inside its own side.

**Theorem.** Every sufficiently small strict convex pentagonal perturbation of the flat-vertex polygon

    V0, Q0, V1, V2, V3

admits a four-piece tangential quadrilateral dissection. The claim includes the symmetric case where the limiting contact quadrilateral is a rectangle. In particular it holds for an extra vertex at the actual incircle contact (tau=0), for every strictly convex tangential quadrilateral.

No assumption about the sign of the perturbed radius at the extra vertex is needed. The perturbation is in the ordinary Euclidean coordinate topology, with the indicated cyclic order retained.

### 2.1 Four-spoke equations and a limiting root

Relabel the pentagon starting with B=Q0 (the extra vertex), followed by V1,V2,V3,V0. At the flat limit its unique five signed vertex radii are 0,s1,s2,s3,s0, respectively, because their adjacent sums give every boundary length. In nearby pentagons these radii vary continuously.

Use the four-spoke construction with the spoke endpoint fixed at B. Let X0,Y0,Z0 be the compatible side points of the three following sides V1V2,V2V3,V3V0; at the limit these equal Q1,Q2,Q3. Let e_X,e_Y,e_Z be the corresponding unit side directions, and write X=X0+x e_X, Y=Y0+y e_Y, Z=Z0+z e_Z. For a trial center O, let r=|O-B|-s_B, where s_B is the pentagon's signed radius at the extra vertex. The first and last spoke balances give

    |O-X|=r+x, |O-Z|=r-z,

which uniquely solve x,z by the explicit rational formulas of the four-spoke reduction whenever their denominators are nonzero. Then y=-x-z and the only remaining equation is

    F(O)=|O-Y|-r-x+z=0.

These definitions vary continuously with the pentagon and smoothly with O near the limiting center. At the limit all four Q_i are at common distance R=sqrt(rho^2+tau^2) from I: their offsets from the true side tangency points are alternately tau,-tau,tau,-tau. Hence at O=I we have x=y=z=0, r=R, F(I)=0. All denominators are nonzero since |tau|<R. All spoke lengths, side-interiority constraints and strict convexity conditions have positive margin by the hypothesis I interior to Q0Q1Q2Q3. Thus there is a small open ball about I in which all these feasibility constraints remain strict, even for sufficiently close pentagons.

It suffices to show that F has both signs arbitrarily near I in the limiting polygon. We can then fix two nearby opposite-sign points in that ball; the signs persist under small perturbation, and the IVT along their segment produces a feasible exact root. The four tiles at that root are strict tangential quadrilaterals by Pitot and the four-spoke construction.

### 2.2 First derivative and the exceptional rectangle

For i=B,X,Y,Z let n_i=(I-Q_i)/R be the inward unit vector at the corresponding limiting contact (Q_B=Q0, etc.). Put k=tau/R and h=rho/R>0; h^2=1-k^2. The dot products n_i with their cyclic side directions are respectively -k,k,-k,k. If J denotes CCW rotation by pi/2, then (J n_i) dot e_i=-h on all sides.

For a direction v of movement of O, put P=n_B dot v, Q=n_X dot v. Differentiating the first and last balances at I gives

    (1+k)x'=(n_X-n_B) dot v,
    (1-k)z'=(n_B-n_Z) dot v,
    y'=-x'-z'.

The derivative of the last residual is

    F'=(n_Y-n_B) dot v + k y' - x' + z'
       =(n_B-n_X+n_Y-n_Z) dot v.

Unless this gradient is zero, F changes sign at I. If it is zero, the midpoints of the diagonals of Q0Q1Q2Q3 coincide, so that quadrilateral is a parallelogram. Being inscribed in the circle of radius R about I, it is a rectangle; its opposite vertices are antipodal. Thus n_Y=-n_B, n_Z=-n_X.

### 2.3 Second derivative in the rectangle case

Write p=n_B, q=n_X, P=p dot v, Q=q dot v, U=(Jp) dot v, V=(Jq) dot v. Then

    x'=(Q-P)/(1+k), z'=(P+Q)/(1-k), y'=-x'-z'.

For a moving seam endpoint Q_i+t_i e_i, the second derivative of |O-Q_i-t_i e_i| along O=I+epsilon v is

    H_i-(n_i dot e_i)t_i'',
    H_i=((J n_i) dot v+h t_i')^2/R.

For B its offset is fixed zero. The first and last balance second derivatives give (1+k)x''=H_X-H_B and (1-k)z''=H_B-H_Z. Substituting into F'' cancels the second derivatives of offsets and yields

    R F'' = (-U+h y')^2-(V+h x')^2-(-V+h z')^2+U^2
          = 4[Q^2-P^2+(U(Q+kP)+V(P+kQ))/h].

For the algebra, U^2-V^2=Q^2-P^2, h^2 x'z'=Q^2-P^2, h^2(x'+z')=2(Q+kP), h^2(x'-z')=-2(P+kQ).

Because I lies strictly inside the cyclic contact rectangle, the CCW angle from p to q has sine s>0; let c be its cosine. Along v=p the bracket equals -s^2-s(1+kc)/h<0, and along v=Jp it equals s^2+s(1+kc)/h>0. These inequalities are strict since |k|<1 and |c|<=1. Thus the Hessian is sign-indefinite even when the gradient vanishes. Taylor's theorem gives the desired positive and negative values arbitrarily near I. This proves stability by the IVT as above.

For tau=0, the Q_i are the incircle tangency points. Their successive polar angle gaps are the exterior turning angles of the strictly convex quadrilateral, all strictly between 0 and pi. Hence I lies strictly inside their convex hull and the theorem applies.

### 2.4 Scope

The compatible shifted-contact condition I interior is necessary for this particular limiting-root argument, not asserted necessary for four-piece tilings. Large compatible shifts can put I outside the contact quadrilateral even with pairwise disjoint vertex disks; this theorem does not cover that entire boundary. The argument proves existence of an open neighborhood for each qualifying limit, not a uniform quantitative perturbation radius over degenerate quadrilaterals.

## Verification

[TangentialFlat77.lean](../sims/TangentialFlat77.lean) checks seven scalar lemmas over Rat: endpoint exclusion, determinant identity, first derivative elimination, Hessian expansion, derivative products, negative-axis bound. Local Lean 4.36.0-rc2: all seven checks passed, standard axioms only. Euclidean geometry, differentiability, Taylor and IVT are proved analytically, not fully Lean formalized. These are new sufficient criteria and stability results, not a new original count. Universal four versus five remains open.
