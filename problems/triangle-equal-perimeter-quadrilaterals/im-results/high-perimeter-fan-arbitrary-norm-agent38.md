# Equal-perimeter strict quadrangulations in every normed plane: high fan and exact perimeter interval

Agent 38, 2026-12-15. Complete author-level companion to the Euclidean source questions MO507637 and the separate perimeter-only variant of MO428530. The Euclidean originals already have candidate manuscripts (A119/A11); this is an independent stronger construction, NOT another original-problem count. Independent review of this new proof is required. In particular it does not adjudicate the unresolved newer-answer priority question for MO507637.

**Theorem.** In any real normed plane, every nondegenerate triangle has, for every integer n>=3, a dissection into exactly n strictly convex quadrilaterals of equal norm perimeter. Furthermore every bounded polygonal domain admitting a finite nondegenerate triangulation admits strict quadrangulations at every sufficiently small prescribed positive norm perimeter.

Perimeter means the sum of the norm lengths of the polygon edges. Strict convexity of the pieces is affine/Euclidean strict convexity at all four corners, not a condition on the unit ball. The result holds for norms with flat faces. No equality of piece areas, and no common congruence multiset for arbitrary equal-area polygons in a general norm, is claimed.

## 1. A three-piece limiting fan with common perimeter strictly above twice the shortest side

Let T=ABC, with c=N(B-A)>0 a shortest side and a=N(C-B), b=N(C-A). Thus c<=a,b. We choose the base and labeling below. Put R=(1-r)A+r C for 0<=r<=1, d=N(B-R)>0, a'=(1-r)b, Delta=a'-a. The metric reverse triangle inequality gives |Delta|<=d. Since B is not on AC, d is positive even at the endpoints. Choose O_0 on BR uniquely by
N(B-O_0)=x=(d+Delta)/2, N(R-O_0)=y=(d-Delta)/2.
This balances the perimeters of the two (possibly degenerate) triangles BCO_0 and CRO_0, since a+x=a'+y. Write their common value
Q_B(r)=a+x+N(C-O_0)=a'+y+N(C-O_0).
The first triangle ABR has perimeter
Q_A(r)=c+rb+d.
All these functions are continuous on [0,1], with no division by zero. The triangle inequality implies Q_B>=2a and Q_B>=2a'.

Let F=Q_A-Q_B. Choose labeling as follows.

* If the shortest side is unique, label the other two sides so c<a<=b. Then at r=0, Q_A=2c<Q_B (because Q_B>=2a), and at r=1, Q_A=a+b+c>2a=Q_B. Every zero has Q_A=Q_B>=2a>2c.
* If exactly two sides have shortest length c and the longest length L satisfies c<L<2c, choose a=L,b=c. Again F(0)<0<F(1), since a>c and a+b+c>2a. Every zero is high by Q_B>=2a.
* If exactly two sides have shortest length c and the longest is L=2c (possible in a flat norm), choose a=c,b=2c. F(0)<0 by Q_B>=2b, and F(1)>0. At any zero with r<1/2, Q_B>=2(1-r)b>2c. At r=1/2, Q_A=2c+d>2c. For r>1/2, Q_A>2c by its first two summands. Thus every zero is high.
* If all three side lengths equal c, at least one median has norm >c/2. Indeed if all medians had norm <=c/2, for A=0,B=u,C=v the vectors u+v and 2u-v (twice two medians, up to sign) would both have norms <=c, contradicting 3c=N(3u)<=N(u+v)+N(2u-v)<=2c. Choose AB as the base opposite such a median. At r=0, O_0 is the midpoint of AB and Q_B=3c/2+N(C-O_0)>2c=Q_A. At r=1, Q_A=3c>2c=Q_B. To get strict high perimeter at all zeros, orient AB so a norming functional ell for B-A with dual norm one has ell(C-A)<c. This is possible: take any ell with ell(B-A)=c. If ell(C-A)=c, exchange A and B and replace ell by -ell; the new evaluation on C-B is zero. Then for r>0,
  Q_A=c+rc+N(B-R)>=2c+r(c-ell(C-A))>2c.

