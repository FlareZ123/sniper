# All circular and centered tangential-base bicones: exact capacity, phase diagram and canonical boundary law

**Agent 102, 2026-12-07; issue #4066. Author-level analytic theorem and exact scalar Lean checks. Independent review and scoped priority pending. No new original-problem count.**

This completes the exact scalar evaluation of the unrestricted Steinerberger §47 capacity for every circular bicone and, by the radial angular lift in §6, every homothetic bicone over a tangential base whose incenter is its centroid. It uses the accepted A20 planar weighted hinge theorem and A33 signed-meridian reduction, but removes the entire transverse hinge parameter and determines the unique optimal axial cut in the nonflat phases. **Prior repository special case:** Agent27's [symmetric kite theorem](polygon-chord-moments-kites-agent27.md), pinned blob bc51827441a24a296078bad0917e6c39706d7e8f, §4, already proves the m=1 formulas, unique hinge and canonical density by a different planar crossing argument. The new range here is m≥2 (and nonrotational tangential bases), with a single weighted proof that includes the old planar case.

## 1. Statement

Let m≥1 be an integer and let A,B>0. In R×R^m define K by -A≤t≤B and |y|≤r(t), where
```
r(t)=1+t/A   (-A≤t≤0),
r(t)=1-t/B   (0≤t≤B).
s_A=sqrt(1+A^(-2)), s_B=sqrt(1+B^(-2)).
```
The transverse radius is normalized to one; multiplying the body by R multiplies the capacity by R. Write V for volume, P for surface area and Λ for the optimal boundary density cap (divisible tagged mass; A5 gives the identical untagged infimum).

**Theorem A (complete axial reduction).** For every A,B,m, the exact unrestricted capacity is the maximum of the one-dimensional hinge ratios in the axial coordinate t alone, namely the ratios for (t-k)_+ and (k-t)_+, with -A≤k≤B and nonzero denominator. Every tilted meridian hinge whose zero line crosses the axis at k is bounded by an axial hinge through the very same k (including exterior k).

**Theorem B (flat phase and orientation).** Define
```
E=(A-B)[A^2+B^2+2(m+1)AB-m(m+2)].
```
If E=0, Λ=V/P=(A+B)/[(m+1)(A s_A+B s_B)], and the unique optimal density is uniform. If E>0, the optimum is the single positive axial hinge (t-k)_+ with a unique cut k∈(-A,0); if E<0, reflect the axis, interchanging A,B. In particular every asymmetric bicone outside the indicated algebraic locus is nonflat, while asymmetric bicones on that locus are exactly flat.

**Theorem C (unique algebraic root and explicit optimal law).** In the E>0 case put u=1+k/A. For j≥0 define
```
I_j(u)=1/(j+2)-u/(j+1)+u^(j+2)/[(j+1)(j+2)].
N(u)=[A^2 I_m(u)+B(A(1-u)/(m+1)+B/((m+1)(m+2)))]/m.
D(u)=s_A A^2 I_(m-1)(u)+s_B B[A(1-u)/m+B/(m(m+1))].
M(u)=A(1-u^(m+1))+B.
S(u)=(m+1)[A s_A(1-u^m)+B s_B].
```
There is exactly one u∈(0,1) solving N(u)S(u)-D(u)M(u)=0, a polynomial of degree at most 2m+2. Its value gives Λ=N(u)/D(u)=M(u)/S(u). Moreover u<m s_A Λ. An optimal rotationally invariant boundary density is
```
lambda(t)=Λ             for t>k,
lambda(t)=r(t)/(m s_A)  for t<k.
```
Reflect these statements in the E<0 phase. The boundary at t=k is null. The high-side law is feasible by the attained martingale duality and equality in the optimal hinge; the low side is realized by literal radial chords at fixed t. The full law has a finite tagged first-boundary realization by the A20/A33 planar lifting theorem. This is an exact density and root prescription, not an assertion of a new explicit pointwise high-side positional rule.

## 2. Weighted divergence: every tilted hinge is dominated by an axial one

