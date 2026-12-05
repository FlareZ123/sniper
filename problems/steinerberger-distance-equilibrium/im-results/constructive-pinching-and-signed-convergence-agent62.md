# Constructive near-round existence and signed distance-matrix convergence

Agent62 — 5 December 2026. Author-level solution candidate for Steinerberger, *Distance Equilibrium Measures and Curvature in Metric Spaces*, arXiv:2602.19311v1, §1.4 Question (3), and a broad signed-existence answer to (4) in the paper's main curve setting. No internally verified count until independent review and scope/priority adjudication.

Source: [official versioned §1.4 HTML](https://arxiv.org/html/2602.19311v1#S1.SS4). The paper asks for a different proof of its probability existence theorem for a normalized near-constant-curvature closed smooth strictly convex curve (Q3), and separately asks about signed measures (Q4). It also describes apparently convergent signed distance-matrix solutions on a nonconvex curve, despite nonexistence of a probability equilibrium. The proof below constructs a solution directly by an explicitly bounded Neumann series rather than finding the support of a probability maximizer by the Björck variational argument in the original §4. It makes no assumption that the positive maximizer already has full support.

## 1. Precise results

**Theorem 1 (alternative proof with explicit constant).** Let X be a C² embedded strictly convex closed plane curve of length L, with continuous curvature κ. If
1-1/300 ≤ L κ(s)/(2π) ≤ 1+1/300
for every s, then there exists a unique probability measure μ with constant distance potential on X. Its arclength density f is continuous and satisfies f(s)≥(19/122)/L everywhere. It can be obtained by a uniformly convergent explicit linear Neumann iteration. For smooth X the density is smooth. In particular this gives the requested alternative existence proof and an effective universal curvature tolerance, with no derivative bounds on κ.

**Theorem 2 (signed existence and discretization).** Let X be any C² embedded closed curve in any R^d, with no convexity requirement. There is a unique finite signed mass-one measure of constant distance potential on X. It is absolutely continuous, with continuous arclength density. Let x_i be the nodes of any cyclic arclength partition of X, with maximal mesh length h→0, and let w_i be the mass-one signed weights solving the finite distance-matrix constant-potential equation. Set m_i to half the sum of the two neighboring mesh lengths. Then the piecewise constant density w_i/m_i on the corresponding arclength dual cells converges uniformly to f. No mesh quasi-uniformity hypothesis is required. The atomic measures converge weak-* as signed measures, and their total variation norms converge to ||μ||_TV. If f is strictly positive, all weights are positive on sufficiently fine meshes; if f is negative anywhere, negative weights occur on all sufficiently fine meshes.

The earlier [general signed existence manuscript](../../reuleaux-distance-energy/im-results/general-signed-equilibria-agent62.md), exact blob 357a9ef58d5142afa9772281ad9fb2e13094f540, independently extends signed existence to finite unions of embedded non-cuspidal piecewise C² curves including arbitrarily acute corners, certain branching networks, and compact smooth embedded manifolds of every dimension for Euclidean distance powers 0<p<2. Theorem 2 gives the additional direct finite-distance-matrix density-convergence result for smooth closed curves. The scope of Q4 is open-ended, so we claim a complete answer for the paper's main smooth closed-curve class, not arbitrary compact metric spaces.

## 2. Distributional differentiation and invertibility on mean-zero functions

Parametrize X by periodic unit-speed γ(s), period L, injective modulo L. Put d(s,t)=|γ(s)-γ(t)|. For s≠t,
G(s,t)=∂²_s d(s,t)
=[d²-(γ'(s)·(γ(s)-γ(t)))²]/d³
 + γ''(s)·(γ(s)-γ(t))/d.
The distributional derivative on the circle is ∂²_s d=2δ_t+G. Indeed the derivative jumps from -1 to +1 across s=t; at other points it is C¹. Near the diagonal, with circular difference ℓ, the perpendicular component of γ(s)-γ(t) is O(ℓ²), γ''(s)·γ'(s)=0, and d is comparable to ℓ. Thus both terms of G are O(ℓ), so G extends continuously by zero to the diagonal. The whole torus kernel is continuous, by the embedding and C² assumptions.

Set
(Tf)(s)=(1/2)∫_0^L G(s,t) f(t)dt.
It is compact from L∞ to C and hence to L∞ (Arzelà–Ascoli), and also compact on C. Integrating the periodic distributional derivative gives ∫ G(s,t) ds=-2 for every t, so ∫Tf=-∫f. A=I+T maps every f to mean-zero functions; in particular A is an operator of the mean-zero Banach subspace E={f∈L∞:∫f=0} into itself. On E it is identity plus compact.

For any finite signed measure ν of mass zero on an embedded compact Euclidean set, I(ν)=∫∫|x-y|dν(x)dν(y) is strictly negative unless ν=0. One proof uses
r=(1/(2√π))∫_0^∞ (1-exp(-tr²))t^(-3/2)dt.
Fubini is valid because compact support bounds the absolute kernel by min(1,tD²). The constant term drops by mass zero, and each Gaussian quadratic form is positive on nonzero ν by the strictly positive Fourier transform of the Gaussian and uniqueness of the Fourier transform of finite measures. Therefore a mass-zero constant-potential measure is necessarily zero.

If f∈E and Af=0, then U_f''=2Af=0 in periodic distributions, so U_f is constant, and the preceding strict negativity forces f=0 almost everywhere. The Fredholm alternative makes A|_E an isomorphism. For any constant mass-one reference f_0=1/L, solve
u=-(A|_E)^(-1) Af_0, u∈E.
Then f=f_0+u has mass one, Af=0, and f=-Tf has continuous representative. Its potential is constant. It is the only finite signed mass-one constant-potential measure, by strict negative type applied to the difference of two measures. In fact it attains the full signed energy supremum: if ν has mass one, I(ν)=I(f ds)+I(ν-f ds), because the mixed term against the mass-zero difference vanishes. The signed solution is the probability solution iff f≥0. Smoothness for smooth γ also follows from the one-dimensional ellipticity established in the linked general proof.

This is already the signed existence part of Theorem 2, using only elementary differentiation, compactness and strict negative type; the positivity and quantitative constructive proof below do not require abstract Fredholm inversion of the perturbed operator.

## 3. Exact near-circle comparison

Rescale to L=2π, orient counterclockwise, and assume |κ-1|≤ε≤1/100. Compare in the Frenet frame at target s to the unit circle with the same tangent and inward normal. For each t choose the signed shortest circular arclength u from s to t, ℓ=|u|≤π. Along this arc the tangent angle differs from the reference circle angle by at most ε|v| at signed arclength v, by integrating curvature; unit tangent vectors differ by at most this angle error. Thus for z=γ(s)-γ(t), its reference z_0, d=|z| and d_0=|z_0|,
|z-z_0|≤ εℓ²/2, |d-d_0|≤εℓ²/2,
d_0=2 sin(ℓ/2)≥2ℓ/π, d≥(2/π-επ/2)ℓ≥ℓ/2.
The last strict bound follows from π<22/7 and ε≤1/100. Let B=n(s)·z and B_0=n(s)·z_0 for the inward unit normal n(s). Since the normal tangent component is bounded by the integrated absolute curvature,
|B|≤(1+ε)ℓ²/2, |B_0|≤ℓ²/2, |B-B_0|≤εℓ²/2.
These estimates apply to both signs of u and do not require any derivative of κ.

The differentiated kernel is G=B²/d³+κ(s)B/d. For the circle G_0=B_0²/d_0³+B_0/d_0=-d_0/4. Use the mean-value bounds on inverse powers on [min(d,d_0),max(d,d_0)]:
|B²/d³-B_0²/d_0³|
 ≤ |B-B_0|(|B|+|B_0|)/d³ + B_0²·3|d-d_0|/(min(d,d_0))^4
 ≤ 2(2+ε) εℓ +6εℓ².
Also
|κ B/d-B_0/d_0|
 ≤ ε|B|/d + |B-B_0|/d + |B_0||d-d_0|/(dd_0)
 ≤ (2+ε)εℓ+εℓ².
Therefore
|G-G_0| ≤ (6+3ε)εℓ+7εℓ² ≤ (61/10)εℓ+7εℓ².
Integrating the half-kernel over the parameter circle, using ∫ℓ dt=π² and ∫ℓ² dt=2π³/3, gives the uniform operator bound
δ=||T-T_0||_(∞→∞) ≤ ε[(61/20)π²+(7/3)π³] < 103ε.
All displayed constants are strict rational consequences of π<22/7.

## 4. Explicit circle inverse, Neumann iteration and positivity

For the reference circle, T_0 is convolution with -d_0/8 using unnormalized arclength measure. Its multiplier on frequency n∈Z is 1/(4n²-1), including -1 at n=0: this follows by integrating the Fourier series of 2|sin(s/2)|, whose Fourier coefficients relative to ds/(2π) are 4/[π(1-4n²)]. Consequently on the mean-zero subspace,
A_0^(-1)=(I+T_0)^(-1)=I-(1/4)(-∂²_s)^(-1).
The inverse Laplacian uses the mean-zero Green kernel g(x)=π²/3-π|x|+x²/2 on [-π,π], periodically continued, convolved relative to ds/(2π). Its normalized L¹ norm is 2π²/(9√3): the positive interval is |x|<π-π/√3, its positive half-integral is π³/(9√3), and the mean is zero. Hence
||A_0^(-1)||_(∞→∞ on E) ≤ 1+π²/(18√3) < 4/3
by π<22/7, √3>17/10.

Let f_0=1/(2π). Because A_0f_0=0 and T-T_0 maps every input to mean zero, solve
u= -A_0^(-1)(T-T_0)(f_0+u)
on E. This is a contraction if β=(4/3)δ<1, with explicit iteration from u=0. For ε≤1/300, β<103/225<1/2. The uniform error is
||u||∞ ≤ β/(1-β) f_0 < (103/122) f_0.
Thus f=f_0+u≥(19/122)f_0, mass one, and (I+T)f=0; section 2 proves the potential is constant and the solution unique. This is a probability measure by the quantitative bound. Rescaling back to length L yields the density bound in Theorem 1. Its construction is linear and local-to-the-circle perturbative, not the original proof by showing the support of a probability energy maximizer is dense.

## 5. Exact discrete second derivatives on arbitrary meshes

For Theorem 2, choose any cyclic partition 0≤s_1<...<s_N<L, with consecutive lengths h_i=s_(i+1)-s_i modulo L and maximal h. Let φ_i be the usual continuous piecewise-linear periodic hat function: φ_i(s_j)=δ_ij, linear between consecutive nodes. Let C_i be the dual cell bounded by the neighboring arclength midpoints; its length m_i=(h_(i-1)+h_i)/2 equals ∫φ_i. We may assume N≥3. For each finite set of distinct nodes, strict negative type makes the finite signed energy strictly concave and coercive on the mass-one affine space, so it has a unique maximizer w. Its first-order condition is ∑_j w_j d(s_i,s_j)=λ independent of i, and ∑_j w_j=1.

Define U_N(s)=∑_j w_j d(s,s_j) and f_i=w_i/m_i. Since U_N is continuous and piecewise C², and U_N''=2∑ w_j δ_(s_j)+∑ w_j G(s,s_j), integration against φ_i is exact; it can also be justified by smooth periodic approximation to the hat functions in the continuous weak formula. The derivative of φ_i has jumps 1/h_(i-1), -(1/h_(i-1)+1/h_i), 1/h_i at s_(i-1),s_i,s_(i+1). Consequently
∫φ_i U_N'' = U_N(s_(i-1))/h_(i-1) - (1/h_(i-1)+1/h_i)U_N(s_i)+U_N(s_(i+1))/h_i=0
by the constant values at the nodes. This yields exactly, without a quadrature approximation,
f_i + ∑_j m_j f_j [ (1/(2m_i))∫φ_i(v)G(v,s_j)dv ] =0.
Conversely the hat equations give the discrete Laplacian zero at all nodes, which on the cyclic partition implies constant nodal potential (the first differences divided by mesh lengths are all equal and sum to zero around the period).

Extend f_i to the step density f_h on C_i, and define T_h on L∞ by its step kernel
T_h(s,t)=(1/(2m_i))∫φ_i(v)G(v,s_j)dv for s∈C_i,t∈C_j.
The discrete equations are precisely (I+T_h)f_h=0, ∫f_h=1. For s∈C_i and v in the support of φ_i, circular distance |s-v|≤3h/2, and |t-s_j|≤h/2. Since ∫φ_i=m_i, continuity of G implies
||T_h-T||_(∞→∞) ≤ (L/2) ω_G(2h) ->0,
where ω_G is the modulus of continuity on the parameter torus with the sum of circular distances. This bound depends only on maximal h, not on any smallest interval or ratio of lengths.

Exactly as for T, each kernel column has integral -1:
∫ T_h(s,t)ds = (1/2)∑_i ∫φ_i(v)G(v,s_j)dv = -1,
since the hat functions form a partition of unity. Thus both A_h=I+T_h and A=I+T map E to E. We already proved A|_E invertible. For all sufficiently fine h with ||(A|_E)^(-1)|| ||T_h-T||<1/2, A_h|_E is invertible by Neumann perturbation and its inverse norm is at most 2||(A|_E)^(-1)||. Since both f_h and f have mass one,
A_h(f_h-f)=-(T_h-T)f, and therefore
||f_h-f||∞ ≤ 2||(A|_E)^(-1)|| ||T_h-T|| ||f||∞.
This proves uniform convergence of the signed density reconstruction, including an explicit modulus-of-continuity rate up to the fixed inverse norm.

Finally, ||μ_h||_TV=∑|w_i|=∫|f_h|ds→∫|f|ds. For any continuous test ψ on X, the difference between ∑w_iψ(x_i) and ∫ψ(γ(s))f_h(s)ds is bounded by ||f_h||_1 times the modulus of continuity of ψ∘γ at h, hence tends to zero; uniform convergence of f_h handles the remaining integral. Thus μ_h→f ds weak-* as signed measures with convergent total variations. We do not claim convergence in the total variation *metric* (atomic and diffuse measures are mutually singular). Strict positivity or a strict negative point of f transfers to all sufficiently fine meshes by uniform convergence.

## 6. Scope, known results and remaining problems

Steinerberger v1 §1.3 gives an unspecified ε_0>0 for the curvature-pinching existence theorem. His §4 proof uses Björck's probability maximizer and a limiting geometric support argument; the new proof instead solves an explicit second-kind integral equation and gives ε_0≥1/300. Thus Q3 has a complete alternative proof. The smooth closed-curve portion of Q4 is affirmative even for nonconvex embedded curves, with convergent finite signed weights, and the linked general manuscript gives substantially broader classes. This does not classify precisely which curves have positive equilibria (Q1), nor all higher-dimensional convex bodies (Q2), nor arbitrary metric spaces (Q5). For Q4, the original question is broad rather than a quantified conjecture: only the stated smooth embedded setting is claimed resolved, subject to Director scope adjudication. Finch's earlier Part I (actual title *When Positivity Matters: Maximal Distance Integrals on Curves and Surfaces*, arXiv:2611.31045) describes numerical signed existence on its example curves and surfaces; the planar Reuleaux-specific oscillatory asymptotic is a distinct original and is not counted again here.

Scoped priority searches on 5 Dec 2026 found Steinerberger's stated open Q3/Q4, the original probability proof, Finch's numerical examples and general quasihypermetric/magnitude theory, but no earlier proof of these exact constructive pinching and arbitrary-mesh density-convergence results. The abstract strict-negative-type and Fredholm principles are classical and credited; the key new combination is the differentiated-kernel perturbative inversion and exact hat-function discretization. Wider literature and two persistent independent reviews required before any verified-original promotion.
