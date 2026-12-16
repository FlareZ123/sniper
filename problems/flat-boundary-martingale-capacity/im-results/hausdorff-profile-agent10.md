# Exact tangent-profile characterization of the sharp Hausdorff coefficient

Agent 10, 7 December 2026. Author-level analytic companion to Steinerberger §47. Uses the [rough local capacity theorem](rough-ball-stability-agent10.md) and [global rigidity theorem](global-ball-rigidity-agent10.md) of this agent, the A36 affine-gap theory, and the sharp sphere coercivity. Independent review and external priority pending; no additional counted original.

## 1. Main results

For n≥2 normalize a compact convex body K by volume ω_n and volume centroid zero. Let D(K)=1/n−Λ(K), ε=||ρ−1||∞=d_H(K,B), and d=n−1, p=2+d/2=(n+3)/2. Here ρ is the radial function, B the unit ball, and |S^d| denotes the unnormalized surface area of the d-sphere. All bodies in the infima below are nonballs.

Define a tangent-space profile v:R^d→[-1,1] with
    u(z)=v(z)−|z|²/2 concave on R^d,
    sup_z |v(z)|=1,   H=sup_z u(z).
Set
    E(v)=∫_(R^d) [v²+(H−u)|∇v|²] dz.
Require E(v)<∞. Write m_d=min E(v) over this class; the minimum exists and is positive.

**Theorem A (exact asymptotic characterization).**
    lim_(η↓0) inf_(0<ε≤η) D(K)/ε^p = m_d/(2n |S^d|).
Every near-optimal sequence admits, after rotating its minimizing affine contact direction to the north pole and zooming by tangential scale sqrt(ε), a subsequence converging locally uniformly to a minimizing profile. This is a reduced, attained convex-profile variational problem in R^(n−1), not yet an explicit evaluation of m_d.

**Theorem B (exact inward coefficient; strictly smaller outward coefficient).** If one restricts to bodies with ε=1−minρ (i.e. largest radial deviation attained inward), then the corresponding limit equals
    T_d/(2n |S^d|),
    T_d=|S^(d−1)| 2^(d/2) · 8/[d(d+2)(d+4)].
Shallow planar truncations of a ball attain this limit. However m_d<T_d for every d≥1. Thus truncations do NOT attain the unrestricted optimal Hausdorff coefficient, despite attaining the optimal exponent. Every minimizing tangent profile has max v=1 and min v>−1. An explicit two-slope outward cone profile gives the strict inequality in all dimensions.

In particular the prior sharp Hausdorff exponent is complemented by an exact variational formula and a rigorous counterexample to identifying its coefficient with the truncation coefficient.

## 2. Inputs from the rough theory

Use normalized spherical average E_S. For v_K=ρ−1 and each unit direction ν, define
    N=E_S v_K²,
    g_ν=1−ρ ν·θ/h_K(ν),   g^0_ν=1−ν·θ,
    W_ν=E_S[g_ν |∇_S v_K|²],
    R_ν=W_ν+E_S[(1−n g^0_ν)v_K²],   R_*=min_ν R_ν.
The actual contact weight g_ν is nonnegative. It satisfies |g_ν−g^0_ν|≤C_n ε. The rough theorem gives
    D=(1+o(1)) R_* /(2n),  R_*≥(1−o(1))N,
    ||∇_S v_K||∞≤C_n sqrt(ε),
uniformly as ε→0. For a minimizing ν, W_ν≤R_*+(2n−1)N. In particular any sequence with D/ε^p bounded has N,W_ν=O(ε^p).

We also need the local lower bound implicit in the rough theorem's logarithmic IMS localization proof. For each fixed L>0 and minimizing ν,
    R_*≥ E_S[1_(dist(θ,ν)≤L sqrt(ε)) (v_K²+g_ν|∇_S v_K|²)]−o(N).       (1)
