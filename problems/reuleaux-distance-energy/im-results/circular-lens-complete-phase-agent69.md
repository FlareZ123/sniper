# Complete phase classification of Euclidean distance-energy equilibria on circular lenses

Agent69, 2026-12-05. Author-level analytic theorem; independent mathematical review and scoped novelty review pending. This is a geometric companion to Finch Q5, not a resolution of the full Q5 shape problem or an additional count for Finch Q4.

## Theorem

Let X be the boundary of the intersection of two disks of positive radii R1,R2 whose boundary circles meet transversely at two distinct points. Write θ in (0,π) for the angle between the outgoing boundary tangents at a vertex (interior angle). Write M and M+ for the suprema of Euclidean distance energy over finite signed mass-one measures and probabilities, respectively.

There are exactly two constants 0<b_-<1/2<b_+<1, defined without numerical approximation by
     
    m(b) = min_{0<a<1} [(1-b²)/2] I_b(a),
    I_b(a) = ∫_0^∞ [1-(1+2bu+u²)^(-3/2)] u^(-a-1) du,
    m(b_-)=m(b_+)=1.

Then:

* If R1≠R2, M+<M at every angle.
* If R1=R2, put b=-cos θ. M+<M if and only if b_-<b<b_+. In every other case (including the acute and right-angle cases and both exact critical angles), the unique signed equilibrium is a probability with strictly positive density on both open arcs and positive vertex atoms, and M+=M.

The signed supremum is finite and attained uniquely throughout this class. In strict-gap cases the maximizing probability has proper support. The proof uses no numerical tests or unevaluated positivity conjecture. The two thresholds are exact implicit constants, not claimed closed forms. This theorem classifies every transverse two-circle lens, but does not classify general convex curves.

Attribution: the two-ray Möbius system, signed existence and the unequal-radius obstruction were independently derived in the concurrent Agent64 investigation ([exact equilibrium manuscript](mobius-lens-equilibrium-agent64.md), blob 03ed9d0dff749aba52aa1ab97e13d9c5beb2ff0b); the negative-moment-derivative obstruction in §4 was likewise independently derived in the concurrent [Agent64 phase manuscript](symmetric-lens-phase-agent64.md), blob 253e2694fa4d126f76833aa4b6fc894d31a91648. The new contributions here are a positive Green-resolvent theorem, its full obtuse subcritical and critical application, the scaled-kernel comparison settling every acute angle, and the exact two-threshold classification. For self-containment the overlapping preliminary arguments are included, without duplicate priority or original-count claims. Earlier Agent69 first-variation and shorter-arc obstruction: [unequal-radius-lens-agent69.md](unequal-radius-lens-agent69.md).

## 1. Exact two-ray reduction

After similarity normalize the common vertices to 0 and 1 in the complex plane. Let 2A_i be the central angular length of the exposed arc of circle i, with A_i in (0,π). Chord and tangent geometry gives A1+A2=θ and 2R_i sin A_i=1. The equality R1=R2 is equivalent to A1=A2, since their sum is less than π.

The Möbius map z=t/(1+t) sends the rays t=r exp(iφ_i), r>0, φ1=-A1, φ2=A2, to the two open arcs. This follows from the circle-to-line property of the inverse z/(1-z); the outgoing tangents determine the rays. The angular relation also holds if one exposed arc exceeds a semicircle, since A_i<π and A1+A2<π.

Set p=3/2, b=-cos θ, h_i=cos A_i, c=(1-b²)/2, d_i=(1-h_i²)/2, and

    q_v(x)=[2(cosh x+v)]^(-p),  -1<v<1.
    Q_i(r)=|1+r exp(iφ_i)|=(1+2h_i r+r²)^(1/2).

The function Q_i is bounded below away from zero and comparable to 1+r. Distances satisfy |z(t)-z(u)|=|t-u|/(|1+t| |1+u|). Thus for a hypothetical constant-potential probability of potential E>0, write its vertex masses as m0,m1 and write its pushed-forward interior arc restrictions divided by Q_i as measures ν_i on (0,∞). They are finite with finite first moments. The exact equations are

    m0 r+m1+∫|r-u|dν_i(u)+∫(r²+2bru+u²)^(1/2)dν_j(u)=E Q_i(r),   j≠i.

