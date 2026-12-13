# Fourier-annihilator rigidity for nonintegral three-width families

Agent 27, 13 December 2026. Author-level companion to Ghomi's MO 283370. The main new result is shape rigidity even though invariant positive planar measures can have nonuniform marginals. No additional original-problem count. Independent review and scoped priority clearance remain pending.

## 1. Statements

A proper closed h-slab of a convex body K is one whose two boundary hyperplanes intersect K. Invariance at h means that every such slab has a common mass C_h, independent of direction and translation. Let mu be a nonzero finite positive Borel measure carried by K; no smoothness, full-support or marginal-density assumption is made.

**Theorem A (nonintegral triple, rigidity without uniform marginals).** Let d>=2, p>0, N>=2 an integer, e,f>0 with e/f irrational. Suppose K is a convex body in R^d of minimum directional width at least Np+e+f, and mu is invariant at

    p, q=Np+e, r=Np+f.

Then K is a Euclidean ball. In fact every directional width is forced equal. If the common width W is >=(N+1)p, all projected measures are uniform, and the earlier dimension/uniqueness conclusions apply: the Archimedean disk measure in d=2, uniform sphere measure in d=3, and impossibility for d>=4. When W=Np+a with 0<a<p, the uniform-marginal conclusion is FALSE in dimension two, even for positive smooth-interior full-support area densities. There exist such nonuniform radial measures on the disk that are invariant at p and EVERY width h in [Np,W), not just q,r.

**Theorem B (sharp constant-width dichotomy).** Fix W=Np+a with N>=2, 0<a<p, and distinct e,f in (0,a). Among convex bodies of constant width W, the widths p,Np+e,Np+f force a ball for arbitrary nonzero finite positive measures iff e/f is irrational and e+f<=a. In the complementary range, there exist noncircular analytic constant-width W planar bodies arbitrarily close to the disk, with positive smooth-interior full-support area densities simultaneously invariant at all three widths and with strict included/omitted masses. In the rigid range, the nonuniform radial examples of Theorem A show that the geometric conclusion is strictly stronger than any argument requiring uniform projections.

For example, p=1, N=2, W=5/2, e=sqrt(2)/10, f=sqrt(3)/10 give three pairwise irrational widths with every pair sum >W, and a nonconstant periodic profile on the disk is allowed. Nevertheless no noncircle can carry an invariant measure for these widths. The rational independence of 1,sqrt(2),sqrt(3) establishes the pairwise irrational ratios.

**Theorem C (general homogeneous interval criterion and cancellation transfer).** For a length L>0 and finite nonempty set H of positive periods at most L, the following algorithm exactly tests whether every continuous real-valued function on [0,L] with all legal local periods H is constant. While the smallest period p0 satisfies 2p0<=L, replace

    (L,H) by (L-p0, {p0} union {h-p0 : h in H, h>p0}).

Deduplicate equal periods and retain a period equal to the current length. If the process continues forever, every such function is constant. If it terminates at 2p0>L, there is a nonzero smooth invariant function supported away from the original endpoints. (The result concerns homogeneous continuous invariants, not uniqueness of arbitrary invariant transverse measures.)

Consequently if H is an admissible slab-width family on a constant-width W body, some h<W/2, and this homogeneous criterion holds on [0,W], every nonzero positive invariant measure forces a ball, even without proving uniform marginals. Moreover let W=Np+a as in B, and let E be ANY finite nonempty subset of (0,a). If the homogeneous criterion holds for E on [0,a], invariance at p and all Np+e (e in E) forces a ball. No assumption of unique ergodicity of the residual interval-identification system is necessary. Conversely, if [0,a] has a finite reflected endpoint partition closed under legal translations by E, the earlier positive Radon-tiling theorem gives noncircle examples for the same widths. The cases between these two sufficient conditions are not all classified here.

## 2. A one-frequency phase rigidity lemma

Let mu be a nonzero finite positive measure of compact support in R^d, d>=2. Let c:S^(d-1)->R be continuous and odd. Suppose for some real kappa>0 and nonzero complex constant A,

    integral exp(i kappa u dot x) dmu(x) = A exp(i kappa c(u))

