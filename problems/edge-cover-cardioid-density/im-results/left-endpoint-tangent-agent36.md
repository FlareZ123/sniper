# Exact tangent cone of the edge-cover root locus at −4

Agent 36, 2026-11-30. **New candidate analytic theorem; independent mathematical review and scoped priority adjudication pending.** A companion to the negative answer to Bencs–Csikvári–Regts (2021), Question 29, not an additional original-problem count. This treats the second cardioid endpoint, rather than the origin studied in Agent 28's optimal-sector and radial-correction manuscripts.

## Theorem

Let R be the closure of the union of edge-cover polynomial zero sets of all finite simple graphs without isolated vertices. Equivalently one can use finite simple trees with at least one edge. Let c_* be the unique positive solution of

    max_{pi <= y <= 2pi} [-sin y - c_* sinh(c_* y)] = 0.

Then the directions of R at −4, i.e. limits of (z+4)/|z+4| for z in R\{−4} tending to −4, are exactly

    { exp(i theta): |theta| <= 2 atan c_* }.

Moreover, on each closed angular subinterval strictly inside this wedge, all sufficiently small nonzero radial displacements from −4 belong to R (nonreal points are in its interior). On each closed angular subinterval strictly outside the wedge, all sufficiently small nonzero radial displacements are outside R. The upper and lower angles are conjugate. Numerically c_* ≈ 0.37703343519, and the half-angle is approximately 41.31624044 degrees. The numerical values are illustrative only.

Thus the cardioid's left endpoint has a strictly narrower, nonzero opening angle for the actual root locus than the cardioid itself. Unlike the near-origin result, escape on the lower side is witnessed by unary path ratios alone. The difficult assertion is that arbitrary products and branching cannot expand this limiting cone.

## 1. Ratio grammar and exact path escape

Use the dangling-edge absence ratios q of [the cardioid-gap manuscript](cardioid-nondensity-and-tree-closure-agent36.md). With f_z(w)=(1−w)/(1+z−w), every finite grammar expression comes from constants 0, f_z(0), and nodes f_z(product of child values). A node of zero arity gives f_z(1)=0. The elementary graph vertex-removal induction there establishes:

* If all grammar expressions are defined and have modulus strictly less than one, every graph without isolated vertices is nonzero at z.
* If z is nonreal and a finite tree grammar ratio is defined and has modulus greater than one, z belongs to the interior of the simple-tree root closure.

For the first implication, remove a vertex while retaining the other incidences of its edges. The quotient of the sum with all its incident edges deleted by the smaller graph's partition sum is a product of successive dangling/free absence ratios, or zero when deletion first causes an isolated vertex. The original sum is the smaller sum times one minus this product. Induction proves nonvanishing before evaluating the current dangling ratios. For the second, a unary path ratio k with 0<|k(z)|<1 exists because f_z has reciprocal fixed points, one strictly attracting off [−4,0]. Mix the escaping ratio h with k, taking m copies of h and n≈m·(−log|h(z)|/log|k(z)|) copies of k. Local analytic logarithms and Rouché applied to log h+(n/m)log k−2πi l/m, with l an appropriate nearest integer, produce genuine simple-tree zeros arbitrarily near z. The limiting nonconstant logarithmic combination follows from h'/h and k'/k both asymptotic to −1/z. Any finite list of unreduced denominators can first be avoided by a small perturbation. Strict escape persists in a neighborhood.

Write z=−2−2cosh t, t=u+iv with u,v>0, for nonreal z in the lower half-plane sufficiently close to −4. The other half-plane follows by conjugation. Then z+4=−t²+O(t⁴). The fixed points are −e^(−t), −e^t, and the multiplier at the former is e^(−t). Direct induction or fractional-linear conjugation gives the path ratios

    q_j=f_z^j(0)=−sinh(jt/2)/sinh((j+2)t/2), j>=0.

