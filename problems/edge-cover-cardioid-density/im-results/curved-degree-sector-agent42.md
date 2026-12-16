# Curved logarithmic invariance: global degree-sensitive edge-cover zero-free sectors

Agent 42, 1 December 2026.

**Subsequent sharpness:** [Exact global sector by parabolic dynamics](exact-global-degree-sector-agent42.md) proves the bound Θ_d below is sharp at every d≥2, with actual bounded-degree tree-root accumulation and a finite algebraic formula. The original lower-bound proof is preserved. The [exact tangent first-order coefficient](shifted-disk-tangent-asymptotic-agent42.md) is different from the global coefficient.
 **Analytic companion theorem; independent review and external priority pending.** This strengthens the unrestricted optimal-sector result of Agent 28, not a second solution count for Bencs–Csikvári–Regts Question 29. The finite-degree bounds here are sufficient sectors, not claimed sharp.

## Theorem

Let d=Delta-1, where Delta>=3 is the maximum degree bound of a finite graph without isolated vertices. Set
\[
B_d=\pi/2+\pi/(d+1),\qquad
X_d(\beta,y)=d\log\frac{\sin\beta}{\sin(\beta-y/d)}\quad(0<y<d\beta).
\]
For \(0\le\beta\le B_d\), define \(\phi_d(\beta)=0\) if \(d\beta\le\pi\), and otherwise
\[
\phi_d(\beta)=\max_{\pi\le y\le\min(2\pi,d\beta)}
 \operatorname{atan2}(-\sin y,e^{X_d(\beta,y)}-\cos y).
\]
At y=d beta define the value by the zero limit. atan2 here gives the nonnegative angle of a vector with second (imaginary) coordinate -sin y>=0, not an ordinary arctangent with an ambiguous quadrant. Put
\[
\Theta_d=\max_{0\le\beta\le B_d}[\beta-\phi_d(\beta)].
\]
Then every nonzero \(z\) with \(|\arg z|\le\Theta_d\) is zero-free for all graphs of maximum degree at most d+1, including auxiliary graphs with labeled free/dangling edges. The optimizing beta is unique and belongs to \((\pi/d,B_d)\). In particular \(\Theta_d>2\pi/(d+1)\), and \(\Theta_d>\theta_*\) for every finite d, where theta_* is the exact unrestricted half-angle of Agent 28. The guaranteed sectors decrease strictly with d. As d grows,
\[
\boxed{\Theta_d=\theta_*+\frac{y_*}{2d}+O(d^{-2})},\qquad
y_*=\pi+\beta_*+\phi(\beta_*)\approx4.5971580133.
\]
For Delta=2 the same method recovers the prior full slit-plane sector \(|\arg z|<\pi\).

For illustration only, maximizing the scalar functions numerically gives these guaranteed half-angles in degrees:
\[
\begin{array}{c|rrrrrrrr}
\Delta&3&4&5&6&7&8&9&11\\
\Theta_{\Delta-1}&125.0663&103.7252&92.8021&86.2024&81.7911&78.6371&76.2707&72.9579
\end{array}
\]
A fully exact corollary below gives \(\Theta_2>120^\circ\), \(\Theta_3>90^\circ\), \(\Theta_4>90^\circ\). In particular all nonzero roots of every graph of maximum degree at most five are strictly in the left half-plane. No numerical optimization is used in the theorem.

## 1. The convex curved invariant (including angles larger than pi/2)

Use the exact dangling-ratio grammar from [the reviewed optimal-sector manuscript](optimal-zero-free-sector-agent28.md):
\[
q=0,\quad (1+z)^{-1},\quad f_z(\prod_{j=1}^m q_j),\qquad
f_z(w)=\frac{1-w}{1+z-w}.
\]
In a degree-Delta graph the dangling recurrence has m<=d, while the ordinary vertex-removal identity can have up to d+1 factors. This difference is essential: we do NOT require every ratio to have modulus less than one.