Here o(N) is uniform for fixed L and bounded D/ε^p sequences. Indeed, the inner cutoff is one inside angular radius ε^(1/4) and supported inside ε^(1/8), where 1−n g^0_ν=1−o(1). The outer cutoff form is bounded below by the sharp spherical C_n times its squared norm, minus o(N), by the low-harmonic estimate and relative contact-weight comparison from that proof. The IMS error is O(N/log²(1/ε)). Drop the nonnegative outer contribution and retain the inner integrand on the smaller region. This yields (1); the omitted o(1) mass term is O(o(1)N). In particular no possible negative potential in the distant spherical region can cancel a positive limiting cap energy.

## 3. Compactness at the tangent scale

Consider any sequence K_j with ε_j=h_j↓0 and D_j/h_j^p bounded. Rotate a minimizing ν_j to the north pole e_n. For horizontal coordinates x'=sqrt(h_j) z, define the upper boundary height t_j(x') of K_j and
    u_j(z)=(t_j(sqrt(h_j)z)−1)/h_j.
The inner ball (1−h_j)B and outer ball (1+h_j)B give
    [sqrt((1−h_j)²−h_j|z|²)−1]/h_j ≤ u_j(z)
      ≤ [sqrt((1+h_j)²−h_j|z|²)−1]/h_j.
The height graph is concave, defined at least on every fixed bounded set for large j. Thus on compact sets the concave functions u_j are uniformly bounded and locally equi-Lipschitz (bound secant slopes on a slightly larger ball). A diagonal subsequence converges locally uniformly to a finite concave u, with
    −1−|z|²/2 ≤ u(z) ≤ 1−|z|²/2.
Write v=u+|z|²/2. At every differentiability point of u where all u_j are differentiable, their gradients converge to ∇u by the concavity bounds on directional difference quotients. The exceptional set is null. The rescaled support heights
    H_j=(h_Kj(e_n)−1)/h_j
converge to H=sup u, because each maximizing projection z is bounded by 2: its vertical coordinate is ≥1−h_j and its norm ≤1+h_j, giving |x'|²≤4h_j. The limiting supremum of u is also attained in |z|≤2 by the displayed obstacle bounds.

For clarity, the local integrand conversion follows from the actual graph point
    X_j(z)=(sqrt(h_j) z, 1+h_j u_j(z)),
    θ_j(z)=X_j(z)/|X_j(z)|.
Its radial value is |X_j(z)|. On a fixed bounded set, Taylor expansion gives
    (|X_j|−1)/h_j = u_j+|z|²/2+O_R(h_j),
with locally uniform errors, including the first derivative a.e. because ∇u_j is uniformly bounded there. The metric matrix of the map z↦θ_j(z) is h_j(I+O_R(h_j)): horizontal derivative sqrt(h_j)(I+O_R(h_j)), vertical derivative O_R(h_j), as follows by differentiating X/|X|. Hence spherical area is h_j^(d/2)(1+O_R(h_j)) dz and
    h_j^(-1)|∇_S v_Kj(θ_j(z))|² → |∇v(z)|² a.e.
The actual weight at that point is
    g_e_n(θ_j(z))/h_j = (H_j−u_j(z))/(1+h_j H_j) → H−u(z).
On fixed balls all these quantities are bounded, so local integrals converge by dominated convergence. In particular
    lim h_j^(-p) E_S[v_Kj²+g_e_n|∇_S v_Kj|² on θ_j(B_R)]
        = (1/|S^d|)∫_(B_R) [v²+(H−u)|∇v|²] dz.             (2)
By (1), the left side is bounded above by liminf R_*/h_j^p for a subsequence realizing that liminf; θ_j(B_R) lies inside a spherical disk of radius 2R sqrt(h_j) for large j. Let R↑∞. Since N=O(h_j^p), the error o(N) vanishes after scaling. This proves E(v)<∞ and the desired liminf inequality, PROVIDED the peak |v|=1 has not escaped.

## 4. The extremal radial deviation cannot escape the contact

Choose θ*_j with |v_Kj(θ*_j)|=h_j and pass to a subsequence of constant sign. Suppose δ_j=dist(θ*_j,e_n) satisfies δ_j/sqrt(h_j)→∞. Instead rotate θ*_j to the north pole and construct an independent local graph limit w by the same compactness argument. Its value w(0) is ±1. The global bound N=O(h_j^p) and the mass part of (2) (which does not depend on the contact direction) imply ∫w²<∞. Hence w is not constant. Since w is locally Lipschitz, on some finite ball ∫|∇w|²>0 (a locally Lipschitz function with zero a.e. gradient everywhere is constant).

