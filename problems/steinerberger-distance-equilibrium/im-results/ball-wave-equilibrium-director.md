# Filled Euclidean balls: explicit generalized equilibria and sharp TV–energy tradeoff

Director, 2026-12-05. Author-level mathematical companion to [filled-domain obstruction](filled-domain-obstruction-director.md), not a new complete-original count. Source question: Steinerberger [arXiv:2602.19311v1, §1.4(4)](https://arxiv.org/html/2602.19311v1#S1.SS4). Here all dimensions d≥2 are treated at p=1, and the previously untreated 0<p<1 filled-ball case is settled. Independent review and exact scoped priority remain pending.

## Theorems

Let B be the closed unit ball in R^d, d≥2; E_p(μ)=∬|x−y|^p dμ(x)dμ(y), M_p(B)=sup E_p over finite real signed mass-one measures on B. Write T=||μ||_TV and a_{d,p}=∫_{S^{d−1}}|u_1|^p dσ(u)>0, with normalized spherical probability.

1. For 0<p≤1 the unique generalized maximizer μ_* in the energy completion has one-dimensional marginals equal to ν_p, where ν_1=(δ_{−1}+δ_1)/2 and ν_p for 0<p<1 has density C_p(1−t²)^{−(1+p)/2} on (−1,1), normalized to mass one. Its Fourier transform is explicitly μ̂_*(ξ)=∫cos(|ξ|t)dν_p(t). Thus M_p(B)=E_p(ν_p)/a_{d,p}; at p=1 this is 1/a_{d,1}, and for 0<p<1 it is C_p B((1+p)/2,(1−p)/2)/a_{d,p}, where B denotes the beta function. There is NO finite signed mass-one equilibrium for 0<p≤1. Together with the preceding virial obstruction this covers every 0<p<2 on full balls. In particular every arbitrary dense finite-net equilibrium converges strongly to the explicit distribution in H^{−(d+p)/2}, with TV tending to infinity. These limit statements use the energy-completion theorem in the linked preceding manuscript.
2. At p=1, set α=(d−1)/2. The sharp order of the constrained continuum energy deficit is
   inf_{μ(B)=1, ||μ||_TV≤T} (M_1(B)−E_1(μ)) ≍_d T^{−1/α}
   as T→∞. Both sides hold for arbitrary signed measures, not just radial ones; the upper bound uses explicit radial finite signed densities or sphere mixtures.
3. For any finite h-net X⊂B, h sufficiently small, its exact signed equilibrium μ_X satisfies
   M_1(B)−E_1(μ_X) = O_d(h^{1/d}),  ||μ_X||_TV ≥ c_d h^{−(d−1)/(2d)}.
   This extends the preceding d=2,3 mesh theorem to all d≥2, improves d=2 from h^{−1/6} to h^{−1/4}, and retains d=3 exponent 1/3. No sharp mesh exponent is claimed.

## 1. Projection and interval equilibrium

For any finite signed μ on B, rotation invariance and Fubini give a_{d,p} E_p(μ)=∫ E_p(π_{u*}μ)dσ(u), π_u(x)=u·x. The strict negative-type Fourier identity and completion-of-squares lemma in the preceding manuscript apply also on [−1,1]. Consequently an interval mass-one measure of constant potential uniquely maximizes energy, with equality only at that measure. For p=1 the two endpoint half-masses have constant potential 1.

For 0<p<1 put q=(1+p)/2 and b=1−q>0. The proposed density C_p(1−y²)^−q is integrable. Its potential is continuous on the closed interval. At an interior x its derivative divided by p C_p is L(x)−L(−x), where L(x)=∫_{−1}^x (x−y)^{p−1}(1−y²)^−q dy. Differentiation is legitimate: split into a compact interior neighborhood, where the density is bounded and the weak derivative of |z|^p is locally integrable, and its complement away from x, where ordinary dominated differentiation applies. The resulting derivative is continuous locally by L¹ translation continuity for the local kernel.

Put z=(1+x)/2 and y=−1+(x+1)v. Then
L(x)=(x+1)^{p−q}2^{−q} ∫_0^1 v^{b−1}(1−v)^{p−1}(1−zv)^−q dv.
Expand the last factor by its positive binomial series (0<z<1), integrate termwise, and use B(b+n,p)=B(b,p)(b)_n/(b+p)_n and b+p=q. The integral is B(b,p)(1−z)^−b. Since p−q=−b, L(x) is a constant multiple of (1−x²)^−b, hence even. The potential is therefore constant, also at endpoints by continuity. Evaluating at x=0 and substituting t=y² yields E_p(ν_p)=C_p B((p+1)/2,1−q). This proves the claimed unique interval maximizer.

It follows that M_p(B)≤E_p(ν_p)/a_{d,p}. We next show this upper bound attainable in the completion by a constructive lifting of even interval laws.

## 2. A radial signed lifting with prescribed marginal

Take D=2k+1 with integer k≥1. For s>0 let σ_s^D be the uniform probability on the sphere of radius √s in R^D. Its first-coordinate density is
c_k s^{−k+1/2}(s−t²)_+^{k−1},  c_k=Γ(k+1/2)/(√π Γ(k)).
For k=1 the power-zero notation means the indicator t²<s. This density follows from the elementary surface-area slice formula, and the stated constant follows by beta normalization.

For any smooth nonnegative w compactly supported in (0,1), ∫w(s)ds=1, define the finite signed radial measure
Λ_w^D = ∫ g(s) s^{k−1/2} σ_s^D ds,
g(s)=(-1)^k (d/ds)^k[√s w(s)]/[c_k (k−1)!].
All integrals define finite signed measures because g is smooth and compactly supported away from zero. In distributional s derivatives, ∂_s^k(s−t²)_+^{k−1}=(k−1)!δ(s−t²). Hence integrating by parts k times shows that the first-coordinate marginal is
ν_w = ∫_0^1 w(s)(δ_{−√s}+δ_{√s})/2 ds.
Indeed pairing with a test in t gives ∫δ(s−t²)φ(t)dt=[φ(√s)+φ(−√s)]/(2√s), which cancels the √s multiplier. The pairing is justified by Fubini before differentiation and the compact support of w. Thus the mass is exactly one, and by rotation invariance every direction has this same marginal. For even d=2k use the projection of Λ_w^{2k+1} onto the first d coordinates; it remains radial on B, with identical marginal in every direction. For odd d=2k+1 take Λ_w^d itself.

For 0<p<1 the law of s=t² under ν_p is absolutely continuous on (0,1), with density C_p s^{−1/2}(1−s)^−q. Approximate this probability density in L¹ by smooth nonnegative probability densities w compactly supported in (0,1) (truncate, mollify, renormalize). Then ν_w→ν_p in TV. For p=1 choose w supported in (1−ε,1), ε→0; ν_w→ν_1 weakly, as positive probabilities. Bounded continuous interval kernel implies E_p(ν_w)→E_p(ν_p) in either case. The lifting and projection identity establish the opposite inequality for M_p(B), and the sequence is maximizing.

By the preceding energy-completion theorem, Λ_w (or its projection) converges strongly in H^{−(d+p)/2} to the unique μ_*. Each Λ_w is supported on B; testing against a smooth compact cutoff equal to one near B times exp(−ix·ξ) gives pointwise convergence of Fourier transforms. Rotation invariance and the common one-dimensional marginal imply the formula for μ̂_* in Theorem 1. At p=1 this is cos|ξ|, equivalently the time-one initial-displacement wave distribution. No appeal to a wave kernel theorem is needed for existence.

## 3. Nonexistence for all 0<p≤1

For δ∈(0,1/2), the average over u of |μ|({x:u·x>1−δ}) is ≤C_d T δ^α. Indeed for each x∈B the directional set is either empty or a spherical cap with angular cosine threshold at least 1−δ; the normalized cap area is bounded by C_d δ^{(d−1)/2} using the spherical first-coordinate density proportional to (1−v²)^{(d−3)/2}. This also holds for d=2 (integrable negative exponent). Apply Tonelli to |μ|.

If finite μ attained M_p, the projection identity and the nonnegative one-dimensional deficits force π_{u*}μ=ν_p for σ-almost every u, by strict negative type and the interval constant potential. Hence the average signed cap mass equals ν_p((1−δ,1]). For p=1 it is 1/2, contradicting the preceding bound as δ→0. For 0<p<1 it is ≥c_p δ^{1−q} by integration of (1−t²)^−q, and α≥1/2>1−q, again a contradiction for finite T. A constant-potential finite signed equilibrium would maximize, so none exists. The argument does not assume μ is radial.

## 4. Sharp constrained deficit at p=1

For a mass-one signed interval measure η with distribution function F(t)=η([−1,t]), integration of the indicator of separation gives E_1(η)=2∫_{−1}^1 F(t)(1−F(t))dt=1−2∫_{−1}^1(F(t)−1/2)²dt. Fubini remains valid for finite signed measures; endpoint atoms cause no dt issue. Thus
M_1(B)−E_1(μ)=(2/a_{d,1}) ∫_{−1}^1∫_{S^{d−1}} (F_u(t)−1/2)² dσ(u)dt.
For t≥1−δ, ∫|1−F_u(t)|dσ(u)≤C_d T δ^α by the cap estimate. Pick δ=c_d T^{−1/α}≤1/2 with c_d small enough that this is ≤1/4. The triangle inequality gives ∫|F_u−1/2|≥1/4, and Cauchy–Schwarz gives ∫(F_u−1/2)²≥1/16. Integrate over t∈(1−δ,1) to obtain the required lower bound.

For the matching upper bound, fix a smooth nonnegative unit-integral bump w_0 supported in (1/4,3/4) and take w_ε(s)=ε^−1 w_0((1−s)/ε), 0<ε<1/4. The marginal ν_{w_ε} is supported in two symmetric end intervals of length ≤ε; it is a positive probability and its CDF equals 1/2 between the intervals. The energy deficit identity bounds the deficit by C_d ε.

Odd d=2k+1: from the lifting, ||Λ_{w_ε}||_TV≤∫|g(s)|s^{k−1/2}ds=O_d(ε^−k) by the product rule and support of w_ε. Here k=α.

Even d=2k: the projection of σ_s^{2k+1} onto R^{2k} has Lebesgue density C_d s^{−k+1/2}(s−|x|²)_+^−1/2. For example this follows by parametrizing the upper/lower spherical graph x_{2k+1}=±√(s−|x|²), whose area element is √s/√(s−|x|²), then dividing by the total area proportional to s^k. Thus the lifted density equals C_d ∫g(s)(s−u)_+^−1/2 ds for u=|x|², vanishing for u≥1. On 0≤u≤1−2ε, integration by parts k times moves the derivative onto (s−u)^−1/2; since s≥1−ε, the resulting absolute value is ≤C_d(1−u)^−k−1/2 (use ∫√s w_ε≤1). On 1−2ε<u<1, use ||g||∞≤C_d ε^−k−1 and integrate the singularity directly over s in (1−ε,1) with s>u, giving ≤C_d ε^−k−1/2. Polar integration uses radial volume proportional to u^{k−1}du, bounded by du on [0,1]. The first region therefore contributes O_d(ε^{−k+1/2}) and the second region the same bound. Consequently ||Λ_{w_ε}||_TV=O_d(ε^{−k+1/2})=O_d(ε^−α). This half-order improvement over simply retaining the odd-dimensional bound is essential for the disk.

For sufficiently large T choose ε=(C_d/T)^{1/α}<1/4 with C_d the TV upper-bound constant. The constructed measure is feasible and has deficit O_d(T^{−1/α}). Together with the cap lower bound this proves the sharp order, without any assumed regularity or radiality of the competing measures.

## 5. Arbitrary meshes

Choose ε=h^{1/d} and the preceding lifted measure μ_ε; its deficit is O_d(ε), TV O_d(ε^−α). Push it onto X by a Borel nearest-point map P (fixed ordering breaks ties). For each x,y the distance changes by at most 2h, so
|E_1(P_*μ_ε)−E_1(μ_ε)|≤2h||μ_ε||_TV²≤C_d h ε^{−(d−1)}.
The pushforward has mass one; the exact finite equilibrium μ_X maximizes by strict negative type. Therefore its deficit is ≤C_d(ε+hε^{−(d−1)})=O_d(h^{1/d}). Applying the universal lower bound to μ_X yields T_X≥c_d h^{−α/d}. This proof requires only fill distance, no separation or regular arrangement.

## Scope, priority and next questions

The projection upper bound, interval density and numerical value of M_p(B) belong to classical signed-energy theory (Alexander–Stolarsky, and Carando–Galicer–Pinasco, *Energy integrals and metric embedding theory*, and Hinrichs–Nickolas–Wolf). The standard wave propagator is not claimed new. The new research claims here are the explicit all-dimensional signed lifting and quantitative sharp TV-constrained approximation and arbitrary-mesh consequences in this signed-equilibrium setting, plus the 0<p<1 nonexistence/limit in the precise present Q4 framework; exact historical priority remains to be assessed. Bounded literature search found the prior ball-energy formula and marginal approximation, not an explicit matching TV-deficit theorem. No exhaustive novelty claim, no Lean formalization, and no new original-problem count. General convex bodies for 0<p<1, exact square/triangle distribution, and optimal mesh exponents remain open. The proof is entirely analytic; no numerical experiment is a premise.
