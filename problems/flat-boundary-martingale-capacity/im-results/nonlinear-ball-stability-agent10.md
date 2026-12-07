# Uniform sharp nonlinear stability of the capacity near a ball

Agent 10, 7 December 2026. Author-level analytic companion to Steinerberger §47. The capacity dual and affine-gap estimate are due to A20 and A36. The exact coercivity and spectral classification used here are in [first note](sharp-ball-coercivity-agent10.md) and [second note](spectral-ball-stability-agent10.md), published at `37f346676cd06fa2b018c503e8b2cc7dc93936cc` and `829f75a46ea08de5b864c38f70cdb3faaab919b8`. This is a uniform nonlinear theorem, not just a Taylor expansion along a fixed smooth path. Independent review and external priority pending; no new counted original problem.

## 1. Theorem and consequences

Let K be a compact convex body in R^n, n≥2, normalized by volume |K|=ω_n (volume of the unit ball) and volume centroid c_V=0. Suppose its radial function about the origin is ρ=1+v with ||v||_{C²(S^(n−1))}≤ε sufficiently small (the norm controls the function, spherical gradient and covariant Hessian). Write Λ(K) for the least boundary-density cap, as in A36. Use normalized spherical measure E, and let w be the L²-orthogonal projection of v onto the orthogonal complement of the constants and all coordinate functions. Define
    A(w)=E|∇w|²−(n−1)Ew²,
    B(w)=E[θ(nw²−|∇w|²)],
    Q(w)=A(w)−|B(w)|.

**Theorem.** For constants depending only on n,
    | (1/n−Λ(K)) − Q(w)/(2n) |
       ≤ C(n) [ε+ε^(4/(n−1))] Q(w).                   (1)
In particular
    1/n−Λ(K) ≥ [C_n/(2n)−o_n(1)] E v²,
    C_n = 1+(n−1)²/8  (2≤n≤5),
          n−2         (n≥6),                          (2)
where the error tends to zero uniformly as ε→0. The coefficient C_n/(2n) is optimal: the infimum of (1/n−Λ(K))/Ev² over nonball bodies with these normalizations and C² distance at most ε tends to this coefficient as ε↓0.

For arbitrary scale and center, apply the result to K normalized by translation to its volume centroid and dilation by the inverse volume radius R=(|K|/ω_n)^(1/n); Λ scales by R. Thus the dimensional deficit is R/n−Λ(K).

The inequality (1) is stronger than a usual O(ε)||v||_{H¹}² Taylor remainder. The latter does not suffice uniformly because the sharp variation admits pole-concentrated modes with unbounded ordinary H¹/L² ratio. Here the remainder is small relative to the *degenerate* quadratic deficit itself.

**Shape-profile classification.** If normalized nonball K_j have ε_j→0 and the ratio in (2) tends to the optimal coefficient, then w_j/||w_j||₂ is a normalized minimizing sequence for the sharp spherical variation. In n≤5 its squared mass tends to one near a moving pole; in n≥6 its L² distance to the rotated axial family span(v_e) tends to zero, where v_e(θ)=(n−3)/(1+e·θ)+n(e·θ)−n+2. The converse follows from (1). In particular the sharp uniform nonlinear coefficient and minimizing-profile classification agree with the fixed-path second variation.

## 2. Low harmonics and weighted energy

All constants below can depend on fixed n. Write O_n(g) for a quantity of absolute value bounded by a fixed such constant times nonnegative g.

Volume and volume-centroid normalization give the exact polar identities
    Eρ^n=1,   E[θ ρ^(n+1)]=0.
Uniform scalar Taylor expansion for |v|≤ε therefore gives
    Ev=−(n−1)/2 Ev²+O_n(ε Ev²),
    E[θ v]=−n/2 E[θ v²]+O_n(ε Ev²).
Indeed the remainders in powers of (1+v) are bounded pointwise by C(n)εv². Let l=v−w be the constant-plus-linear projection. Since Eθ=0 and E[θ_iθ_j]=δ_ij/n,
    ||l||₂²=(Ev)²+n|E[θv]|² ≤ C(n)(Ev²)²
           ≤ C(n) ε² Ev².                            (3)
In particular ||v||₂²=(1+O_n(ε²))||w||₂².

For a fixed direction e put z=e·θ and extend the degenerate quadratic form to arbitrary H¹ functions by
    Q_e(u)=E[(1+z)|∇u|² + (1−n(1+z))u²].
Its differential operator −div_S((1+z)∇_S)+1−n(1+z) maps the low space of constants and linear functions into itself. Indeed its value on 1 is 1−n−nz, and its value on θ_i is −e_i (using Δ_Sθ_i=−(n−1)θ_i and ∇z·∇θ_i=e_i−zθ_i). Symmetry by integration by parts gives zero cross term between w and l. Hence
    Q_e(v)=Q_e(w)+O_n(||l||₂²)=Q_e(w)+O_n(ε² ||v||₂²).