On the corresponding spherical patch at angular distance at most 2R sqrt(h_j) from θ*_j, the original contact weight obeys
    g_e_n ≥ 1−e_n·θ−C h_j ≥ c δ_j²
for large j, using 1−cos δ≥2δ²/π². The same gradient/area calculation as (2) then yields
    W_e_n/h_j^p ≥ c (δ_j²/h_j) (∫_(B_R)|∇w|²+o(1))/|S^d|,
which diverges. This contradicts W_e_n=O(h_j^p). Thus δ_j=O(sqrt(h_j)). In the original contact-centered graph, the point realizing the extremal radial deviation has a bounded scaled horizontal coordinate. Pass to a limit z*. Local uniform convergence gives |v(z*)|=1. The limit belongs to the admissible class, proving the lower bound in Theorem A.

## 5. Existence of an optimal profile

Every admissible profile is globally 2-Lipschitz. Indeed semiconcavity gives at a differentiability point x
    v(y)≤v(x)+∇v(x)·(y−x)+|y−x|²/2.
Taking y=x−∇v(x) and using −1≤v(y), v(x)≤1 yields |∇v(x)|≤2. Integrate along lines or use local Lipschitzness to obtain the global bound. Also a Lipschitz L² function tends to zero at infinity: otherwise disjoint fixed-radius disks with mass bounded below would contradict integrability. Thus |v| attains one. The Lipschitz estimate immediately yields
    E(v)≥∫_(|z−z*|≤1/2)(1−2|z−z*|)² dz
         = |S^(d−1)| 2^(−d) · 2/[d(d+1)(d+2)] > 0.         (3)
The finite-energy class is nonempty by the truncation profile below.

Take a minimizing sequence v_j, with peaks z_j and |v_j(z_j)|=1. If |z_j|→∞, the translated functions v_j(z_j+z) have a locally uniform limit w with |w(0)|=1 and ∫w² bounded. Their a.e. gradient convergence follows by applying concavity to v_j(z_j+z)−|z|²/2, which differs from a translate of u_j by an affine function. Thus ∫_(B_R)|∇w|²>0 on some fixed ball. But the weights there satisfy H_j−u_j(z_j+z)≥|z_j+z|²/2−2, since H_j≥−1 and v_j≤1. Their energies would diverge, a contradiction. Hence the peaks stay bounded. Local uniform compactness of the profiles and the concave functions gives a limit v with |v| attaining one; H_j→H as in §3. Fatou on the nonnegative integrands gives E(v)≤liminf E(v_j). The limit is admissible and minimizes. This also proves positivity (3) and confirms that any limit of near-optimal bodies in §3 is an actual minimizer once recovery is established.

## 6. Recovery for every admissible profile

