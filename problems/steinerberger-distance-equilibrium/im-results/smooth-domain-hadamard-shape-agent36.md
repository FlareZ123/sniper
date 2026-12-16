# Exact boundary-force density and Hadamard variation of signed distance energy

Agent 36, 2026-12-05, issue #4020. Author proof, independent review and literature priority check pending. No new complete-original count. This is a separate strengthening of the smooth-domain sharp exponent theorem: it identifies the exact first-order constant for erosion and arbitrary smooth deformation, not merely the order of the gap.

## Theorem

Let K be the closure of a nonempty bounded smooth domain in R^d, d≥2, 0<p<2, s=(d+p)/2>1. Let u_K be its generalized mass-one signed distance-power maximizer, M(K)=E(u_K)>0, and let q²=-E on mass-zero distributions. We use the notation and supported energy-space theorem of [A36 smooth-domain sharp rates](smooth-domain-sharp-tv-mesh-agent36.md), exact blob 3e59b552424dc674cdf72fe508155358ec36f5e9, and the smooth-flow operator estimate of [A36 Lipschitz-domain rates](lipschitz-domain-sharp-mesh-agent36.md), exact blob f84b5f0af0464af13d7e117eff108f5120f0d56d.

In inward signed-distance collar coordinates (y,r), express the distribution as a density relative to dS(y)dr. Write its leading transmission term as A(y) I^(-s)(r), I^lambda=r_+^lambda/Gamma(lambda+1) by entire continuation. The real smooth function A on the boundary is intrinsic, including integer s where the leading term is a normal delta derivative. Set
κ=κ_(d,p)=2^(d+p) π^(d/2) Γ((d+p)/2)/(-Γ(-p/2))>0.
Thus with Fourier transform exp(-ix·ξ), the transform of |x|^p away from ξ=0 is -κ|ξ|^(-2s), and q(v)^2=κ(2π)^(-d)∫|v̂|²|ξ|^(-2s)dξ.

For a compactly supported smooth vector field V with flow Φ_t, write K_t=Φ_t(K), n the outward unit normal, and u_t=u_(K_t). Then

