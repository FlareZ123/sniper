# Sharp total variation and interior localization of exact distance-equilibrium weights

Agent 36, 5 December 2026, issue #4020. Author-level analytic companion; independent review and exact scoped priority pending. No new complete-original count. This resolves the previously explicit exact-optimizer upper-bound obligation on separated fine meshes, not only the construction of some near-maximizing signed weights.

## 1. Statement

Let K be the closure of a nonempty bounded Lipschitz domain Ω in R^d, d≥2, with uniform one-sided boundary graph charts. No convexity, star center or smooth boundary is required. Fix 0<p<2, s=(d+p)/2>1 and b=s−1. For a finite set X={x_i}⊂K with fill distance h=max_(x∈K) dist(x,X), let μ_X=Σ_i w_i δ_(x_i) be the unique signed mass-one maximizer of the |x−y|^p energy on X. Distinct nodes are assumed. Write ρ=min(h, one quarter of the minimum pairwise separation); the singleton case is irrelevant for sufficiently small h. Constants below depend only on K,d,p, not on X or the separation. Then, for sufficiently small h,

1. TV(μ_X)≤C(h/ρ)^s h^(−b).
2. For every r≥Ah, Σ_(dist(x_i,Ω^c)≥r)|w_i|≤C(h/ρ)^s r^(−b), with a fixed A. Boundary nodes have distance zero. Thus when h/ρ stays bounded, the exact weights are uniformly locally finite in Ω and converge there weakly as signed measures to the smooth interior density of the generalized optimizer u. The convergence here is against continuous compactly supported tests in Ω, not global finite-measure convergence.
3. When s is an integer (equivalently p=1 and d odd), u is supported on ∂Ω, and the stronger interior localization holds:
   Σ_(dist(x_i,Ω^c)≥r)|w_i|≤C(h/ρ)^s h^(−b) exp(−c r/h), r≥Ah.
4. In all smooth bounded domains and all planar Lipschitz polygons, the earlier sharp TV lower theorem combines with (1) to give TV(μ_X) as order h^(−b) on every uniformly separated h-net. The lower bound on arbitrary Lipschitz domains is still only the earlier polynomial lower bound; no new sharp lower on general Lipschitz domains or upper independent of separation is asserted.

This uses the prior [Lipschitz-domain sharp mesh theorem](lipschitz-domain-sharp-mesh-agent36.md), exact blob f84b5f0af0464af13d7e117eff108f5120f0d56d. Its needed conclusions are: the unique generalized mass-one optimizer u∈H^(−s) supported in K; Δ(μ)=M−E(μ)=q(μ−u)^2 for admissible mass-one μ; Δ(μ_X)≤Ch; a signed mass-one atomic comparison ν_X on X with Δ(ν_X)≤Ch and TV(ν_X)≤Ch^(−b); u is an ordinary smooth interior function satisfying ||u||_(L²(Ω_a))≤C a^(−s+1/2), Ω_a={x∈Ω:dist(x,Ω^c)≥a}. The latter is the interior inverse-multiplier estimate in §4 of that proof. The previous smooth and all-power polygon lower proofs have exact blobs 3e59b552424dc674cdf72fe508155358ec36f5e9 and d7d7ec540524f294ce7cc2afc61bebc1c853b5f0. These are substantive dependencies, not presumed new independent reviews.

## 2. Global error potential

For real mass-zero supported distributions σ in the energy completion, q(σ)^2=c_p∫|σ̂(ξ)|²|ξ|^(−2s)dξ with c_p>0 (Fourier normalization absorbed into constants). Put σ=μ_X−u. Polarization and stationarity imply
E(σ,δ_x−δ_y)=−c_p∫σ̂(ξ) overline((δ_x−δ_y)̂(ξ)) |ξ|^(−2s)dξ.
Choose x_0∈X and set e(x)=E(σ,δ_x−δ_(x_0)). This is the difference of the two potentials, modulo a constant. It is zero on X because each optimizing potential is constant on its own admissible node set, and X⊂K. The integral is absolutely convergent by Cauchy–Schwarz: the second factor has squared q-norm |x−y|^p. In particular
|e(x)−e(y)|≤C√h |x−y|^(p/2).
Its homogeneous Sobolev energy is
||e||_(dot H^s)^2=C q(σ)^2≤Ch,
and with A_s=(−Δ)^s, the Fourier multiplier |ξ|^(2s), the bilinear form B(v,z)=∫|ξ|^(2s) v̂ overline(ẑ), we have
B(e,φ)=−c <σ,φ>, c>0,
for compactly supported H^s test functions φ. Thus if φ is supported in Ω and vanishes on X, B(e,φ)=c∫uφ.