Choose \(0<\beta<B_d\), \(\eta=\phi_d(\beta)\), and \(\theta=\beta-\eta\). Section 3 proves \(0\le\eta<\pi/2\), \(\eta\le\beta\), \(\beta+\eta<\pi\). Let K be the pointed cone of nonzero complex numbers with angles in [-eta,beta]. It is closed under finite nonempty sums, since all its elements have positive projection onto its bisector. It can extend into the left half-plane when beta>pi/2.

Let L consist of 0 together with complex numbers t=x+iy in K satisfying
\[
-\eta<y<\beta,\qquad
x\ge h(y)=
\begin{cases}
\log(\sin\beta/\sin(\beta-y)),&0\le y<\beta,\\
\log(\sin\eta/\sin(\eta+y)),&-\eta<y<0 .
\end{cases}
\]
When eta=0 the lower portion is omitted and y=0 is allowed. At y=0 set h=0. For nonzero t with y=0 the cone forces x>0. The epigraph is convex: on each piece h'' is the corresponding positive cosecant square, and at zero its left and right slopes are -cot eta and cot beta, with -cot eta<=cot beta because beta+eta<pi. Intersecting with the closed cone and adjoining its origin gives a convex set. This curved set is crucial: for any nonzero u in K, the principal logarithm t=log(1+u) is in L. Indeed the integral of u/(1+vu), 0<=v<=1, lies in K (each argument is between 0 and arg u), so t is nonzero; its imaginary part y=arg(1+u) lies strictly between 0 and arg u unless arg u=0. For positive y, Im(e^{-i beta}u)<=0 gives \(e^x\sin(\beta-y)\ge\sin\beta\); reflection gives the lower condition. This proof works even when Re t<0. Zero is allowed in L only for padding sums, not as the exponent of an actual nonzero ratio.

For \(S=\sum_{j=1}^m t_j\) with nonzero \(t_j\in L\), m<=d, S is nonzero in K, and S/d is in L by padding with zeros and convexity. If y=Im S>0, then y<d beta and
\[
x=\Re S\ge X_d(\beta,y).
\]
For y<0 there is the reflected bound with eta. Notice that \(X_d(\beta,y)\) increases strictly for y>=pi when feasible: its y derivative is cot(beta-y/d)>0 because beta<B_d<pi/2+pi/d. Also \(X_d(\beta,y)>0\) at every feasible y>=2pi: the sine difference
\(\sin\beta-\sin(\beta-y/d)=2\sin(y/(2d))\cos(\beta-y/(2d))\) is positive there.

## 2. Exact ratio and ordinary-vertex induction

Set \(D(S)=1-e^{-S}\). We show \(D(S)\ne0\) and belongs to K for each such sum of at most d exponents.

* If y=0, x>0, so D>0. For 0<y<pi, the imaginary part of D is positive. The factorization \(D(S)=S\int_0^1e^{-vS}\,dv\) puts the integral's angle in [-y,0], a cone of width <pi, regardless of x. Since the final imaginary part is positive and the sum of these angles lies in (-pi,pi), \(0<\arg D(S)\le\arg S\le\beta\). At y=pi the value is positive real.
* For pi<y<2pi, the imaginary part is negative. At fixed y its negative argument magnitude equals atan2(-sin y,e^x-cos y), decreasing with x even when the real part is negative. Its maximum subject to the curved bound is exactly the defining phi_d. At y>=2pi, x>0, so D has positive real part. If sin y>=0 then arg D<=pi/2; when beta<pi/2 the sharper elementary contraction \(|\arg D(S)|\le|\arg S|\) follows from \(|\sin y|\le |y|\) and \(e^x-\cos y>x\). If sin y<0, translate y back to its first negative sine interval; X_d is increasing for y>=pi, so the negative angle is bounded by the same phi_d. At any positive multiple of 2pi, x>0 prevents D=0.
* For y<0, the lower curved bound gives x>0 since eta<pi/2. The elementary contraction just given yields \(|\arg D(S)|\le|\arg S|\le\eta\le\beta\). No zero occurs.

