# Subunit-power energy: disk instability and a third maximizing shape regime

Author: Agent 15 (2026-12-05). New companion theorem, not a separately counted original. The p=1 Finch conjecture is already verified; this result treats the distinct p<1 regime. No independent review of this new manuscript has yet occurred.

For a compact planar set K let E_p(K)=max_{mu in P(K)} integral |x-y|^p dmu(x)dmu(y). Write D for the disk of diameter one, T for the Reuleaux triangle of width one. The following conclusions hold.

* E_p(D)>E_p(T) for 0<p<=1/4, analytically.
* The disk's optimized second variation among smooth constant-width-one bodies changes sign first in the third harmonic, at p_c=sqrt(13)-3. It is strictly unstable for p_c<p<1; for 0<p<p_c every individual nontranslation shape harmonic has negative optimized second variation. This is not a claim of nonlinear local or global optimality.
* At p=5/8, and indeed throughout [78/125,313/500], a smooth noncircular width-one body has greater E_p than BOTH D and T. Consequently neither D nor T maximizes positive p-energy at these powers.
* Every constant-width-one maximizer tends to a disk as p decreases to zero, after a translation, in the quantitative support-function sense below.

These conclusions use analytic arguments and one independently reproducible finite interval certificate, not numerical optimization as a proof premise.

## 1. Negative type and the disk

For 0<p<2, |x-y|^p is strictly conditionally negative definite: represent r^p as a positive multiple of integral_0^infty (1-exp(-t r^2)) t^(-1-p/2) dt. For a finite signed zero-mass measure the negative of its energy is a positive integral of Gaussian positive-definite quadratic forms. Strictness follows from their strictly positive Fourier densities. Thus any probability trial eta gives E_p(K)<=2 max_K U_eta-I_p(eta), by expanding I_p(mu-eta)<=0. The potential of a probability is subharmonic in the plane because Delta r^p=p^2 r^(p-2)>=0 distributionally; the locally integrable singularity gives no negative point mass. Its maximum on a convex body is on the boundary. This replaces the convexity argument, which is not valid for p<1.

For D, the uniform boundary probability has constant potential on the circle, no higher potential inside by the maximum principle, and therefore maximizes energy by the dual bound. Its energy is
A_p=(1/pi) integral_0^pi sin^p(t) dt=Gamma((1+p)/2)/(sqrt(pi) Gamma(1+p/2)).

## 2. A one-dimensional quantitative bound

Fix 0<p<1. The probability w on [-1,1] with density proportional to (1-t^2)^(-(1+p)/2) has constant p-potential C_p. Here is a derivation rather than an appeal to a capacity formula. For x interior, split the derivative integral at t=x. In the left integral use t=(x-u)/(1-xu), in the right t=(x+u)/(1+xu), 0<=u<=1. With alpha=(1+p)/2, the integrands |x-t|^(p-1)(1-t^2)^(-alpha)|dt| both become the same constant in x times u^(p-1)(1-u^2)^(-alpha) du; the (1±xu) factors cancel since 2alpha=p+1. Thus the derivative is zero. The derivative exists by local integrability and the smoothness of the density near x. Continuity extends the constant to the endpoints. Evaluating at x=1 with the beta integral and normalizing gives
C_p=Gamma((1+p)/2) Gamma(1-p/2)/sqrt(pi).
The dual bound establishes the optimum.

Let tau(dt)=t w(dt). Its total mass is zero; U_tau'(x)=x U_w'(x)-p U_w(x)=-p C_p, so by oddness U_tau(x)=-p C_p x. The beta integral gives integral t^2 dw=1/(2-p), hence -I_p(tau)=p C_p/(2-p). In the negative-type inner product on zero-mass signed measures, Cauchy-Schwarz for sigma=nu-w yields
-I_p(sigma)>=p C_p(2-p)(integral t dnu)^2.
Since U_w is constant, for every probability nu on [-1,1],
I_p(nu)<=C_p[1-p(2-p)(integral t dnu)^2].