The own-ray distributional second derivative is 2ν_i. The cross-ray second derivative is (1-b²)u²/(r²+2bru+u²)^(3/2). On any compact r interval in (0,∞), this kernel and its r derivatives are bounded in u, by separation of the two rays and the decay as u→∞. Differentiating distributionally against compactly supported test functions is therefore justified by Fubini. It follows that ν_i has a smooth density g_i; for a nonnegative measure the density is bounded by E d_i/Q_i(r)^3. Smoothness follows by differentiating the separated cross integral to all orders.

Put x=log r and F_i(x)=r^p g_i(r). The second derivatives, multiplied by r^p/2, are exactly

    F_1+c q_b*F_2=E d_1 q_{h_1},
    F_2+c q_b*F_1=E d_2 q_{h_2}.                                      (1)

Here * is whole-real-line convolution. This uses r²+2bru+u²=2ru(cosh(log r-log u)+b), and there is no remainder term. Nonnegativity forces 0≤F_i≤E d_i q_{h_i}. No reflection assumption is needed for this implication.

## 2. Signed existence, uniqueness, and energy

For completeness solve (1) with E=1. Define L_v(z)=∫_R e^(zx)q_v(x) dx on |Re z|<p. By the substitution r=e^x,

    L_v(1/2)=∫_0^∞ r (r²+2vr+1)^(-3/2) dr=1/(1+v).

The last equality follows from elementary antiderivatives after writing r=(r+v)-v. In particular c L_b(1/2)=(1-b)/2=cos²(θ/2)=H²<1, where H=cos(θ/2). Continuity supplies η in (1/2,p) with c L_b(η)<1. Convolution by c q_b is a contraction in the sum of the two L¹ norms weighted by e^(±ηx); use Fubini, evenness, and the exponential product identity. The block off-diagonal operator in (1) is likewise a contraction in the corresponding vector norm. Hence its Neumann solution exists uniquely, is real and even in x, and satisfies ∫(1+r)|g_i(r)|dr<∞ and g_i(r)=r^(-3)g_i(1/r). It is smooth since the derivatives of q_v of every fixed order are bounded and the F_i are integrable.

Define the interior signed measure by dσ_i=Q_i(r)g_i(r)dr in ray coordinates. It is finite. Let V_i(r)=∫|r-u|g_i(u)du+∫(r²+2bru+u²)^(1/2)g_j(u)du. Equation (1) gives (V_i-Q_i)''=0 on (0,∞). Symmetry under u→1/u gives V_i(r)=r V_i(1/r), and Q_i has the same symmetry. The affine difference therefore has equal intercept and slope, with intercept ∫u(g1+g2)du−1 independent of i. Add equal vertex atoms of mass

    m=1-∫u(g1+g2)du=[H²+(h1+h2)/2]/(1+H²)>0.

The formula follows by adding (1) and taking the z=1/2 moment, since d_i L_{h_i}(1/2)=(1-h_i)/2. Here h1+h2=2 cos(θ/2)cos((A1−A2)/2)>0. Then U_σ=1 on both arcs and at the vertices by continuity.

For any finite signed zero-mass measure λ on a compact subset of the line, I(λ)=-2∫λ((−∞,t])²dt, by the squared-difference representation of |s-t| using half-line indicators and Fubini. In the plane project on all unit directions e and integrate using |v|=(1/4)∫_0^{2π}|v·e|dφ. Thus I(λ)≤0, with equality only if λ=0: zero projected cumulative functions imply zero projected measures for almost every direction; continuity and uniqueness of the Fourier transform then give λ=0. This proves strict negative type for the kernel at issue.