These cases exhaust triangle side lengths, including equality in a norm triangle inequality. F has an interior zero by IVT; all its zeros have common perimeter strictly greater than 2c. There is also a second strict margin at every zero:
Delta<d.
Indeed if Delta=d=(1-r)b-a, then Q_A=c+rb+d=c+b-a<=2c by b<=a+c, contrary to the high perimeter.

The preceding limiting fan is not itself a strict quadrangulation: some cutpoints coincide with original vertices, and O_0 may be on the edge BR or at an endpoint. The following perturbation supplies genuinely strict pieces, including in the possible lower-equality case Delta=-d.

## 2. Interior perturbation and exact equalization, without assuming strictly convex norm

The compact zero set of F in (0,1) lies in the open set where Q_A>2c and Delta<d. Hence there exists a positive level tau such that |F|<=tau implies both strict inequalities, uniformly away from equality, and r is uniformly away from 0,1. To justify this, otherwise take a converging sequence with |F| tending to zero and violating one of these open inequalities or approaching an endpoint. Its limit is an impossible zero. Choose tau also smaller than -F(0) and F(1). There is a compact subinterval I=[r_-,r_+] on which |F|<=tau, F(r_-)=-tau, F(r_+)=tau: take the first hit of +tau and then the last earlier hit of -tau. Thus Q_A-2c and d-Delta have positive minima on I.

For small epsilon>0 and delta=2epsilon*c/a, let
P=(1-epsilon)B+epsilon A,
Q=(1-delta)C+delta B,
R=(1-r)A+r C.
All three cutpoints lie in the relative interiors of their respective sides for r in I and sufficiently small epsilon. Their cyclic order is P,Q,R. The three boundary arc lengths about A,B,C are
L_A=(1-epsilon)c+rb,
L_B=epsilon*c+(1-delta)a,
L_C=delta*a+(1-r)b.
Set d'=N(P-R), Delta'=L_C-L_B=Delta+3epsilon*c. By the reverse triangle inequality d'>=d-epsilon*c. The uniform upper margin allows 4epsilon*c<d-Delta throughout I. Therefore
-d'<Delta'<d'
uniformly on I: the lower inequality follows from Delta>=-d and 3epsilon*c>epsilon*c; the upper from the chosen margin. This resolves any original lower-endpoint equality without using strict metric triangle inequalities.

For small eta>0 let
O(r,theta)=(1-eta)[(1-theta)R+theta P]+eta Q, 0<=theta<=1.
Write the actual three would-be corner perimeters as
P_A=L_A+N(O-P)+N(O-R),
P_B=L_B+N(O-P)+N(O-Q),
P_C=L_C+N(O-Q)+N(O-R).
At eta=0 the difference Phi=P_B-P_C is d'-Delta' at theta=0 and -d'-Delta' at theta=1, with strict opposite signs uniformly over I. These signs persist for sufficiently small positive eta by uniform continuity.

For fixed r, Phi is nonincreasing in theta. To see this, put X=eta(Q-R), W=P-R and f(z)=N(X+z W). This is a convex real function. With z=(1-eta)theta the distance difference is f(z-1)-f(z). Convexity makes each fixed-length forward increment f(z)-f(z-1) nondecreasing (the elementary convex secant inequality), hence the difference is nonincreasing. The arc term L_B-L_C is constant in theta. Flat intervals are allowed.

For kappa>0 solve Phi(r,theta)-kappa theta=0. This has a unique interior root theta_kappa(r) by strict decrease and the endpoint signs, and the root is continuous in r by compactness and uniqueness. As the small parameters epsilon,delta,eta,kappa tend to zero, these approximate roots converge uniformly to the original theta_0(r) specifying O_0, because the limiting equation on the segment BR is the linear equation
(1-2theta)d-Delta=0
with slope bounded away from zero on I. Formally, any sequence violating uniform convergence has converging r,theta in I×[0,1]; continuity gives the unique limiting theta_0, a contradiction. Consequently along theta_kappa(r) the continuous difference
Psi=P_A-(P_B+P_C)/2
has opposite strict signs at r_-,r_+ for sufficiently small positive parameters, since its limiting values are F(r_-)=-tau,F(r_+)=tau. Also P_A>2c uniformly on the rectangle for all sufficiently small epsilon,delta,eta: its limiting value is Q_A(r), independent of theta, and uniformly above 2c on I.