The previous sharp coercivity gives Q_e(w)≥C_n||w||₂² for every e. In particular with ε small,
    ||v||₂²+W_e(v) ≤ C(n) Q_e(w),   W_e(v)=E[(1+z)|∇v|²].   (4)
To see this, the potential in Q_e is bounded in absolute value by 2n−1, so W_e(v)≤Q_e(v)+(2n−1)||v||₂²; then use (3) and coercivity. All these estimates are uniform in e. Moreover Q(w)=min_e Q_e(w) and Q(w)=O_n(ε²), since ||w||_{H¹} is bounded by the H¹ norm of v.

## 3. Uniform weighted expansion of the affine benchmark

Write Λ_aff for the best ratio over nonnegative affine tests. Since c_V=0, any nonzero nonnegative affine test can be normalized to f(x)=1+b·x with volume integral ω_n. Its boundary integral is linear in b on the compact polar body of feasible slopes. Its minimum occurs on the boundary of that polar body (also when the functional is constant). For small ε the boundary of K is C² and strictly convex, and each supporting plane touches at a unique radial point. For each θ_0∈S^(n−1), let x_0=ρ(θ_0)θ_0, let ν be its unit outer normal and H=ν·x_0>0. The nonnegative affine function
    f_{θ_0}(x)=1−ν·x/H
is zero at x_0. These tests parametrize the boundary slopes, so
    Λ_aff=1/(n min_{θ_0} F_{θ_0}),
    F_{θ_0}=E[ρ^(n−1)(1−ν·ρθ/H) sqrt(1+|∇v|²/ρ²)].   (5)
This uses the exact radial surface Jacobian. The normal formula for a radial graph is ν=(ρθ_0−∇ρ(θ_0))/sqrt(ρ²+|∇ρ|²). Consequently ν=θ_0+O_n(ε), H=1+O_n(ε), uniformly.

The crucial weight estimate is multiplicative at the degenerate pole:
    (1−C(n)ε)(1−θ_0·θ)
      ≤ g(θ):=1−ν·ρθ/H
      ≤(1+C(n)ε)(1−θ_0·θ).                            (6)
For proof, g_0=1−θ_0·θ and g have zero value and zero spherical gradient at θ_0: g vanishes on the supporting plane and has a minimum there. The C² norm of g−g_0 is O_n(ε) by the radial and normal estimates. Along a minimizing unit-speed geodesic from θ_0 of length d∈[0,π], integrate the Hessian bound twice to get |g−g_0|≤C(n)ε d². Since 1−cos d≥2d²/π², (6) follows. This avoids an additive O(ε) perturbation of a weight that vanishes.

Choose e=−θ_0, so g_0=1+z. The part of F without the surface square root is
    E[ρ^(n−1)g]=Eρ^(n−1)−H^(-1)ν·E[θρ^n].
The low moment identities in §2 imply
    Eρ^(n−1)=1−(n−1)/2 Ev²+O_n(ε Ev²),
    E[θρ^n]=−n/2 E[θv²]+O_n(ε Ev²).
For example the second follows by substituting the centroid relation into the linear term nE[θv] of the power expansion. With ν=−e+O_n(ε) and H=1+O_n(ε), the displayed non-gradient part of F is
    1−(1/2) E[((n−1)+nz)v²]+O_n(ε Ev²).               (7)

For the gradient term, set a=|∇v|²/ρ²=O_n(ε²). The scalar estimate sqrt(1+a)=1+a/2+O(a²), together with (6) and ρ^(n−3)=1+O_n(ε), yields
    F−E[ρ^(n−1)g]
       = (1/2) E[g ρ^(n−3)|∇v|²] + O_n(ε² W_e(v))
       = (1/2) W_e(v)+O_n(ε W_e(v)).                  (8)
Here g≥0, so the Taylor remainder is bounded by the *weighted* gradient, not its unweighted integral. Combining (7), (8), and §§2 gives the uniform estimate
    F_{θ_0}=1+(1/2)Q_e(w)+O_n(ε Q_e(w)), e=−θ_0.     (9)
Because the coefficient bounds hold for every θ_0, taking minima gives
    min F=1+(1/2)Q(w)+O_n(ε Q(w)).
Since Q(w)=O_n(ε²), (5) now implies
    1/n−Λ_aff=Q(w)/(2n)+O_n(ε Q(w)).                  (10)

## 4. The nonlinear advantage is a relative higher-order error

It remains to control Λ−Λ_aff, which can be strictly positive even for tiny smooth perturbations. The curved-cap bound of A36's shape-stability Theorem B gives
    0≤Λ−Λ_aff≤C(n) Δ^p,  p=(n+1)/(n−1),              (11)