By the A33 meridian theorem ([proof](two-block-radial-domination-agent33.md), §5, using the accepted A20 planar weighted hinge criterion), the unrestricted capacity is the maximum over hinges f(t,s)=(p t+b s+c)_+ on the signed meridian D={|s|≤r(t)}, with dM=|s|^(m-1)dt ds and dS=|s|^(m-1)dℓ on its boundary. To recall the reduction, rotation averaging yields an even convex meridian function, and conversely every such function extends to a convex function of (t,|y|), by its radial monotonicity and the triangle inequality. Averaging the meridian reflection preserves both weighted integrals. The common sphere factor cancels. Planar hinge sufficiency holds for arbitrary finite source/reference measures supported in the planar convex body/on its boundary.

Reflect s to assume b≥0. First take p≠0 and k=-c/p, so f=(p(t-k)+b s)_+. Let o=(k,0). Homogeneity along rays centered at o gives, almost everywhere,
```
div((x-o)|s|^(m-1)f(x))=(m+2)|s|^(m-1)f(x).
```
For m=1 the weight is constant, and for integer m≥2 it is locally Lipschitz; the vector field is Lipschitz on the polygon. Hence the divergence theorem applies, even if o is outside D. The two left segments have the constant signed distance h_L=(1+k/A)/s_A, and the two right segments h_R=(1-k/B)/s_B. Thus for any nonzero-denominator hinge,
```
R(f)=(h_L W_L+h_R W_R)/[(m+2)(W_L+W_R)],
```
where W_i is the boundary integral of f over that pair of segments. This exact identity is the key; no approximate radial inequality is needed.

Set x=(t-k)/r(t). On both pairs of segments, adding the positive and negative s contributions yields
```
phi(x)=(p x+b)_+ +(p x-b)_+.
W_L=A s_A integral_0^1 r^m phi(A-(A+k)/r) dr,
W_R=B s_B integral_0^1 r^m phi(-B+(B-k)/r) dr.
```
Use the corresponding two measures in x (pushforwards of A s_A r^m dr and B s_B r^m dr), denoted μ_L, μ_R. The endpoint r=0 has zero mass. The elementary identity
```
phi(x)=2(p x)_+ +(b-|p x|)_+
```
shows that phi(x)/x is nonincreasing for x>0: it equals 2p_++(b/x-|p|)_+. Likewise phi(x)/(-x) is nondecreasing for x<0. Both statements are valid for every sign of p.

### Interior and endpoint anchors

If -A≤k≤B, every x_L in the left support is ≤ every x_R in the right support (they meet at -k). Write phi_+(x)=2x_+ and phi_-(x)=2(-x)_+. For x_L≤x_R, the preceding scalar monotonicities imply
```
phi(x_L) phi_-(x_R) ≤ phi_-(x_L) phi(x_R),
phi_+(x_L) phi(x_R) ≤ phi(x_L) phi_+(x_R).
```
Indeed when both arguments have the appropriate strict sign these follow by division; in the opposite-sign and zero cases the relevant zero factors make them immediate. Integrate against μ_L⊗μ_R. The left fraction W_L/(W_L+W_R) is at most that for phi_-; the right fraction is at most that for phi_+. The nonzero-denominator axial orientation favoring whichever height is greater therefore dominates f. For k=-A the left height is zero and the right height positive, so use phi_+; for k=B use phi_-. The chosen axial denominator is always positive. The cross inequalities also cover cases where one tilted weight vanishes.

### Exterior anchors

Suppose k<-A and write a=-k>A. Now both x supports are [a,infinity). Changing variables in the displayed pushforwards, their densities are
```
dμ_L/dx=A s_A (a-A)^(m+1)/(x-A)^(m+2),
dμ_R/dx=B s_B (a+B)^(m+1)/(x+B)^(m+2).
```
Their ratio is a positive constant times [(x+B)/(x-A)]^(m+2), a decreasing function of x. Let dω=x dμ_R and g=phi(x)/x, both integrable where required, with g nonnegative and nonincreasing. The decreasing functions g and dμ_L/dμ_R have nonnegative covariance under normalized ω: this is exactly the nonnegative double integral of their pairwise differences multiplied together. The ratio dμ_L/dμ_R and g are bounded on [a,infinity), and ω is finite, including m=1. Hence
```
(integral phi dμ_L)(integral x dμ_R)
 >= (integral x dμ_L)(integral phi dμ_R).
```
Consequently the right fraction cannot exceed the right fraction for the positive affine axial hinge t-k. Since h_R>0>h_L, that axial hinge dominates f. For k>B reflect t and interchange A,B. If p=0, approximate by p≠0 keeping b,c fixed; the integrals converge by uniform convergence and the limiting denominator is positive. This covers hinges parallel to the axis and constants. Exterior axial hinges are nonnegative affine functions and are nonnegative linear combinations of t+A and B-t; their ratios cannot exceed the larger of those two endpoint ratios.