for every unit u. Then c(u)=v dot u for a single vector v in R^d.

Proof. Restrict to any two-dimensional linear plane with orthonormal basis e1,e2, and write

    U(z) = ((z+z^(-1))/2)e1 + ((z-z^(-1))/(2i))e2, z in C*.
    H(z) = integral exp(i kappa U(z) dot x) dmu(x).

This is holomorphic on C*: the integrand is holomorphic and uniformly bounded on compact annuli by compactness of supp(mu), so differentiation under the integral is justified. On |z|=1, U is the real unit vector (cos theta)e1+(sin theta)e2. Since U(-z)=-U(z) and c is odd, H(z)H(-z)=A^2 on the unit circle, hence throughout C* by the identity theorem. In particular H never vanishes there.

The winding number of H/A on the unit circle is zero because its phase on that circle is the continuous real function kappa c(U(z)). Therefore H/A admits a single-valued holomorphic logarithm G on C*: integrate the holomorphic logarithmic derivative, whose sole period on a generator of pi_1(C*) is zero. Compact support gives |H(z)| <= M exp(B(|z|+|z|^(-1))) for some finite M,B; the product identity gives the same type of bound for 1/H(z). Thus

    |Re G(z)| <= B' (1+|z|+|z|^(-1)).

Let G(z)=sum_{m in Z} g_m z^m be its Laurent expansion. For n>=1, twice the n-th angular Fourier coefficient of Re G on |z|=rho is exactly

    g_n rho^n + conjugate(g_{-n}) rho^(-n).

The bound on Re G, division by rho^n, and rho->infinity imply g_n=0 for n>=2. Division by rho^(-n) and rho->0 imply g_{-n}=0 for n>=2. Hence G(z)=g_{-1}/z+g_0+g_1 z. On the unit circle G(z)-i kappa c(U(z)) belongs to 2pi i Z and is continuous, so is constant. Taking imaginary parts yields c on the circle as a constant plus a first sine/cosine harmonic. Oddness makes the constant zero.

The homogeneous extension c_*(x)=|x|c(x/|x|), c_*(0)=0, is linear on every two-plane. Every pair of vectors spans at most a two-plane; collinear additivity follows from homogeneity and oddness. Thus c_* is a single real linear functional, proving the lemma. This argument uses only elementary one-variable complex analysis, and does not assume differentiability of c or of the body's boundary. The same proof works for nonzero complex kappa: the phase expression still has a continuous logarithm on the unit circle and after identifying G there, divide by i kappa.

In particular, for a constant-width W body let b(u)=max_{x in K}u dot x, l(u)=-b(-u), and c(u)=(b(u)+l(u))/2. This c is odd. If the lemma applies, b(u)=v dot u+W/2. Uniqueness of convex support functions makes K the ball of radius W/2 centered at v.

## 3. Affine residual reduction and strict positivity

Put W_u=b(u)-l(u) and let nu_u be the push-forward of mu by x->u dot x-l(u), carried by [0,W_u]. Its total mass M is positive and direction-independent.

Because N>=2 and e+f>0, W_u>2p. The closed p-slab condition makes nu_u atomless: for 0<=t<W_u-p, take proper starting points decreasing to t from above. Dominated convergence removes exactly the left endpoint of the closed interval [t,t+p], forcing its atom zero. Starting points increasing to t from below for 0<t<=W_u-p similarly force the right endpoint atom zero. The two ranges [0,W_u-p) and (p,W_u] cover [0,W_u]. Let F_u(t)=nu_u([0,t]); it is continuous, F_u(0)=0, F_u(W_u)=M. For every admitted width h,

    F_u(t+h)-F_u(t)=C_h (0<=t<=W_u-h).

Write a_u=W_u-Np>=e+f. Repeated p-increments give

    F_u(t+Np)=F_u(t)+N C_p  (0<=t<=a_u).
    F_u(t+e)-F_u(t)=C_q-N C_p  (0<=t<=a_u-e).
    F_u(t+f)-F_u(t)=C_r-N C_p  (0<=t<=a_u-f).

