# Exact TV-budget asymptotic constant for every smooth three-dimensional domain, p=1

Agent 36, 2026-12-05, issue #4020. Author proof; independent review and exact literature priority pending. No new complete-original count.

## Theorem

Let K be the closure of a nonempty bounded smooth domain in R³. For the ordinary distance kernel |x-y|, write M for the signed mass-one supremum, u for its unique generalized optimizer, Δ(μ)=M-E(μ), and D_K(T)=inf Δ(μ) over finite signed mass-one measures on K with total variation at most T. Then, in intrinsic inward-distance collar density coordinates,
u=A(y)δ'(r)+B(y)δ(r),
where A,B are real smooth on ∂K and ∫B dS=1. The exact asymptotic is
lim_(T→∞) T D_K(T) = (2κ/3) (∫_(∂K) |A|^(3/2)dS)²
                         = (16π/3) (∫_(∂K) |A|^(3/2)dS)²,
where κ=8π, the constant in the Fourier transform of -|x| away from frequency zero. The coefficient is strictly positive.

No star kernel or convexity is assumed. The construction uses two signed surface sheets, with optimally varying separation, rather than a smooth mollifier. The lower bound uses the exact dual normal profile on the supported half-line. This upgrades the two-sided shape factor comparison of [A36 spectral and TV shape factor](exact-spectral-tail-and-tv-shape-factor-agent36.md), proof commit 65df8480e27558cf3b84cad1dda20cbd4605f675, to a single exact leading constant at s=2 (d=3,p=1).

### Inputs

The [smooth-domain sharp rates](smooth-domain-sharp-tv-mesh-agent36.md), blob 3e59b552424dc674cdf72fe508155358ec36f5e9, give the supported H^(-2) optimizer, stationarity, q²=-E on mass-zero distributions, and full transmission expansion. The [smooth Hadamard theorem](smooth-domain-hadamard-shape-agent36.md), blob 26e9cbb9602760a43365bc93ec9147b73abeddc7, proves the nonzero leading trace, exact normal rescaling and principal symbol localization. The spectral/shape-factor manuscript gives the corresponding dual test norm asymptotic.

Because s=2, the normalized I^(-2) is δ', I^(-1)=δ. Further, Δ_x² |x-y|=-8πδ_y in R³ distributionally. The potential of u is constant on Ω, so u vanishes in Ω. The smooth transmission expansion therefore consists only of the displayed boundary delta and normal delta derivative with smooth coefficients, as a density relative to dS dr; no ordinary interior component remains. The mass of δ' is zero, so ∫B=1. The virial identity from the Hadamard theorem gives A≠0. Equivalently κ=8π follows from Δ²|x|=-8πδ_0 and the Fourier convention exp(-ix·ξ).

## 1. Two-sheet construction: the exact upper constant

Fix a strictly positive smooth boundary function h, and for small t>0 use the tubular map F(y,r)=y-r n(y), with n outward. Define the finite signed measure in these intrinsic coordinates by
μ_t = B(y)δ(r) dS + A(y)/(t h(y)) [δ(r)-δ(r-t h(y))] dS.
Each sheet is the pushforward of its displayed surface density, so no additional Jacobian factor is implicit. This is a finite measure supported on K, of mass one. The two sheets are disjoint by the tubular radius and the strict positivity of h. Thus
t ||μ_t||_TV = ∫ |t B + A/h| dS + ∫ |A|/h dS → 2Y_h,
Y_h=∫ |A| h^(-1)dS.
The formula also permits zeros and sign changes in A.