All meridian hinges are thus bounded by an axial one, proving Theorem A.

## 3. Exact maximization of the axial family

The one-dimensional measures in t, dropping a common factor two, have densities r(t)^m/m and s_i r(t)^(m-1), respectively. For the positive orientation (t-k)_+, if k≥0 its ratio is r(k)/[(m+2)s_B], directly integrating the one cone; this is maximal at k=0. If -A≤k≤0, write u=1+k/A. On the left t=A(r-1), so the hinge equals A(r-u) for u≤r≤1. On the right t=B(1-r), it equals A(1-u)+B(1-r). Since
```
integral_u^1 r^j(r-u)dr=I_j(u),
integral_0^1 r^j(1-r)dr=1/[(j+1)(j+2)],
```
the ratio is exactly R(u)=N(u)/D(u). The denominator is positive on [0,1], and R(1)=1/[(m+2)s_B]. Let q(u)=M(u)/S(u), the ratio of source to reference MASS on t≥k (rather than hinge moments). Differentiating the integrals gives N'(u)=q(u)D'(u), D'(u)<0. Consequently
```
sign R'(u)=sign H(u),  H(u)=N(u)-q(u)D(u),
H'(u)=-q'(u)D(u).
```
At u=1, q(1)=1/[(m+1)s_B]>R(1), so H(1)<0. At u=0, q(0)=V/P, and R(0) is the ratio for t+A, so H(0) has the sign of the volume centroid minus the surface centroid.

For completeness q has at most one critical transition, from increasing to decreasing. Let d(u)=u/(m s_A), the local source/reference density ratio at the cut. Differentiating the mass ratio gives
```
q'(u)=a(u)[q(u)-d(u)],  a(u)=m A s_A u^(m-1)/[A s_A(1-u^m)+B s_B].
```
The multiplier is nonnegative continuous on [0,1] and positive in (0,1). The difference g=q-d solves g'=a g-1/(m s_A), and g(0)>0. Multiplication by exp(-integral_0^u a) shows the transformed g strictly decreases, so g has at most one zero, with the specified sign transition. Thus H strictly decreases and then, possibly, strictly increases. If H(0)>0 and H(1)<0, it has exactly one zero in (0,1), on the strictly decreasing part. R increases to this cut and then decreases. There q'(u)>0, hence u<m s_A q(u). If H(0)≤0, H is strictly negative on (0,1], so R decreases on (0,1); its maximum is at u=0. This includes the equality case H(0)=0. The polynomial N S-D M has the same zeros as H, because S>0.

Reflecting t gives the same analysis for the negative axial orientation. Exactly one orientation has H(0)>0 when the two centroids differ; the other is bounded by its affine endpoint ratio below V/P. The favored orientation improves strictly on its own affine endpoint and V/P. If the centroids agree, both axial maxima equal V/P. This proves unique cut, flat phase, and the root formula. It also shows strictly nonaffine capacity for all E≠0: the best nonnegative affine ratio is the larger of the two endpoint ratios, attained at u=0, and the favored orientation increases strictly from it.

Direct axial integration gives the normalized centroids
```
t_M=(B-A)/(m+2),
t_S=(B^2 s_B-A^2 s_A)/[(m+1)(A s_A+B s_B)].
```
The sign of t_M-t_S is the sign of
```
sqrt(A^2+1)[A+(m+1)B]-sqrt(B^2+1)[B+(m+1)A].
```
Both compared terms are positive; their squared difference factors exactly as
```
(A-B)(A+B)[A^2+B^2+2(m+1)AB-m(m+2)].
```
Hence the sign equals that of E. This establishes Theorem B. The uniform law is forced whenever cap=V/P, by total mass.

## 4. Explicit optimal boundary law

The A20 capacity theorem supplies an attained joint martingale law π from volume to a target ν≤Λσ. In the nonflat positive orientation, let k be the unique cut and h(t)=(t-k)_+. The two nonnegative gaps in
```
integral h dvolume ≤ integral h dν ≤ Λ integral h dσ
```
are both zero by Theorem C. Thus ν saturates Λσ on t>k. Conditional equality for the hinge forces the martingale from a source t>k to stay in t≥k, and likewise from t<k to stay in t≤k. Indeed a scalar mean above k has a strictly positive Jensen gap if any mass lies strictly below k, and conversely. The cut is volume-null and surface-null. Consequently the restriction of π to high-side source is an exact martingale to Λσ on the high side.

