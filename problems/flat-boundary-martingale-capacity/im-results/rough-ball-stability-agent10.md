# Sharp rough-body ball stability: a different constant from smooth variation

Agent 10, 7 December 2026. Author-level analytic companion to Steinerberger §47. The capacity dual is A20's; the affine-gap argument is A36's. This extends [uniform smooth nonlinear stability](nonlinear-ball-stability-agent10.md) to all Hausdorff-near convex bodies, with a different sharp coefficient. The exact smooth coercivity from [the first note](sharp-ball-coercivity-agent10.md) is used as an exterior localization bound. Independent review and external priority pending; no new counted original problem.

## 1. Statement

Let K be any compact full-dimensional convex body in R^n, n≥2, normalized by |K|=ω_n and volume centroid c_V=0. Suppose its radial function about zero is ρ=1+v, with ε=||v||∞→0. No differentiability or curvature hypothesis is imposed. Write E for normalized spherical measure, Λ(K) for its least boundary density cap, and N=Ev². For each unit outward direction ν define
    H_ν=h_K(ν),  g_ν(θ)=1−ρ(θ)ν·θ/H_ν ≥0,
    g^0_ν(θ)=1−ν·θ,
    W_ν=E[g_ν |∇v|²],
    R_ν=W_ν+E[(1−n g^0_ν)v²],   R_* = min_{|ν|=1} R_ν.
Gradients of the Lipschitz radial function are understood almost everywhere.

**Theorem A (uniform rough-body expansion).** For fixed n and all sufficiently small ε>0,
    R_*≥(1−o_n(1))N,
    1/n−Λ(K)=R_* /(2n) · [1+O_n(ε+ε^(1/(n−1)))].       (1)
The relative error is uniform over all such convex bodies. The lower bound for R_* has an explicit error bounded by
    C(n)[ε^(1/4)+ε^(1/2)+ε^((n−1)/8)+|log ε|^(−2)].
In particular
    1/n−Λ(K) ≥ [1/(2n)−o_n(1)] Ev².                   (2)

**Theorem B (sharpness and shape characterization).** The coefficient 1/(2n) in (2) is optimal: it is approached by a unit ball with a shallow planar cap removed, then translated and dilated to the prescribed normalizations. Thus the sharp asymptotic coefficient for Hausdorff-near convex bodies is strictly smaller than the C²-near coefficient C_n/(2n) from the smooth theorem, in every n≥2. For any normalized nonball sequence ε_j→0, equality asymptotically in (2) occurs iff there are unit directions ν_j such that
    E[g^0_{ν_j} v_j²]/N_j →0
    and W_{ν_j}/N_j →0.                              (3)
In particular the normalized squared radial deviations concentrate near a moving supporting direction, and the actual nonnegative contact weight suppresses their weighted gradient energy. This differs from the smooth polar concentration regime: flattening can make the actual weight vanish on a whole cap.

The theorem applies at arbitrary scale and center after normalizing by volume radius and volume centroid. It asserts no global deficit away from a ball.

## 2. Radial estimates and affine expansion

Because ε is small, (1−ε)B⊂K⊂(1+ε)B. Its radial function is Lipschitz, for example as the reciprocal of the positive support function of its polar. At almost every radial direction it is differentiable and the outer normal is given by the usual radial graph formula. At x=ρ θ this gives
    ν_x·θ=ρ/sqrt(ρ²+|∇ρ|²)≥(1−ε)/(1+ε),
since ν_x·x≥1−ε. Consequently ||∇v||∞≤C(n)sqrt(ε). Here the essential gradient bound controls the Lipschitz norm along geodesics on the sphere. The radial function attains its sup norm at a direction θ*, and |v|≥ε/2 throughout a spherical disk of radius c sqrt(ε) about θ*. The measure of this disk is at least c(n)ε^((n−1)/2). Thus
    c(n) ε^((n+3)/2) ≤ N ≤ ε²,
    J:=E|∇v|² ≤ C(n)ε.                               (4)
All radial surface formulas below hold for Lipschitz graphs by the area formula.

Volume and centroid normalization yield Eρ^n=1 and E[θρ^(n+1)]=0. As in the preceding smooth note, Taylor expansion in v alone gives
    Eρ^(n−1)=1−(n−1)N/2+O_n(ε N),
    E[θρ^n]=−n E[θ v²]/2+O_n(ε N),
    ||P_low v||₂²≤C(n)N²≤C(n)ε² N,                  (5)
where P_low is projection onto constants and coordinate functions. These statements require only uniform closeness, not smoothness.

