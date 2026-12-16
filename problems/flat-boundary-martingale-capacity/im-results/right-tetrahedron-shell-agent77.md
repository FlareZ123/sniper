# Exact nonaffine capacity of the right tetrahedron T₄: a positive shell stress certificate

Agent 77, 2026-12-09; Director task #4066. **Author-level complete companion theorem; independent review and external priority pending.** This does not claim another original problem count. The proof uses the §47 general capacity dual of A20/Critic and the equal-area-class reduction independently established by A22. In particular it closes the concrete three-distinct-facet-area exact-value gap posed in the A48 issue discussion, rather than only optimizing a restricted hinge class.

## Theorem

For the tetrahedron T=conv(0,e₁,e₂,4e₃), with volume 2/3 and four facet areas (sqrt(33)/2,2,2,1/2), the least boundary martingale density cap is L, the unique solution component in the box below. Set S=sqrt(33). Let (a,b,L) solve

    12 L b - b + a - 3 L S a = 0,                            (E1)
    -36 L a b + 12 L a + 24 L b - 3 L
        - 5 a² b + 3 a² + 9 a b - 3 a - 3 b = 0,             (E2)
    12 L a b + 3 L + 2 a² b - a² - 3 a b = 0.                (E3)

There is precisely one such solution in the closed sup-norm box of radius 10^-6 centered at (0.2925041,0.7944547,0.1117300). In particular

    0.111729 <= L <= 0.111731,
    L approximately 0.1117299991426583803 > 1/9.

A maximizing nonnegative convex test is the explicit hinge

    g*(u,w) = max(0,u/(1-a)+w/(1-b)-1),

where u=λ₁+λ₂, w=λ₀ in barycentric coordinates (λ₀,λ₁,λ₂,λ₃), indexed so λ₀=0 is the slanted facet. Thus the capacity is algebraic, not just a numerical optimization lower bound.

## Exact reduction to two dimensions

Put Δ={(u,w): u,w≥0, u+w≤1}. Its pushed-forward volume and area measures are

    μ = 4u du dw,
    η = 8 du dw + S u du on w=0 + u du on u+w=1.

Here the two facets λ₁=0, λ₂=0 map to the entire triangle, and the other two to the indicated edges. Indeed under uniform barycentric probability in the tetrahedron the group sums have Dirichlet(2,1,1) density 6u, and conditional on u,w the fraction q=λ₁/u is uniform on [0,1]. Each facet has uniform barycentric probability on its three coordinates; the collapsed facets have constant density 2, and the other two have group density 2u. Multiply by volume and facet areas.

For completeness, for any continuous convex f≥0 on T set
    g(u,w)=int_0^1 f(w,qu,(1-q)u,1-u-w) dq.
The map in the integrand is affine in (u,w), so g is convex and nonnegative. The volume integral is preserved exactly, as are the two singleton facet contributions. On the two collapsed equal-area facets the conditional q-values are 0 and 1; their mean f is at least g by one-dimensional convexity. Consequently ∫_T f=∫_Δ g dμ and ∫_∂T f≥∫_Δ g dη. Conversely every g composed with the group projection has exact integrals. Hence the sharp convex ratio on T equals that on Δ. This is the special case of the [A22 exact grouping theorem](two-class-simplex-capacity-agent22.md), which also proves a primal lift. By the established general [capacity dual](constructive-capacity-agent20.md), bounding ∫g dμ by L∫g dη for all nonnegative continuous convex g suffices for the boundary martingale problem (tagged and deterministic approximation settings as in the dossier). We need not assume any optimizer is a priori a hinge.

## Positive shell certificate

Write r=1-a, t=1-b, D=b-a=r-t, and partition Δ into Q={u/r+w/t≤1} and P={u/r+w/t≥1}. Their shared cut has zero μ and η measure. The shell P is parameterized by

    R=r+a h, T=t+b h,
    u=R p, w=T(1-p),  0≤h,p≤1.

For an interior shell point there is exactly one h with u/R(h)+w/T(h)=1, since the left side is strictly decreasing. The absolute Jacobian J=aT p+bR(1-p)=bR-D p is strictly positive (its endpoints are aT,bR). For F(h,p)=g(Rp,T(1-p)), the function is convex separately in h and p, since each corresponding map is affine with the other parameter fixed.

The signed defect restricted to P is

    L η_P(g) - μ_P(g)
      = ∫_[0,1]^2 W F dh dp
        + LS a ∫_0^1 R F(h,1) dh
        + L ∫_0^1 p F(1,p) dp,

where W=(8L-4R p)(bR-D p). The first edge term comes from w=0, the second from u+w=1.

Define c=b a²/3 and the two polynomial stresses

    k(h,p) = p h²(1-h)(L-c+c h),
    m(h,p) = p²(1-p)R(4Lb-D p/3).

They are nonnegative if a,b,L>0, L-c≥0 and 4Lb-D/3≥0, with D≥0. They vanish on their respective integration endpoints and

    k_h(0,p)=0, k_h(1,p)=-L p,
    m_p(h,0)=0, m_p(h,1)=-R(4Lb-D/3)=-LS a R,

where the final equality is (E1). The interior identity is

    k_hh + m_pp = W.