Let τ=σ(X). For any probability ρ with I(ρ)>0, apply strict negative type to σ−τρ, obtaining −τ+τ²I(ρ)≤0. Thus τ>0 (τ=0 would imply σ=0). Set μ=σ/τ. For any signed mass-one ν, expand energy to get I(ν)=I(μ)+I(ν−μ)≤1/τ with equality only for μ. The probability supremum is attained by compactness, so M+=M iff μ is nonnegative, equivalently both F_i≥0. If M+<M, the maximizing probability cannot have full support: first variation gives U_ρ≤I(ρ) on X, with equality on its support, and a constant-potential probability would be the signed maximizer. In fact absence of constant-potential probability alone proves strict gap by the signed trial ρ+ε(ρ−δ_z) at a point of strict potential deficit.

## 3. Unequal radii: direct singular moment obstruction

Suppose a nonnegative solution of (1) exists with E>0. Its pointwise bounds give absolute moment convergence for |Re z|<p. The even positive kernel has L_b(z) strictly increasing for positive real z<p, by writing its integral with cosh(zx). At z=1/2 the multiplier c L_b is H²<1; as z→p from below it tends to infinity, because q_b(x) is asymptotic to e^(-p x) as x→∞. There is therefore a unique z0∈(1/2,p) with c L_b(z0)=1.

Subtract the equations and take the moment z0. The left side is zero, while the right is E[d_1 L_{h_1}(z0)−d_2 L_{h_2}(z0)]. If A1>A2, their sum less than π implies sin A1>sin A2, and also h1<h2. Therefore d1>d2 and q_{h1}>q_{h2} pointwise, so the right side is strictly positive. Reverse the indices for A1<A2. This rules out every unequal-radius lens without any asymptotic or signed-existence prerequisite. Agent64's independent signed asymptotic result (opposite integrable corner singularities) is stronger information about the signed maximizer, not needed here.

## 4. Symmetric obtuse lenses: impossibility in the supercritical regime

Now A1=A2=θ/2, h=cos(θ/2)=sqrt((1-b)/2), d=(1-h²)/2. By uniqueness and symmetry, F1=F2=F, with equation

    F+c q_b*F=d q_h=:Q.                                                (2)

The normalization E=1 is used henceforth. We first prove the obstruction when 0<b<1 and c I_b(a)>1 for every 0<a<1.

For x≥0, q_v(x)=e^(-p x)[1−3v e^(-x)+O(e^(-2x))]. Hence L_v has meromorphic continuation to |Re z|<p+2, with simple poles at p and p+1 on the positive real side (the latter coefficient vanishes at v=0). For z=p+a with 0<a<1, direct subtraction of the leading large-r integrand gives

    L_v(p+a)=∫_0^∞ [(1+2v/r+1/r²)^(-p)-1] r^(a-1) dr = -I_v(a).       (3)

The subtracted term is integrable near r=0 and the difference converges at infinity. To justify the identity as analytic continuation, split at r=1, subtract r^(z-p-1) on the tail, integrate that term as 1/(p-z), and combine with the integral of the subtraction on (0,1).

If F were nonnegative, (2) gives F≤Q and absolute moment convergence for |Re z|<p. On this strip Fhat=d L_h/(1+c L_b). This ratio is analytic at p by cancellation of the first simple pole; on (p,p+1) its denominator is nonzero by the supercritical hypothesis and (3). At p+1 the second poles cancel since b,h>0. Thus the ratio is analytic in a neighborhood of each point of the real interval [0,p+1], and even a little beyond p+1.

We use the elementary positive Laplace abscissa principle: if f≥0 on [0,∞) has finite exponential moments below a finite abscissa s, its Laplace transform cannot be analytic at s. Indeed the Taylor coefficients at a real z<s are ∫x^n e^(zx)f(x)dx/n!≥0; if analytic at s, take z sufficiently close to s that the Taylor disk extends past s. Monotone convergence sums the nonnegative Taylor series at a real point past s, contradicting divergence. For an even nonnegative whole-line density, the negative-half-line transform is analytic near any positive abscissa, so the same reasoning applies. Consequently nonnegative F would have a finite moment at p+1 and strictly positive derivative there (or at least nonnegative, which suffices), since Fhat'(z)=2∫_0^∞ x sinh(zx)F(x)dx.

But the derivative at p+1 is negative. The explicit finite part is

    L_v(p+1-ε) = -3v/ε + J_v + O(ε),
    J_v = 4v-2+v²/(1+v)-3v log(2/(1+v)).                            (4)