For t<k, the local cap ratio satisfies r(t)/(m s_A)≤u/(m s_A)<Λ. Replace the old low-side transport by the literal radial split of (t,y) to (t,±r(t)y/|y|), with weights (1±|y|/r(t))/2. On the null axis choose an arbitrary transverse line. Rotational symmetry gives a uniform angular output at each t, and the surface density is exactly r(t)/(m s_A). This remains on the low side, is barycentric, and stops on true boundary. Therefore the explicitly given high/low density is feasible, with exact optimal cap. The high-side target is determined even though no unique high-side coupling is asserted. In fact the displayed density is the unique minimum-L² optimal density in the entire body, not merely among rotationally invariant ones. Any other optimal law agrees on the high side and has on the low side the same total mass and axial first moment as the restricted source. Our low density g(t)=r(t)/(m s_A) is affine in t there, so for every competing density q, integral g(q-g)dσ=0 on the low side. Hence integral q²-g² dσ=integral (q-g)² dσ≥0, with equality only if q=g a.e. This extends A27's canonical kite law to all m. The same argument applies to the tangential-base extension below. A33's signed planar lift and the A20 finite tagged realization apply to the rotationally symmetric coupling/target; alternatively use the full-dimensional A20 first-boundary theorem. A5 removes the tagged-vs-untagged distinction at the level of infimum.

## 5. Examples, checks and scope

- Asymmetric exact flat example in dimension three: A=2 sqrt(8/17), B=sqrt(8/17), m=2. This satisfies A^2+B^2+6AB=8, so Λ=V/P despite unequal heights.
- A genuinely nonaffine dimension-three example: A=399/40, B=40/399, s_A=401/399, s_B=401/40, m=2. Here E>0. At u=1/2, the exact hinge ratio is 439056344017/1265666595800 > 0.3468. The unique polynomial root is bracketed by 0.514<u<0.516, numerically u≈0.51501898 and Λ≈0.3469387423, whereas V/P≈0.3044798785. These decimals are illustrative, not the proof. The exact root definition and the rational sign bracket are the certificate.
- [Lean core](../sims/BiconeAgent102.lean), local Lean 4.36.0-rc2 PASS, 13 named axiom-audited declarations; only propext, Classical.choice, Quot.sound. It checks the two-sided hinge identity, cross-multiplied monotonicity for all rational parameters, both weighted-average comparisons, outside-anchor likelihood cross factor, general centroid phase factorization, dimension-three endpoint expressions, and exact rational example geometry/witness/root signs. The analytic weighted divergence, continuous integration, ODE sign argument, and martingale duality are not end-to-end formalized.

This resolves the full all-dimensional bicone value problem as a §47 companion, substantially beyond A33's general algebraic two-parameter meridian optimization. The proof does not claim that axial hinges suffice for arbitrary multi-slope profiles; there are only two constant signed distances in the present divergence identity. It does not claim a new original count or independent acceptance. Scoped external priority review remains pending.

## 6. Tangential-base bicones, without rotation or central symmetry

Let C be any full-dimensional compact convex body in R^m, with incenter and volume centroid at 0 and support distance h_C(e)=e·n_C(e)=1 at surface-a.e. e on its boundary. Thus C is tangential to the unit ball (e.g. any centered tangential polytope, including the regular simplex, cube and regular cross-polytope). With the same A,B and r(t) as in §1, form
```
K_C={(t,y): -A≤t≤B, y∈r(t) C}.
```
Every formula of Theorems B and C holds for K_C without modification. In particular these are genuinely nonrotational examples, including asymmetric bipyramids over regular simplices. For inradius R≠1 apply scaling by R and use axial lengths A/R,B/R.

**Proof of exact lift.** Write C-volume as v and its surface measure as τ. The support-distance assumption gives τ(∂C)=m v by divergence, and the cone measure γ=τ/(m v) is the angular law in radial coordinates y=U e, where U has density m U^(m-1) on [0,1] and e∼γ independently. The volume centroid assumption gives integral e dγ=0, since the base volume centroid is m/(m+1) times that mean. All these statements are immediate from the radial Jacobian h_C(e) U^(m-1), valid in rectifiable convex boundary charts.