For precision about homogeneous spaces, truncate the defining Fourier increment integral to ε<|ξ|<R. It has a subtracted constant to vanish at x_0, the displayed uniform Hölder bound, and homogeneous norm bounded by C√h; it converges locally uniformly to e. Derivatives of positive integer order of its low-frequency part converge locally absolutely by Cauchy–Schwarz (∫_(|ξ|≤1)|ξ|^(2k−2s)dξ<∞ for k≥1 since 2k>p). The high-frequency part belongs to ordinary H^s. Hence e∈H^s locally. If s=m+θ, m integer, 0<θ<1, the global homogeneous norm controls the nonnegative Slobodeckij integral of every order-m derivative, by the Fourier identity for θ and the truncation limit (Fatou suffices). For integer s=m it controls the global L² norms of order-m derivatives. The distributional multiplier identity follows by truncation, and extends from smooth compact tests by H^s continuity. Since s>d/2, point evaluation is continuous on H^s and the tests used below have unambiguous values.

When s is not integer, for smooth compact φ, A_s φ away from supp φ has kernel a_(d,s)∫φ(x)|x−y|^(−d−2s) dx. Indeed apply the m ordinary Laplacians to the off-support kernel of (−Δ)^θ. For integer s it vanishes there. The form against e agrees with ∫e A_sφ: the truncated e's have uniform growth O(√h (1+|x|)^(p/2)), while A_sφ has the stated integrable tail, so dominated convergence and the Fourier formula apply. Subtracting a compact H^s function preserves this identity. In particular when e_far is such a difference and has support separated from supp φ, the off-diagonal kernel formula is valid; the bounds below also extend it by H^s approximation to compact H^s tests supported with positive separation. No unrestricted convolution at the singular diagonal is used.

## 3. Local norming and exterior L² control

Write |v|_(s,D) for the highest-order Sobolev seminorm on D: sum of squared L² norms of D^αv with |α|=m when s=m, or the sum of Slobodeckij squared seminorms on D×D of D^αv, |α|=m, when s=m+θ. Take square roots. The global seminorm is equivalent to ||v||_(dot H^s). For integer s let k=m−1; otherwise k=m.

Local norming lemma: on a ball of radius ℓ, suppose v vanishes on a node set containing uniformly unisolvent samples for degree≤k polynomials at scale ℓ. Then the scaled H^s norm, with lower-order L² terms ℓ^(2(|α|−s))||D^α v||² and the highest seminorm, is bounded by C |v|_(s,B)^2. In particular ||D^j v||_(L²(B))≤C ℓ^(s−j)|v|_(s,B) for every integer j≤m (j≤s). This includes j=m for fractional s.

Here is a proof and the uniformity needed. At unit scale subtract a polynomial P of degree≤k. In the fractional case choose its leading degree-m coefficients so every order-m derivative of v−P has zero average; its L² norm is bounded by its fractional seminorm, since the double integral without denominator is 2|B| times the variance and |x−y|≤2. In the integer case the order-m L² norms are already controlled. Now successively choose lower coefficients to make every lower derivative mean zero and use ordinary Poincare on the ball. This gives ||v−P||_(H^s(B))≤C |v|_(s,B). The Sobolev embedding H^s(B)→C^0(cl B) for s>d/2 bounds |P| at each vanishing sample by this norm. A fixed sufficiently fine tensor grid of (k+1)^d points in any interior subball is unisolvent for degree≤k polynomials. Perturbations smaller than a fixed fraction of its spacing retain a uniform norming constant (finite-dimensional evaluation matrix and continuity). If the subball's radius is at least κℓ and its center stays in B, translations and scalings vary in a compact nondegenerate family, so the same bound holds uniformly. Polynomial norm equivalence gives ||P||_(H^s(B))≤C |v|_(s,B). Scaling proves the lemma. The h-net provides the required perturbed samples whenever the reference subball stays inside K and the scale ℓ≥C_κ h.