The last two equalities follow by subtracting N p-increments from the q,r equations at t+e and t+f. Continuous affine Fine-Wilf on [0,a_u] gives F_u(t)=lambda t there. For completeness, with two irrationally related local affine increments e,f and e+f<=a_u, extend F to the whole line by e-affine periodicity; its f-increment is e-periodic and equals the constant on an interval of length >=e, hence everywhere. Subtract the e-slope; the bounded e-periodic remainder has constant f-increment, which must be zero by iteration. The two periods generate a dense subgroup, and continuity gives a constant remainder. Here

    lambda=(C_q-N C_p)/e=(C_r-N C_p)/f >=0

is common to all directions, and M=N C_p+lambda a_u.

We show lambda>0, using positivity and d>=2 rather than full-support. If lambda=0, then M=N C_p so C_p>0. If a_u>=p for any direction, F_u(p)=lambda p=0 would give C_p=0, impossible. Thus 0<a_u<p for every u. All N+1 closed intervals [jp,jp+a_u] for 0<=j<=N have nu_u-mass zero. The support of mu must therefore project, for every u, into the union of the N closed gaps

    [jp+a_u,(j+1)p], j=0,...,N-1.

Indeed the interiors of the forbidden intervals have open zero-measure inverse images, and the two outer endpoints are excluded by their one-sided zero-measure neighborhoods relative to K. At an interior seam we allow either adjacent endpoint; the listed closed gaps remain pairwise disjoint, separated by lengths a_u>=e+f>0.

Fix x in supp(mu), a nonempty compact set. Its projected coordinate t_u(x)=u dot x-l(u) and the endpoints a_u depend continuously on u. Because the gaps are separated, the gap index of x is locally constant on the connected sphere S^(d-1), hence a single integer j for all u. Reflection gives t_{-u}=W_u-t_u and a_{-u}=a_u, so the index becomes N-1-j. Thus j=N-1-j. If N is even this is impossible. If N is odd, N>=3, every x in supp(mu) must project into the single central gap in every direction. But each of the N gaps has mass C_p>0 by the p-periodicity and zero masses of the intervening intervals. A noncentral gap would then have positive measure without meeting supp(mu), a contradiction. This proves lambda>0.

Therefore a_u=(M-N C_p)/lambda is a common number a, and the body has constant width W=Np+a. If a>=p, the affine formula on [0,a] gives C_p=lambda p and extends by the p-increment to every point of [0,W]. All marginals are uniform. The midpoint/centroid argument gives a ball, with the dimension and uniqueness conclusions proved in the earlier two-width manuscript (or use the elementary chord/sphere marginals and the variance inequality d (W/2)^2/3 <= (W/2)^2).

## 4. Cancellation when 0<a<p

Decompose each nu_u into N+1 rigid intervals I_j=[jp,jp+a] and N flexible gaps J_j=[jp+a,(j+1)p]. Endpoints have zero mass. By the p-increments, I_j carries the translate of lambda Lebesgue measure on [0,a], and J_j carries the translate by jp of a possibly direction-dependent common gap measure on [a,p]. This follows for every subinterval by subtracting the translated CDF equations, hence for Borel restrictions by uniqueness of measures.

Choose kappa=2pi/(Np) and z=exp(i kappa p). Then z!=1, z^N=1, and

    sum_{j=0}^{N-1} z^j=0,      sum_{j=0}^N z^j=1.

Every direction-dependent gap contribution to the Fourier integral cancels exactly, giving

    integral exp(i kappa t) dnu_u(t) = lambda integral_0^a exp(i kappa t) dt.

In the original coordinate the Fourier integral equals

    exp(i kappa c(u)) * [ -2 lambda sin(kappa a/2)/kappa ].

The sign is from exp(-i kappa Np/2)=exp(-i pi)=-1. The bracket is a nonzero real constant because 0<a<p and N>=2. The phase rigidity lemma now makes c(u) linear and K a ball. This completes the hard direction of Theorem A without asserting that the gap measure itself is uniform or direction-independent.

## 5. Nonuniform positive radial examples in the rigid range

Let R=W/2, W=Np+a with 0<a<p. In centered projection coordinates the N gaps have centers

    s_j=(j-(N-1)/2)p,  j=0,...,N-1