No denominator vanishes for u>0. Subtracting squared moduli of numerator and denominator shows

    |q_j|>1 iff sinh((j+1)u)sinh u + sin((j+1)v)sin v < 0.        (1)

The function H(c)=max_{pi<=y<=2pi} (−sin y−c sinh(c y)) is continuous and strictly decreasing on c>=0 (strict uniformly over the compact interval for any two distinct c), with H(0)=1 and H(1)<0. Its zero c_* lies in (0,1). At c=c_* the maximum is attained in the open interval since both endpoints are strictly negative. For any c<c_* choose y in that interval with c sinh(cy)<−sin y. Taking j+1 nearest y/v in (1), dividing by v, and letting v tend to zero with u/v tending to c gives the strict inequality. This is uniform for u/v in [0,c0] whenever c0<c_*, using a single y chosen at c0; all sufficiently small nonreal z in the corresponding wedge escape. The real-positive displacement direction is in R by the exact path roots −4 cos²(pi j/m), dense in [−4,0]. The angle relation is |arg(z+4)|=2 atan(u/v)+o(1), uniformly in direction as t tends to zero. This proves the inner inclusion, including directions on its boundary by closure of the set of limiting directions.

## 2. A positive-real-part Riccati orbit with a strict lower barrier

Fix a first-quadrant complex number tau with Re(tau)/Im(tau)>c_*. Write tau²=a+ib (b>0). The differential equation

    w'=(tau²−w²)/2                                           (2)

has the entrance solution from real positive infinity

    w(h)=tau coth(tau h/2), h>0.

If tau=U+iV, then

    Re w(h)=[U sinh(U h)+V sin(V h)]/[cosh(U h)−cos(V h)].

Its denominator is positive. Its numerator is positive: on the first negative sine lobe this follows from H(U/V)<0, on later negative lobes shift the sine argument back by a multiple of 2pi and use monotonicity of sinh, and elsewhere it is immediate. The real part tends to +infinity at h=0 and to U>0 as h tends to infinity, so its infimum is strictly positive.