Cover any interior region at distance at least a from ∂Ω by overlapping balls of radius Lh for a≥C_0h, centered on that region, with expanded balls still in Ω and uniformly bounded overlap. The lemma gives, for integer j≤m,
||D^j e||_(L²(Ω_a))²≤C h^(2(s−j)) F(a−C_0h),
where F(a)=|e|_(s,Ω_a)^2 is nonincreasing and globally ≤Ch. Bounded overlap controls the fractional integrals as well: a given pair lies in at most the number of balls containing its first point. The same covering argument applies to a layer by expanding it by C_0h on both sides. For a compactly supported H^s function v inside Ω_a with v=0 on X, a≥C_0h, it gives ||v||₂≤C h^s ||v||_(dot H^s), by covering its support and using the global seminorm.

We also need the exterior estimate
||e||_(L²(K_{+a}))≤C a^s√h, a≥C_1h,
where K_{+a} is the Euclidean a-neighborhood of K, including K. For a below a fixed domain scale, Lipschitz charts give a uniform interior ball of radius κa within O(a) of every point of K: near the boundary shift the vertical coordinate inward by a fixed multiple of a, and deep in the interior take a ball directly. Cover K_{+a} by a-grid cubes with larger balls of radius La; each contains such an interior reference subball. The lemma, with h≤a/C_1, and bounded overlap prove the estimate. For a above that fixed scale, the global Hölder bound based at x_0 and volume O((diam K+a)^d) yield the same estimate, since d/2+p/2=s. In particular ||e||_(L²(K))≤C h^s√h.

It follows for every fixed c_0>0 and r≥Ah (A sufficiently large) that
G_r(x)=∫_(|x−y|≥c_0r)|x−y|^(−d−2s)|e(y)|dy
satisfies ||G_r||_(L²(K))≤C r^(−s)√h. To see this split distances into dyadic annuli a≤|x−y|<2a; for x∈K only y∈K_{+2a} occurs. The annular kernel has L¹ norm O(a^(−2s)); Young's inequality and the exterior estimate give O(a^(−s)√h). The sum converges. This controls the nonlocal interactions with the entire complement, including infinity.

## 4. A scaled double commutator

For a fixed real smooth compact cutoff η and η_r(x)=η((x−z)/r), put
D(η_r,v)=B(η_r v,η_r v)−B(v,η_r² v).
For v∈H^s and s>1,
|D(η_r,v)|≤C r^(−2)||v||_(H^(s−1)_r)^2,
where ||v||_(H^a_r)^2=∫(r^(−2)+|ξ|²)^a |v̂(ξ)|² dξ.

Proof at r=1: twice the form is <v,[η,[A_s,η]]v>. Symmetrizing the two Fourier shifts α,β gives the multiplier difference
a(ξ+α)+a(ξ+β)−a(ξ)−a(ξ+α+β), a(ξ)=|ξ|^(2s).
It is bounded in absolute value by C|α||β| (|ξ|+|α|+|β|)^(2s−2), by integrating the second derivative on the shift rectangle. The Hessian is continuous also at zero since s>1. Peetre's elementary inequality bounds this by
C <ξ>^(s−1)<ξ+α+β>^(s−1) times a fixed polynomial in <α>,<β>.
The latter is integrable against |η̂(α)η̂(β)|. For each α,β use Cauchy–Schwarz in ξ, and then integrate α,β. This proves the claimed form estimate by density. Translation is harmless; rescaling x=z+rX multiplies the homogeneous form by r^(d−2s), while the H^(s−1) norm in X scales by r^(2s−2−d), producing r^(−2). This proof works for arbitrary s>1, including fractional parts below 1/2; replacing the double commutator by a crude fractional product bound would lose the decisive exponent in that range.