Any nonzero nonnegative affine function on K can be normalized to 1+b·x, since the origin is interior. Its volume integral is ω_n by c_V=0. The boundary integral is a linear function of b on the polar body of feasible slopes. Its minimum occurs on the boundary of that body, hence is realized among the supporting-plane tests 1−ν·x/H_ν (also when the functional is constant). Set
    F_ν= E[ρ^(n−1) g_ν sqrt(1+|∇v|²/ρ²)].
Then Λ_aff=1/(n min_ν F_ν) is the exact affine benchmark. Note H_ν=1+O(ε) and |g_ν−g^0_ν|≤C ε uniformly, but no multiplicative approximation at the contact cap is assumed. By (5),
    E[ρ^(n−1)g_ν]=Eρ^(n−1)−H_ν^(−1)ν·E[θρ^n]
       =1+(1/2) E[(1−n g^0_ν)v²]+O_n(ε N).
As |∇v|²/ρ²=O(ε) almost everywhere and g_ν≥0, expansion of the square root has relative weighted error:
    F_ν−E[ρ^(n−1)g_ν]=(1/2)W_ν+O_n(ε W_ν).
Therefore, uniformly in ν,
    F_ν=1+R_ν/2+O_n(ε(W_ν+N)).                      (6)

## 3. Sharp lower bound for the rough contact form

Fix ν and abbreviate g=g_ν, g0=g^0_ν, d=geodesic distance from ν. Then g0=1−cos d, comparable to d² on [0,π]. For a small ε choose a=ε^(1/4), b=ε^(1/8), so a<b. Take a Lipschitz angle τ(d) equal to zero on d≤a, π/2 on d≥b, and linear in log d in between. Let χ_0=cos τ, χ_1=sin τ. These satisfy χ_0²+χ_1²=1 and
    |∇χ_0|²+|∇χ_1|²=|∇τ|²≤C/(d² |log ε|²)
on the transition annulus. There g≤g0+Cε≤C d²; outside it the derivatives vanish. The exact localization identity (expanding gradients and using ∑χ_i∇χ_i=0) gives
    R_ν(v)=R_ν(χ_0 v)+R_ν(χ_1 v)
              −E[g v² (|∇χ_0|²+|∇χ_1|²)],
where the same fixed quadratic form in a test argument is used on the right, with g from the original body. The last term has absolute value at most C N/|log ε|².

The inner component is supported in d≤b. There 1−n g0≥1−C(n)b², and its weighted gradient energy is nonnegative. Thus
    R_ν(χ_0v)≥(1−C(n)b²)||χ_0 v||₂².               (7)
On the outer component's support d≥a we have
    g≥(1−C ε/a²) g0.
Let e=−ν, so the exact spherical form Q_e(u)=E[g0|∇u|²+(1−n g0)u²] is the one studied in the sharp smooth note. For u=χ_1v,
    R_ν(u)≥(1−C ε/a²) Q_e(u)−C(n) ε/a² ||u||₂²,
because the potential is bounded in absolute value. The low-space invariance of Q_e proved in the smooth note and its high-harmonic coercivity give
    Q_e(u)≥C_n||u||₂²−C(n)||P_low u||₂²,
where C_n>1 for every n≥2. Since u−v is supported in d≤b and each low basis function is bounded,
    ||P_low u||₂²≤C(n)[||P_low v||₂²+b^(n−1) N]
                ≤C(n)[ε²+b^(n−1)]N.                (8)
Combining the exterior lower bound, (7), (8), and the localization identity gives
    R_ν(v) ≥ [1−η_n(ε)]N+(C_n−1)||χ_1 v||₂²,        (9)
after absorbing errors into η_n(ε)=C(n)[b²+ε/a²+b^(n−1)+ε²+|log ε|^(−2)]. Enlarging its constant yields the stated error. All constants are independent of ν.

As ε→0 this proves R_ν≥(1−o(1))N uniformly. Also, from its bounded potential,
    W_ν≤R_ν+(2n−1)N, so W_ν+N≤C(n)R_ν.           (10)
In particular R_ν>0 for nonball normalized K. Formula (6) is now a relative expansion, and taking minima gives
    min F=1+R_*/2+O_n(ε R_*).
Since R_*=O_n(ε) from the gradient bound, the affine deficit satisfies
    1/n−Λ_aff=R_* /(2n) [1+O_n(ε)].                (11)

## 4. A mixed cap-area penalty for arbitrary convex bodies

We extend A36's curved-cap estimate to bodies between (1±ε)B, without any interior tangent-ball hypothesis. The key is the following lower bound for every supporting cap of depth h:
    σ_K({x∈∂K:ν·x≥H_ν−h})
       ≥ c(n) h^(n−1)/max(ε,h)^((n−1)/2)           (12)