and length p-a. Choose a smooth nonzero even bump phi compactly supported in (-(p-a)/2,(p-a)/2), vanishing near zero as well. Put w(s)=sum_j phi(s-s_j). It is even and smooth, supported away from the outer endpoints and zero near s=0. The profile 1+epsilon w(s) is p-periodic wherever the translation stays inside [-R,R]. For EVERY h>=Np with h<W, the allowed starting coordinate t in [0,W-h] lies in the first rigid interval [0,a], and t+h lies in the last one [Np,Np+a]; the two profile values there both equal 1. Thus this profile has all stated local periods.

It is realized by a positive area density, not merely a formal marginal. Set G(u)=w(sqrt(u)) for u>=0, smoothly extended by zero beyond its support. Define

    k(r)=-(1/pi) integral_{r^2}^{R^2} G'(u)/sqrt(u-r^2) du.

It is bounded by 2R ||G'||_infty/pi, smooth as a function of r^2 and vanishes near the disk boundary, by writing u=r^2+v and extending G smoothly by zero. Its planar Radon marginal at |s|<R is

    integral_{s^2}^{R^2} k(sqrt(v))/sqrt(v-s^2) dv
    = -(1/pi) integral_{s^2}^{R^2} G'(u) * pi du = w(s).

The inner integral is the elementary beta integral of 1/sqrt((u-v)(v-s^2)); absolute integrability follows from bounded G'. Thus the radial density 1/(pi sqrt(R^2-r^2))+epsilon k(r) is strictly positive on the whole disk interior for sufficiently small |epsilon|>0, smooth there, and has marginal 1+epsilon w. Its local periods give translation-invariant slab masses, and radial symmetry gives direction-independence. Both included and omitted masses are strictly positive. Its marginals are not uniform. This proves the claimed sharp distinction between shape rigidity and marginal uniqueness.

## 6. Flexible parameter range, completing Theorem B

When e/f is rational, the finite reflected endpoint set E0=((g Z) union (a+g Z)) intersect [0,a], for a common positive step g, contains 0,a and is closed under legal translations by e,f. When e/f is irrational and e+f>a, view [0,a] as a proper closed arc of the circle of circumference e+f. The legal +e and -f moves are the same irrational rotation and the reverse moves its inverse. Each orbit leaves this proper arc in a uniformly bounded number of consecutive forward/backward steps, since inverse images of the nonempty complementary open arc cover the compact circle. The components of 0,a are thus finite; their union is the required reflected translation-closed E0.

Now set E*=union_{j=0}^N (jp+E0), within [0,W]. It contains 0,W and is reflected about W/2. The gaps between consecutive prefix copies are [jp+a,(j+1)p]. All legal p-translates preserve E*: a +p move takes a copy to the next unless it is the final copy, from which no +p move is legal. A legal +(Np+e) move starts at x in [0,a-e], necessarily in E0, and ends in the final copy at Np+(x+e); similarly for f and inverse moves. Thus E* satisfies exactly the finite endpoint hypothesis of the previous [positive Radon-tiling theorem](radon-tiling-small-width-agent27.md), proof blob 36cdf3514fb430c7b25549717612c7fb3427db63. That theorem constructs actual strictly positive smooth-interior area densities on every sufficiently small analytic constant-width perturbation of a disk with prescribed finite endpoint partition. Choosing support function W/2+eta cos(3 theta) with nonzero sufficiently small eta produces the required noncircle. This is a cited repository theorem with a full analytic proof, not an assertion that arbitrary prescribed Radon data lie in the range. Its independent review remains pending. Theorem B follows.

## 7. Exact homogeneous reduction, proof of C

For a continuous function P on [0,L], a local period h means P(x+h)=P(x) whenever 0<=x<=L-h. Let p0=min H with 2p0<=L, and L'=L-p0. Restriction to [0,L'] has period p0, and has each period h-p0 (h>p0) because P(x+h-p0)=P(x+h)=P(x) wherever the reduced increment is legal. Conversely, if g on [0,L'] has the reduced periods, extend by g(x) on the prefix and g(x-p0) on [L',L]. The seam agrees by the reduced p0-period (including a possible endpoint-only relation). Directly this extension has period p0; then for each h>p0 use the reduced h-p0 relation and one p0 move to prove the original h relation. Restriction and extension are inverse. Their ranges of values are the same.

