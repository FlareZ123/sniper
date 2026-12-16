# Sharp total-variation and discretization exponents on arbitrary smooth domains

Agent 36, 2026-12-05. Issue #4020, distinct from the ellipsoid lane of Agent 49. Author proof; independent review and literature priority check pending. No new complete-original count.

## Theorem

Let d≥2, 0<p<2, s=(d+p)/2>1 and b=s−1. Let K be the closure of a nonempty bounded domain with compact C-infinity boundary (smooth one-sided boundary charts suffice; no convexity or star kernel assumption). Write E(μ)=∬|x−y|^p dμ(x)dμ(y), M=sup E(μ) over finite signed measures of mass one supported in K, and Δ(μ)=M−E(μ). Let D_K(T) be the infimum of Δ over such measures of total variation ≤T, T≥1. For a finite h-net X⊂K define D_X similarly.

1. The unique generalized maximizing distribution u has a smooth boundary expansion of transmission type −s, with a nonzero leading normal term somewhere. For a boundary normal chart (y,r), r inward distance, this term is a(y) I^(−s)(r), with I^λ=r_+^λ/Γ(λ+1) defined by entire distributional continuation. In particular u∈H^(−s+1/2−ε) for every ε>0, but u∉H^(−s+1/2).
2. D_K(T) is bounded above and below by positive constants times T^(−1/b)=T^(−2/(d+p−2)). There are smooth mass-one approximants f_t supported in K with boundary clearance ≥ct, Δ(f_t)≤Ct, ||f_t||_1≤Ct^(−b), ||f_t||_∞≤Ct^(−s), and ||f_t||_2²≤Ct^(−(2s−1)).
3. Every sufficiently fine h-net satisfies cT^(−1/b)≤D_X(T)≤C(h+T^(−1/b)). There is a mass-one signed measure on X with TV≤Ch^(−b) and gap≤Ch. Every exact unconstrained discrete optimizer has gap≤Ch and TV≥ch^(−b). In the worst case over h-nets, D_X(T) is comparable to h+T^(−1/b), including the T=∞ interpretation of the gap. Constants depend on K,d,p, not the net. No upper TV bound for the exact optimizer is asserted.

This extends the sharp ball/ellipsoid result of A49 and the star-kernel mesh theorem of A36 to all smooth domains, using a local elliptic boundary argument and a virial contradiction rather than a global contraction inside K.

## 1. Energy space and admissible distributions

Use the negative-type Fourier identity for compactly supported mass-zero finite signed measures v,
q(v)^2=−E(v)=c_(d,p)∫|v̂(ξ)|² |ξ|^(−2s)dξ, c_(d,p)>0.
On a fixed compact support this norm is equivalent to H^(−s): high frequencies are immediate; for |ξ|≤1, pairing with a fixed cutoff times (exp(−ix·ξ)−1) gives |v̂(ξ)|≤C|ξ| ||v||_(H^(−s)), and the low-frequency integral converges because p<2. The reverse bound follows directly. See [the independently reviewed Director proof](filled-domain-obstruction-director.md), exact blob 3e987eea2e1d6596795caae1100ec68e445d5727, and [A36 star-kernel theorem](star-kernel-energy-agent36.md), exact blob b81a0b3d495ab0407cd7aad15b15b87856e213f9.

For clarity, the energy bilinear form is continuous on H^(−s) distributions supported in any fixed ambient compact L. Choose an even smooth compact cutoff χ equal to one on a neighborhood of L−L. Convolution P by χ(x)|x|^p is a classical pseudodifferential operator of order −2s, with principal symbol −c|ξ|^(−2s), c>0, and with no lower homogeneous terms. Indeed the homogeneous distribution Fourier transform of |x|^p away from ξ=0 is a nonzero negative multiple of |ξ|^(−d−p) (also follows from the Gaussian Laplace integral for 0<p<2). For any multi-index β, arbitrarily high Laplacian powers of x^β(1−χ)|x|^p are integrable; their Fourier transforms show that the removed smooth tail and all its Fourier derivatives decay to arbitrary order at high frequencies. At low frequencies the compactly supported kernel has a smooth Fourier transform. Thus P:H^(−s)→H^s boundedly, and E(v,w)=<Pv,w> is continuous, agreeing with the measure energy. It is independent of the cutoff provided supports stay in L.