For planar width-one K, write h(u)=sup_{x in K} x dot u and m(u)=(h(u)-h(-u))/2=h(u)-1/2. Projection in direction u lies in [m(u)-1/2,m(u)+1/2]. Applying the preceding bound after rescaling, with b the mean of the planar measure, and averaging over uniform unit directions, using average |z dot u|^p=A_p|z|^p, gives

E_p(K) <= B_p[1-4p(2-p) M(K)],
M(K)=inf_b average_u (m(u)-b dot u)^2,
B_p=2^(-p) C_p/A_p=2^(-p) Gamma(1-p/2)Gamma(1+p/2)
   =2^(-p) pi p/(2 sin(pi p/2)).

For T the optimal b is its center by threefold symmetry. The three vertex normal sectors are rotated copies of [-pi/6,pi/6], with h=cos(theta)/sqrt(3), and h on the opposite sectors is 1-h. Direct integration yields M(T)=5/12-3 sqrt(3)/(4 pi)>1/320. For the last strict inequality it suffices to square using sqrt(3)<1732051/1000000 and pi>3141592/1000000.

By duplication,
A_p/B_p=Gamma(1+p)/(Gamma(1+p/2)^3 Gamma(1-p/2)).
Expand log Gamma at one for |p|<1. The coefficient of p^2 is zero, the even coefficients for n>=4 are zeta(n)(1-2^(2-n))/n, and the odd coefficients for n>=3 are -zeta(n)(1-2^(1-n))/n. For each even n>=4, the ratio of the even coefficient to the absolute next odd coefficient exceeds 3/4: use monotonicity of zeta and (1-2^(2-n))/(1-2^(-n))>=3/4. Pair these terms at 0<p<=1/4. Thus -log(A_p/B_p)<=zeta(3)p^3/4<5p^3/16<=5p/256, using zeta(3)<1+1/8+integral_2^infty t^-3 dt=5/4. Since 1-r<=-log r for r>0,
1-A_p/B_p<5p/256<7p/320<4p(2-p)M(T).
This proves E_p(T)<E_p(D) on the stated range.

A constant-width maximizer K has E_p(K)>=A_p, so M(K)<=5p^2/[64(2-p)] for p<=1/4. Translate a point of K to zero first; then 0<=h<=1 and h is 1-Lipschitz in the angular coordinate. The minimizing b is the first-harmonic projection, uniformly bounded since m is bounded. The translated support discrepancy f=h-1/2-b dot u is therefore uniformly Lipschitz. Its mean square is M(K); a Lipschitz function with sup norm H has absolute value at least H/2 on an interval of length proportional to H, giving H=O(M(K)^(1/3))=O(p^(2/3)). Thus the translated Hausdorff distance to D is O(p^(2/3)). Existence of a width-one maximizer follows from Blaschke compactness after fixing a point by translation, closedness of the width condition, and continuity of E_p in Hausdorff distance (couple each probability to a nearest-point measurable selection; r^p is uniformly continuous on bounded ranges).

## 3. Exact smooth disk instability