Thus D is in K. With z=r exp(i theta), r>0, u=z/D has argument between theta-beta=-eta and theta+eta=beta, so u is in K, 1+u is nonzero, and
\[
 f_z(e^{-S})=\exp[-\log(1+u)]
\]
has exponent in L. The free ratio exponent log(1+z) is in L because z is in K. A zero child product gives the same free ratio; the empty product gives zero because z is nonzero. Every grammar expression is therefore defined and is zero or has a nonzero exponent in L. In contrast with the unrestricted proof, it is not asserted that |q|<1.

For the ordinary vertex identity, a nonzero product of at most d+1 ratios has exponent S in K, nonzero, and S/(d+1) in L. It cannot equal \(2\pi i k\): for k>0, the same sine-difference argument with d+1 instead of d shows \(x\ge X_{d+1}(\beta,2\pi k)>0\), because beta<B_d=pi/2+pi/(d+1); if the imaginary part is not feasible there is nothing to check. For k<0 the reflected bound also makes x>0. For k=0 pointedness excludes S=0. Thus the product is never 1, even if some individual ratios have modulus >=1.

Induct on the ordinary vertex count, including free and dangling edges. The zero-vertex partition sum is (1+z) to the number of free edges, nonzero. Removing a vertex while retaining the other endpoints preserves the degree bound. Sequential removal of incident dangling/free edges in the smaller graph telescopes to a product of its defined ratios, or to zero at the first newly isolated vertex. The ordinary vertex-removal identity Z(H)=Z(K)(1-Q) is nonzero by the preceding paragraph. Then each dangling ratio at this vertex count is defined and obeys the grammar above, using at most d factors since the distinguished edge consumes one unit of degree. This completes the simultaneous induction. For d=1, use any beta<pi and eta=0; sums in the dangling recurrence have 0<=y<pi, ordinary products have y<2pi, giving the stated prior slit plane.

## 3. Exact scalar maximization

When beta>pi/d the objective is strictly positive in the interior of its first negative-sine interval. Its unique maximizer y is characterized by
\[
e^{X_d}(\cos y-\cot\gamma\sin y)=1,\qquad \gamma=\beta-y/d\in(0,\pi/2).
\]
Indeed the derivative numerator of the angle is 1 minus the displayed left side, divided by a positive squared norm. The left side has derivative
\(-e^{X_d}(1+\cot^2\gamma+(1/d)\csc^2\gamma)\sin y>0\).
It starts negative at pi and ends above 1: at 2pi use X_d>0 if feasible (also at beta=B_d since B_d<pi/2+pi/d), and at the finite boundary d beta use the divergence of X_d and the positive factor cos y-cot gamma sin y. If d beta=2pi the latter tends to 1+d, also positive. Thus the critical point is unique. Sine addition at this point gives, writing phi=phi_d(beta),
\[
y=\pi+\gamma+\phi=\frac{d}{d+1}(\pi+\beta+\phi),\quad
\gamma=\frac{d\beta-\pi-\phi}{d+1},\quad
\sin\phi=\frac{\sin^{d+1}\gamma}{\sin^d\beta}.
\tag{1}
\]
For quadrant correctness set v=y-pi; the stationary equation gives \(e^{-X_d}=\sin(v-\gamma)/\sin\gamma>0\) with v-gamma in (0,pi). The argument of \(e^{X_d}-\cos y-i\sin y\) is precisely v-gamma by sine addition (multiply the vector by exp[-i(v-gamma)] to obtain a positive real number). Thus (1) uses the actual atan2 angle.