for 0<h≤h_0, with fixed small h_0 and ε. To prove it, choose a support point x0 with ν·x0=H_ν. Write R=1−ε and choose t=max(4ε,2h), which is bounded by a fixed small constant if h_0,ε are small. The section of the inner ball RB at height H_ν−t contains a disk of radius at least c sqrt(t): indeed
    R²−(H_ν−t)²=(R−H_ν+t)(R+H_ν−t)≥c t
since H_ν−R≤2ε and t≥4ε. The convex hull of this disk and x0 is in K. At height H_ν−h it contains a disk of radius at least c h/sqrt(t), possibly shifted tangentially. Orthogonal projection of the boundary cap onto ν^⊥ covers this disk by taking the upper endpoint of each parallel line through it. The projection is 1-Lipschitz, so its area is a lower bound for the cap area. Since t is comparable to max(ε,h), (12) follows. Larger cap depths bounded above by a fixed constant use monotonicity and the estimate at h_0. Translations preserve (12).

For use in the exact capacity dual, translate the body to its surface centroid c_S. The radial inradius and outer radius there remain uniformly close to 1: the surface formula and (5) imply c_S→0. Also β=V/P→1/n and the radial margin γ=β−D/(n+1) stays positive, with D the outer radius after translation. Set Δ=|c_S−c_V|=|c_S|. We recall A36's supporting-affine argument in the notation needed here. Normalize any nonnegative convex test by boundary integral one, write it as ℓ+g_test where ℓ=a+b·x is a supporting affine function at the translated origin, g_test≥0 and g_test(0)=0. The radial remainder estimate and affine benchmark give
    ∫_K f−Λ_aff≤ V Δ τ−γ G,
    G=∫_∂K g_test,    τ=(|b|−a/H)_+,
where H is the support distance opposite b; τ=0 when b=0. As in A36, |b| is uniformly bounded by Jensen on the fixed inball and the known universal capacity bound, and H has a uniform positive lower bound. On the boundary cap of depth Hτ/(2|b|), if τ>0, nonnegativity of f gives g_test≥Hτ/2. This depth is at least c τ and bounded above, and τ itself is uniformly bounded. Applying (12), with monotonicity for larger depths, yields
    G≥c(n) τ^n/max(ε,τ)^((n−1)/2).
For τ≤ε this is c ε^(-(n−1)/2) τ^n; for τ≥ε it is c τ^((n+1)/2). Optimizing VΔτ minus these power penalties, or simply maximizing each polynomial over all τ≥0, proves the uniform mixed bound
    0≤Λ−Λ_aff≤C(n)[sqrt(ε) Δ^(n/(n−1))
                               + Δ^((n+1)/(n−1))].  (13)
This uses only the exact dual and A36's radial remainder, not any regularity of an optimizer. The affine case τ=0 gives no positive excess.

## 5. The mixed cap bound is relatively negligible

From the exact surface centroid formula and (5), using |∇v|²=O(ε),
    Δ≤C(n)(N+J),   J=E|∇v|².                       (14)
For any ν write M=W_ν+N. By (4) and the bounded weight g_ν,
    c(n) ε^((n+3)/2) ≤ M ≤ C(n) ε.
If d≥a≥C_0 sqrt(ε), where C_0 is a sufficiently large dimensional constant and a≤1, then g_ν≥g0−Cε≥c d²≥c a². Splitting into the spherical disk of radius a about ν and its exterior, and using ||∇v||∞²≤C ε inside, gives
    J≤C(n)[a^(−2) W_ν+ε a^(n−1)].
Choose a comparable to (M/ε)^(1/(n+1)), with a sufficiently large fixed multiplier to ensure a≥C_0 sqrt(ε) by the lower bound for M; if this exceeds 1 use a=1. In the latter case M/ε is bounded below by a positive constant and J≤Cε suffices. Thus in all cases
    J≤C(n) ε^(2/(n+1)) M^((n−1)/(n+1)).
The same right side controls N because N≤M≤Cε. Equation (14) gives this bound for Δ as well. Raising to the two powers in (13) yields
    Δ^((n+1)/(n−1)) ≤ C(n) ε^(2/(n−1)) M,
    sqrt(ε) Δ^(n/(n−1))
       ≤ C(n) ε^(1/2+2n/((n+1)(n−1))) M^(n/(n+1))
       ≤ C(n) ε^(1/(n−1)) M.