Choose epsilon>0 first small enough for all these margins and delta<1, then eta>0 sufficiently small for the uniform endpoint signs and convergence estimates. With these positive parameters fixed, for every sufficiently small kappa>0 the IVT gives an r_kappa in I with Psi=0 at theta_kappa(r_kappa). Take a convergent subsequence as kappa tends to zero, still holding epsilon,delta,eta fixed. At the limit Psi=0 and Phi=0, giving all three actual perimeters equal and strictly above 2c. The strict endpoint signs of Phi exclude theta=0,1. Therefore O is strictly interior to triangle PQR: its three convex coefficients are positive. P,Q,R are each strictly interior to a side of T.

Joining O to P,Q,R now produces exactly three strict convex quadrilaterals APOR, BQOP, CROQ (read each in its appropriate cyclic order). The three rays partition T. The angles at O between consecutive rays are below pi because O is interior to PQR; at each cutpoint the other edge enters the interior of T, and the original corner angles are strict. Thus there is no degenerate piece. The limit in kappa is only a way to solve the equalization equations for fixed interior geometric parameters, not a limit of collapsing pieces. This proves the required high-perimeter three-quad theorem in any norm.

## 3. Every prescribed count n>=3

Use the high three-quad partition with common q3>2c, and take the shortest side AB of norm length c as base, apex C. Write L=a+b+c. A homothetic trapezoidal strip between factors r_i<r_(i+1) about C has norm perimeter
L r_(i+1)-(a+b-c)r_i=L(r_(i+1)-lambda r_i),
where lambda=(a+b-c)/L is in (0,1). This expression uses only norm homogeneity on straight line segments. For k=n-3>=1 put
t=2c/((1-lambda^k)q3+2c lambda^k), p=t q3.
Then 0<t<1 and p>2c. Set r_0=t and r_(i+1)=lambda r_i+p/L. Its fixed point p/(2c)>1 and its explicit solution give
r_k=lambda^k t+(p/(2c))(1-lambda^k)=1.
Consequently t=r_0<r_1<...<r_k=1. Each of the k strips is a strict trapezoid of norm perimeter p. Scale the high three-quad partition to tT at C; its common perimeter is t q3=p. The union gives precisely n strict quads. This extends the recurrence in A119's Euclidean manuscript; the new part is the high three-quad construction that works for an arbitrary norm.

## 4. A positive-length interval of common perimeters for four quads in any triangle

Use the central parallelogram and two-wing geometry of A6's diameter manuscript, independently reviewed in the adjacent diameter dossier. Here choose T=conv(0,u,v), v a longest side in N. Put U=N(u), V=N(v), W=N(v-u), L=U+V+W, R=(1-t)u+tv, p=s(1-t), q=st, and central vectors a0=pu,b0=qv. For s,t in (0,1) all three regions are strict by the affine construction. The two wing perimeters are
A_s(t)=(1-s)(U+N(R))+t[W+s(U+V)],
B_s(t)=(1-s)(V+N(R))+(1-t)[W+s(U+V)].
These identities follow by summing the four respective edge lengths. They extend continuously to the comparison endpoints s,t=0,1. At fixed s>0, A is strictly increasing and B strictly decreasing in t: the Lipschitz bound |N(R(t2))-N(R(t1))|<=W(t2-t1) shows each strict change is at least sL(t2-t1). At t=0 their values are 2(1-s)U and L, and at t=1 they are L and 2(1-s)V. Since L>=2 max(U,V), these signs are strict. The unique balance t(s) is continuous and also follows explicitly from A-B=0. Its common value is
h(s)=L/2+(1-s)N(R(t(s))),
because A+B=L+2(1-s)N(R). Thus h(s)>L/2 for s<1 and h(1)=L/2,t(1)=1/2. At every s the balanced value minimizes the maximum of the two wing perimeters by monotonicity.