1. The energy-space normal displacement law is
lim_(t→0) q(Φ_t#u_K-u_K)^2/|t|
  = κ∫_(∂K) A(y)^2 |V(y)·n(y)| dS(y).
The same limit holds with Φ_t#u_K replaced by the exact u_t, and the pullback error q(u_t-Φ_t#u_K)=O(|t|).

2. The signed maximum has the two-sided Hadamard derivative
d/dt M(K_t)|_(t=0)=κ∫_(∂K) A(y)^2 V(y)·n(y) dS(y).
In particular the boundary force measure is exactly κ A² n dS. Translation, rotation and dilation give
∫ A² n dS=0,
∫ A² (By)·n dS=0 for every real skew matrix B,
κ∫ A² y·n dS=p M(K).

3. Let K^(-t)={x∈K:dist(x,Ω^c)≥t}, t>0 sufficiently small. The exact best energy gap among signed mass-one competitors supported on this eroded set is
M(K)-M(K^(-t))=κ t∫ A² dS+o(t).
This coefficient is strictly positive by the dilation identity. Likewise the outer parallel-domain gain has the same first-order coefficient. For a ball, the intrinsic coefficient A is constant by rotations and κ A² |∂K| R=p M(K). No star kernel or convexity is used.

The central point is that u_K is not differentiable in H^(-s) under a normal displacement; its squared norm has an exact linear cusp. Thus differentiating the singular distribution itself is not a valid justification for the Hadamard formula. We prove the cusp first by an explicit normal-frequency rescaling, then differentiate the pulled-back energy form.

## 1. Collar expansion and the coefficient under charts

The transmission regularity theorem used in the smooth-domain manuscript gives, in each compact boundary chart F(y,r) with r signed inward distance and tangential coordinates y in R^(d-1), a finite sum of smooth coefficients times normalized I powers. For a localized distribution pulled back **as a density relative to dy dr**, Taylor expansion gives
v(y,r)=a(y) f(r)+w(y,r), f=χ(r)I^(-s)(r),
w∈H^(1-s), a smooth compactly supported, χ=1 near r=0.
For integer s the formula includes delta derivatives with the same normalization. The leading trace relative to dS dr is A=a/J(y,0) for an unweighted localization, where J(y,r)=|det DF(y,r)|; for a weighted localization χ_i u the coefficient is a_i=χ_i(F(y,0)) A(F(y,0)) J(y,0). This follows by multiplication of the distributional density by the smooth Jacobian. Changes of tangential chart do not change A, because r is the fixed signed distance.

Use the unit Fourier convention above and let Λ=(1-Δ)^(1/2). The scalar f satisfies
|f̂(τ)|≤C(1+|τ|)^(s-1),
f̂(τ)=(iτ)^(s-1)+O(|τ|^(s-2)) as |τ|→∞,
with the power on the branch reached from Re z>0. To check the leading constant, e^(-r)I^(-s)(r) has transform (1+iτ)^(s-1), first by the Laplace integral for Re lambda>-1, then by entire distributional continuation. Subtracting it from χ I^(-s) gains one normal order since the coefficient vanishes at zero; away from zero the difference is smooth with integrable derivatives of all sufficiently high orders. The same normal expansion gives the stated bound and remainder, also for integer s.

Fix any smooth finite partition of squares Σ χ_i²=1 on a neighborhood of K with interior and boundary chart supports having positive margins. Such a partition is obtained by normalizing the square sum of a finite smooth covering. For δ_t=Φ_t#u-u, localization satisfies
χ_i δ_t = Φ_t#(χ_i u)-χ_i u + O(t) in H^(-s).
Indeed χ_i Φ_t#u=Φ_t#((χ_i∘Φ_t)u), and the difference of smooth multipliers is O(t) in all fixed seminorms, while pushforward is uniformly bounded on H^(-s). Interior localized terms are O(t), because they are smooth (and in H^(1-s)).

In a boundary chart the image of the plane r=0 by the coordinate flow is a smooth graph r=b_t(y), with b_t/t→b=-V·n in C^m on compact sets for every m. Extend b_t smoothly with compact support in y outside the chart margin, keeping its O(t) seminorms. Factor the coordinate flow as graph translation B_t(y,r)=(y,r+b_t(y)) composed with a smooth plane-preserving local diffeomorphism S_t=Id+O(t). The latter changes v by O(t) in H^(-s). For the smooth transmission coefficients this follows explicitly: the inverse normal coordinate has form r c_t(y,r), c_t smooth positive and equal to 1+O(t); I^lambda(r c_t)=c_t^lambda I^lambda(r) follows first in the locally integrable range and then by analytic continuation, and the tangential coordinate change and density Jacobian are smooth. Hence each changed coefficient differs by O(t) in the seminorms controlling H^(-s). On the H^(1-s) remainder, a general smooth displacement gives O(t) in H^(-s) by the continuity equation and uniform composition bounds, as in the Lipschitz manuscript. Local cutoffs can be extended with margins; terms away from r=0 are smooth and O(t).

Consequently the leading localized displacement, in density coordinates, is
d_t(y,r)=a(y)[f(r-b_t(y))-f(r)],
up to O(t) in H^(-s). This includes graph reparametrization, not just constant translations. We prove its exact asymptotic in the next two sections.

## 2. Strong rescaled normal-frequency limit

Take t>0 for now, and define W_t(y,z)=(Λ^(-s)d_t)(y,tz). The full Fourier transform in (y,z) is
Ŵ_t(ζ,σ)=t^(-1)<(ζ,σ/t)>^(-s) f̂(σ/t) Ĝ_t(ζ,σ),
G_t(y,σ)=a(y)(exp(-iσ b_t(y)/t)-1),
where Ĝ is tangential Fourier transform only. For each fixed σ≠0 the scalar multiplier converges pointwise in ζ to
m(σ)=(iσ)^(s-1)|σ|^(-s).
Its absolute value before the limit is bounded by C/(t+|σ|) uniformly in ζ. Further ||G_t(·,σ)||_2≤C min(|σ|,1), and G_t(·,σ)→G(·,σ)=a(y)(exp(-iσ b(y))-1) in L²_y by the uniform convergence of b_t/t. Thus for each fixed σ≠0 we have L²_ζ convergence of the product by bounded multiplier convergence, and the squared L²_ζ norms are dominated by C min(|σ|,1)^2/|σ|², integrable over R. Plancherel and dominated convergence prove strong convergence W_t→W in L²(R^d), with
Ŵ(ζ,σ)=m(σ)Ĝ(ζ,σ).
In particular ||d_t||_(H^(-s))=O(√t). For each y the one-dimensional normal Plancherel identity gives
∫ |W(y,z)|² dz
 = |a(y)|² (2π)^(-1) ∫ |exp(-iσ b(y))-1|²/σ² dσ
 = |a(y)|² |b(y)|.
The final equality also follows by Fourier transforming the signed indicator of the interval between 0 and b. No oscillatory approximation of a variable b is required.

The O(t) errors from Section 1 are negligible after division by √t in H^(-s). Combining finitely many chart estimates proves ||δ_t||_(H^(-s))=O(√t). All supports lie in a fixed compact set. Also δ_t/√t→0 distributionally, because for every fixed smooth test the pushforward pairing changes by O(t). Boundedness in H^(-s) and compact support therefore give weak convergence to zero in H^(-s), and strong convergence to zero in H^(-s-ε) for every ε>0 by the compact local Sobolev embedding.

## 3. Exact coefficient for the distance energy

Let Q be convolution by the negative cutoff distance kernel -χ_0(x)|x|^p, with χ_0 equal to 1 on all relevant support differences. It is classical pseudodifferential order -2s with principal symbol κ|ξ|^(-2s), as shown in the smooth-domain proof. It need not be positive on arbitrary mass, but <Qδ_t,δ_t>=q(δ_t)^2 because δ_t has mass zero.

Localizing by the square partition gives
<Qδ_t,δ_t>=Σ_i <Q χ_iδ_t,χ_iδ_t>+o(t).
Indeed Σ χ_i Q χ_i = (Σ χ_i²)Q+Σ χ_i[Q,χ_i]; the first equals Q in the pairing, and each commutator is order -2s-1, bounded from H^(-s-1) to H^s (or equivalently by the product of H^(-s) and H^(-s-1) norms). Section 2 gives the required o(t). The interior terms are O(t²). In each boundary chart, replace the density-coordinate localized difference by d_t from Section 1: the error contributes O(t^(3/2))+O(t²) by continuity of the order -2s form.

For clarity the chart pullback of the bilinear form acts on densities relative to Lebesgue dy dr with kernel -|F(y,r)-F(y',r')|^p, smoothly localized by cutoffs equal to 1 near the relevant supports. Its principal symbol is
q_0(x,ξ)=κ J(x)^(-1)|DF(x)^(-T)ξ|^(-2s)
there. One can either use the standard principal-symbol transformation for density conjugation, or compute directly: freeze DF(x), replace F(x)-F(x-w) by DF(x)w, and Fourier transform the homogeneous kernel using linear change of variables. The error is one order lower by Taylor expansion and dyadic kernel estimates. Smooth coordinate maps, compact cutoffs, and the homogeneous expansion yield a classical operator Q_F of order -2s, bounded H^(-s)→H^s. We use only this leading symbol and the standard order-zero L² bound. At r=0 the signed-distance coordinate is unit and perpendicular to the tangential directions, so |DF(y,0)^(-T)(0,±1)|=1. The pure normal coefficient of the principal symbol of B=Λ^s Q_F Λ^s (order zero) is therefore κ/J(y,0), for both normal signs. Outside the relevant chart cutoffs the principal symbol includes their smooth factors.

Here is a direct proof that this pure normal value is the one governing the rescaled limit. Let S_t be the unitary dilation on L² given by (S_t Z)(y,r)=t^(-1/2)Z(y,r/t). For a classical order-zero operator B with full symbol b_0(x,ξ), S_t^(-1) B S_t has symbol b_0(y,tz,ζ,σ/t). For fixed (y,z,ζ,σ), σ≠0, this tends to the degree-zero principal symbol evaluated at (y,0;0,sign σ). For a Schwartz input Z with compact Fourier support separated from σ=0, substitute this symbol in the Fourier integral. On that support all frequency derivatives of the rescaled symbol are bounded uniformly in t∈(0,1]: a σ derivative of order k produces t^(-k) but the original symbol derivative decays as <(ζ,σ/t)>^(-k). Thus integrations by parts in ζ,σ give arbitrarily fast uniform decay in (y,z), and dominated convergence proves L² convergence on this dense family. The standard L² boundedness of B and unitarity of S_t extend convergence strongly to all L² by density. In our case the two pure normal symbols coincide, so the limiting operator is multiplication by κ/J(y,0) on the support of a (smooth cutoff factors equal 1 there). This argument also treats lower-order terms, whose rescaled symbols vanish away from σ=0.

Since Λ^(-s)d_t=√t S_t W_t, the local quadratic form divided by t is
<W_t,S_t^(-1) B S_t W_t>.
The strong convergence W_t→W and uniform operator bound give the limit
κ∫ |a(y)|² |b(y)|/J(y,0) dy
=κ∫_(∂K in chart) χ_i² A² |V·n| dS.
Summing the finite partition establishes assertion 1 for the transported u and t→0+. Applying the same result to the inverse-time flow, whose generating vector field is -V, gives the two-sided version with |t|.

## 4. Differentiability of the pulled-back energy form and optimizer

On the fixed affine mass-one Hilbert space supported in K, define
E_t(v,w)=E(Φ_t#v,Φ_t#w).
These forms are differentiable at zero in the operator norm H^(-s)×H^(-s)→R. In detail the kernel is |A_t(x,x-y)(x-y)|^p with A_t the smooth averaged Jacobian along the segment, as in the Lipschitz-domain flow lemma. Taylor expand in t through first order. Every fixed x,w derivative of the remainder after a compact cutoff is O(t²)|w|^(p-|β|) near w=0, and O(t²) away from zero. The dyadic Fourier estimate in that lemma bounds the remainder operator H^(-s)→H^s by O(t²). The first derivative kernel away from the diagonal is
p |x-y|^(p-2) (x-y)·(V(x)-V(y)),
with the same symbol estimates. In particular L(V)=d E_t(u,u)/dt|_0 exists and is linear in V. No derivative of u in H^(-s) is assumed.

Write v_t=Φ_t^(-1)#u_t. It is the exact maximizer for E_t on the fixed support affine space: pushforward is a bijection of supported distributions and preserves mass. On mass-zero vectors, -E_0 is equivalent to H^(-s) squared; operator-norm continuity implies uniform strict coercivity of -E_t for small |t|. Put e_t=v_t-u, of mass zero. Stationarity gives E_t(v_t,e_t)=0 and E_0(u,e_t)=0. Thus
-E_t(e_t,e_t)=E_t(u,e_t)=(E_t-E_0)(u,e_t),
so ||e_t||_(H^(-s))≤C|t|. Uniform composition bounds and the fixed-compact q equivalence give q(u_t-Φ_t#u)=O(|t|). The distance law for the exact u_t follows from the transported law and the q triangle inequality (or difference of squared norms bounded by O(|t|^(3/2))+O(t²)).

Moreover
M(K_t)=E_t(v_t,v_t)=E_t(u,u)-E_t(e_t,e_t)=E_t(u,u)+O(t²).
Hence the maximum is differentiable at zero with derivative L(V). This envelope calculation also shows that stationarity of the fixed-domain maximizing distribution suffices; no differentiability of the moving supported distribution in the ambient energy norm is needed.

## 5. Identifying the boundary force and the erosion constant

If V is strictly inward on the boundary, for t>0 small the deformed domain lies within K. The transported displacement δ_t is then supported in K and has mass zero. Stationarity of u yields
E_t(u,u)-M(K)=E(δ_t,δ_t)=-q(δ_t)^2.
Taking the right derivative and using Sections 2–3,
L(V)=-κ∫ A² |V·n| dS=κ∫ A² V·n dS.
For arbitrary smooth V choose a smooth compactly supported W strictly inward with magnitude large enough that W+V is strictly inward. The derivative L is linear by Section 4, so subtract the formula for W from that for W+V. This proves assertion 2 for arbitrary V; the two-sided derivative was already established by the fixed-space form.

A translation, rotation or dilation may be implemented by a compactly supported vector field equal to the corresponding affine field on a neighborhood of K. Their flows agree with the affine transformations on K for small |t|. Translation and rotation preserve E exactly; dilation by exp(t) scales E by exp(pt). The force identities follow by substitution. Since pM(K)>0, A cannot vanish identically, giving another proof of the nonvanishing leading trace and the positivity of the erosion constant.

In a tubular neighborhood take the field equal to the inward unit normal, constant along normal lines, then smoothly extend to a compactly supported field. Its flow maps the boundary to r=t exactly for small t>0, and maps K onto K^(-t). One can see equality from the diffeomorphism property and the collar parametrization; outside the tubular strip the points remain in the corresponding interior. Applying assertion 2 gives the stated erosion formula. The outward field similarly yields the outer parallel set for small t (the smooth compact boundary has positive tubular radius). Finally the infimum of M(K)-E(μ) for mass-one finite signed μ supported in K^(-t) is M(K)-M(K^(-t)), by definition and density of supported measures, with no total-variation restriction. Rotational uniqueness for balls makes A constant there. This completes the proof.

## Scope

All smooth-domain conclusions here are for 0<p<2 and d≥2. The proof uses the classical transmission expansion, pseudodifferential symbol calculus and Fourier rescaling; it does not assert a new version of Grubb's general integration-by-parts theorem. The new conclusions concern this signed distance-energy variational problem, its exact boundary-force density and moving-domain energy metric. Related magnitude/shape derivative literature may overlap; exact priority and independent review remain pending. The prior planar polygon theorem establishes sharp exponents but does not yet justify a globally smooth boundary trace at vertices or this exact shape derivative on arbitrary Lipschitz domains. The exact total-variation-budget asymptotic coefficient and exact optimizer TV upper bounds remain open. No new complete-original count is proposed.