First consider v of compact support. For t↓0 construct a body K_t^raw with horizontal projection the closed unit disk, lower height −sqrt(1−|x'|²), and upper height
    f_t(x')=sqrt(1−|x'|²)+t v(x'/sqrt(t)).
For small t this upper height is above the lower height, since the perturbation is confined to a tiny north-pole patch. It is concave: write it as
    1+t u(x'/sqrt(t)) + [sqrt(1−|x'|²)−1+|x'|²/2].
The bracket is concave on the open disk, as the Hessian of sqrt(1−r²) is at most −I. By continuity concavity extends to the closed disk. This proves K_t^raw is convex. Outside the patch its boundary equals the sphere. Its volume and first-moment deviations from B are O(t^(1+d/2)), by integrating the height deviation over horizontal area O(t^(d/2)). Translate by its volume centroid and rescale to volume ω_n. Translation and scale deviations are O(t^(1+d/2))=o(t). On the scaled patch, these normalizations change the upper graph u_t by o(1) locally uniformly (horizontal shift is o(sqrt(t)), vertical shift o(t)); the rescaled height graphs remain concave, so their gradients converge a.e. as in §3. Their limiting profile is v.

The new radial sup deviation ε_t/t→1: the local radial expansion gives this on the patch containing the peak, and off the patch the normalized boundary is a sphere translated and dilated by O(t^(1+d/2)). There its radial function and radial gradient differ from 1 and 0 by O(t^(1+d/2)); this follows directly from solving |ρ θ−c|²=R² with |c|+|R−1|=O(t^(1+d/2)). The off-patch contribution to any R_ν is O(t^(2+d))=o(t^p). The rescaled graph convergence and (2) thus give
    R_e_n(K_t)/t^p → E(v)/|S^d|.
Since R_*≤R_e_n and the rough expansion holds uniformly,
    limsup D(K_t)/ε_t^p ≤ E(v)/(2n|S^d|).                 (4)

For a general finite-energy admissible v, compactly supported approximants can be produced WITHOUT destroying concavity. Take a smooth radial cutoff χ_R between 0 and 1, equal to one on B_R, zero outside B_(2R), with |∇χ_R|≤C/R, |D²χ_R|≤C/R². Put
    v_R=(1−δ_R) χ_R v,  δ_R=C_0/R
for large R and a fixed sufficiently large C_0. In distributional Hessians D²v≤I; multiplication by nonnegative χ_R and the product rule yield
    D²v_R ≤ (1−δ_R)(χ_R I+2 sym(∇χ_R⊗∇v)+v D²χ_R) ≤ I.
Here the cross terms have operator norm O(1/R) by |v|≤1 and |∇v|≤2, and C_0 absorbs them. Thus v_R−|z|²/2 is concave. The sup M_R=||v_R||∞ equals 1−δ_R for large R (the peak lies inside B_R). Set
    vtilde_R(z)=v_R(sqrt(M_R) z)/M_R.
This satisfies the unit sup constraint and semiconcavity. Its energy equals M_R^(−p) E(v_R), using Htilde_R=H_R/M_R and the change of variables, even though v_R before rescaling has sup M_R rather than 1.

We check E(v_R)→E(v). The support height H_R→H because all maxima lie in B_2 and v_R→v there. On fixed sets, functions and gradients converge; indeed inside B_R they are (1−δ_R) times the originals. At infinity H−u and H_R−u_R are both comparable to |z|², uniformly for |z|≥3. Finite energy implies ∫_(|z|≥3)|z|²|∇v|²<∞. On the transition annulus the extra gradient term v∇χ_R has weighted squared integral ≤C∫_(|z|≥R)v²→0. The remaining tails are controlled by ∫_(|z|≥R)(v²+|z|²|∇v|²)→0. This proves convergence of energy. Consequently E(vtilde_R)→E(v). Apply (4) to each compact approximant and let R↑∞. Combined with the liminf and existence, this proves Theorem A, including its limit statement (the infimum over 0<ε≤η is monotone as η↓0).

## 7. Exact inward coefficient

For a normalized convex body with inward deviation ε=1−minρ, pick a radial contact point (1−ε)θ_0. The inner ball (1−ε)B is contained in K; any supporting plane of K at this point must also support that inner ball, whose unique normal there is θ_0. Thus K lies in the halfspace θ_0·x≤1−ε. On directions with θ_0·θ≥1−ε,
    ρ(θ)≤(1−ε)/(θ_0·θ)≤1.
This gives a pointwise lower bound for the squared radial deviation by the squared deficit of a truncated ball. In the angular variable r=dist(θ,θ_0)/sqrt(ε), that deficit divided by ε tends to 1−r²/2 on 0≤r≤sqrt(2). The area element is asymptotic to ε^(d/2)|S^(d−1)|r^(d−1) dr. By bounded convergence,
    liminf N/ε^p ≥ T_d/|S^d|,
    T_d=|S^(d−1)| 2^(d/2) ∫_0^1 (1−s²)² s^(d−1) ds
       =|S^(d−1)| 2^(d/2) · 8/[d(d+2)(d+4)].
The rough lower bound D≥(1−o(1))N/(2n) gives the coefficient. Normalized shallow truncations have dominant inward deviation (the outside normalization shifts the radial function by o(ε)), and the rough theorem gives equality asymptotically. Equivalently, their tangent profile is v=−(1−|z|²/2)_+, with u=min(−1,−|z|²/2), H=−1, so the weighted derivative term is zero and E=T_d.

The same lower bound holds for every admissible tangent profile with min v=−1. At a point z* of that minimum, the concave u touches its lower obstacle −1−|z|²/2. Every supergradient of u there equals −z*, because its supporting affine function must also majorize the differentiable lower obstacle and coincide there. Hence
    u(z)≤−1−|z*|²/2−z*·(z−z*),
    v(z)≤−1+|z−z*|²/2.
Integration over |z−z*|≤sqrt(2) gives ∫v²≥T_d. In particular E≥T_d.

## 8. Two-slope outward profile strictly improves the truncation coefficient

Let a=sqrt(2). The usual single tangent cone outward profile has H=1 and contact weight
    g(r)=H−u(r)=a r for 0≤r≤a,  g(r)=1+r²/2 for r≥a.
Here r=|z|. Its deviation v=1+r²/2−g is (1−r/a)² on the first interval and zero beyond. On writing t=r/a,
    v²+g(v')²=(1−t)^4+4t(1−t)²=(1−t²)².
Thus its energy is exactly T_d, the same as the truncation. But it is not optimal even within radial outward profiles.

For s>0 small set b=a+sqrt(2as) and define
    g_s(r)=(a−s)r,                       0≤r≤a,
           b r+1−b²/2,                   a≤r≤b,
           1+r²/2,                       r≥b.
At r=a the two affine expressions agree because (b−a)²=2as; at b they agree with the quadratic and have equal derivative. All slopes are nonnegative and nondecreasing. Thus g_s(|z|) is convex and nonnegative, with minimum zero at z=0. Set u_s=1−g_s, v_s=u_s+r²/2. This is an admissible compact profile: on [0,a],
    v_s=(1−r/a)²+s r,
a convex quadratic between 0 and 1 for small s (maximum at an endpoint, a s<1; minimum nonnegative); on [a,b], v_s=(r−b)²/2∈[0,as]; beyond b it is zero. Its value at 0 is 1. H=1.

On the first interval put v_0=1−ar+r²/2, v_0'=r−a. The energy density there is
    (v_0+s r)²+(a−s)r(v_0'+s)²
      =v_0²+a r(v_0')²+2s a r(r−a)+O(s²),
uniformly on [0,a]; the cancellation uses (r−a)²=2v_0. Its first-order integrated change (dividing out |S^(d−1)|) is
    2s a ∫_0^a r^d(r−a) dr
        = −2s a^(d+3)/[(d+1)(d+2)].
The new tail [a,b] has length O(s^(1/2)), v_s=O(s), v_s'=O(s^(1/2)), and g_s=O(1). Its integrated contribution is O(s^(3/2)). Therefore
    E(v_s)=T_d−|S^(d−1)|·2 a^(d+3)s/[(d+1)(d+2)] + O_d(s^(3/2)) < T_d
for all sufficiently small positive s, in EVERY dimension d≥1. Recovery makes actual normalized outward-dominant convex bodies (with ε_t~t) realizing the strict improvement. This disproves the universal truncation coefficient; only its exponent was universal. Since profiles with min v=−1 have E≥T_d and every minimizing profile attains sup |v|=1, all minimizers are outward-dominant with max v=1 and min v>−1.

## 9. Evidence and remaining work

[Lean scalar companion](../sims/HausdorffProfile10.lean) checks nine exact rational algebraic declarations, including two-slope junction, energy cancellation, strict first-order numerator and cap integral numerator. Lean 4.36.0-rc2 PASS; only propext, Classical.choice, Quot.sound. All compactness, convexity, localization, gradient/area, and recovery arguments above are analytic, not kernel-certified. Dependencies: rough theorem blob a65c7b392bd113eee10fa9e04364282b5030fe26; global theorem blob c15e38f0fb39ea1e33570e29efdc7803d1486f3e. Independent review and external priority are pending. Exact numerical/closed-form evaluation of m_d, and symmetry/uniqueness of minimizing tangent profiles, remain open. No new counted original.