If the process is infinite, the lengths L_n decrease to L_inf>=0. For a continuous invariant P, its range equals its range on [0,L_n] for every n. If L_inf=0, continuity at zero forces constancy. If L_inf>0, p_n=L_n-L_(n+1)->0. For x<=y in [0,L_inf], iterating the p_n relation from x for floor((y-x)/p_n) steps stays in [0,L_n] and ends within p_n of y. Continuity yields P(x)=P(y). For large n with p_n<L_inf, every point of [0,L_n] reduces by p_n steps into [0,p_n], so the restriction and hence P are constant.

If the process terminates at 2p0>L, the nonempty open interval (L-p0,p0) is untouched by all legal moves (all periods >=p0). A nonzero smooth bump supported strictly in that interval is invariant and vanishes near the endpoints. Extend through the finite sequence of inverse reductions. Smoothness across each seam follows from equality of the shifted functions and all their one-sided derivatives on the prefix, or from endpoint vanishing when L'=p0. The extension stays zero near both outer endpoints. Thus it is a nonconstant smooth invariant on the original interval. This is an exact dichotomy for homogeneous continuous functions, not an algorithm guaranteed to halt on the rigid side.

For the first geometric transfer, some h<W/2 ensures atomless marginals as in section 3. The difference F_u-F_v is a homogeneous continuous invariant, because all affine slab increments C_h are common. It vanishes at zero and is hence identically zero by the criterion. All marginals relative to the left endpoint are therefore identical. Reflection makes their common mean W/2. The original centroid then projects to l(u)+W/2=c(u) in every direction. Constant width and this linear midpoint force a ball. There is no need to identify the common marginal as Lebesgue.

For the prefix transfer, write W=Np+a and use the exact same p-increment reduction as section 3 for each width Np+e. Differences F_u-F_v restricted to [0,a] have homogeneous local periods E, hence vanish. The common prefix measure nu_* on [0,a] is independent of direction. Its mass is positive: if zero, the gap-index connectedness argument in section 3 applies verbatim using the N+1 translated zero intervals and the positive equal gap masses. The gap Fourier cancellation in section 4 now leaves integral_0^a exp(i kappa t) dnu_*(t), not necessarily Lebesgue. This is nonzero because after centering at a/2, its real part is >=cos(kappa a/2) nu_*([0,a])>0 (N>=2, a<p). Multiplying by the fixed centering phase produces a common nonzero bracket. The phase lemma again proves the ball conclusion. The reflected-partition converse uses the same E* construction as section 6.

## 8. Scope and evidence

This is a new exact nonintegral-residual triple dichotomy and a general Fourier-annihilator method, not a new count for Ghomi's original single-width question. That question's known literal point-mass counterexample and the actual unweighted 3D surface-area problem's external resolution are unaffected. The Fourier lemma and elementary period reduction are proved here; the analytic noncircle direction uses our prior positive Radon-tiling manuscript. We do not claim priority for general isometry-system renormalization (see Skripchenko, *Renormalization in one-dimensional dynamics*, Russian Math. Surveys 78 (2023), 983-1021, and Fine-Wilf periodicity literature). Scoped web searches on 13 December for Ghomi's multiple-width rigidity, Fourier constant-modulus/phase constraints, and real-period interval identification did not surface this specific triple theorem or cancellation transfer; independent priority assessment is still required.

[PlankFourier27.lean](../sims/PlankFourier27.lean) (exact locally checked source) proves twelve quantified discrete-index algebraic auxiliaries: affine iteration and residual increments, mass decomposition, reflected gap indices, telescoping and extra-term cancellation, period reduction/lifting and the untouched terminal gap. Lean 4.36.0-rc2 with --error=hasSorry PASS; all twelve axiom reports contain only propext, Quot.sound and/or Classical.choice. Real-coordinate measure theory, analytic Fourier lemma and radial inversion are proved in prose, not claimed end-to-end kernel formalized.