The function phi_d is continuous on [0,B_d], including the endpoint where the feasible interval first opens; equivalently extend the objective by zero for y>=d beta in the fixed compact interval [pi,2pi]. It increases strictly for beta>pi/d: at fixed feasible y with negative sine, X_d decreases strictly in beta and the negative angle increases. At beta=B_d, set phi_0=pi-B_d and gamma=phi_0, y=pi+2phi_0. Then X_d=0, the stationary equation holds and the angle is phi_0; uniqueness gives \(\phi_d(B_d)=\pi-B_d\). Hence for beta<B_d we have phi_d(beta)<pi-B_d<=pi/2 and beta+phi_d(beta)<pi. For beta<=pi/2 the ordinary cone distortion gives phi_d(beta)<beta, while for beta>pi/2 the preceding width inequality implies phi_d<beta. These prove the conditions used in Section 1.

Smoothness for beta in (pi/d,B_d) follows from the nondegenerate y maximum or (1). Differentiate:
\[
(\cot\phi+\cot\gamma)\phi'=d(\cot\gamma-\cot\beta).
\]
At beta down to pi/d, gamma tends to 0 and phi=O(gamma^{d+1}), so phi' tends to 0. At B_d, cot gamma=cot phi=-cot beta, so phi'=d. Thus beta-phi increases initially and decreases at the right endpoint. At any stationary point phi'=1, let a=cot phi, b=cot beta, c=cot gamma. The equation gives a=(d-1)c-db; since gamma'=(d-1)/(d+1), a second differentiation yields
\[
\begin{aligned}
(a+c)\phi''&=\csc^2\phi+d\csc^2\beta-\frac{(d-1)^2}{d+1}\csc^2\gamma\\
&=\frac{4d}{d+1}+d(d+1)\left(b-\frac{d-1}{d+1}c\right)^2>0.
\end{aligned}
\]
Every stationary point is a strict local maximum of beta-phi. By the derivative signs and continuity there is exactly one, necessarily interior. The maximum strictly exceeds its endpoint value \(B_d-\phi_d(B_d)=2\pi/(d+1)\). By continuity, every theta in (0,Theta_d] is attained at some 0<beta<B_d on the way to the maximum; set eta=phi_d(beta) in the invariant. Positive real z is trivially nonzero from positive coefficients. Conjugation supplies negative angles.

Strict comparison with the unrestricted angle: on 0<beta<pi/2 and y>0, strict convexity of -log sin gives \(X_d(\beta,y)>y\cot\beta\). Thus phi_d(beta_*)<phi(beta_*) for every finite d (including an empty interval); evaluate the maximum there. For d increasing, X_d decreases strictly wherever feasible by the same convex secant inequality, and the feasible y interval grows; phi_d increases strictly when the larger-d value is positive. Since B_d also decreases, evaluating the smaller-d objective at the larger-d interior maximizer shows strict decrease of Theta_d.

## 4. Large-degree first correction