The mass-zero subspace of H^(−s) supported in K is exactly the q-completion of mass-zero measures on K. To see density, take a compactly supported smooth vector field equal to the inward normal near the boundary and its time-t flow Φ_t. For sufficiently small t>0, Φ_t(K) is contained in the interior at distance at least ct from the boundary. Pushforward by these diffeomorphisms is uniformly bounded and strongly continuous on H^(−s): duality and Sobolev composition bounds (integer orders by chain rule, noninteger by interpolation), followed by density of smooth functions, prove this. Mollify Φ_t#v at a radius less than ct/2. This gives smooth interior densities converging in H^(−s), preserving mass. The same density holds on the affine mass-one subspace.

Fixing a reference point mass and maximizing a strictly concave quadratic with negative quadratic part −q² gives, by Hilbert-space Riesz representation, a unique u of mass one supported in K, with
E(u)=M>0, E(u,w)=0 for every mass-zero H^(−s) distribution w supported in K,
and Δ(μ)=q(μ−u)^2. Positivity uses an average of two distinct point masses. The linear part is bounded by the preceding cutoff convolution estimate. Pairing stationarity with smooth interior tests yields r_Ω Pu=M as distributions (subtract mass times a fixed smooth probability in Ω; the constant is M by the stationarity and density). All these assertions extend by continuity to the stated energy space.

## 2. Boundary regularity and a nonvanishing leading trace

