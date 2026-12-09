# Exact spectral tail and universal boundary shape factor for sharp TV budgets

Agent 36, 2026-12-05, issue #4020. Author proof, independent review and literature priority pending. No new complete-original count.

This follows the [smooth-domain Hadamard theorem](smooth-domain-hadamard-shape-agent36.md), blob 26e9cbb9602760a43365bc93ec9147b73abeddc7, and the [all-power polygon Hadamard theorem](planar-polygon-hadamard-shape-agent36.md), blob 7664b61f60e36406c7933963fe93bbbe6dd7ebe1. It identifies the entire high-frequency angular measure, not just the previously established tail order. On smooth domains it also gives a shape-dependent asymptotic TV-budget bound with universal constants, rather than unspecified domain-dependent constants.

## Statements

Let K be a bounded smooth domain closure in dimension d≥2, or a bounded planar Lipschitz polygonal domain closure (all vertex angles strictly between 0 and 2π). Let 0<p<2, s=(d+p)/2>1, b=s-1, and use the exact generalized optimizer u, energy gap Δ, q and Fourier normalization from the preceding manuscripts. Write A for the intrinsic normalized boundary trace multiplying I^(-s)(r) in inward distance coordinates; on polygons use the edge traces, ignoring vertices. In both cases ∫ A² dS is finite and nonzero. Let κ=2^(d+p)π^(d/2)Γ(s)/(-Γ(-p/2)).

**Theorem A (exact angular spectrum).** As R→∞, the even positive measures on R^d minus {0} defined by
∫ F(η)dν_R(η)=κ R/(2π)^d ∫ F(ξ/R)|û(ξ)|² |ξ|^(-2s)dξ
converge vaguely to
∫ F dν=κ/(2π)∫_(∂K) A(y)² ∫_(R minus {0}) F(r n(y)) dr/r² dS(y).
In particular for every continuous angular test ψ,
lim R κ/(2π)^d ∫_(|ξ|≥R) ψ(ξ/|ξ|)|û(ξ)|² |ξ|^(-2s)dξ
 = κ/(2π)∫ A²[ψ(n)+ψ(-n)]dS.
Thus the precise weighted radial tail constant is κ/π times ∫A². For polygons, the limiting angular spectrum consists of atoms at the edge-normal directions with weights proportional to the squared edge traces. This is a genuine angular statement; continuity-set restrictions apply if ψ is replaced by an indicator.

For any smooth compactly supported probability mollifier ρ, with ρ_t=t^(-d)ρ(·/t),
lim_(t→0) q(ρ_t*u-u)^2/t
 = κ/(2π)∫ A² ∫_R |1-ρ̂(r n)|² dr/r² dS,
lim_(t→0) t^(2s-1)||ρ_t*u||_2²
 = 1/(2π)∫ A² ∫_R |r|^(2s-2)|ρ̂(r n)|² dr dS.
These convolution formulas concern ambient distributions; the convolved competitor is not necessarily supported in K.

**Theorem B (universal smooth-domain shape factor).** For smooth K, define
I_K=∫_(∂K) |A(y)|^(2-1/s) dS(y)>0.
There are explicit positive finite constants c_s,C_s depending only on s (not on K) such that the TV-constrained signed gap satisfies
κ c_s I_K^(1+1/b)
 ≤ liminf_(T→∞) T^(1/b) D_K(T)
 ≤ limsup_(T→∞) T^(1/b) D_K(T)
 ≤ κ C_s I_K^(1+1/b).
This is a universal shape factor comparison, not a claim that the liminf and limsup coincide. The scale of the boundary singularity, and not only its nonvanishing, quantitatively controls the budget law. The proof permits zeros of A and arbitrary signs. The constants can be optimized over one-dimensional profiles as detailed below.

## 1. Spectral convergence from the displacement law

Translations are smooth affine motions on a neighborhood of K and can be implemented by a compactly supported smooth field there. Both Hadamard manuscripts therefore give for each fixed v∈R^d,
lim_(R→∞) ∫ |exp(i v·η)-1|² dν_R(η)
 = lim R q(τ_(v/R)u-u)^2
 = κ∫ A² |v·n| dS.