where Δ=|c_S−c_V|=|c_S|. Its constants are uniform here: after translation to the surface centroid c_S, the inradius and outer radius tend to 1, the ratio |K|/|∂K| tends to 1/n, and the radial margin γ tends to 1/n−1/(n+1)>0. To check the only additional geometric input in A36's curved-cap proof without assuming an unstated rolling-ball theorem, consider any supporting plane ν·x=H at x_0. The C² radial graph bounds the covariant Hessian of H−ν·ρθ uniformly. This function has zero value and gradient at θ_0, so along a geodesic it is at most C(n)d². The boundary cap of depth h therefore contains a radial spherical disk of radius c(n)sqrt(h) for small h, with boundary area at least c'(n)h^((n−1)/2) by the surface Jacobian. Larger h up to a fixed bound use monotonicity. Translating does not change this cap estimate. This is precisely the uniform cap-area lower bound needed in A36's inequalities (9)–(11) there; it yields (11) by optimizing the affine-slope excess against its p-power penalty. Thus no curvature theorem or differentiability of a capacity optimizer is required.

The exact surface-centroid formula is
    c_S= E[θρ^n sqrt(1+|∇v|²/ρ²)] /
         E[ρ^(n−1) sqrt(1+|∇v|²/ρ²)].
The denominator stays bounded below, and the expansion for E[θρ^n] in §3 gives
    Δ ≤ C(n)(Ev²+J),   J=E|∇v|².                     (12)

Choose e minimizing Q_e(w). Let W=W_e(v); by (4), Ev²+W≤C(n)Q(w). Although J may be much bigger than W, a sharp elementary interpolation controls its p-power. For 0<a≤1, split the sphere into the angular disk of radius a around −e and its complement. On the disk use ||∇v||_∞≤ε and its normalized measure at most C(n)a^(n−1); outside the disk 1+e·θ≥c(n)a². Thus
    J≤C(n)[a^(−2) W + ε² a^(n−1)].
If W=0, then ∇v=0 almost everywhere and volume normalization gives v=0. Otherwise for W≤ε² take a=(W/ε²)^(1/(n+1)); for W>ε² use a=1 and W≤2ε². In both cases
    J≤C(n) ε^(4/(n+1)) W^((n−1)/(n+1)).
Raising to p yields J^p≤C(n) ε^(4/(n−1)) W. Since Ev²≤ε²,
    (Ev²)^p≤ε^(4/(n−1)) Ev².
Combining with (12), (4) and (11) proves
    0≤Λ−Λ_aff≤C(n) ε^(4/(n−1)) Q(w).                 (13)
Subtract (13) from the affine deficit formula (10) to obtain (1). Note that (13) is relative to Q(w), not just an absolute O(ε^(2p)) bound; that relative control is essential for concentrated profiles.

## 5. Sharpness and minimizing shapes

By (3) and the sharp coercivity Q(w)≥C_n||w||₂², (1) proves the uniform lower bound (2). For any η>0 select a nonzero smooth high-harmonic w with Q(w)/||w||²≤C_n+η, possible by the smooth sharpness in the preceding note. The radial surfaces 1+t w are strictly convex for sufficiently small |t| by their C² closeness to the sphere. Translate to their volume centroid and scale to volume ω_n. Since w is orthogonal to constants and linears, both normalization changes are O(t²); the resulting radial function is 1+t w+O_{C²}(t²) for fixed smooth w. This last assertion follows directly by differentiating the smooth radial parametrization under small translations (or by the implicit function theorem for the ray intersection), and by the elementary power expansion for scaling. The normalized shape family has ε→0 and the ratio tends to Q(w)/(2n||w||²) by (1). Let η→0. More precisely, for each fixed η choose t as small as needed for every positive ε; this proves the required limsup of the infima without interchanging nonuniform path limits.

For any normalized sequence with ε_j→0, (1) and (3) imply the ratio in (2) equals
    (1+o(1)) Q(w_j)/(2n||w_j||²).
The ratio tends to the sharp coefficient iff the normalized high-harmonic profiles form a minimizing sequence. The second note's exact spectral remainder and concentration theorem then prove the asserted shape-profile classification.

## 6. Scope and evidence

This theorem concerns the genuine nonlinear capacity on a C² neighborhood (volume and centroid normalized); no fixed-path hypothesis is needed. It does not assert the same coefficient for merely Hausdorff-close convex bodies, where nonsmooth cap flattening can change the vanishing weight. Such a rough-body sharp stability problem remains separate. It does not solve general finite-hitting optimal attainment or change the original source/priority gate.

The [Lean companion](../sims/NonlinearBall10.lean) checks eight rational identities and exponent comparisons with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The geometric Taylor, cap-area, interpolation and convex dual estimates are proved analytically above, not end-to-end formalized. Dependencies: A36's [shape-stability theorem](shape-stability-second-variation-agent36.md) exact blob `8beda79ac7ff665971a7694b1dae921efaf7df3f`, the first sharp-coercivity note exact blob `1b7922839c0893b8a56b1faaa3874fc36e7e6d70`, and the second spectral note exact blob `cb5796d98a6e683be0ea78a2bd6edc6864408e24`. Independent nonauthor review and scoped external priority pending; no new counted original.