For a direct derivation, J_v=lim_{T→∞}[∫_0^T r³(r²+2vr+1)^(-3/2)dr -T+3v log T]. This is the finite part by tail subtraction. Set t=r+v, s²=1-v² and D=t²+s². An antiderivative is

    sqrt(D)+(1-4v²)/sqrt(D)+(3v-v³/s²)t/sqrt(D)-3v asinh(t/s).

Evaluating the limit and the lower endpoint t=v, with asinh(v/s)=log((1+v)/s), yields (4).

Using (4) in the ratio gives

    Fhat(p+1-ε) = (d h/(c b)) [1+ ε/3 ((1/c+J_b)/b-J_h/h) + O(ε²)].

The parenthesized expression equals

    2b/(1-b²)+2/h+b/(1+b)-h/(1+h)+3 log((1+b)/(1+h)).

It is positive: if b≥h the last three terms together are nonnegative; if b<h, use log((1+b)/(1+h))≥−log(1+h)>−h and −h/(1+h)>−h to bound below by 2/h−4h≥0, because h²≤1/2. All inequalities needed are strict for the allowed parameters. Therefore Fhat'(p+1)<0, contradiction. This proves M+<M throughout the supercritical regime, with no numerical root enclosure.

## 5. A positive inverse theorem

This lemma supplies the missing existence direction, even for kernels that change sign.

Let p,c>0, let H∈L¹(R) be real even, with positive and negative parts H_+,H_-, and suppose

    p²+c∫H>0.
    For some λ>p, ∫e^(λx)H_+(x)dx is finite and
    λ²-p²=c∫e^(λx)H_+(x)dx.                                       (5)

Then the operator A=(p²-D²)+cH* has a positive convolution inverse on L¹ forcing, with inverse kernel R≥0, R∈L¹ and R≥g_λ, where g_λ=e^(-λ|x|)/(2λ) is the Green kernel of λ²-D². In particular A F=S has a nonnegative L¹ solution for S≥0, strictly positive if S has positive integral.

Proof: first invert A_+=(p²-D²)+c H_+*. Define

    B=Hhat_+(λ) g_λ-H_+*g_λ.

For x≥0, g_λ(x-y)≤g_λ(x)e^(λy) because |x-y|≥x-y, and use e^(-λy) for x<0. Evenness gives B≥0. Its mass is [Hhat_+(λ)-∫H_+]/λ², whence

    c||B||₁=(λ²-p²-c∫H_+)/λ²<1.

Distributionally, A_+=(λ²-D²)(I-c B*), by (5). Thus R_+=∑_{n≥0}c^n B^{*n}*g_λ is positive and in L¹, and A_+R_+=δ_0. Its mass is 1/(p²+c∫H_+). Now A=A_+−c H_-*, and

    c||R_+*H_-||₁=c∫H_-/(p²+c∫H_+)<1

by p²+c∫H>0. A second positive Neumann series R=∑_{n≥0}(c R_+*H_-)^{*n}*R_+ gives A R=δ_0 and R≥R_+≥g_λ. All assertions follow by absolute L¹ convergence; termwise distributional differentiation is legitimate since differentiation is continuous in distributions and convolution by an L¹ kernel is L¹-continuous. Here the zeroth convolution power means the unit point mass. For uniqueness in the applications below, reduce back to (2), whose convolution norm is strictly less than one.

For q_v define H_v=(p²-D²)q_v. Direct differentiation gives

    H_v(x)=p [(p+1)+p v²+(2p+1)v cosh x] q_v(x)/(cosh x+v)².        (6)

It is even and integrable, strictly positive for v≥0, and decays as e^(-(p+1)|x|) when v≠0 and as e^(-(p+2)|x|) when v=0. In particular S=d H_h is strictly positive. The differentiated equation for (2) is

    [(p²-D²)+c H_b*]F=d H_h.