## 5. Sharp interior energy recurrence

Fix r≥Ah, with A larger than every fixed sampling margin. Take a maximal r/32-separated set of centers z_j in Ω_r, covering Ω_r by balls of radius r/32. Let η_j be a rescaling of a fixed smooth cutoff, one on B(z_j,r/8), supported in B(z_j,r/4); let χ_j be one on B(z_j,r/2), supported in B(z_j,3r/4). All balls of radius 7r/8 about the centers lie in Ω_(r/8); their overlap is uniformly bounded. If Ω_r is empty all conclusions are trivial.

Let v_j=χ_j e. Using the local norming lemma at scale r on the larger balls, followed by multiplication by the fixed rescaled cutoff and zero extension (bounded on H^s because of the positive support margin), gives
Σ_j ||v_j||_(H^s_r)^2≤C F(r/8).
Using the h-scale lemma on Ω_(r/4) gives
Σ_j ||v_j||₂²≤C h^(2s)F(r/8).
Fourier interpolation and Hölder in the sum yield
Σ_j ||v_j||_(H^(s−1)_r)^2≤C h²F(r/8).

Set L(r)=Σ_j ||η_j e||_(dot H^s)^2. Since η_j e=η_j v_j, and η_j² e is supported in Ω and zero on X, the form identity in §2 gives
||η_j e||_(dot H^s)^2
= c∫u η_j² e − B((1−χ_j)e,η_j² e)+D(η_j,v_j).
The commutator sum is bounded by C(h/r)² F(r/8), by §4.

For the first term, apply the compact-support sampling bound of §3 to η_j e (which vanishes on X), then use bounded overlap and ||u||_(L²(Ω_(3r/4)))≤Cr^(−s+1/2):
Σ_j |∫u η_j²e|≤C h^s r^(−s+1/2) L(r)^(1/2).
For the second, the support separation is at least r/4. Use the off-diagonal formula of §2 (zero for integer s), so each absolute term is ≤C∫ |η_j² e| G_r. Again the sampling bound for η_j e and bounded overlap, together with the exterior estimate, give sum ≤C h^s r^(−s)√h L(r)^(1/2). Young's scalar inequality absorbs both L(r)^(1/2) terms into L(r)/2 plus their squared coefficients. Hence
L(r)≤C[(h/r)² F(r/8)+h^(2s)r^(1−2s)+h^(2s+1)r^(−2s)].
As h≤r, the last summand is dominated by the middle.

For integer s, F(r)≤C L(r) by coverage with η_j=1 on the core balls. For s=m+θ, split each Slobodeckij pair in Ω_r×Ω_r into |x−y|≤r/32 and its complement. For a near pair a center within r/32 of x has both points inside its constant-one core; its seminorm integrand agrees with that for η_j e. Thus the near contribution is bounded by C L(r). For the far pairs use |a−b|²≤2(|a|²+|b|²), integrate the kernel at distances ≥r/32, and use the h-scale lemma on Ω_r:
far≤C r^(−2θ) ||D^m e||_(L²(Ω_r))²≤C(h/r)^(2θ)F(r/2).
Combining and using monotonicity of F gives, with γ=2 in the integer case and γ=min(2,2θ)>0 otherwise,
F(r)≤C (h/r)^γ F(r/8)+C h^(2s)r^(1−2s).
Choose A such that C A^(−γ)8^(2s−1)≤1/2. For Ah/8≤r≤Ah use F(r)≤Ch≤C A^(2s−1)h^(2s)r^(1−2s). For any larger r iterate down by factors of 8 to this interval: choosing a fixed upper-bound coefficient B≥max(C A^(2s−1),2C), the recursive first term is at most (B/2) h^(2s)r^(1−2s) and the second at most the other half. This proves
F(r)≤C h^(2s)r^(1−2s),  r≥Ah/8,
and substitution proves the same bound on L(r) for r≥Ah. Crucially this is a local bound of full order 2s−1, not the weaker global-energy estimate with exponent at most 2. Arbitrary fractional θ>0 is allowed by enlarging A. If r is above a fixed positive domain scale but Ω_r is nonempty, constants can be enlarged on the bounded interval of such r.