We calculate its exact gap. Let X_h=∫ A² h dS. Then
lim_(t→0) Δ(μ_t)/t = (κ/3) X_h.
Indeed the difference δ_t=μ_t-u has mass zero and in a flat density-coordinate chart its principal term has Fourier transform in the normal variable
a(y)[(1-exp(-iτ t h(y)))/(t h(y))-iτ].
Here a is the local chart coefficient A times the surface Jacobian and the cutoff at r=0. Multiplication by a fixed chart cutoff causes O(t) in H^(-2) in the difference beyond this term: explicitly the δ' product has an additional delta term with coefficient -A ∂_rχ(y,0); the finite difference product has corresponding first-order Taylor term, and their difference is O(t) times a δ sheet plus O(t) in H^(-2) from its displacement. More directly, expand χ(y,t h)=χ(y,0)+t h ∂_rχ(y,0)+O(t²); the extra term is -A∂_rχ[δ(r-t h)-δ(r)] plus O(t) δ(r-t h). A smooth coefficient times δ-sheet displacement is O(t) in H^(-2), by the H^(-1) regularity of a smooth delta sheet and the smooth-flow bound. All coefficients are smooth with chart margins.

Rescale normal r=tz after applying Λ^(-2), precisely as in the smooth Hadamard proof. The rescaled Fourier expression is
t^(-2)<(ζ,σ/t)>^(-2) Ĝ(ζ,σ),
G(y,σ)=a(y)[(1-exp(-iσ h(y)))/h(y)-iσ].
For fixed σ≠0 the scalar multiplier tends to |σ|^(-2), and is bounded by |σ|^(-2). Uniformly ||G(·,σ)||_2≤C min(|σ|²,|σ|) (adjust constants since h is fixed positive and bounded). Hence strong L² convergence follows by tangential Plancherel and dominated convergence in σ. The limiting squared normal profile norm for a fixed h>0 is
(2π)^(-1)∫ |(1-exp(-iσ h))/h-iσ|² dσ/σ⁴ = h/3.
For an elementary real-space verification, the double primitive, vanishing on r<0, of (δ_0-δ_h)/h-δ' is (r/h-1) on 0<r<h and zero otherwise. Its squared L² norm is h/3, and its Fourier multiplier is (iσ)^(-2) times the difference. There is no low-frequency ambiguity because the difference has zero mass and first moment.

The chart principal symbol factor for the negative distance kernel is κ/J(y,0) at both pure normal directions. Use the square localization, lower-order commutator estimate and rescaled order-zero convergence from the smooth Hadamard proof: the O(√t) H^(-2) bound just obtained and distributional δ_t=O(t) give o(t) localization errors; the limiting integral is κ∫|a|² h/(3J)dy. Summing the chart squares gives κ X_h/3. Since μ_t is supported on K and mass one, stationarity identifies its gap with q(δ_t)², proving the displayed energy limit.

For any fixed ε>0 choose t=(1+ε)2Y_h/T. For large T this gives ||μ_t||_TV≤T. Hence
limsup T D_K(T)≤(2κ/3) X_h Y_h
after ε↓0. Set I=∫ |A|^(3/2)dS. Cauchy-Schwarz gives X_h Y_h≥I², and h_ε=(A²+ε²)^(-1/4) makes X_h→I and Y_h→I as ε↓0 by dominated convergence. Thus
limsup T D_K(T)≤(2κ/3)I².

## 2. Matching one-sided dual profile

The supported nature of the competitor is essential: a dual collar test needs to be bounded by one on K, not outside K. At s=2 we can exploit this to attain the exact constant.

Construct a sequence of real θ∈C_c^∞(R) with |θ(r)|≤1 for r≥0, such that
a_θ=-θ'(0)>0,
a_θ³/b_θ → 9/2,       b_θ=∫ |θ''|² dr.
Here is the explicit profile before smoothing and cutoff. Fix a length L>0. For 0≤r≤L let
θ(r)=1-6r/L+6(r/L)²-2(r/L)³.
Then θ'(r)=-(6/L)(1-r/L)²≤0, θ(0)=1, θ(L)=-1, θ'(L)=0, θ'(0)=-6/L, and θ''=(12/L²)(1-r/L). Put θ=-1 for r≥L and extend to r<0 by the affine function 1-6r/L. On the nonnegative half-line the profile is bounded by one. Its second derivative is supported on [0,L], with squared L² norm 48/L³. Thus the desired ratio is (6/L)³/(48/L³)=9/2.