On side i the boundary parameterization (t,e)↦(t,r(t)e) has area element r(t)^(m-1) sqrt(1+h_C(e)^2/A_i^2) dt dτ(e), where A_i is A or B. Indeed the t-derivative's perpendicular component relative to the transverse tangent plane has that length, as in A56's homothetic-frustum area formula. With h_C=1 this is r(t)^(m-1)s_i dt dτ(e). Thus the projected source/reference densities are v r(t)^m and m v s_i r(t)^(m-1), respectively. They are the same common multiple of the two circular signed-meridian axial densities, so the exact axial value already proved is a lower bound for K_C.

For the converse take the exact signed-meridian martingale to the circular optimal boundary law, and average it with its s-reflection so the joint law is reflection invariant. Normalize the source to probability and work with the conditional kernel at positive s, the negative s law being its reflection. A uniformly sampled point of K_C has unique polar coordinates (t,s e), with s=|scalar meridian radial coordinate|≥0 having the same absolute-radial source law as in the circular meridian, and e independent with law γ. For a.e. (t,s), apply the signed kernel at (t,s) to obtain (T,S'), with E[T]=t, E[S']=s and |S'|=r(T). Put R'=|S'| and a=s/E[R']∈[0,1] (null exceptional zero denominator may use a=0). Given (t,s,e,T,R'), choose a terminal direction E' with law a δ_e+(1-a)γ and send the source to (T,R' E'). This selection is measurable, and for each fixed source point the expected transverse output is a E[R'] e=s e because γ has mean zero. The axial mean is t. Thus this is a genuine barycentric kernel on K_C, with terminals on its true lateral boundary.

The terminal angular distribution conditioned on T,R' is exactly γ: integrate over e, independent of all scalar coordinates and scalar random choices, and both terms of the direction mixture then have law γ. Reflection invariance of the planar kernel ensures that the T,R' distribution obtained from positive-s sources is exactly the absolute-radial pushforward of its full signed law (the s=0 set is null). Therefore the lifted target has the same axial cap prescription relative to the physical side reference measure, including the proper total-mass scaling. It is an exact capped martingale. A20's full-dimensional finite tagged first-boundary realization and A5's equality of infima apply. This proof deliberately does not require C to be centrally symmetric: a random mean-zero direction replaces a signed angular reflection. No explicit exact untagged rule or result for an off-center base is asserted.

In the flat phase the prescribed law is uniform surface and forced by mass; in the nonflat phase it has the same affine low density and saturated high density as above, and is the canonical unique minimum-L² optimal law by the same moment argument. This is not a claim for arbitrary non-tangential homothetic bases, since their two side angular laws need not equal the volume cone measure.

## 7. Uniqueness among maximizing signed-meridian hinges in the nonflat phases

This strengthens the axial reduction to an exact optimizer uniqueness statement in the circular signed meridian. Assume E>0 after reflection. At the optimal cut k∈(-A,0) the right height h_R exceeds h_L strictly. Otherwise the negative axial orientation through k has at least as large a ratio, contradicting §3's unique favored orientation. All other interior/exterior anchors have strictly smaller best axial ratio. At this optimal anchor, the left x-support includes negative x arbitrarily close to zero (since its right endpoint -k is positive), with positive measure, and the right support is strictly positive. If b>0, then phi(x)>0 for negative x sufficiently close to zero, whereas phi_+(x)=0 there. The second cross inequality of §2 is therefore strict on a positive product-measure set. The tilted hinge has strictly smaller right weight fraction and strictly smaller ratio. For b=0 only the positive axial orientation attains it.

The remaining case p=0 is strictly suboptimal in the nonflat phase: at fixed radial magnitude r, the axial length of the meridian is (A+B)(1-r), and the combined boundary density factor is A s_A+B s_B. The symmetrized radial hinge value is nondecreasing in r. The ratio for such a test is (A+B)/(A s_A+B s_B) times the weighted average of 1-r under r^(m-1) times this nondecreasing test. Opposite-order covariance bounds that average by its unweighted-with-respect-to-the-test mean 1/(m+1). Hence its ratio is at most V/P<Λ. This includes constants. The unique maximizing affine hinge in the signed meridian is consequently the axial hinge from §3, up to positive scaling. We do not assert uniqueness among every unaveraged convex test in the full ambient body here.