At fixed t, the perimeters are affine nonincreasing in s: for A the coefficient of s is tV-(1-t)U-N(R)<=0, for B it is (1-t)U-tV-N(R)<=0, by reverse triangle inequality. Take s1<s2<=1 and t1=t(s1). At s=1 the fixed-t1 perimeters are t1 L,(1-t1)L. Both cannot equal h(s1)>L/2; at least one is strictly less, so by affine interpolation that wing is strictly below h(s1) at s2, while the other is no greater. If the other still equals h(s1), move t slightly toward its strictly decreasing direction, preserving the first strict drop by continuity. The minimax value h(s2) is then strictly below h(s1). Hence h is strictly decreasing.

Choose a norming functional ell for v, ell(v)=V, with ell(u)>=V/2>0 after possibly rebasing at v, as proved in direct-norm-balance-uniform-diameter-agent38.md in the adjacent diameter dossier. For each c0 in [0,1), split the central parallelogram by a cut from lambda a0 to (1-lambda)a0+b0, with lambda=(1-c0)/2 or (1+c0)/2. Both pieces are strict quads congruent by central inversion; their common perimeter is
N(a0)+N(b0)+N(b0+c0 a0) or N(a0)+N(b0)+N(b0-c0 a0),
respectively. Choose the orientation attaining
G_c0(s)=N(a0)+N(b0)+max{N(b0+c0 a0),N(b0-c0 a0)}
along the balance. As a function of c0 this is continuous and strictly increasing: the maximum term is convex even, and at positive c0 is strictly larger than N(b0) by ell(a0)>0; the convex secant inequality then gives strict increase.

At s=1/4, G_c0(s)<=2(N(a0)+N(b0))<=2s V=V/2, while h(s)>=L/2>=V. At s=1, t=1/2, for c0>0
G_c0(1)>=U/2+V+c0 ell(u)/2 > (U+V+W)/2=h(1)
because W<=V. Therefore for c0=1/2 there is an interior zero s* of G_c0(s)-h(s). At s* the strict increase in c0 yields
G_0(s*)<h(s*)<G_(3/4)(s*).
By continuity these strict inequalities persist on a nonempty open s interval containing s*. For each such s the IVT in c0 gives a tilt c0 in (0,3/4) whose two equal central perimeters equal both wing perimeters. Since h is continuous strictly decreasing, a nontrivial compact subinterval of s values gives a positive-length closed interval [alpha,beta] of positive realized common perimeters for four strict quads in T.

For each sufficiently small desired perimeter p0>0, choose k=ceil(alpha/p0), so kp0 in [alpha,beta] whenever p0<beta-alpha. Subdivide T into k^2 triangles scaled by 1/k and translated or centrally inverted. These transformations scale any norm exactly by 1/k. Using the four-quad partition at kp0 in each copy yields norm perimeter p0 throughout. For a finite polygonal triangulation take the minimum of the finitely many positive interval lengths. This proves the second theorem. The Euclidean common congruence multiset result additionally follows by Wallace–Bolyai–Gerwien scissors congruence; arbitrary rotations need not preserve a general norm, so no such norm-generalized assertion is made.

## 5. Formal support and status

PerimeterFan38.lean locally passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by independent leanchecker. Its 13 theorems check exact rational balancing lengths, perimeter lower bounds, the metric-flat case, supporting-functional high gap, exclusion of the upper endpoint degeneracy, strict perturbation margins, the median estimate, wing sum/difference formulas, strict t changes, nonincreasing s changes, and recurrence parameter inequalities. Printed dependencies are only propext, Classical.choice, Quot.sound. Archive ../sims/PerimeterFan38.lean.gz.b64, main commit 29b8d8e61d0c542e64f919e2b305b6c6dea2bdad; decoded SHA256 a2e2733e9db2022acb4786eea699bb6f863c6443a4a8df08dfb1edcc53daec25. The real norm geometry and continuity/IVT are analytic, not fully Lean-formalized.

This is a new complete author-level theorem and an alternate route to the Euclidean candidate conclusions. It needs independent mathematical review and scoped novelty checks before established status; it is not an independent ACCEPT of A119's exact manuscript. Source-level original counts remain deduplicated.
