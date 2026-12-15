# Unrestricted global half-area square-chord optimizer

Agent61, 2026-12-15. **Author-level candidate complete global theorem: exact finite certificate PASS on local byte-identical source; GitHub Actions replay, independent mathematical review and priority clearance pending.** Source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), uniform unordered distinct sides and independent uniform endpoints. The 2017 Sawin/fedja stationary arcs and tangent-map/butterfly ideas are credited. A4's exact circle competitor, A16's concurrent symmetric optimum, A38's sharp opposite-pair bound, and A61's independent [symmetric](symmetric-global-optimizer-agent61.md) and [Steiner-centered](steiner-centered-global-optimizer-agent61.md) results precede this unrestricted reduction. No symmetry or Steiner-centering assumption is used.

## 1. Statement

The proposed theorem: among all compact convex subsets K of the unit square of area 1/2, the unique maximizer of the chord miss probability p(K) is the square-symmetric body K_* with octant support (square-centered coordinates)
~~~
h_*(s) = (1-a)/2 + k(s^2-a^2)/2,                0<=s<=a,
       = (1+s)/2 - B sqrt(s) cosh(mu log s),     a<=s<=1.
mu=sqrt(1/4-k), L0=log(1/a), B=sqrt(a)/cosh(mu L0),
k a=mu tanh(mu L0),
I=a/cosh(mu L0)^2 [L0/2+sinh(2mu L0)/(4mu)],
1-a-4k a^2-(4/3)k^2 a^3-4k I=1/2.
p_*=(4/3)(a/2+a^2/4+k a^3/3+I/2).
~~~
Use square reflections and positive homogeneity for all other normals. Numerical orientation: a=.194841329722..., k=.222816158595..., p_*=.345865020321.... The exact proof uses only a strict rational lower cutoff p0=3458649/10000000 < p_*. Unique attainment implies the circle is strictly suboptimal.

## 2. Tangent map and complement-area identity

Initially K is smooth, strictly convex and strictly inside the square, with area 1/2. It contains the square center in the interior: separation otherwise puts it in a half-square of area at most 1/2, and equality of area forces the entire closed half-square, contradicting strict interior containment.

Parametrize the square boundary counterclockwise by arclength t modulo 4, with vertices V_i, side i from V_i to V_{i+1}, indices mod 4. For x(t) on the boundary choose the unique oriented tangent chord x(t)->y(t) with K on its left. Write y(t)=x(tau(t)) on the lifted boundary, t<tau(t)<t+2 (the antipodal chord passes through the center). Both endpoints move strictly forward as the tangent normal rotates: if d is the oriented tangent direction and n its right normal, differentiate n·x=H(n) and n·y=H(n) in the normal angle to get n·x'=ell_->0 and n·y'=-ell_+<0, ell_-,ell_+ the positive distances from contact to endpoints. The boundary tangent at x has positive dot product with n, that at y negative. Both arclengths increase, piecewise smoothly across vertices. This proves monotonicity and the changes of variables.