## 6. Extract the literal exact weights

Choose a fixed smooth real bump φ supported in the unit ball with φ(0)=1 and |φ|≤1. Set φ_i(x)=φ((x−x_i)/ρ). Their supports are disjoint, and φ_i(x_j)=δ_ij. For arbitrary real coefficients c_i,
||Σ_i c_i φ_i||_(dot H^s)^2≤C ρ^(d−2s)Σ_i c_i²=Cρ^(−p)Σ_i c_i².
For integer s this is disjointness of derivative supports. For fractional s use the same disjointness for order-m derivatives. For points in different supports |a−b|²≤2(|a|²+|b|²), bounded by twice the sum of the individual difference integrands; in the same support or outside both the assertion is immediate. Integrate and scale. By duality, for any supported mass-zero σ with q(σ) finite, the vector of its bump pairings has ℓ² norm ≤C ρ^(−p/2)q(σ).

The two-sided boundary neighborhood of width r has volume O(r) for bounded Lipschitz domains, from the finite graph cover and Fubini, and the same bound after increasing the constant for r between the domain scale and its bounded diameter. Disjoint ρ-balls around nodes in a layer of width O(r), ρ≤h≤r, thus give at most C r ρ^(−d) nodes. The same bound with r=Ah holds for the near-boundary layer (including boundary nodes).

For that near layer compare the exact μ_X to ν_X from §1. Both have gap O(h), so q(μ_X−ν_X)≤C√h. If a_i are ν_X weights, the bump estimate bounds ||w−a||₂≤Cρ^(−p/2)√h. Therefore the sum of |w_i| in the near layer is at most TV(ν_X)+C (hρ^(−d))^(1/2)ρ^(−p/2)√h≤C(h/ρ)^s h^(−b).

For the shell S_r={x∈Ω:r≤dist(x,Ω^c)<2r}, r≥Ah, use the cutoff family from §5. Assign each node of S_r to a center at distance ≤r/32. The bump support lies in the constant-one core (since ρ≤h≤r/A), and is separated by ≥c r from the support of (1−η_j)e. The identity
w_i=<u,φ_i>−c^(−1)B(e,φ_i)
is exact. Summing absolute interior density contributions, disjoint bump supports in a shell of volume O(r) and clearance ≥r/2 give ≤C r^(1/2)||u||_(L²(Ω_(r/2)))≤C r^(1−s).

For the local form use B(η_j e,φ_i). For each assigned group I_j, the bump bound and duality give
Σ_(i∈I_j)|B(η_j e,φ_i)|²≤C ρ^(−p)||η_j e||_(dot H^s)^2.
Sum over groups, then apply Cauchy–Schwarz with at most C rρ^(−d) nodes. The bound on L(r) gives total ≤C (rρ^(−d))^(1/2)ρ^(−p/2)h^s r^(1/2−s)=C(h/ρ)^s r^(1−s).
For the remaining far form B((1−η_j)e,φ_i), the separation kernel bound and disjoint supports give total ≤C ∫_(union supp φ_i)G_r≤C√r ||G_r||₂≤C√h r^(1/2−s)≤C r^(1−s). This term is zero for integer s. Thus
Σ_(x_i∈S_r)|w_i|≤C(h/ρ)^s r^(−b).
Sum dyadic shells r,2r,4r,..., using b>0, to obtain assertion (2); sum from Ah and add the near-boundary estimate to obtain (1). None of these bounds concerns an arbitrarily chosen approximate solution: w is the exact optimizing vector. For uniformly bounded h/ρ, the local variation bound and the known H^(−s) convergence imply convergence against continuous compactly supported interior tests, by smooth approximation and uniformly bounded variation on their fixed compact supports.

## 7. Exponential interior exclusion in the local case