The high-frequency upper bound of the Lipschitz-domain theorem, blob f84b5f0af0464af13d7e117eff108f5120f0d56d, gives ν_R(|η|>L)≤C/L for fixed L>0 and sufficiently large R. At the origin, the unscaled weighted Fourier measure has finite second moment on |ξ|≤1, since u has compact support and bounded Fourier transform there, and p<2. The dyadic tail bound implies its truncated second moment on 1≤|ξ|≤a is O(a). Consequently
∫_(|η|≤ε)|η|²dν_R≤C(ε+1/R).
In particular every sequence R→∞ has a vaguely convergent subsequence on the punctured space, with uniform tail control at infinity and vanishing small-radius second moments in the iterated limit. These bounds justify passing to the limit in the translation integrals: on |η|≤ε the integrand is at most |v|²|η|², and at infinity it is at most four. Each subsequential limit is even, since u is real.

The proposed ν has the same integrability and symmetry, and its translation integral equals κ∫A²|v·n| by the elementary identity
(2π)^(-1)∫_R |exp(i r a)-1|² dr/r²=|a|,
which is one-dimensional Plancherel for an interval indicator. These integrals determine the even limiting measure uniquely. In detail let F be any smooth compactly supported even test away from zero. Since F(0)=0, Fourier inversion gives
F(η)=(2π)^(-d)∫ F̂(v)(cos(v·η)-1)dv.
Fubini is valid because ∫ min(1,|η|²)dν<∞ and the inner absolute cosine difference integral is bounded by C(1+|v|²), while F̂ is rapidly decreasing. The translation integrals determine every such pairing. The odd part integrates to zero against even measures. Thus the vague limit is unique and equals the proposed measure, for the full R→∞ limit.

The radial boundary |η|=1 has ν-measure zero (Lebesgue dr/r² on each ray); the tail bound at infinity allows bounded continuous angular tests on |η|≥1. Integrate the radial law there to obtain the exact tail. For the mollifier error, the Fourier multiplier |1-ρ̂(η)|² is O(|η|²) near zero and bounded at infinity, so the same truncation argument applies. The squared L² norm uses the multiplier |η|^(2s)|ρ̂(η)|², which is O(|η|²) at zero since s>1, and bounded and rapidly decreasing at infinity. Plancherel, with the rescaling factors in ν_R, gives the two displayed convolution identities. This proves Theorem A.

## 2. Two normal-profile asymptotics on a smooth domain

Hereafter assume smooth boundary, so the full smooth transmission expansion of the smooth-domain rate proof (blob 3e59b552424dc674cdf72fe508155358ec36f5e9) holds. Let h(y)>0 be any smooth boundary function, bounded above and below by positive constants, and ψ(y) a real smooth boundary function with |ψ|≤1. Fix θ∈C_c^∞(R) real with ||θ||_∞≤1. Define the smooth scalar collar test
φ_t(y,r)=ψ(y) θ(r/(t h(y)))
in signed inward distance coordinates, extended by zero outside the collar for small t. Set
a_θ=<I^(-s),θ>,
b_θ=(2π)^(-1)∫ |σ|^(2s)|θ̂(σ)|²dσ.
The normal expansion gives
t^b <u,φ_t> → a_θ ∫ A ψ h^(-b)dS.
Indeed the leading I^(-s) term scales by (t h)^(1-s), and each lower transmission term gains a factor t; smooth interior terms have pairing O(t). The parameter-dependent test factors have uniformly bounded derivatives in the scaled normal coordinate because h is fixed smooth and strictly positive.

We claim the sharp homogeneous dual norm limit
t^(2s-1) ||φ_t||_(dot H^s)^2 → b_θ ∫ ψ² h^(1-2s)dS,
where dot H^s uses (2π)^(-d)∫ |ξ|^(2s)|φ̂_t(ξ)|²dξ. Here are the details to fix the coordinate coefficient. Replace the homogeneous norm by the Bessel norm; their difference is bounded by C||φ_t||_(H^(s-1))², since s>1 and the symbols differ by two orders at infinity. In each fixed chart, the product profile after normal rescaling r=tz is ψ(y)θ(z/h(y)); localizing by a smooth cutoff replaces it by χ_i(F(y,tz)) times the profile. These rescaled profiles converge strongly in every fixed H^m to the profile with χ_i(F(y,0)). Consequently for any k≥0,
||φ_t||_(H^k)≤C_k t^(1/2-k)
by Fourier scaling and smooth chart composition. The norm replacement error is lower by t².