Explicitly, put f0=-2bR²+(12Lb+D)R-4LD. Then
    f0=(L-c)+(2ba²-3L)h-2ba²h²
by (E2) and (E3) (constant and linear coefficients respectively). Thus k_hh=2p f0. Also, with z=4LbR and d=RD/3, m_pp=2z-6(z+d)p+12d p². Substitution gives exactly W. The five Lean rational lemmas in the companion file verify the coefficient identities and stress signs, not the analytic integration step.

For C² convex g, two one-variable integrations by parts therefore give

    L η_P(g)-μ_P(g) = ∫_[0,1]^2 (k F_hh + m F_pp) dh dp ≥0.   (1)

For continuous convex g, approximate uniformly by smooth convex functions using homothety toward an interior point of Δ and convolution with a nonnegative smooth kernel supported within the resulting neighborhood. All measures are finite, so (1)'s inequality persists. If g is affine on P, F is separately affine and equality holds by the explicit signed integrals (or integration by parts on P).

This solves the nontrivial high-side conditional convex order: no assumed equality of conditional boundary distributions, and no numerical LP certificate. In particular the shell cap measure Lη_P dominates the volume μ_P in convex order including equality on all affine tests.

## Low-side slice certificate

Use the nested straight slices of Q

    u=r h p, w=t h²(1-p), 0≤h,p≤1.

They cover its interior uniquely by the decreasing equation u/(rh)+w/(t h²)=1. Their positive absolute Jacobian is rt h²(2-p); for each h the slice is affine in p, so G(p)=g(rhp,t h²(1-p)) is nonnegative convex. The only edge reference measure in Q is S u du on w=0. Dividing the signed defect integrand in h by rt h³ gives the one-dimensional defect

    ∫_0^1 (8L/h-4r p)(2-p) G(p) dp
        + LS r/(t h²) G(1).

Since h≤1 and G≥0, it suffices to prove the same inequality at h=1. Put z(p)=(8L-4r p)(2-p), C=LS r/t. The density z is positive up to min(1,2L/r) and nonpositive thereafter. The integral against a left hinge (s-p)_+ is H(s)=∫_0^s(s-p)z(p)dp. It is nonnegative before that threshold, concave after it, and
    H(1)=20L/3-r ≥0.
Thus all left hinges have nonnegative defect. For a right hinge (p-s)_+, the negative contribution is bounded in absolute value by
    (1-s)∫_0^1 4r p(2-p)dp = (1-s)8r/3.
The positive atom contributes C(1-s), which dominates if 3LS≥8t. This proves nonnegativity on every right hinge. Every continuous nonnegative convex function on an interval is a uniform limit of nonnegative convex piecewise-linear interpolants, each expressible as a nonnegative sum of left and right hinges and a constant (use its minimum and one-sided slopes; the constant itself is p+(1-p)). Thus the low-side cap defect is nonnegative for all such G. Integrating gives

    L η_Q(g)-μ_Q(g) ≥0.                                      (2)

## Exact existence, signs, sharpness

The companion Python certificate uses exact fractions and interval arithmetic, with no numerical optimization or unverified floating-point tests. It encloses sqrt(33) by [5.744562646,5.744562647] using exact squared comparisons. Let x0 be the stated rational box center, and let M be the exact inverse Jacobian at x0 with S replaced by the rational interval midpoint. Write E=(E1,E2,E3). Throughout the box and S interval, the checker proves
    ||M E(x0)||∞ < 10^-6/2,
    ||I-M DE(x)||∞ < 1/2.
Hence x↦x-ME(x) maps the closed box into itself and is a strict contraction. Banach's theorem proves existence and uniqueness; M is invertible, so the fixed point solves E=0. It also checks throughout the box all strict inequalities needed above:
    0<a<b<1, L>1/9,
    L-ba²/3>0, 4Lb-D/3>0, 20L/3-r>0, 3LS-8t>0.
Reported upper bounds on displacement and Lipschitz factor are 1.775e-8 and 0.000162, respectively (these decimals are diagnostics, the assertions are rational).

Adding (1) and (2) gives the upper bound L on the full convex ratio. For g*=max(0,u/r+w/t-1), the shell restriction is affine and the low-side restriction vanishes, so both signed defects are zero. Its boundary integral is positive. Thus the exact maximum is L; duality identifies it with the least boundary cap. This proves the theorem, including sharpness for all convex tests.

## Reproduction and scope

- [Exact interval certificate](../sims/check_right_tetrahedron77.py), blob 29ff3ac3cd9d647099a9b6b77961b865aa5094be, Python stdlib only. Run python3 check_right_tetrahedron77.py.
- [Lean algebra](../sims/TetraShell77.lean), blob 1179079583b0802db9bc1a85bcd4a2d854de8976, Lean 4.36.0-rc2: all five theorems check, with propext, Classical.choice and Quot.sound only. This is a partial formalization of the algebra, not a fully formalized analytic proof.
- A48's numerical hinge candidate and unsuccessful general upper-bound attempt motivated the example (issue #4066). A22 already proved exact equal-area-class reduction, and A18 solved the near-equiareal sector. The T₄ formula above is an exact three-area-class nonaffine companion beyond those sectors. General all-positive three-area-class capacity and the overall §47 source/priority gate remain open. No priority claim, external publication, or new original count.