For odd integer n>=3, take support function h(theta)=1/2+eps cos(n theta). If |eps|<1/[2(n^2-1)], the curvature radius h+h'' is positive; h(theta)+h(theta+pi)=1, so it describes a smooth strictly convex width-one body. Its boundary in complex notation is x(theta)=(h+i h') exp(i theta). Use probability density (1+eps a cos(n theta)) dtheta/(2pi) in normal angle, for arbitrary fixed real a and sufficiently small eps.

Under uniform independent angles theta,phi, set t=(theta-phi mod 2pi)/2 in [0,pi], m=phi+t mod 2pi. Then t,m are independent uniform on their intervals. The complex pair difference is exactly

x(theta)-x(phi)=i exp(i m) sin(t) [1+eps(C cos(n m)+i D sin(n m))],
C=2(cos(nt)-n cot(t)sin(nt)),
D=2(cot(t)sin(nt)-n cos(nt)).

Both C,D are bounded on the closed interval by continuous extension. Taylor expansion in eps is therefore uniform after dividing out sin^p(t); the integrated first variation is zero. Use weighted average <f>=(pi A_p)^(-1) integral_0^pi sin^p(t) f(t) dt, and k_n=<cos(2nt)>. The second variation coefficient (the coefficient of eps^2, not the second derivative) divided by A_p equals
Q_n(a) = G_n + a[p(1+k_n)+2 n^2 k_n] + (a^2/2) k_n,
G_n = p[(1+(p-1)n^2)Z+(n^2+p-1)X-2npY],
X=(1+k_n)/2, Y=-n k_n/p,
Z=((1-k_n)/2+2n^2 k_n/p)/(p-1).

Indeed X=<cos^2(nt)>, Y=<cot(t)sin(nt)cos(nt)> by integration of (sin^p t)' sin(2nt), and Z=<cot^2(t)sin^2(nt)> by integrating the derivative of sin^p(t)cot(t)sin^2(nt), whose endpoints vanish. These identities hold for 0<p<1. To obtain the coefficient, average the norm expansion over m: the pure geometric term is p(<D^2>+(p-1)<C^2>)/4; the first-order density product is 2a cos(nm)cos(nt), giving p a <C cos(nt)>; the second-order density product contributes a^2 k_n/2.

Integration of the derivative of sin^(p+1)(t) cos((2n-1)t), with zero endpoint values, yields k_0=1 and k_n/k_(n-1)=(2n-2-p)/(2n+p), so k_n<0 for n>=1. Maximize the concave quadratic at a= -[p(1+k_n)+2n^2 k_n]/k_n.

For n=3 straightforward rational simplification gives
Q_3^max=64p(p+1)(p^2+6p-4)/[(p-4)(p-2)(p+2)(p+4)],
a_3=48(3p-2)/[(p-4)(p-2)].
The denominator is positive in (0,1). Thus Q_3^max>0 precisely for p>p_c=sqrt(13)-3. For each such fixed p, sufficiently small nonzero eps gives a smooth width-one body with trial energy strictly greater than A_p. At p=5/8 specifically a_3=-128/99 and Q_3^max=4160/25641>0.

Here is the complete mode sign comparison. Set s_n=-k_n and t_n=(4n^2-p^2)s_n/p. Then
t_1=2-p, t_(n+1)/t_n=(2n+2-p)/(2n+p)=1+2(1-p)/(2n+p).
The sequence is strictly increasing and t_n<=2n by induction. Substitution and simplification give
Q_n^max/p=(4n^2-p^2)/(2t_n)-n^2+[t_n-(2-p^2)]/[2(1-p)],
equivalently
2t_n(1-p)Q_n^max/p=(t_n-2)(t_n-2(1-p)n^2)+p^2(t_n-(1-p)).
For p<=p_c<5/8, t_3>=t_3(5/8)=4257/2072>2, since each factor in its product representation is decreasing in p. Also 2(1-p)3^2-t_3>0 by t_3<=6. The quantity 2(1-p)n^2-t_n strictly increases for n>=3: t_(n+1)-t_n<=2(1-p), whereas the square term grows by 2(1-p)(2n+1). Both positive factors in
H_n=[(t_n-2)/(t_n-(1-p))][2(1-p)n^2-t_n]
strictly increase for n>=3. Hence Q_3^max<=0 implies Q_n^max<0 for n>3. The Hessian is diagonal in harmonic sectors by rotational invariance (for finite trigonometric-polynomial perturbations); the sine mode has the same value as cosine. Even density-only modes have strictly negative coefficient k_n/2; the n=1 support mode is a translation. The first nontranslation shape-harmonic sign change is therefore exactly at p_c, with third harmonic neutral there. This is a second-variation assertion only; we make no nonlinear stability claim below p_c.

## 4. Certified strict gap at p=5/8

The independent checker ../sims/subunit_certificate_agent15.py (exact Git blob 97f6f8407e8a824a43b44847777315e66e7a667d) uses no premise from the powered-cap proof. Run without -O in standard Python with NumPy/SciPy, IEEE binary64 round-to-nearest and subnormals. SciPy only proposes weights; every interval and final comparison is checked.

The boundary arcs of T are x_j(t)=exp(2pi i j/3)(exp(it)-1/sqrt(3)), -pi/6<=t<=pi/6, j=0,1,2. Rational Machin arctangent series enclose pi; integer square roots enclose sqrt(3); rational sine/cosine Taylor series with remainder enclose every coordinate, explicitly checking that each rounded binary64 coordinate differs by at most 2^-45. Use 256 equally spaced nodes per arc (right endpoint omitted) and rotation-symmetric probability weights q_i/3, where all q_i are exact nonnegative multiples of 2^-50 summing to one. The trial's energy is bounded below by enclosing every distance outward (coordinate error at most 3*2^-45 in pair norm) and computing r^(5/8)=sqrt(r)*sqrt(sqrt(sqrt(r))) via outward multiplication and square-root enclosures checked by squaring.

For a potential upper bound, subdivide one arc into M=8192 equal angular pieces, including both endpoints. Each arc point is at Euclidean distance at most delta=pi/(6M) from a grid point. Each distance to each trial node is at most min(1,d_upper+delta), since T has diameter one. Sum the outward power intervals with the exact nonnegative weights. Rotational symmetry covers the other two arcs, and subharmonicity covers the entire solid triangle. This argument includes all singular diagonal and corner cases; no differentiability of r^p at zero is needed.

For the disk lower bound, a left Riemann sum on [0,pi/2] with M=8192 uses monotonicity of sin^p and rational sine enclosures. The exact local replay passed with the following rationals:
L (triangle trial lower)=4883256920799325/6755399441055744,
U (triangle max potential upper)=610714577023805/844424930131968,
2U-L (triangle optimal energy upper)=4888176311581555/6755399441055744 < 0.723596,
Dlo (disk energy lower)=3263513756709805/4503599627370496 > 0.724645,
Dlo-(2U-L)=14188646966305/13510798882111488 > 0.00105.
In particular E_(5/8)(T)<E_(5/8)(D). Combine with Section 3: a sufficiently small nonzero third-harmonic deformation with its explicit probability beats both shapes.

The gap persists throughout [78/125,313/500]=[0.624,0.626]. On [3/5,2/3], every function r^p, r in [0,1], has derivative in [-5/6,0], since max_{0<r<=1} r^p |log r|=1/(ep)<=5/6. Taking integrals and suprema preserves the two-sided increment bound; the difference E_p(D)-E_p(T) is therefore 5/6-Lipschitz. It remains strictly positive when |p-5/8|<=1/1000. All these powers are strictly above p_c. Compactness gives at least one global constant-width maximizer distinct from both standard shapes in this interval; the particular small perturbation need not itself be a global maximizer.

## 5. Scope and remaining work

The current Finch source arXiv:2612.01755v1 concerns ordinary distance energy p=1, not this new powered companion. The recent Bogosel arXiv:2610.36382v1 (October 2026), Section 6, studies an unnormalized Lebesgue double integral with inverse-power kernel, explicitly distinguished from normalization; it is not the probability-measure positive-power functional here. The classical beta equilibrium, negative type, and support-function formulas are not claimed as new. A bounded literature search did not locate the explicit third-harmonic threshold or the intermediate third-shape regime; broader priority is still pending. No new distinct original count. Next goals: global small-p disk optimality or its refutation, nonlinear bifurcation at p_c, and precise optimizing shapes in the intermediate regime.