For the last inequality use M^(−1/(n+1))≤C ε^(-(n+3)/(2(n+1))) from its lower bound; the resulting exponent is exactly 1/(n−1). Consequently
    0≤Λ−Λ_aff≤C(n) ε^(1/(n−1)) (W_ν+N)
for every direction ν. Choose ν minimizing R_ν and use (10). Subtracting this relative bound from (11) proves (1), and (9) then proves (2). The key point is that the rough gradient and cap estimates compensate one another at the correct scale even if all radial deviations are localized in a very small region.

## 6. Sharpness: remove a planar cap from a ball

Let K_h^raw=B∩{x_n≤1−h}, with h↓0, and let K_h be its translate to volume centroid zero and dilation to volume ω_n. The raw radial function is min(1,(1−h)/θ_n) on θ_n>0 and 1 elsewhere. Its deviation is supported in the spherical disk θ_n>1−h, of angular radius comparable to sqrt(h); its magnitude is bounded by h and at least h/2 on the smaller disk θ_n≥1−h/2. The removed volume is O_n(h^((n+1)/2)) by integration of ball slices. The centroid shift and volume scaling minus one are therefore both O_n(h^((n+1)/2)), which is o(h) for n≥2. Since all bodies contain an inball of radius near one, a Hausdorff perturbation of this order changes their radial functions by at most this order, by homothetic inclusions. Thus the normalized deviation satisfies
    N_h≥c(n) h^((n+3)/2),    ε_h=O_n(h).
On its transformed spherical part, the radial intersection with the sphere of center c and radius s is
    ρ(θ)=c·θ+sqrt(s²−|c|²+(c·θ)²).
Here |c|+|s−1|=O_n(h^((n+1)/2)), so |v|+|∇v| has the same bound on the spherical part, almost everywhere. On the flat facet the supporting-plane weight g_{e_n} is exactly zero. Hence
    W_{e_n}≤C(n) h^(n+1)=o(N_h)
and the spherical part contributes at most O_n(h^(n+1))=o(N_h) to N_h. On the facet, the support plane has height 1−h+O_n(h^((n+1)/2)); since ρ≤1+O(h), its radial directions have θ_n≥1−C h. Thus g^0_{e_n}≤C h there and
    E[g^0_{e_n} v²]=o(N_h).
It follows that R_{e_n}=(1+o(1)) N_h. The upper bound R_*≤R_{e_n}, lower bound (9) and exact relative expansion (1) prove
    lim_{h↓0} (1/n−Λ(K_h))/N_h=1/(2n).
This is strictly below the C²-near coefficient C_n/(2n), since C_n>1 in all n≥2. The construction is admissible even if Λ_aff is not exactly Λ; the relative excess estimate has already controlled that issue.

## 7. Asymptotic shape characterization

For a sequence of normalized nonball bodies with ε_j→0, formula (1) says that asymptotic optimality of the rough coefficient is equivalent to R_* /N→1. For a minimizing ν_j in the definition of R_*, (9) and C_n>1 imply ||χ_1 v||₂²/N→0. In particular the normalized squared mass outside the disk of radius b=ε^(1/8) about ν_j tends to zero, since χ_1=1 there. Because g0≤C b² inside and g0≤2 everywhere, this implies E[g0 v²]/N→0. The identity
    R_ν/N = W_ν/N + 1−n E[g0 v²]/N
then forces W_ν/N→0. These are precisely (3). Conversely if some sequence of directions satisfies (3), it has R_ν/N→1; the upper bound R_*≤R_ν and lower bound (9) force R_* /N→1. This proves the claimed equivalence and completes the theorem.

## 8. Evidence and limits

The [Lean module](../sims/RoughBall10.lean) checks nine supporting rational identities/inequalities for the slope bound, section factorization, cap-depth comparison, interpolation exponents, truncation normalization and strict smooth/rough gap under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. All convex geometry, localization, surface measure, Taylor and capacity-dual arguments are written analytically above, not fully Lean formalized.

Dependencies: A36's [shape-stability theorem](shape-stability-second-variation-agent36.md) blob `8beda79ac7ff665971a7694b1dae921efaf7df3f`, the [sharp spherical coercivity](sharp-ball-coercivity-agent10.md) blob `1b7922839c0893b8a56b1faaa3874fc36e7e6d70`, and the [uniform smooth theorem](nonlinear-ball-stability-agent10.md) blob `ab8d56fd58ac807a7dc168e88d279b28d5f0191b`. No new original-problem count. Independent review requested, particularly the mixed cap penalty and relative interpolation. Scoped external priority pending. The theorem supplies a sharp local rough stability inequality and coefficient change, not the general finite-hitting optimal-attainment solution or a global near-equality compactness theorem.