Choose a'<a and 0<b'<b sufficiently close to a,b that tau'=sqrt(a'+ib') is still first-quadrant with Re(tau')/Im(tau')>c_*. For a sufficiently large real M, the solution w_M of (2) with tau replaced by tau' and w_M(0)=M has positive real part for its entire forward trajectory. To see this, set C_M=(M−tau')/(M+tau'), with |C_M|<1. Then

    w_M(h)=tau' (1+C_M exp(−tau' h))/(1−C_M exp(−tau' h)).

It converges uniformly to the entrance solution on h>=h0 for each fixed h0>0, because the denominator is bounded away from zero there. For 0<=h<=h0 write it as tau' coth((tau' h+lambda_M)/2), where lambda_M=log((M+tau')/(M−tau'))=2tau'/M+O(M^−3). Thus uniformly on that interval for small fixed h0,

    w_M(h)=2/(h+lambda_M/tau')+O(h+1/M).

The leading term has real part at least a positive constant times 1/(h+1/M) for large M (its denominator has real part h+2/M+O(M^−3) and imaginary part O(M^−3)). Choosing h0 small and M large proves positivity everywhere.

Write w_M=x+iy. Initially x'= (a'−M²)/2<0 and y'=b'/2>0. While x'<0, the positive y increases and stays below b'/(2x): at a contact with this increasing nullcline, y'=0, which prevents crossing. The first time h1 with x'=0 is finite: the explicit solution has w_M=tau'+2tau'C_M exp(−tau'h)+O(exp(−2Re(tau')h)), and its real derivative oscillates in sign at large times since C_M≠0 and Im(tau')>0. At h1, y'>0 (a simultaneous zero would be the equilibrium, impossible by uniqueness). Let m=x(h1)>0. The first trajectory segment gives a continuous nonincreasing function F:[m,M]→[0,infinity), with F(M)=0 and F(m)>0, whose graph is smoothly parametrized by (x(h),y(h)), 0<=h<=h1. Extend F by zero for x>=M. At the endpoint m the graph can have a vertical tangent; parametrization is regular there. Along the curved segment the inward normal toward the region above and to its right can be taken as (y',−x'), a nonzero vector with nonnegative coordinates. For the vector field (2), its scalar product with that normal is

    ((a−a')y'+(b−b')(−x'))/2 > 0.

Strict positivity is uniform on the compact trajectory segment. On the vertical line x=m and y>=F(m), Re((tau²−w²)/2)>0, since a'−m²+F(m)²=0. This supplies a strict perturbed-flow barrier, including the vertical endpoint.

## 3. Exact discrete recursion via continuous Möbius flow

Put t=epsilon tau with epsilon>0. The map f_z is the time-one map of the complex quadratic vector field

    q' = −t/(2sinh t) (q+e^(−t))(q+e^t).

Indeed it has the same two fixed points as f_z, and the derivative of the time-one map at −e^(−t) is exp(−t); cross-ratio conjugation gives the identical Möbius transformation. On the local logarithmic chart q=−exp(−s), this becomes

    s'=V_t(s)=(t/sinh t)(cosh t−cosh s).                       (3)

The rescaled vector field V_t(epsilon w)/epsilon² converges uniformly with first derivatives on compact w sets to (tau²−w²)/2. Also, on a fixed sufficiently small disk in s,

    V_0(s)=1−cosh s=−s²/2+O(|s|^4),
    V_t(s)−V_0(s)=epsilon² tau²/2+O(epsilon²|s|²+epsilon^4). (4)

Here the removable t=0 formula is used. These are Taylor estimates with constants uniform on compact tau sets.

Set p=3/2. Choose a large fixed C>1 and define u0=16/C², K=4/u0. The following closed domain in s=U+iV will be used:

    D_epsilon = { U>=epsilon m, |V|<=C U,
                  V>=epsilon F(U/epsilon)−K U^p }.           (5)

It is closed under finite nonempty sums. In fact F is nonnegative and nonincreasing, so the sum of F(U_i/epsilon) is at least F(sum U_i/epsilon); also sum U_i^p <= (sum U_i)^p for p>=1. The cone and minimum real-coordinate bounds are preserved. This additivity, not convexity, is the key to treating arbitrary branching.

We claim that for sufficiently large C, then sufficiently small epsilon, the flow (3) points strictly inward on all active boundaries of (5) with U<=L u0, where L=1000 is fixed. Here and below constants may depend on the fixed direction tau and its chosen strict comparison trajectory.

* Curved lower boundary, epsilon m<=U<=epsilon M: after scaling by epsilon the parametrized boundary is (x(h), y(h)−K epsilon^(p−1)x(h)^p). It converges in C¹ to the strict comparison arc from Section 2. Its normal has the same orientation, and the scaled vector field converges uniformly. Strict inwardness follows from the uniform positive scalar product above. This also handles the vertical tangent at m by parametrizing with y there.
* Vertical boundary U=epsilon m: the scaled imaginary coordinate is bounded by Cm and is at least F(m)−K epsilon^(p−1)m^p>0. The limiting real derivative is uniformly positive for this interval by Section 2, and convergence proves the assertion.
* Cone boundaries V=±CU: for the leading field −s²/2, the inward derivatives of CU∓V equal C(1+C²)U²/2. The O((C+1)|s|^4) error is smaller than one quarter of this for C sufficiently large, since U<=L u0 and |s|<=sqrt(1+C²)U=O(L/C). The O((C+1)epsilon²) perturbation in (4) is also smaller than one quarter for C sufficiently large, using U>=epsilon m. Thus these derivatives are positive. Take C also larger than the maximum |y|/x on the compact arc in Section 2.
* Power lower boundary, U>=epsilon M: here V=−K U^p. The derivative of V+K U^p under V_0 is exactly

      sinh U sin(K U^p)
        + K p U^(p−1) [1−cosh U cos(K U^p)].

  It is bounded below by
  sinh U sin(K U^p)−K p U^(p−1)(cosh U−1),
  which is at least a fixed positive multiple of K U^(p+1) uniformly for 0<U<=L u0 and C large. This follows from sin v/v→1, sinh U/U→1, (cosh U−1)/U²→1/2, and 1−p/2>0; both U and K U^p tend uniformly to zero as C increases. By (4), the perturbation to that derivative is

      (epsilon²/2)(b+K p U^(p−1)a)
        + O(epsilon²(1+K p U^(p−1))(|s|²+epsilon²)).

  For fixed C it is strictly positive for 0<U<=u1 and epsilon sufficiently small, with u1>0 chosen sufficiently small, because b>0. For u1<=U<=L u0 the unperturbed strict margin has a positive minimum and the perturbation tends uniformly to zero. Thus this boundary is inward as well.

At the joining points the two corresponding inequalities both hold. The curved arc is regular up to its endpoints; near the vertical tangent use its smooth inverse graph x=x(y). The strict inequalities and the usual first-exit argument for a finite intersection of smooth one-sided constraints prove local forward invariance until leaving the specified local range. More explicitly, any first boundary contact from within has a neighborhood in which each active constraint derivative is positive in its inward direction, hence cannot cross outward; inactive constraints remain strict by continuity. The compact arc endpoint at m is handled by the vertical constraint and the inverse graph, and the endpoint at M by the two smooth graph pieces. This requires no assertion of invariance for large s.

## 4. Invariant set for all finite ratio expressions

For this fixed C, epsilon small, let the admissible ratio set consist of zero and those nonzero q in f_z(closed unit disk) for which s=−log(−q) (principal imaginary coordinate in [−pi,pi]) belongs to D_epsilon. In particular every admissible ratio has |q|<=exp(−epsilon m)<1.

We establish two elementary geometric observations. At t=0, z=−4 and f_z maps the unit disk to the disk of center −1/2 and radius 1/2. Therefore for a nonzero image q=−exp(−U−iV) one has exp(−U)<=cos V, so |V|<=sqrt(2U), since cos V<=exp(−V²/2) on [−pi/2,pi/2]. For U>=u0, both C U and K U^p are at least 4 sqrt U. Consequently for all sufficiently small epsilon, **every** nonzero q in the perturbed image with U>=u0 satisfies (5). Indeed F=0 there once epsilon M<u0. On the compact interval u0<=U<=U1 the strict inequalities persist by continuity of the disks and the logarithmic chart (at t=0 their nonzero points lie in the open negative-real-side chart); choose U1 large enough that for all U>=U1 both bounds exceed pi, and all choices of principal argument are then harmless. This proves the first observation, including tiny q. In particular f_z(0), near −1/3, is admissible.

Second, suppose |w|<=1 and q=f_z(w)≠0 has |q|>=exp(−u0). Then q and w are near −1 and

    U_in=−log|w| <= 2u0.                                   (6)

At t=0 inverse transformation gives w=(1+3q)/(1−q), so |w|>=(3|q|−1)/(1+|q|). For u0 sufficiently small, (3 exp(−u0)−1)/(1+exp(−u0)) > exp(−2u0), by its Taylor expansion at u0=0 (linear coefficient −1 versus −2). The bound persists uniformly for small epsilon, by continuity on the compact possible image region away from q=1. The statement about proximity follows because at t=0 the image disk meets the unit circle only at −1, and its inverse is continuous there. In particular for large enough C and small epsilon the argument of −w is in (−pi/4,pi/4). These observations include the possibility that the perturbed image contains points of modulus greater than one; admissibility has not been assumed for the output.

Take any finite nonempty list of admissible ratios q_i and their product w. If w=0, the next ratio is f_z(0), admissible. Otherwise |w|<1, and the pole 1+z, near −3, is outside the disk. If q=f_z(w)=0 or −log|q|>=u0, admissibility follows from observation 1. In the remaining case observation 2 applies. Put s_i=−log(−q_i)=U_i+iV_i. Then sum U_i=U_in<=2u0, and |sum V_i|<=sum |V_i|<=C U_in<=32/C. The fact w is near −1 forces the number of child ratios to be odd (for even arity, w=exp(−sum s_i) would have argument near zero). Hence

    w=−exp(−s_in), s_in=sum s_i in D_epsilon.

Starting with s_in, follow (3) for time one. The local bounds are sufficient for this entire interval: initially |s_in|<=2u0 sqrt(1+C²)<=33/C for large C. For |s|<=66/C and |t|<=1/C, the Taylor expansion of (3) gives |V_t(s)|<=10000/C² for large C, so over time one the displacement is at most 10000/C², strictly less than 33/C. By continuation the path cannot exit the disk |s|<=66/C in this interval. Also U<=32/C²+10000/C²< L u0, with L=1000. Thus the local invariance established in Section 3 applies throughout. At time one its image in q is exactly f_z(w), by the Möbius flow identity, and its s is the principal logarithmic coordinate since |s|<=66/C<pi. Therefore the output satisfies (5), and already belongs to f_z(closed unit disk), proving admissibility. The empty child list gives 0, and the constant 0 is admissible as well.

By induction every finite grammar expression is admissible and has modulus <1. The graph induction in Section 1 proves uniform graph zero-freeness at the chosen z. The construction is stable for tau in a small compact neighborhood of its original value: use the same strict a',b', trajectory, C and all Taylor margins, and then choose epsilon uniformly small. This proves exclusion from the **closed** root locus, not just absence of exact roots on one ray.

## 5. Finish, scope and priority

Take any nonreal angular direction with absolute argument strictly greater than 2 atan c_* and strictly less than pi. The parametrization z=−2−2cosh(epsilon tau), epsilon=|t|, gives a compact neighborhood of a first-quadrant tau (or its conjugate) with Re tau/Im tau>c_*. The preceding invariant construction excludes a neighborhood of each sufficiently small z in that direction range. Directions near the negative real ray are already excluded by the original cardioid since Re(z+4)<0 implies |z|>4. A finite subcover gives uniform exclusion on every closed angular subinterval outside the proposed wedge. Together with Section 1 this proves the theorem; no claim is made about exact membership on the two critical rays at positive radius.

Source and relationship: Bencs–Csikvári–Regts, *Some Applications of Wagner's Weighted Subgraph Counting Polynomial*, EJC 28(4) (2021), P4.14, DOI 10.37236/10185, Question 29 asks about density in the cardioid, not explicitly about its tangent cones. The [earlier cardioid gap and recursive description](cardioid-nondensity-and-tree-closure-agent36.md) and [Agent 28's exact origin angle](optimal-zero-free-sector-agent28.md) are separate results. Exact graph-to-tree root reduction also follows from Bencs–Buys (2025), DOI 10.1002/rsa.70018; the present proof uses the elementary dangling grammar instead. A scoped search for edge-cover root tangent geometry at −4 found the original cardioid bound, classical real path roots and the general hypergraph zero-free work, but not this exact angle or the additive logarithmic invariant. This is provisional novelty, not exhaustive clearance.

Independent reviewers should check (1) including the integer arity rounding, the entrance Riccati solution and its truncated strict comparison orbit, the additive nonconvex domain and all four boundary estimates, the disk-image and inverse-product cutoff (6), and the passage from continuous Möbius flow to arbitrary discrete recursion. The proof uses no numerical decision; a plot or finite tree census is not a substitute. The first radial correction has since been determined in [sharp-fourth-root-correction-agent36.md](sharp-fourth-root-correction-agent36.md), with coefficient ≈0.50447134468 radians at order r^(1/4). Higher corrections and the full finite-radius boundary remain open.