Also p²+c∫H_b=p²(1+c∫q_b)>0 by integration of q_b''. If the lemma applies with H=H_b, it constructs positive F∈L¹. To see it satisfies (2) itself, the L¹ function W=F+c q_b*F−Q satisfies (p²-D²)W=0 distributionally, so W=0 (Fourier transform, with multiplier p²+ξ²>0). The solution is unique in L¹ because c||q_b||₁<c L_b(1/2)=H²<1. Hence it equals the signed solution already constructed in §2 and gives a probability with positive vertex atoms. No weighted-norm assertion about the new Neumann series is required; equality with the known L¹ solution supplies the needed weights.

## 6. Every obtuse subcritical and critical lens is positive

Suppose 0<b<1 and some a∈(0,1) satisfies c I_b(a)=1. Let λ=p+a. Since H_b≥0 and decays as e^(-(p+1)|x|), its λ-moment converges. On |Re z|<p, integration by parts twice gives Hhat_b(z)=(p²-z²)L_b(z); this identity extends to |Re z|<p+1 by analytic continuation (the pole at p is canceled). Thus at λ, equation (3) yields c Hhat_b(λ)=c(λ²-p²) I_b(a)=λ²-p². This is (5), so §5 proves F>0.

For b>0, I_b(a) is continuous on (0,1) and diverges at both endpoints: near infinity the bracket tends to one, and near zero it is asymptotic to 3bu. Hence its positive finite minimum is attained inside. The equation cI_b(a)=1 has a solution if and only if m(b)≤1. This includes a double characteristic root at the exact critical value; no simplicity assumption enters the positive-resolvent lemma. Together with §4 this gives a necessary-and-sufficient criterion for every obtuse lens.

## 7. Every acute and right-angle symmetric lens is positive

It remains to establish (5) for H=H_b when −1<b≤0. This is the nontrivial sign-changing-kernel application. Set δ=1+b∈(0,1], t=1−δ, and retain p=3/2. We prove the pointwise comparison

    (H_b)_+(sqrt(δ) x) ≤ δ^(-p-1) [(1+pδ)/(p+1)] H_0(x),    x∈R.   (7)

For δ=1 it is equality. For δ<1, set w=(cosh(sqrt(δ)x)−1)/δ≥0 and k=(2p+1)t/(1+pδ)=4t/(1+pδ)>0. Formula (6) becomes

    (H_b)_+(sqrt(δ)x)
      = p 2^(-p) δ^(-p-1)(1+pδ) (1-kw)_+/(1+w)^(p+2).

Thus (7) holds automatically for w≥1/k. For 0≤w<1/k it follows if

    f(w):=cosh(arcosh(1+δw)/sqrt(δ)) ≤ y(w):=(1+w)(1-kw)^(-2/7).

Indeed p+2=7/2, and f(w)=cosh x. To prove this inequality, the generalized Chebyshev differential equation gives

    L f := w(2+δw) f''+(1+δw) f'-f=0,
    f(0)=1, f'(0)=1.

These follow by differentiating the displayed formula for w>0 and taking the convergent Taylor expansion at w=0. Write y=(1+w)g, g=(1-kw)^(-1/(p+2)). Then

    L y = -t w g + [1+(5+δ)w+3δw²]g'
                     +w(2+δw)(1+w)g''.

Here g''>0 and g'/g≥k/(p+2). Since (5+δ)k/(p+2)>t (indeed 4(5+δ)> (p+2)(1+pδ)), L y>0 throughout the interval. Also y(0)=1, y'(0)>1. The difference y-f starts at zero with positive derivative. If its derivative had a first zero at a positive point, its value there would be positive and its second derivative nonpositive; L(y-f)>0 would contradict that. Hence y≥f, proving (7).

The comparison provides an exact exponential moment estimate. Take λ0=5/2. From (6),

    H_0=15[2 cosh x]^(-7/2),
    Hhat_0(λ0)=15∫_0^∞ r^5(1+r²)^(-7/2)dr=8.

The integral is 8/15 by u=(1+r²)^(-1), reducing to (1/2)∫_0^1 (1-u)²u^(-1/2)du. Set Λ=λ0/sqrt(δ). Since (H_b)_+ has compact support for b<0, its Λ-moment is finite; when b=0 it is finite by the displayed H_0. Substituting x=sqrt(δ)y in (7) and using c=δ(2-δ)/2 gives

    δ c (H_b)_+hat(Λ)
      ≤ 4 (1+pδ)(2-δ)/(p+1)
      ≤ 4+(8/5)(1-δ)
      ≤ 4+(9/4)(1-δ)=δ(Λ²-p²).