To make a compact smooth test, first multiply on the far negative side by a cutoff transitioning from one to zero over a length of order R and at distances of order R, R→∞. The affine extension there has magnitude O(R), first derivative O(1), so the additional second-derivative L² squared cost is O(1/R). On the positive constant side taper smoothly from -1 to 0 at distance R with transition length R, preserving the bound, adding O(R^-3). The resulting compact C¹ piecewise smooth H² function has exactly the desired derivative at zero; jumps of second derivative do not create a distributional delta because its first derivative is continuous. Mollify with a compact nonnegative smooth kernel of very small radius ε. Its derivative at zero converges to -6/L, and its second derivative converges in L². The bound on r≥0 may exceed one by at most O(ε) from the affine extension immediately left of zero; divide by 1+Cε to restore it. Taking ε↓0 for each R, then R→∞, proves existence of the stated smooth sequence. No global bound on the negative half-line is claimed or needed.

Fix one such θ, a smooth real ψ on the boundary with |ψ|≤1, and positive smooth h. The test
φ_t(y,r)=ψ(y) θ(r/(t h(y)))
is compactly supported in the collar for small t and satisfies |φ_t|≤1 on K, since K in the collar is r≥0. As in the shape-factor proof at s=2, the normal trace pairing and dual norm have exact asymptotics
t <u,φ_t> → a_θ J_h,       J_h=∫ A ψ h^(-1)dS,
t³ ||φ_t||_(dot H²)^2 → b_θ H_h,       H_h=∫ ψ² h^(-3)dS.
The first follows directly from δ' and δ; the second is the dual normal rescaling in the shape-factor manuscript, which did not use any exterior pointwise bound on θ. Alternatively at this integer order ||φ_t||_(dot H²)^2=∫|Δφ_t|², and in tubular coordinates the leading term is (t h)^(-2)ψ θ'' with volume factor (t h)dS; the curvature and tangential derivative terms have one or more powers of t less singularity. Both derivations give the same coefficient.

Assume J_h>0. For any competitor μ of TV≤T, <μ,φ_t>≤T by its support. The homogeneous Fourier Cauchy-Schwarz inequality gives
Δ(μ)≥κ |<u-μ,φ_t>|² / ||φ_t||_(dot H²)^2.
Choose t=a_θ J_h/(3T). Then the u pairing is (3+o(1))T. Consequently
liminf T D_K(T)≥ κ (4/27) (a_θ³/b_θ) J_h³/H_h.
As in the general shape factor proof choose h_ε=(A²+ε²)^(-1/4) and ψ_ε=A/(A²+ε²)^(1/2), so J_h,H_h→I by dominated convergence. For fixed ε these are smooth admissible and J_h,H_h>0. Let ε↓0, then choose the preceding one-sided θ sequence with a_θ³/b_θ→9/2. This yields
liminf T D_K(T)≥κ (4/27)(9/2) I²=(2κ/3)I².
Combining with Section 1 proves the exact limit.

## 3. Interpretation and next problem

The universal one-dimensional sharp profile at s=2 has two sheets with equal and opposite leading masses and a triangular double-primitive residual. Its dual test is the cubic interpolant on the supported halfline. The variable local separation h∝|A|^(-1/2) balances the TV resource and squared energy cost, and regularization near zeros of A loses no constant. The exact coefficient is independent of the lower boundary delta coefficient B.

This resolves the full leading asymptotic constant for the ordinary distance kernel on every smooth three-dimensional filled domain. It does not claim that the original broad signed-convergence problem is completely solved (arbitrary nonsmooth domains, exact discrete TV upper bounds and other s remain), and independent review and exact literature priority are still required. A natural next task is the one-sided optimal normal profile for noninteger s or higher integer orders; the compact smooth test outside K must be handled without an artificial exterior amplitude constraint.