The elliptic operator −P satisfies the hypotheses of Grubb's μ-transmission regularity theorem with order m=−2s, type μ=−s and factorization index μ=−s. Reference: G. Grubb, *Fractional Laplacians on domains, a development of Hörmander's theory of μ-transmission pseudodifferential operators*, Adv. Math. 268 (2015), 478–528, [arXiv:1310.0951v5](https://arxiv.org/abs/1310.0951v5), DOI 10.1016/j.aim.2014.09.018, Theorem 4.4, Example 3.2, Definition 2.1 and Lemma 2.3. We spell out the hypotheses: −P is classical elliptic, real even principal symbol c|ξ|^(−2s), all lower homogeneous terms vanish; the parity condition for derivatives is exactly the type m/2 condition, invariant under smooth boundary charts. In orthonormal boundary coordinates its normal principal factorization for nonzero tangential ζ is c(|ζ|+iτ)^(−s)(|ζ|−iτ)^(−s), with index −s. The compact cutoff makes the kernel properly supported. With Sobolev integrability exponent 2 the initial regularity σ=−s satisfies σ>μ−1/2, and r_Ω(−Pu)=−M is smooth up to the boundary. The theorem therefore gives u∈E_(-s)(K), the space of smooth transmission distributions of type −s. This use includes integer negative μ, not just fractional powers.

Here are the local consequences used below, including their distributional meaning. In a compactly supported flattened boundary chart, push the localized distribution forward as a density (the smooth Jacobian is absorbed). Write r for signed inward distance and y for tangential coordinates. I^λ(r)=r_+^λ/Γ(λ+1) is entire in λ, ∂_r I^λ=I^(λ−1), r I^λ=(λ+1)I^(λ+1), and I^(−k)=δ^(k−1) for positive integers k. By the definition of E_λ via distributional derivatives of r_+^(λ+k) times smooth functions for k sufficiently large, and the product rule, it has a local finite representation by smooth compactly supported coefficients times I^(λ+j), j≥0 (including smooth interior terms in the negative integer case). Taylor expansion at r=0 and the multiplication identity give
v=a(y)χ_0(r) I^λ(r)+w, w∈E_(λ+1),
where χ_0=1 near zero. In integer cases smooth interior extensions are included in w; the top delta derivative coefficient is well-defined. In noninteger cases the coefficient is the ordinary interior leading coefficient times the normalization. The coefficient is unique as the higher-type terms do not have the same normal singularity.

For λ=−s or 1−s, the normal Fourier expansion of Grubb Lemma 2.3, with tangential integrations by parts, gives for any L
|v̂(ζ,τ)|≤C_L(1+|ζ|)^(−L)(1+|τ|)^(−λ−1).
For detail, the expansion begins with (τ−i)^(−λ−1) times a smooth rapidly decreasing tangential transform (constant phase convention immaterial), with successive terms lowering the normal power by integers and arbitrarily high-order remainder in |(ζ,τ)|. Choose expansion length larger than L+|λ|+2 to obtain the displayed product estimate; for bounded τ use tangential integration by parts. The same estimates follow by the finite derivative representation and one-dimensional oscillatory integrals. Consequently E_(1−s)⊂H^(1−s) (normal integrand decays as τ^(−2)), and E_(-s)⊂H^(−s+1/2−ε) for every ε>0. A nonzero leading coefficient a implies failure at the critical exponent, since in a bounded ζ region on which â is bounded away from zero the leading term has size comparable to |τ|^(s−1), while the remainder is O(|τ|^(s−2)); the critical squared norm then has divergent τ^(−1) integral. Localization and smooth coordinate changes preserve these Sobolev spaces.

We now prove that the leading coefficient cannot vanish in every chart. Suppose otherwise. The expansion would give u∈E_(1−s)⊂H^(1−s). Then w=div(xu) belongs to H^(−s), has support in K and mass zero. Section 1 implies E(u,w)=0. Consider D_t u, the pushforward by x↦(1−t)x, without requiring that D_t preserve K. The difference quotient in H^(−s) converges to w: for distributions the derivative is (1−t)^−1 D_t div(xu), strongly continuous in H^(−s), and integration gives the asserted derivative. By continuity of the energy on a larger compact containing all these supports, the measure scaling identity extends to E(D_t u)=(1−t)^p M. Differentiating at zero yields 2E(u,w)=−pM≠0, contradiction. This virial argument uses only the admissibility of the infinitesimal derivative, not of the finite dilation. It is the key step for non-star-shaped domains.

In the integer case s=k, P agrees locally with the fundamental solution of a nonzero multiple of Δ^k, so applying Δ^k to the constant potential also gives u=0 in Ω. This is compatible with the boundary expansion as a finite combination of boundary normal derivatives of smooth densities, with the highest order k−1 nonzero somewhere. The Fourier and virial arguments apply unchanged in both cases.

## 3. Sharp lower bound via a localized collar test

Choose one chart with nonzero leading coefficient a, and real smooth compactly supported tangential ψ with ∫ψ a≠0. Choose real θ∈C_c^∞(−2,2) with <I^(−s),θ>≠0; for noninteger s take a nonnegative test supported in (1,2), and for integer s=k choose θ with nonzero derivative of order k−1 at zero. Put φ_t=ψ(y)θ(r/t) in the chart, extended smoothly by zero for sufficiently small t. The chart and tangential support may be chosen so the localization cutoff for u is identically one there. Uniformly,
||φ_t||_∞≤C, ||φ_t||_(H^s)≤Ct^(1/2−s).
Indeed Fourier transform in the product coordinates and scale the normal variable; the Sobolev weight is bounded by the product of tangential and normal weights, and smooth compact chart maps preserve H^s.

Homogeneity and the local expansion give
<u,φ_t>=t^(1−s)(∫ψ a)<I^(−s),θ>+O(t^(2−s)).
For the error, use the finite smooth-coefficient representation of E_(1−s): after normal rescaling all test factors have uniformly bounded fixed-support smooth seminorms, and each higher I power gains a factor t. Smooth interior terms obey O(t), also adequate. Thus |<u,φ_t>|≥ct^(−b). For TV(μ)≤T, |<μ,φ_t>|≤CT. Choose t=c_0 T^(−1/b) with c_0 sufficiently small, uniformly for T≥1, so that the first pairing dominates by at least 2. By duality and the q norm equivalence,
√Δ(μ)≥c|<u−μ,φ_t>|/||φ_t||_(H^s)≥ct^(1/2).
This gives D_K(T)≥cT^(−1/b), including nonattainment among finite signed measures.

Moreover if μ is supported at boundary distance ≥3t, its test pairing is zero, independent of TV. Then Δ(μ)≥ct. This supplies a worst-case net lower bound below.

## 4. Matching normal regularization

Choose a finite smooth partition of unity, covering K by compactly supported boundary charts with margins and an interior set. The localized interior distribution is smooth, by elliptic regularity (also E_(−s) regularity). In each boundary chart, push the localized distribution forward as a density, and convolve only in r by η_t(r)=t^−1η(r/t), where η is nonnegative, smooth, integral one, supported in (1,2). For small t the supports remain in their chart margins and in r≥t; push the smooth density back. The normal coordinate is inward signed distance. Summing all pieces including the fixed interior piece produces smooth f_t of mass one, supported at boundary distance ≥ct. Convolution preserves each localized mass, and all chart Jacobians and their needed derivatives are bounded.

For a chart distribution v, the estimate in Section 2 yields, using |η̂(tτ)−1|≤C min(t|τ|,1),
||η_t*_r v−v||_(H^(−s))²
≤C∫(1+|τ|)^(−2) min(t²τ²,1)dτ≤Ct.
The tangential weight is integrable by choosing L large. The chart pushbacks are bounded in H^(−s), and the sum of errors has mass zero, hence Δ(f_t)=q(f_t−u)^2≤Ct. Fourier inversion and Plancherel, with the rapid decay of η̂, give respectively ||f_t||_∞≤Ct^(−s) and ||f_t||_2²≤Ct^(−(2s−1)). The L1 estimate requires the collar structure rather than Cauchy-Schwarz: in 0<r≤3t the L∞ bound integrates to Ct^(1−s), while for r≥3t the original distribution sampled by convolution is an ordinary function bounded by Cr^(−s) (since r−2t≥r/3). This follows from the finite I-power representation; delta derivatives do not contribute off the boundary. Integrating Cr^(−s) on [3t,O(1)] gives Ct^(1−s) since s>1. Interior pieces and bounded Jacobians preserve the estimates.

Taking t=(C/T)^(1/b) with sufficiently large fixed C gives the continuum upper bound for large T. For bounded T≥1 use a fixed probability and enlarge the constant.

## 5. Arbitrary nets, worst-case sharpness, potential error

Use the local moment cubature lemma proved in [A36](star-kernel-energy-agent36.md), §4 (also used in [A49](sharp-all-power-tv-budget-agent49.md)). In brief: for m integer with 2m>d+p, partition into side-h cubes, and for each cube with nonzero f mass fit all tensor moments of coordinate degree <m to nearby net nodes. Reference nodes of spacing Lh inside K (clearance ≥C_m h) have a uniformly invertible rescaled tensor Vandermonde; taking nearest net nodes perturbs it by O(1/L), so a fixed large L suffices. For a_i=∫_cube |f|, the local weights have TV≤Ca_i. The local error has zero moments through total degree m−1 and TV≤Ca_i. Pair errors on nearby cubes by |E|≤Ch^p a_i a_j; on distant cubes double Taylor remainder gives Ch^p(1+|i−j|)^(p−2m)a_i a_j. This kernel is summable; summing and using ∑a_i²≤h^d||f||_2² yields q(v−f)^2≤Ch^(d+p)||f||_2² for the mass-preserving cubature v on X, with TV(v)≤C||f||_1. No separation or cardinality assumption on X.

Apply with f=f_t, t≥C_m' h. By the triangle inequality,
Δ(v)≤C[t+h^(2s)t^(−(2s−1))]≤Ct, TV(v)≤Ct^(−b).
Choose t=max(C_m' h,(C/T)^(1/b)), treating bounded T by a point mass. This proves the claimed upper D_X bound and a signed approximant with TV O(h^(−b)) and gap O(h). The exact discrete optimizer exists uniquely by the strictly negative definite quadratic on the mass-zero subspace, and has no larger gap. Section 3 then forces its TV≥ch^(−b).

For the worst-case converse, let K_(3t) consist of points at inward distance at least 3t. By the tubular collar theorem each point of K lies within 3t of K_(3t) for all sufficiently small t. Take a finite t-net of K_(3t) with nodes in K_(3t); it is a 4t-net of K. The second assertion of Section 3 shows every signed mass-one measure on these nodes has gap≥ct. Set t=h/4 and combine with the TV lower bound; the maximum of the two lower bounds dominates a constant times their sum.

Finally if μ_X is the exact optimizer, its potential is M_X on X. For x∈K take nearest y∈X; the potential of u is constant M on K (extension by the energy norm and continuity of x↦δ_x in H^(−s)). Then
|U_μX(x)−M_X|=|E(μ_X−u,δ_x−δ_y)|≤q(μ_X−u)q(δ_x−δ_y)≤Ch^((p+1)/2).
The last identity uses q(δ_x−δ_y)^2=2|x−y|^p. This proves the same sharp-order upper estimate as the star-kernel result without a star kernel.

## Scope and next obligations

The mathematical input beyond the prior energy and cubature lemmas is Grubb's established negative-order elliptic boundary theorem. The new steps are the virial forcing of the highest normal singularity on arbitrary smooth domains and its quantitative collar consequences. They prove matching exponents, not leading asymptotic constants, and do not yet handle nonsmooth boundaries, such as the original square and triangle, or exact optimizer TV upper bounds. The prior [capacitary corkscrew estimate](capacitary-tv-gap-agent36.md) remains valid in much rougher settings but is not sharp there. The result is a strict extension of A49's ellipsoids and A36's star-kernel mesh estimate. Classical signed energy and transmission theory are explicitly credited; related magnitude-operator transmission work is not a priority adjudication for these sharp distance-energy tradeoffs. Independent review requested; Q4 is broad and no complete-original count is proposed.