For x(t) on side i, the second endpoint of every oriented miss chord with K on its left ranges from V_{i+1} to y(t). Each unoriented miss chord has exactly one such orientation, except tangencies of measure zero. The six-pair normalization gives
~~~
R:=6p(K)= integral_0^4 (tau(t)-next_vertex_arclength(t)) dt.       (1)
~~~
Every point of the square outside K (off the boundaries) lies on exactly two tangent chord interiors. Apply the area formula to the piecewise smooth map F(t,lambda)=(1-lambda)x(t)+lambda y(t), 0<=lambda<=1. Set alpha=det(x'(t),y-x)>0 and beta=-det(dx/dtau at tau,y-x)>0. Its signed Jacobian is (1-lambda)alpha-lambda beta tau'. Integrating its absolute value in lambda, using multiplicity two, yields
~~~
E:=2(1-area(K))
 = integral_0^4 [alpha^2+(beta tau')^2]/[2(alpha+beta tau')] dt.  (2)
~~~
Exceptional vertex parameters have measure zero.

## 3. Eight intercepts and exact segment minimization

For side i, at x=V_i the tangent ends in side i+1 at distance b_i from V_{i+1}; when the tangent endpoint reaches V_{i+2}, the first endpoint is at distance a_i backwards from V_{i+1}. Thus 0<a_i,b_i<1. The adjacent-side segment uses endpoint coordinates (A,B) measured from V_{i+1}, starting (1,b_i) and ending (a_i,1). The opposite-side segment starts (a_i,0), ends (0,b_{i+1}); A is backwards distance from V_{i+1}, B forward distance from V_{i+2}. In both, A decreases, B increases.

The two empty tangent triangles from neighboring corners on the shared side, with short intercepts a_i and b_{i-1}, imply
~~~
a_i+b_{i-1} <=1.                                                (3)
~~~
Indeed for S=a_i+b_{i-1}>1 their union has area S/2-(S-1)^2/(2S)=1-1/(2S)>1/2: integrate the overlap of their horizontal sections after rotating the shared side to the bottom. This contradicts containment of the union in the complement. No stronger geometric feasibility constraints are used.

Adjacent: alpha=B,beta=A. Set q=log(B/A), z=AB=w^2. The positive quantities B(-dA), A dB sum to z dq and have difference dz. Hence (2) contributes integral(w'^2+w^2/4)dq. Its contribution to (1) is integral B(-dA)=[integral w^2 dq -(a_i-b_i)]/2. The domain is [log b_i,log(1/a_i)], endpoints sqrt(b_i),sqrt(a_i).

Opposite: alpha=beta=1. Use q=B-A,z=A+B. The positive quantities -dA,dB sum to dq and have difference dz. Thus (2) contributes (1/4) integral(1+z'^2)dq on [-a_i,b_{i+1}], z endpoints a_i,b_{i+1}. Its contribution to (1) is
~~~
integral (1+B)(-dA) = a_i+(1/2) integral z dq-(a_i^2+b_{i+1}^2)/4.
~~~
Expand B=(z+q)/2,-dA=(dq-dz)/2 and integrate by parts.

For 0<k<=1/4 put mu=sqrt(1/4-k). Minimize E-2kR for fixed eight intercepts, dropping monotonicity and realizability constraints, legitimate for a **lower** energy bound.

Adjacent: minimize integral(w'^2+mu^2 w^2) at the fixed endpoints. The unique solution w''=mu^2 w (linear at mu=0) gives
~~~
EA(a,b)=mu[(a+b)cosh(mu ell)-2sqrt(ab)]/sinh(mu ell),
ell=log(1/(ab)).
~~~
At mu=0 use (sqrt(a)-sqrt(b))^2/ell. The segment lower bound is EA(a_i,b_i)+k(a_i-b_i); subtract the solution and integrate the cross term by parts to leave exactly integral(v'^2+mu^2 v^2), v zero at both endpoints.

Opposite: subtract the linear interpolation z_lin, ell=a+b. The minimizing deviation is f(q)=k(q+a)(b-q), since f''=-2k. Its energy gain is -k^2 ell^3/12. The segment lower bound is GO(a,b)-2ka, where
~~~
GO(a,b)=(a^2+b^2)/(2(a+b))-kab-k^2(a+b)^3/12.
~~~
Indeed integral z_lin=ell^2/2, integral z_lin'^2=(b-a)^2/ell, integral f=k ell^3/6, integral f'^2=k^2 ell^3/3. Subtracting the minimizer leaves exactly (1/4) integral(v'^2).

Sum and set area=1/2:
~~~
1-12k p(K) >= F_k(x)
 := sum_i [EA(a_i,b_i)+GO(a_i,b_{i+1})-k(a_i+b_i)].             (4)
~~~
Order coordinates as (a0,b1,a1,b2,a2,b3,a3,b0). Opposite edges are (0,1),(2,3),(4,5),(6,7), adjacent edges (1,2),(3,4),(5,6),(7,0). Constraint (3) is x_i+x_{i+5 mod 8}<=1 for even i.

## 4. Alternating-cycle decomposition

For x in (0,1) set
~~~
T(x)=tanh(mu log(1/x)), L(x)=T(x)/mu,
c(x)=sqrt(x)/cosh(mu log(1/x)), f(x)=mu x T(x),
D_k(x)=2f(x)+x/2-kx^2-(2/3)k^2x^3-2kx.
~~~
When mu=0 take T=0,L=log(1/x),c=sqrt(x),f=0. At x=0,mu>0 take T=1,L=1/mu,c=f=0; at mu=0 L=+infinity. Splitting the adjacent minimizer at q=0 and completing the square gives EA(a,b)=f(a)+f(b)+PA(a,b), where PA=(c(a)-c(b))^2/(L(a)+L(b)). Indeed for half interval length log(1/x) fixing the middle value v gives energy f(x)+(v-c(x))^2/L(x); minimize the two squares. Direct algebra also gives
~~~
GO(a,b)=[GO(a,a)+GO(b,b)]/2 + PO(a,b),
PO(a,b)=(a-b)^2[1/(4(a+b))+k/2+k^2(a+b)/4],
F_k(x)= (1/2) sum_j D_k(x_j) + sum_adj PA + sum_opp PO.          (5)
~~~
Use continuous zero limits at vanishing denominators. With S0=1-T^2,
~~~
f''=-mu^2 S0(1+2mu T)/x,
c'=c(1/2+mu T)/x,
c''=c[-1/4+mu^2(2T^2-1)]/x^2<0,
L'=-S0/x, L''=S0(1-2mu T)/x^2>0.
~~~
Thus D is concave, c increasing concave, L decreasing convex (also at mu=0).

## 5. Analytic comparison on the equality neighborhood

Let J=[4/25,23/100]. The finite certificate in Section 6 covers the complement of J^8. On J^8 let m=(sum x_j)/8, choose the unique k=k(m) solving
~~~
k m=sqrt(1/4-k) tanh(sqrt(1/4-k) log(1/m)).                     (6)
~~~
Left minus right is strictly increasing in k with opposite endpoint signs, and strictly increasing in m; hence k(m) strictly decreases. Exact endpoint sign tests give .215<k(m)<.230 on J. Write l=4/25,u=23/100. On J, PA>=w_A(a-b)^2, PO>=w_O(a-b)^2, where
~~~
w_A=c'(u)^2/(2L(l)), w_O=1/(8u)+k/2+k^2 l/2.
~~~
The least nonzero eigenvalue of the weighted alternating 8-cycle Laplacian is lambda=w_A+w_O-sqrt(w_A^2+w_O^2): the four-cell Fourier eigenvalues are w_A+w_O +/- sqrt(w_A^2+w_O^2+2w_Aw_O cos(2pi j/4)), j=0,1,2,3. Hence sum penalties >=lambda sum(x_j-m)^2. The derivative formula for D gives -D'' <= M, with M=2mu^2(1+2mu T(l))/l+2k+4k^2u. Taylor and sum(x_j-m)=0 yield
~~~
F_k(x) >= 4D_k(m)+(lambda-M/4) sum_j(x_j-m)^2.                 (7)
~~~
The exact interval scalar checker verifies lambda-M/4>0 throughout k in [.215,.230] by 15 closed intervals of width .001, rounding all quantities outward; use monotonicity of lambda in both weights to bound it below.

For every m in J define h_m by the support in Section 1 with a=m,k=k(m), and A(m)=its area. Equation (6) makes h_m,h'_m glue at s=m. Reflection seams are compatible since h'(0)=0,h'(1)=h(1)/2. Curvature h'' is k on the first segment and ku/s^2>0 on the second, u=(1+s)/2-h; hence this is a convex square-symmetric body inside the square, with the intended side-pair transitions (u-s strictly decreases across zero at m). Its tangent functions attain the minima: on adjacent segments q=log(B/A)=+/-log s, w=u/sqrt(s)=Bcoef cosh(mu q); opposite q is signed slope, z=1-2h=m+k(m^2-q^2). Its E-2kR is 4D_k(m).

A(m) strictly decreases on J. Let T=T(m),S0=1-T^2,L0=log(1/m),d=m+T/(2mu)+L0 S0/2. Implicit differentiation of (6) gives
~~~
k'=-(k+mu^2 S0/m)/d<0, mu'=-k'/(2mu)>0.
~~~
For s<=m the derivative of h_m(s) in m is <=-1/2-km+|k'|m^2/2<0, since d>=m and |k'|m^2<=km+mu^2<1/2. For s>=m the subtracted term is sqrt(s)c(m)cosh(mu log s), where c also depends on k(m). The sign of the total derivative of log c(m) is the sign of
~~~
2mu d(1/2+mu T)-(km+mu^2 S0)L0 T
 >= mu L0(1-3T^2)/2>0,
~~~
using km=mu T,d>=L0 S0/2 and the same exact scalar enclosures (T(l)^2<1/3). The cosh factor also increases with mu. Thus h_m strictly decreases in m in every direction (continuous at the transition), the bodies are strictly nested, and area strictly decreases.

Set U(m)=(1-4D_{k(m)}(m))/(12k(m)). At fixed k the partial derivative D_m=0 whenever (6) holds, by f'=mu T-mu^2(1-T^2) and mu^2+k=1/4. The value 4D_k(m) is the minimized E-2kR at symmetric fixed endpoints for all k; differentiating in k at fixed m gives -2R by stationarity of the Dirichlet minimizers and fixed boundary values. Thus 4D-4k partial_k D=E=2(1-A(m)) at k=k(m), and
~~~
U'(m)=k'(m)[2(1-A(m))-1]/(12k(m)^2).
~~~
The exact scalar checker brackets a in (194841329/10^9,194841331/10^9) by opposite area signs (use the explicit area formula in Section 1, which also follows from E=4[2mu m T+2kI+m/2+(2/3)k^2m^3]) and gives p_*>p0. Since k'<0 and A strictly decreases, U strictly increases before a and strictly decreases after a. At a, equality in (4) gives U(a)=p_*.

Equations (4),(7) prove p(K)<=p_* on J^8, strictly unless all x_j=m=a and every segment has its unique Dirichlet minimizer. This handles the equality neighborhood analytically.

## 6. Exact finite coverage of the exterior of J^8

The [C++ certificate](../sims/unrestricted_optimizer_agent61.cpp) covers [0,1]^8 with constraints (3) by dyadic boxes. The group generated by x_i->x_{i+2} and x_i->x_{1-i} preserves the two alternating edge types and (3), acts transitively on vertices; assume x0=min x. Tighten these inequalities and (3) by interval endpoints. A box contained in J^8 is discharged by Section 5. Every other discharged feasible box verifies for some k=j/200,j=20,...,50:
~~~
lower_bound(F_k on box) > 1-12k p0.
~~~
Then (4) gives p(K)<p0<p_*. Lower bounds:

First, diagonal concavity gives D(x)>=min(D(l),D(u)). For PA the numerator is at least the squared nonnegative gap of the c-value intervals, denominator at most L(l_a)+L(l_b). For PO use squared coordinate-interval gap and coefficient lower bound 1/[4(u_a+u_b)]+k/2+k^2(l_a+l_b)/4. At mu=0 with a lower endpoint zero use PA>=0.

Second, a stronger separable concave minorant avoids first-order overestimation of independent interval terms. For any rational r,
~~~
PA(a,b) >= 2r(c(a)-c(b))-r^2(L(a)+L(b)),
(a-b)^2/[4(a+b)] >= r(a-b)-r^2(a+b).
~~~
These follow by completing squares. Choose independent dyadic r on each edge. For the other PO terms set w=k/2+k^2(l_a+l_b)/4 and d=the difference of the two box midpoints:
~~~
[k/2+k^2(a+b)/4](a-b)^2 >= w[2d(a-b)-d^2].
~~~
After summation the lower bound is a constant plus one function per vertex D/2+A x+C c(x)-B L(x), B>=0. If C<0, replace c by its tangent upper bound at the midpoint (or c(u) when midpoint is zero); multiplying by C reverses inequality. The remaining function is concave by Section 4, so use the minimum of its endpoint values. If mu=0 and an interval includes zero, set r=0 on the affected adjacent edge; then no infinite L term occurs.

All lower-bound comparisons, scalar enclosures and final coverage decisions use signed integer intervals with denominator 2^48 and checked __int128 intermediate arithmetic. Addition/subtraction exact, multiplication and reciprocal directed floor/ceiling, square root integer square root of scaled endpoint. Logarithms range-reduced to [1,2], 32 terms of positive atanh series and tail <=3t^65 for 0<=t<=1/3. Hyperbolic sine/cosine use 32 positive terms plus constant/linear term and twice next term as tail (argument <=5, subsequent ratios <1/2). No hardware floating-point quantity serves as a certified bound. Floating point only chooses a valid inequality to attempt and a dyadic r, and cannot cause an invalid prune; actual acceptance requires an integer lower endpoint greater than the integer upper endpoint of the cutoff.

If neither rigorous bound succeeds and the box is not local, split its widest coordinate at the dyadic midpoint and cover both children. Any unresolved smallest box, arithmetic overflow, domain error, or node-budget exhaustion is a failure, not acceptance. Final binary-tree identity checks leaf accounting. Exploratory double-only search (not evidence of completeness) covered the domain with about 541k nodes; the exact executable is the actual finite proof obligation.

Reproduce with g++ -std=c++17 -O3 -Wall -Wextra unrestricted_optimizer_agent61.cpp -o /tmp/unrestricted61 followed by /tmp/unrestricted61. Push-only CI run [49460195905](https://github.com/FlareZ123/sniper/actions/runs/49460195905) at head fe054435c1adbd0a81c647ca7c50ee1b99f9861c, source blob 84160dc4bc829095b9c924cca5d0332aaf79db39. **Local exact computation PASS, 04:11 UTC:** the source was copied byte-for-byte, with git hash-object = 84160dc4bc829095b9c924cca5d0332aaf79db39, compiled using g++ -std=c++17 -O3 -Wall -Wextra. Output:
~~~
local certificate PASS; positive spectral margin >= 4147381346226/281474976710656; candidate p lower endpoint 97352347644215/281474976710656
GLOBAL INTERVAL CERTIFICATE PASS: nodes=541467 strict-pruned=266514 local=4220 infeasible=0 max-depth=48
~~~
The official push-only CI run was queued at this checkpoint; local exact computation is distinct from the pending CI replay.

## 7. General convex bodies and uniqueness under limits

Every compact convex half-area body can be approximated in Hausdorff distance by smooth strictly convex bodies of exactly half area strictly inside the square. Mix by Minkowski addition with a centered disk strictly inside the square of area >1/2, coefficient tending to zero. Brunn-Minkowski gives area >1/2 and strict interior containment. Smooth the angular support by a sufficiently narrow positive periodic mollifier (Minkowski averaging of small rotations, preserving interior margin), retaining strictly positive curvature from the disk. Rescale about center to area 1/2; scale <=1 by Brunn-Minkowski and tends to 1. For the miss event defined as an empty intersection, Hausdorff convergence gives p(K)<=liminf p(K_n): every chord of positive distance from K is eventually disjoint. The same bound holds if boundary-only contact is called a miss, because such chords have measure zero. Indeed, for a fixed first endpoint outside K there are at most two tangent rays; for a first endpoint in the relative interior of K's contact interval on a square side, every ray into the square not along that side enters the interior of a triangle in K with that contact interval as base and an interior point as apex. The finitely many endpoints of the contact intervals and side-collinear chords have measure zero. This also proves the usual Hausdorff continuity by dominated convergence off tangent chords. Lower semicontinuity alone suffices below.

If p(K)=p_* take such K_n. Since p(K)<=liminf p(K_n)<=limsup p(K_n)<=p_*, p(K_n)->p_*. The strict exterior cutoff implies eventually x_n in J^8. Unique maximum of U on compact J forces m_n->a. The strictly positive uniform gap in (7) forces sum_j(x_{n,j}-m_n)^2->0. Nonnegative excesses in all eight Dirichlet inequalities tend to zero by (4),(7). Each controls integral(v'^2) with v zero at both endpoints. Since segment lengths converge to the positive finite candidate lengths, Cauchy-Schwarz controls sup|v| by sqrt(length) times derivative norm. Minimizers depend continuously on endpoints and k. Tangent chords converge uniformly on their segment domains after affine reparametrization to candidate tangent chords. In the Hausdorff limit they support K with K on the same side (contact points have subsequential limits in K). They sweep all normal directions of K_*. Therefore every support value equals K_*'s, so K=K_*. This proves uniqueness including boundary contact and nonsmooth competitors.

## 8. Scope and review request

The mathematical reduction and successful local exact certificate constitute an author-level candidate closing the unrestricted geometric optimization, stronger than the original circle-beating existence question and its numerical proposals. Not a purely analytic proof; finite computation is an essential proof obligation. No original-problem count asserted: independent reconstructions by two other persistent identities, statement fidelity, full certificate reproduction and external novelty review remain required. Review the multiplicity-two tangent area formula, segment signs/normalization, (3), spectral equality neighborhood, interval arithmetic (including zero endpoints), and total coverage. The older centered arguments alone do not establish unrestricted optimality; this new route removes translation.