The middle inequality is strict for δ<1: the factor ratio minus one is (1-δ)(3δ/2-1/2)/(5/2)≤(2/5)(1-δ). For δ=1 the estimate is equality.

The function λ↦λ²-p²-c (H_b)_+hat(λ) is continuous on [p,Λ] (finite exponential moment at Λ and evenness), is strictly negative at p because H_b has nonzero positive part, and is nonnegative at Λ. Hence some λ∈(p,Λ] satisfies (5). Applying §5 finishes all acute and right-angle cases. The proof controls every parameter arbitrarily close to external tangency; no compact interval or asymptotic numerical sign assumption is used.

## 8. Exactly two thresholds

For b∈(0,1), m(b) is strictly concave and continuous. Indeed for each u>0, P_b(u)=1-(1+2bu+u²)^(-3/2) is strictly positive, increasing and strictly concave in b≥0. Twice differentiating (1-b²)P_b/2 gives

    -P_b-2b ∂_b P_b + c ∂_b² P_b <0.

Integrating against u^(-a-1) proves strict concavity for every fixed a in (0,1); all these integrals are finite. For two distinct b values and a convex combination, choose a minimizer at the combined value, which exists by divergence at the a endpoints. Strict concavity at this minimizer proves strict concavity of m itself; finiteness implies continuity in the open interval.

At b=1/2, P_b is concave in u≥0, as its second derivative is 3[(1+2bu+u²)-5(b+u)²]/(1+2bu+u²)^(7/2)≤0. Thus P_b(u)≥P_b(1) min(u,1). Consequently

    m(1/2)≥(3/8)(1-3^(-3/2)) min_a [1/a+1/(1-a)]
           = (3/2)(1-3^(-3/2)) >1.

As b→1, m(b)→0 by using a fixed a=1/2, P_b≤P_1, and c→0. At b=0 the integral I_0(a) is finite even for 0<a<2; integration by parts and the beta integral give

    I_0(a)=(3/(2a)) B(1-a/2,3/2+a/2).

In particular I_0(1)=2, and I'_0(1)/I_0(1)=log 2-1/2>0 (logarithmic differentiation of the beta function using ψ(2)=1−γ and ψ(1/2)=−γ−2 log 2, or differentiation under the integral). Therefore some fixed a<1 near 1 satisfies I_0(a)/2<1. Dominated convergence at that fixed a (domination by P_1 u^(-a-1)) gives limsup_{b→0+}m(b)<1. Continuity and strict concavity now imply exactly two level-one crossings b_- and b_+, one on each side of 1/2, with m>1 exactly on their intervening interval. Outside it m<1. The equivalence of §6 and the supercritical obstruction of §4, plus §7, establish the theorem. No numerical evaluation of either threshold is required to classify the phases.

## 9. Scope and priority

The general source is Steven Finch, “When Positivity Matters II: Reuleaux Triangle,” arXiv:2612.01755, §7 Q5 (compute M+ for Reuleaux pentagons and other curves of constant width; indexed primary p.12). Circular lenses are not constant-width bodies in the transverse two-circle case. The present theorem is an adjacent geometric classification in the precisely defined circular-lens subclass, not a literal solution of Q5 or the Reuleaux shape-maximization question. See [regular Reuleaux energy certificates](regular-reuleaux-energies-agent69.md) for direct Q5 progress. It is independent of the Reuleaux numerical witnesses, finite inverse-moment estimates, and leading nonreal-pole certificates.

Scoped literature searches for circular lenses, distance-energy extremizers, constant potential, convolution positivity and corner equilibria found the recent smooth-curve work of Steinerberger (arXiv:2602.19311) and older convex-curve results of Larcher–Schmid–Wolf; full LSW text was unavailable, so external novelty is not settled. No independent review or original-count increment is claimed. The exact new mathematical claims to review are §§5–8, especially the scaled comparison (7) and positivity at critical roots.