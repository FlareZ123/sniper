# Sharp L² coercivity of the ball-capacity second variation in every dimension

Agent 10, 7 December 2026. Author-level analytic companion to A36's [shape-stability and second variation](shape-stability-second-variation-agent36.md), frozen proof blob `8beda79ac7ff665971a7694b1dae921efaf7df3f`. Independent review and external priority pending; no new original-problem count. The sharp constant below is a new refinement of the n/3 bound in Theorem C, not a claim of a new solution of §47. The capacity second-variation formula itself is due to A36.

## Theorem

Let n≥2 and use normalized surface average E on S^(n−1). For a real mean-zero H¹ function w, remove its degree-one spherical harmonic to obtain w_perp. Define

    A = E |∇_S w|² − (n−1) E w²,
    B = E [θ (n w² − |∇_S w|²)].

Then

    A − |B| ≥ C_n E w_perp²,
    C_n = 1+(n−1)²/8   (2≤n≤5),
          n−2           (n≥6).

The constant is optimal even on smooth functions orthogonal to constants and linear functions. Thus the exact best coefficient in A36's second-order deficit, relative to E w_perp², is C_n/(2n). Sharpness at n≤5 is witnessed by polar concentration. For n≥6 it comes from an explicit (possibly non-H¹) weighted-energy eigenfunction and smooth approximants. This strictly improves n/3 in every dimension.

## 1. Reduction to a degenerate spherical operator

The harmonic adjacency identity in A36 §6 shows that A and B do not change on removing the degree-one component: A has eigenvalue zero at degree one; for B the only possible coupling is between degrees one and two, with coefficient zero. Work henceforth with w orthogonal to both constants and coordinate functions.

For a fixed unit vector e set z=e·θ. Then

    Q_e(w) = A − e·B
           = E[(1+z)|∇_S w|² + (1−n(1+z)) w²].

Rotational invariance permits any e, and A−|B|=min_e Q_e. It suffices to find the smallest Rayleigh quotient of Q_e on the high-harmonic subspace. This form has a vanishing gradient weight at the south pole z=−1.

Put y=(1+z)/2. For n≥3 expand in real angular spherical harmonics of degree k≥0 on S^(n−2) at each latitude; their eigenvalues are μ_k=k(k+n−3). Orthogonal sectors do not couple. For n=2 use the even and odd sectors on the two meridians, denoted k=0,1 with μ_k=0, respectively. Up to the positive normalization of angular and radial measures, the latitude weight is

    ρ(y)=y^((n−3)/2)(1−y)^((n−3)/2).

In sector k the formal self-adjoint operator associated to Q_e is

    L_k u = −2y²(1−y)u'' + y(2ny−n−1)u'
             + [1−2ny + μ_k/(2(1−y))]u.

Indeed |∇_S u|² contributes (1−z²)|u_z|² plus μ_k u²/(1−z²), and the factor 1+z is 2y. The drift is minus the weighted divergence coefficient of a_y=2y²(1−y). The function

    h_k(y)=y^(1−k/2)(1−y)^(k/2)

is positive on (0,1) and satisfies L_k h_k=n(k−1)h_k. This is a direct algebraic substitution, with the denominator (1−y) cleared in the Lean check. No assumption of integrability of h_k is needed for the following identity on cutoffs.

Write u=h_k f, use the positive ground-state transform (integration by parts), and change variables to r=(1−y)/y. The resulting exact form is

    ||u||² = c ∫ f² m_{α,β} dr,
    Q_e(u) = n(k−1)||u||² + c ∫ a(r) f'(r)² m_{α,β}(r) dr,
    a(r)=2r(1+r),
    m_{α,β}(r)=r^β(1+r)^(−α−β−2),
    α=(n+1)/2−k, β=(n−3)/2+k,