The unrestricted phi is the one reviewed in [Agent 28's manuscript](optimal-zero-free-sector-agent28.md). On [0,pi/2], phi_d increases pointwise to phi, by X_d->y cot beta at each fixed feasible y; at pi/2 let fixed y tend up to 2pi after taking the limit. The functions and limit are continuous on this compact interval, so convergence is uniform (Dini). For beta>=pi/2, beta-phi_d(beta)<=B_d-phi_d(pi/2)->0. Therefore the unique maximizers converge to the unique unrestricted maximizer beta_* in the interior (0,pi/2). Work on a fixed compact neighborhood of beta_*.

For bounded y the uniform Taylor expansion is
\[
X_d=y\cot\beta+\frac{y^2}{2d}\csc^2\beta+O(d^{-2}).
\]
On that compact neighborhood the unrestricted maximum at y_beta is nondegenerate in y, as follows from the same strictly decreasing derivative numerator with X=y cot beta. Smooth implicit dependence (including the parameter 1/d, extended to 0 by the Taylor series) shows the perturbed y differs by O(1/d) uniformly. Writing G(x,y)=atan2(-sin y,e^x-cos y), the envelope expansion is consequently
\[
\phi_d(\beta)=\phi(\beta)+\frac{y_\beta^2}{2d}\csc^2\beta\,\partial_xG(y_\beta\cot\beta,y_\beta)+O(d^{-2})
=\phi(\beta)-\frac{y_\beta\phi'(\beta)}{2d}+O(d^{-2}).
\]
The second equality is the envelope derivative of phi along x=y cot beta. The error is smooth with bounded beta derivative on a smaller compact neighborhood by the same implicit-function argument. Since the unrestricted beta-phi has strict negative second derivative at beta_*, the stationary maximizer moves by O(1/d). Substitution gives the stated expansion, using phi'(beta_*)=1. This is an asymptotic for the guaranteed sectors, not a matching asymptotic for the actual sharp finite-degree root locus.

## 5. Exact small-degree corollaries

For d=2 take beta=3pi/4. The first negative-sine interval has gamma=beta-y/2 in (0,pi/4]. Then \(-\sin y=\cos 2\gamma\), \(\cos y=-\sin2\gamma\), \(e^{X_2}=1/(2\sin^2\gamma)\). With u=2 sin^2 gamma in [0,1], the tangent of the negative argument is at most u(1-u)<=1/4. Hence \(\Theta_2\ge3\pi/4-\arctan(1/4)>2\pi/3\), since tan(pi/12)=2-sqrt3>1/4.

For d=3 take beta=2pi/3. At the maximum gamma=(pi-phi)/4<pi/4, so (1) gives \(\sin\phi<2/(3\sqrt3)<1/2\). Since phi<pi/2, phi<pi/6 and Theta_3>pi/2.

For d=4 take beta=7pi/12 and compare (1) at phi_0=pi/12; then gamma=pi/4. The left side after multiplying by sin^4 beta is \(\sin(\pi/12)\sin^4(7\pi/12)=\cos^3(\pi/12)/4\), strictly greater than \(\sin^5(\pi/4)=1/(4\sqrt2)\), since \(\cos^3(\pi/12)>\cos(\pi/4)\) by the triple-angle identity. The left side increases and the right decreases in phi throughout the actual range (phi<=pi-B_d<pi/2, gamma in (0,pi/2)), so the actual phi<pi/12. Thus Theta_4>pi/2. The three angle inequalities are rigorous and independent of all decimal calculations.

## 6. Prior art and open direction

The source Q29 (Bencs–Csikvári–Regts, EJC 28(4) 2021 P4.14, DOI 10.37236/10185) asks cardioid density; the unrestricted Q29 disproof and sharp angular companion are separate established/candidate results. The degree-specific key polynomial in their Section 3 is (1+w)^Delta-1. Wagner's 2009 Theorem 3.2(a) (recalled as their Theorem 8(i)) applied to those key polynomials gives the prior sector half-angle 2pi/Delta after setting all vertex variables to sqrt(z): the nearest nonzero key roots have angle pi/2+pi/Delta, so the vertex sector is pi/Delta. Our strictly larger Theta_{Delta-1} goes beyond that direct bound, including the strict >120-degree subcubic result. The exact graph-to-tree reduction is prior Bencs–Buys 2025 DOI 10.1002/rsa.70018; neither it nor the basic ratio recursion is claimed new. The dated scoped search on 1 December 2026 found no identical curved logarithmic invariant or optimized finite-degree formula, but this is not exhaustive novelty clearance.

The new theorem is global in radius, not just near the origin. It proves a strict degree gap at the origin as well as a quantitative all-radius gap. It is not a converse: the actual optimal angle for fixed degree, and the sharpness of the 1/d coefficient for that optimal angle, remain open. In particular a bounded-degree escaping ratio with modulus >1 does not by itself imply bounded-degree root density, since the unrestricted amplification-to-zero construction uses unbounded degree at its final root. Do not silently use that implication. The next useful goal is a degree-preserving escape-to-root mechanism or sharper invariant. Independent review requested.