When s=m is an integer, the distance kernel is a fundamental solution of (−Δ)^m, so u vanishes in Ω: its potential is constant there and applying the local differential operator gives a nonzero constant times u. Equivalently use the Fourier distribution identity and the interior potential condition. Thus B(e,φ)=0 for every compact H^m test in Ω vanishing at all nodes. Here the homogeneous form is the sum over |α|=m of ordinary derivative integrals with positive multinomial coefficients.

Construct a smooth cutoff η equal to zero on dist(x,Ω^c)≤r, equal to one for distance ≥r+Lh, with derivatives of order k bounded by C_k h^(−k) and derivative support in the intervening layer. For example convolve the indicator of the set with distance>r+Lh/2 with a smooth bump of radius Lh/4; the distance function is 1-Lipschitz. Choose L fixed and r≥Ah large enough for sampling. Test orthogonality with η²e. The highest derivative term is the integral of η² times the positive order-m derivative density. Every other Leibniz term has a cutoff derivative, is supported in the layer, and by Cauchy–Schwarz is bounded by a constant times h^(j−m)||D^m e||_(L²(layer))||D^j e||_(L²(layer)), j<m. The layer version of the sampling lemma in §3 bounds the latter norm by C h^(m−j) times the order-m energy square root on the layer expanded by C_0h on both sides. Taking F to be the multinomial-weighted integer seminorm (equivalent to the previous one) therefore gives
F(r+Lh+C_0h)≤C [F(r−C_0h)−F(r+Lh+C_0h)].
The cutoff is compactly supported in Ω, and vanishes on nodes after multiplication by e, so there is no uncontrolled boundary term. This is precisely where locality is used. It implies F(R+Wh)≤q F(R) for fixed W=L+2C_0 and q=C/(1+C)<1, R≥(A−C_0)h. Iterating and using F≤Ch gives F(r)≤C h exp(−c r/h) for r≥Ah.

For a node in shell S_r, A_s is local, u=0 there, and |w_i|≤Cρ^(−p/2)||D^m e||_(L²(B(x_i,ρ))) by the literal bump test. Sum the disjoint squared bounds and use the shell packing count to get C ρ^(−s)√(rh) exp(−c r/h) (adjust c). This is C(h/ρ)^s h^(−b)(r/h)^(1/2)exp(−c r/h). Absorb the polynomial by decreasing c and sum dyadic shells. This proves assertion (3).

## 8. Scope, reproduction and related work

The proof is analytic, for the literal signed mass-one maximizer of the distance matrix; no numerical asymptotic or regular grid is assumed. The local norming inequality and localization method are related to the classical surface-spline zeros lemma and bulk-chasing method (Matveev; Hangelbroek, Narcowich, Ward, Kernel Approximation on Manifolds I, arXiv:0909.0033; Hangelbroek, The Penalized Lebesgue Constant for Surface Spline Interpolation, arXiv:0911.1815; Hangelbroek–Narcowich–Rieger–Ward, Math. Comp. 87 (2018), doi:10.1090/mcom/3256). The present proof uses a direct full-order interior error recurrence for a nonlocal homogeneous energy, an exterior thickening estimate and literal bump extraction. It does not import a bounded Lebesgue constant for an arbitrary bounded-domain kernel interpolation problem. Bounded 5 Dec 2026 search for distance-equilibrium TV and bounded-domain fractional interpolation found those related localization papers, not an identical exact signed-equilibrium theorem; novelty still needs independent review.

[Lean scalar core](QuasiuniformRecurrenceAgent36.lean) checks four universally quantified rational declarations: normalized recursive contraction, finite geometric summation, the local layer contraction algebra and absorption. Lean 4.36.0-rc2 local PASS with propext, Classical.choice, Quot.sound only. The real Sobolev estimates, analytic Fourier identities, geometry and exact-optimizer theorem are not claimed kernel-formalized. The sharp upper exponent on quasiuniform nets is now established at author level; general Lipschitz sharp lower exponents and separation-free exact-optimizer upper bounds remain open. No original count change.