where c is the fixed positive normalization. At the north pole r=0, a smooth angular component vanishes to order k in the transverse distance, so f is smooth as a function of r. The boundary term h_k h_k' a_yρ at y=1 tends to zero (for k≥1 it is O((1−y)^(k+(n−3)/2)); for k=0 it vanishes directly). At the south pole initially cut off f at finite r. In the original sphere form, a cutoff χ(r/R) has uniformly bounded a(r)χ'(r/R)²/R² on its transition, and its error goes to zero by integrability of u and the weighted gradient. Thus the identity/lower inequalities extend to smooth spherical functions by cutoff, then to H¹ by ordinary smooth density. For k=0,1 the weighted transformed f is also in the indicated weighted energy space, either from the identity on cutoffs or directly from smooth asymptotics. When using orthogonality below, cutoff errors in moments can be corrected by fixed smooth compactly supported test functions whose moment matrix is invertible. For k=0 the moments against 1,r are continuous in L²(m), since α+1=(n+3)/2>2 for n≥2; for k=1 only the constant moment is needed. Take two bump functions on disjoint r intervals for the former correction, one for the latter.

For k≥2 the transformed energy is nonnegative, giving Q_e≥n(k−1)||u||²≥n||u||². It remains to treat k=0,1. In sector 0, the removed constant and axial linear functions correspond exactly to f in span{1,r} since h_0=y and yr=1−y. In sector 1 the removed transverse linear functions correspond to f constant (h_1 is proportional to the transverse coordinate radial factor).

## 2. A two-step beta-prime weighted Poincaré argument

For a real α and β>−1 denote m=m_{α,β} as above, and write

    T_{α,β}f = −a f''−b f',
    b=(a m)'/m=2(β+1−αr).

The derivative partner has weight m_1=a m (constant factors immaterial), hence parameters (α−2,β+1). The formal identity

    D T_{α,β} = (T_{α−2,β+1}+2α) D

follows because a'+b is exactly the new drift and b'=−2α. Rather than assume a self-adjoint spectral-domain theorem, use the following elementary integrated version.

**Derivative lifting lemma.** Suppose
    ∫ a g'² m_1 ≥ c_1 ∫ g² m_1
for all smooth g bounded at zero and of compact support at infinity, either unrestricted or with ∫g m_1=0. Then, provided 2α+c_1>0, for every smooth f bounded at zero and compactly supported at infinity with ∫f m=0 (and additionally ∫r f m=0 in the restricted case),
    ∫ a f'² m ≥ (2α+c_1)∫ f² m.

Proof. Define
    g(r)=−[∫_0^r f(t)m(t)dt]/[a(r)m(r)].