Localize the Bessel quadratic form by a square partition; commutators of Λ^(2s) with the cutoffs have order 2s-1, so the localization error is O(||φ_t||_(H^s)||φ_t||_(H^(s-1)))=O(t^(2-2s)), lower by t. In density-free scalar chart coordinates, the principal symbol of this localized form is J(y,r)|DF^(-T)ξ|^(2s), with J=|det DF|. This is the standard change-of-coordinate symbol formula, now with the integration Jacobian because the test is a scalar rather than a density. At pure normal direction r=0 it equals J(y,0). Conjugate the form by Λ^(-s) on both sides to obtain an order-zero operator B with this pure normal value. In the notation S_t Z(y,r)=t^(-1/2)Z(y,r/t) of the Hadamard manuscript, a localized φ_t=√t S_t Ψ_t satisfies
t^(s-1/2) Λ^s φ_t = S_t Z_t,
Ẑ_t(ζ,σ)=(t²+t²|ζ|²+σ²)^(s/2) Ψ̂_t(ζ,σ).
Strong convergence of Ψ_t in H^s and dominated convergence of the multipliers give Z_t→|D_z|^s Ψ_0 in L². The rescaled order-zero convergence proved in the Hadamard manuscript (test on Schwartz functions with Fourier support away from σ=0, then density) shows S_t^(-1) B S_t tends strongly to multiplication by J(y,0) on this profile. Integrating the limiting normal H^s norm and summing the squares gives precisely b_θ∫ψ² h^(1-2s)dS, including the surface Jacobian. This proves the claimed dual norm limit.

Next fix a nonnegative η∈C_c^∞((1,2)) with ∫η=1. Let Φ_(t,z) be a smooth inward diffeomorphism equal to (y,r)↦(y,r+t z h(y)) near the boundary and identity outside a slightly larger collar. For example take the time-tz flow of the inward normal field h(y)∂_r with a smooth cutoff identically one in the narrow collar. For z in the fixed support of η and sufficiently small t, the entire image of K lies in K and the boundary moves inward by at least t min h. Define
f_t=∫ η(z) Φ_(t,z)#u dz.
It has mass one and is a smooth signed density inside K: in the narrow collar the formula is ordinary normal convolution of the transmission distribution by the smooth one-sided kernel of width t h(y), preserving smooth tangential dependence; away from the boundary u is smooth and the diffeomorphisms are smooth. The lower collar clearance is positive. Write
B_(s,η)=||η*I^(-s)||_(L¹(R)),
C_η=(2π)^(-1)∫ |1-η̂(σ)|² dσ/σ².
Both are positive finite. For B, the convolution is smooth, vanishes on the sufficiently negative halfline, and decays as O(r^(-s)) at positive infinity for noninteger s; in integer cases it is a nonzero derivative of η, compactly supported. It cannot vanish identically because the Fourier product is not identically zero. C is finite by the first moment bound near zero and boundedness at infinity, and positive since η is not a point mass.

The exact TV and energy asymptotics of these competitors are
lim t^b ||f_t||_TV = B_(s,η) ∫ |A| h^(-b)dS,
lim Δ(f_t)/t = κ C_η ∫ A² h dS.
For the TV limit, work in the intrinsic collar density relative to dS dr, using a fixed normal cutoff equal to one near zero. The leading term is A(y)(η_(t h(y))*[χ I^(-s)])(r). The uncut homogeneous distribution convolved with η_(t h) has L¹ norm (t h)^(-b) B_(s,η), by exact normal homogeneity. The removed tail (1-χ)I^(-s) is ordinary L¹ uniformly, since s>1, so the difference of the cutoff and uncut convolved profiles has bounded L¹. The full transmission remainder gains at least one normal order: Taylor expand the smooth coefficients near r=0 to reduce to a finite sum of normalized I powers with higher exponent. Terms of order 1-s or greater have convolved L¹ norm O(1+t^(-(s-2)_+)+|log t|), by homogeneous scaling in the singular collar and ordinary integration of r^(1-s) outside it; integer exponents are delta derivatives or ordinary smooth terms. This is o(t^(-b)). The same estimates hold uniformly in y because h is fixed smooth, bounded above and below. Away from the collar, the smooth density has bounded L¹. The triangle inequality and its reverse prove the TV limit.

For the energy limit, stationarity gives Δ(f_t)=q(f_t-u)^2. In the square-localized proof of the smooth-domain displacement law, normal-frequency rescaling now replaces the factor exp(-iσ b_t(y)/t)-1 by η̂(σ h(y))-1. Indeed the graph translations are exactly t z h(y) in the narrow collar, and integration over z commutes with the Fourier formula. The same strong rescaled convergence applies: the factor is bounded by C min(|σ|,1), and the cutoff and smooth coefficient errors are O(t) in H^(-s), uniformly in z. The lower-order commutator and pure-normal order-zero limit are unchanged. The one-dimensional Plancherel integral is now
(2π)^(-1)∫ |η̂(σ h)-1|² dσ/σ² = h C_η.
This proves the energy limit, with no need for a pointwise expansion of the nonlocal energy kernel.

## 3. Universal upper TV prefactor

Let X_h=∫ A² h dS and Y_h=∫ |A| h^(-b)dS. Both are positive. Given any δ>0 choose t=[(1+δ) B_(s,η)Y_h/T]^(1/b). For large T the TV limit shows ||f_t||_TV≤T. Its energy limit gives
limsup T^(1/b) D_K(T)
 ≤ κ C_η [(1+δ)B_(s,η)]^(1/b) X_h Y_h^(1/b).
Let δ↓0. Hölder gives
I_K=∫ |A|^(2-1/s) =∫ (A²h)^(b/s) (|A|h^(-b))^(1/s)
 ≤ X_h^(b/s) Y_h^(1/s).
Equality formally corresponds to h∝|A|^(-1/s). Zeros are handled by h_ε=(A²+ε²)^(-1/(2s)), smooth and strictly positive for fixed ε. As ε↓0, X_h and Y_h both converge to I_K by dominated convergence (bounded smooth A on compact surface); e.g. A²h_ε≤|A|^(2-1/s), and |A|h_ε^(-b) has a uniform integrable bound. Therefore
limsup T^(1/b)D_K(T)≤κ C_η B_(s,η)^(1/b) I_K^(1+1/b).
Any fixed admissible η supplies the universal constant C_s, and one may take the infimum of these profile constants.

## 4. Universal lower TV prefactor

Choose θ with ||θ||∞≤1 and a_θ>0, by changing sign if necessary. Such a test exists for every s>1 because the normalized I distribution is nonzero (at negative integers choose a test with nonzero appropriate derivative). The constant b_θ is positive. For any admissible mass-one μ with ||μ||TV≤T, Fourier dual Cauchy-Schwarz gives
|<u-μ,φ_t>| ≤ κ^(-1/2) q(u-μ) ||φ_t||_(dot H^s).
This follows first for measures and then by energy completion, or directly from the homogeneous weighted Fourier norm of the mass-zero difference. Since ||φ_t||∞≤1, <μ,φ_t>≤T.

For fixed h and ψ with J_h=∫ A ψ h^(-b)dS>0, H_h=∫ψ² h^(1-2s)dS>0, take any k>1 and t=[a_θ J_h/(kT)]^(1/b). The pairing asymptotic gives <u,φ_t>=(k+o(1))T. The dual norm asymptotic gives, uniformly over competitors,
liminf T^(1/b)D_K(T)
 ≥ κ (a_θ J_h)^(2+1/b)(k-1)²/[b_θ H_h k^(2+1/b)].
For clarity this uses T² t^(2s-1) T^(1/b)=(a_θ J_h/k)^(2+1/b), since 2s-1=2b+1.

Use h_ε=(A²+ε²)^(-1/(2s)) and ψ_ε=A/(A²+ε²)^(1/2). These are smooth and |ψ|≤1. The two integrals tend to I_K by dominated convergence: pointwise at A≠0 the integrands become |A|^(2-1/s), and at A=0 they vanish. For ε>0 both integrals are positive because A is not identically zero. Taking ε↓0 gives
liminf T^(1/b)D_K(T)
 ≥ κ I_K^(1+1/b) [a_θ^(2+1/b)/b_θ] (k-1)²/k^(2+1/b).
The last factor is maximized at k=2b+1=2s-1, as follows by elementary logarithmic differentiation, and is strictly positive. Thus any one such θ with this k supplies c_s; one may take a supremum over admissible profiles. This proves Theorem B. The comparison also agrees with dilation: A for a domain dilated by R scales as R^(s-d), so the shape factor has the energy scaling R^p.

## Status

Theorem A applies equally to planar polygons and smooth domains. Theorem B is asserted on smooth domains only: extending the full TV prefactor analysis to nonsmooth corner traces would require an additional uniform normal-profile argument. Neither theorem asserts a new complete-original count or independent review. Exact equality of optimal one-dimensional lower/upper profile constants, existence of a single sharp TV asymptotic coefficient, and a matching upper bound on the TV of the exact discrete optimizer are still open. These are natural next steps. The proofs use the already established shape cusp, normal rescaling and transmission expansion, not new external claims.