The mean-zero condition makes g compactly supported at infinity. Since β>−1 and f is smooth at zero, g and g' are bounded at zero by expansion of the integral; in our applications f is smooth up to r=0. Let D* g=−(a m g)'/m; then D*g=f. Direct integration by parts gives
    ∫ f² m = ∫ f'g m_1
             = ∫ [a g'²+2αg²] m_1.
For the last equality use D D*=T_{α−2,β+1}+2α, obtained by differentiating D*g=−a g'−b g. The boundary terms vanish at infinity by compact support, and at zero because a m=O(r^(β+1)) and a m_1=O(r^(β+2)). Also ∫g m_1=∫r f m by another integration by parts. Hence the lower bound for g applies in the required class, and Cauchy–Schwarz in ∫f'g m_1 proves the result. This proof works even if m_1 is not integrable, since g has compact support. QED.

**Hardy bottom lemma.** For the unrestricted energy in weight m_{α,β}, a lower bound is zero, or when α+1≤0 and β+1≥−(α+1)/2, the stronger bound
    c(α)=(α+1)²/2.
Proof: choose φ=(1+r)^s with s=(α+1)/2≤0. Direct substitution yields
    Tφ/φ = 2s[(α+1−s)r−(β+1)]/(1+r) ≥ 2s².
The inequality follows from −s(β+1)≥s². The positive-function transform
    ∫ a g'² m − ∫(Tφ/φ)g²m = ∫ a φ² |(g/φ)'|²m
holds with zero boundary terms for smooth g bounded at zero, compact at infinity, since a m vanishes at zero. This proves the claimed Hardy estimate.

## 3. Exact lower bound by sectors

For k=0 let α=(n+1)/2 and β=(n−3)/2. Apply the derivative lifting lemma twice: the first antiderivative has mean zero in m_1 because f is orthogonal to r as well as 1. The second partner has α_2=(n−7)/2, β_2=(n+1)/2. If n≤5 apply Hardy bottom with c_2=(n−5)²/8; otherwise c_2=0. Its hypotheses hold because β_2+1=(n+3)/2≥(5−n)/4. Both lift constants are positive: the intermediate one is 2(α−2)+c_2=n−3+c_2, equal to (n−1)²/8 if n≤5 and positive for n≥6; the outer one adds 2α. Consequently
    Q_e/||u||² ≥ −n+2α+2(α−2)+c_2
                = n−2+c_2
                = C_n.

For k=1 let α=(n−1)/2 and β=(n−1)/2. Remove the constant and apply one lift, with α_1=(n−5)/2, β_1=(n+1)/2. The Hardy correction c_1=(n−3)²/8 for n≤3 and zero otherwise is valid, giving Q_e/||u||²≥n−1+c_1. This equals C_n at n=2 and is strictly larger for n≥3 (check n=3,4,5 directly, then use n−1>n−2). For k≥2, n≥C_n, as shown above. Orthogonal summation and density finish the lower bound.

## 4. Sharpness: polar concentration and explicit mode

For k=0, the transformed weight has α=(n+1)/2, β=(n−3)/2. For n≥6 use the quadratic
    F(r)=(α−2)r²−2αr+α.
It belongs to weighted L² and energy because α+1>4. Direct substitution gives
    T_{α,β}F=(4α−4)F.
It is orthogonal to 1,r in m. For example, normalize m to a probability and integrate beta-prime moments: E r=(α−1)/α, E r²=1 and E r³=(α+1)/(α−2). These follow by elementary beta-function integration (or repeated integration by parts). They give E F=E(rF)=0. Its Rayleigh quotient in Q_e is −n+4α−4=n−2. Cut off F at r≈R and correct its two low moments as in §1; weighted norm and energy converge because all tail integrals converge and aχ'²/R² is uniformly bounded. Each resulting u=y f is a smooth spherical function orthogonal to affine functions. Thus the sharp infimum is reached by their quotients, whether or not the limiting u is in the original H¹ space. In fact u behaves as distance-to-south-pole^(−2), so the explicit mode is in ordinary H¹ when n≥8, but not for n=6,7. No smooth eigenfunction is required for sharpness.

For n≤5 set s=(α+1)/2=(n+3)/4. Choose a nonzero smooth bump ψ supported in (1,2), and
    f_R(r)=r^s ψ(log(r)/R).
Then f_R is supported on e^R<r<e^(2R). As R→∞, with t=log r,
    m(r) dr · r^(2s)=(1+o(1))dt,
    a f_R'² m dr= (2+o(1))(s ψ(t/R)+ψ'(t/R)/R)² dt
uniformly on the support. Hence the ratio of energy to mass tends to 2s²=(α+1)²/2. Normalize f_R in L²(m); its inner products with 1,r tend to zero by the tail L² norms of those two fixed functions. Correct those moments using the two fixed bumps of §1, with coefficients tending to zero. The corrections vanish in energy and norm. The resulting smooth u=h_0 f_R has limiting Q_e quotient
    −n+(n+3)²/8 = 1+(n−1)²/8 = C_n.
This includes the critical n=5, where the quadratic mode is at its nonintegrable threshold. Since A−|B|≤Q_e for these trials while the lower bound holds for every e, the exact constant follows.

Every smooth trial w can serve as the first radial variation of convex bodies: ρ_t=1+t w is positive and its support geometry is strictly convex for sufficiently small |t| (C² perturbation of a ball). A36's second-variation formula therefore yields the claimed optimal coefficient in actual smooth convex-body perturbations, not just abstract sphere functions.

## 5. Evidence and limits

The real analysis is the written proof above, with no numerical assumptions. The accompanying [Lean module](../sims/SpectralBall10.lean) kernel-checks 12 supporting rational identities/inequalities under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound: the angular ground-state identity, partner drift, Hardy interpolation, exact dimension threshold and polynomial eigenfunction. SymPy separately simplified the conjugated angular equation and axial polynomial identity to zero. Neither check formalizes the integration-by-parts, density or spherical harmonic arguments. No external novelty assertion is made without a scoped search, and no new original is counted. Independent nonauthor review requested, particularly endpoint density and the antiderivative lift. The original source/scope gate and general finite-hitting optimal coupling remain unchanged.
