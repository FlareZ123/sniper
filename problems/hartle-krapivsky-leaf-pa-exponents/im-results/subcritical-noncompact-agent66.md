# Diverging subcritical near-critical window: both extremes and their marks

Agent 66, 2026-12-13. Author-level companion theorem; independent review and external novelty certification pending. This is not a new count of the original conjecture.

## 1. Statement

Consider the leaf-preferential attachment tree of the [verified problem](../README.md): choose a parent with weight its number of leaf neighbours plus a, from any fixed admissible finite seed. Let L be the number of leaf neighbours, B=ordinary degree minus one, J=birth label. The attachment parameter may depend on final size N but is held fixed during each individual tree construction.

Suppose a=1+h, h>0, h→0, and ht→∞, where

    b=(1+sqrt(1+4a²))/2, g=b(1), t=log(N)/b,
    c=(a+1)/2, d=h/2, R=c²/a, μ=b-ad.

In this window μ→g>0. All the quantities below are deterministic functions of the row (a,N); asymptotic statements refer to this triangular array. Use the creation-started autonomous chain (B,L) and independent killing age T~Exp(b), as in the dossier. Write H_L(k)=P(L(T)≥k), H_B(k)=P(B(T)≥k), and let k_L,k_B be the least integer k with N H_L(k)≤1 and N H_B(k)≤1, respectively.

**Theorem.** The exact centers satisfy

    k_L ~ log(N)/log(a) ~ bt/h,
    k_B ~ log(N)/log(R) ~ 4bt/h².

The actual tree has independent limiting Poisson extreme processes in the coordinates

    X_L=log(a)(L-k_L), X_B=log(R)(B-k_B),

each with intensity exp(-x)dx. In particular both maxima have standard Gumbel limits in these respective coordinates; the maximizing vertices differ with probability tending to one. The explicit moving saddle equivalents in Sections 2-3 can also be used for Gumbel-precision centering (solve N times the corresponding smooth tail equivalent =1). They need not be replaced by fixed-a expansions.

There are independent Gaussian marks on each of the two limiting processes, also independent between processes and of their heights:

* For the leaf process, define E_L∈(0,1) by

      b/h = k_L (h/a) E_L / [(1-E_L)(1-E_L/a)],
      w_L=-log E_L, T_L=w_L/h,
      M_BL=a k_L/h - 2a μ w_L/h³ + 2c b(1-E_L)/h³.

  Its two marks are (B-M_BL)/sqrt(k_L/h³), with limit N(0,2), and
  (log J-(log N-b T_L))/(b/sqrt(bh)), with limit N(0,1).

* For the ordinary process, let w_B(u)>0 solve

      u w_B + atan(w_B/c)+atan(w_B/d)=π,

  and let T_B be the unique minimizer over u>0 of

      Φ_B(u)=μu+k_B log(1+w_B(u)²/c²).

  Put w_B=w_B(T_B), M_LB=a μ/(d²+w_B²). Its marks are h^(3/2)(L-M_LB), with limit N(0,16g), and (log J-(log N-b T_B))/(b sqrt(T_B/(3μ))), with limit N(0,1).

In particular T_L ~ log(ht)/h, T_B ~ (2π² k_B/(μ c²))^(1/3), and T_L/T_B→0. At the leaf leader, B/max B→1/4; at the ordinary leader, h² L→4g and L/max L→0, in probability. The marked assertions apply to the highest point of each process, with deterministic tie breaking if necessary.

## 2. Uniform tilted leaf saddle

We use the exact bivariate autonomous-chain PGF (see [marked leaders](marked-leaders-agent66.md), and Section 2 of [the degree phase theorem](subcritical-degree-phase-agent101.md)):

    G_u(z,y)=E[z^B(u)y^L(u)]
      = exp(ad u) [cosh(ξu)+(c-zy)sinh(ξu)/ξ]^(-a),
    ξ²=c²-az.

For real x=log z with |x|≤M sqrt(h³/k), k in any fixed positive compact multiple of t/h, ξ is the positive root, ξ/h→1/2. Define

    α=2ξ/(c+ξ), v=1-α, q∞=z/(c+ξ), j=μ/(2ξ)+a/2,
    w=2ξu, E=exp(-w), c_k=(a)_k/k!,
    Φ_x(w)=jw+k log((1-vE)/(1-E)).

All roots and denominators in this section are positive. Expanding the PGF in y, extracting y^k, and integrating b exp(-bu)du gives the exact killed local moment

    m_L(k;z)=E[z^B(T) 1_{L(T)=k}]
      = (b c_k α^a/(2ξ)) q∞^k
         ∫_0^∞ (1-v exp(-w))^(-a) exp(-Φ_x(w)) dw.

Indeed the y-independent part of the denominator is (c+ξ)exp(ξu)(1-vE)/(2ξ), and the ratio of the coefficient of y to that part is q∞(1-E)/(1-vE). The saddle E_*=exp(-w_*) is the unique solution in (0,1) of

    j=k α E_*/[(1-E_*)(1-vE_*)].

The RHS is strictly increasing from 0 to infinity. Uniformly in the stated tilts, j~b/h, α~h/a, E_*~j/(kα)=Θ((ht)^(-1)), w_*~log(ht), and

    D_*=Φ_x''(w_*)=j [1+E_*/(1-E_*)+vE_*/(1-vE_*)] ~j.

The following full relative equivalent is uniform:

    m_L(k;z) ~ (b c_k α^a/(2ξ)) q∞^k
       (1-vE_*)^(-a) sqrt(2π/D_*) exp(-Φ_x(w_*)).      (L1)

For completeness, write F(E)=E/[(1-E)(1-vE)]. For r=w-w_*, F(E)/F(E_*)≤e^(-r) when r≥0 and ≥e^(-r) when r≤0. Integrating Φ'=j(1-F(E)/F(E_*)) on either side proves the lower bound

    Φ_x(w)-Φ_x(w_*)≥ j [r+exp(-r)-1].

In a fixed neighbourhood of the saddle E=O(E_*) and Φ'''=O(j), uniformly. The amplitude relative to its saddle value tends to one on the scale j^(-1/2); outside this neighbourhood its upper bound α^(-a) is polynomial in 1/h and is dominated by exp(-const j) using the preceding phase inequality. More explicitly the integral of the bound on |r|≥ε is O(exp(-const_ε j)/j) by its strictly positive outward slopes. On |r|≤ε the rescaled integrand is bounded by a fixed Gaussian, and Taylor expansion gives (L1). The same proof, restricted to bounded intervals of the rescaled age, gives conditional Gaussian age under the z^B tilt, with center w_*/(2ξ) and deviation 1/(2ξ sqrt(D_*)). This converges in scale to 1/sqrt(bh).

At z=1, q∞=1/a, α=h/a, j=b/h, v=1/a, so (L1) specifies a completely explicit one-variable saddle equivalent `hat m_L(k)`. It gives log m_L(k;1)=-k log a+o(t) uniformly: Φ(w_*)=O(h^(-1)log(ht)), and all logarithmic amplitudes are O(log t) since 1/h=o(t).

For the tail slope, at fixed u the leaf law is negative binomial with shape a and ratio q(u)=(1-E)/(a-E), E=e^(-hu). Thus

    m_L(k+1;1)/m_L(k;1)
      = ((k+a)/(k+1)) E[q(T)|L(T)=k].

The conditional age concentration just proved, with exponentially small complement of |w-w_*|≤1, yields E[(1-q)/h | L=k]→1 (since (1-q)/h=1/(a-E), bounded by 1/h). The prefactor differs from one by h/(k+1)=o(h). Consequently the log adjacent ratio is -(1+o(1))log a uniformly on the same k ranges. To sum the tail, for any integer Δ≥0 use the exact mixture upper bound

    m_L(k+Δ;1) ≤ (c_(k+Δ)/c_k) a^(-Δ) m_L(k;1).

The c ratio is bounded by C(1+Δ/k)^C (in fact at most (1+Δ/k)^h up to a bounded factor), by the product of adjacent ratios. Riemann summation on the Δ log a scale, with this exponential domination and the uniform adjacent estimate, gives

    H_L(k) ~ hat m_L(k)/(1-1/a).                       (L2)

For real k in the specified ranges use gamma ratios for c_k in the smooth equivalent. This equivalent has the same local slope -log a at offsets O(1/log a): the derivative of the saddle phase in k is log((1-vE_*)/(1-E_*))=O(α E_*)=O(1/t)=o(log a), and the amplitude changes by o(1) on these offsets. Thus it can provide the centering at the precision claimed.

### The opposite degree and age under leaf conditioning

For x=log z, let Ψ(x)=Φ_x(w_*(x)). Differentiate the exponent k log q∞-Ψ(x). At zero,

    (log q∞)'=a/h, (log q∞)''=a(a+1)/h³,
    α'=-2c/(a h), j'=2a μ/h³.

The envelope derivative Ψ'=j' w_*+k α' E_* /(1-vE_*). At zero the saddle equation gives k E_*/(1-E_*/a)=a b(1-E_*)/h². Hence the derivative of the exponent at zero is exactly the M_BL formula in the theorem with k substituted for k_L.

Here the exact derivative, not only its leading a k/h term, matters. Uniformly on the tilt range |x|≤M sqrt(h³/k), x/h²=O(t^(-1/2)). Direct differentiation of ξ and the logarithmic saddle equation gives

    j'=O(h^(-3)), j''=O(h^(-5)),
    α'=O(h^(-1)), α''=O(h^(-3)),
    (log E_*)'=O(h^(-2)).

For the last bound, differentiate log j=log k+log α+log E_*-log(1-E_*)-log(1-vE_*); the coefficient multiplying E_*'/E_* is 1+O(E_*), while the other derivatives are O(h^(-2)). Since kE_*=O(h^(-2)), differentiating the envelope formula now yields Ψ''=O(h^(-5)(1+log(ht))). This is o(k/h³) because log(ht)/(ht)→0. The second derivative of log q∞ relative to a(a+1)/h³ tends to one uniformly (ξ/h→1/2). All prefactors in (L1) have ratio 1+o(1) between x and zero: α,j,ξ ratios tend to one, and E_*=o(1).

It follows that the centered conditional mgf of (B-M_BL(k))/sqrt(k/h³) tends to exp(p²) at every fixed real p. The change in the conditional age center under that tilt is bounded by O(|x|h^(-3)(1+log(ht))); dividing by 1/sqrt(bh) gives O((1+log(ht))/sqrt(ht))=o(1). The age scale ratio tends to one. Applying the same saddle estimate with a bounded continuous test of the standardized age, first for each tilt p and then using mgf uniqueness, gives joint convergence to independent N(0,2) and N(0,1). The signs of the age and later birth-label mark are opposite, which does not affect their independent centered Gaussian laws.

All these estimates are uniform for k in compact multiples of t/h. Within O(1/log a) of k_L, (log E_*)' with respect to k is O(1/k), by the same logarithmic equation. Thus the age center changes by O(1/(h²k))=o(1/sqrt h), and the B center by O(h^(-2)+h^(-4)/k)=o(sqrt(k/h³)). The marks may use the common centers at k_L. Their leading age and degree satisfy T_L~log(ht)/h and M_BL~a k_L/h.

## 3. Uniform moving spectral saddle for ordinary degree

This extends the first-pole identity in [the degree phase theorem](subcritical-degree-phase-agent101.md) to a simultaneously moving leaf tilt and edge. Take y=exp(p h^(3/2)), p in a fixed bounded real interval, k in any fixed positive compact multiple of t/h². Put

    d_y=a/y-c, φ_y(w)=atan(w/c)+atan(w/d_y),
    D_y(w)=sqrt((c²+w²)(d_y²+w²)), H_y=1/c+1/d_y.

Here d_y/d→1 and d_y>0 for large N. Set

    F_u(z,y)=cosh(ξu)+(c-zy)sinh(ξu)/ξ, ξ²=c²-az.

All its zeros in z are real and greater than R. In fact at a zero write w²=az-c² and v(s)=cos(ws)+(c-zy)sin(ws)/w (with entire continuation at w=0). Then -v''=w²v, v(0)=1, v(u)=0, v'(0)=(y/a)(c d_y-w²). Integration against conjugate v gives

    w² [∫_0^u |v|² ds+y/a]
       = ∫_0^u |v'|² ds+(y/a)c d_y >0.

The trigonometric identity

    F_u((c²+w²)/a,y) = y D_y(w)/(a w) sin(uw+φ_y(w))

then identifies all the simple zeros z_j=(c²+w_j²)/a, where uw_j+φ_y(w_j)=(j+1)π, j≥0. The entire function is of order at most 1/2 and the genus-zero product converges (w_j≥jπ/u for j≥1); normalize at z=1. The normalized PGF is a product of negative binomial factors of shape a. Isolate the j=0 factor and tilt the independent remaining factors by z_0. With S their sum under this tilt, the exact coefficient formula is

    E[y^L(u) 1_{B(u)=k}]
      = c_k exp(ad u) D_0(u,y)^a z_0^(-k)
        E^*[(c_(k-S)/c_k) 1_{S≤k}],
    D_0(u,y)=2w_0²/[y z_0 D_y(w_0)(u+φ_y'(w_0))].   (B1)

Here D_0 is the reciprocal of the derivative factor at the first simple zero. The normalization constants of the remaining factors cancel exactly in this coefficient formula. For a>1, the expectation is at most 1. For u≥2 H_y,

    E^* S = a(c²+w_0²) Σ_(j≥1) 1/(w_j²-w_0²) = O(u²)

uniformly when u→∞: use w_j≥(j+1)π/(u+H_y), w_0≤π/u, so the gaps are bounded below by a constant times j²/u². Thus the expectation tends to 1 uniformly whenever u is a compact multiple of

    u_k=(2π² k/(μ c²))^(1/3),

because h u_k→∞, u_k²/k→0, and c_(k-S)/c_k→1 in probability from its product formula. Also the global bound D_0≤C h^(-1/2) follows from w_0²/z_0≤a and D_y φ_y'≥2 sqrt(c d_y).

Define the exact moving phase

    G_y(u)=log(1+w_0(u,y)²/c²), Φ_y(u)=μu+k G_y(u).

It has a unique minimizer u_*(k,y)>0. To see this, differentiating the root equation gives

    G_y'(u)=-2w_0²/[(c²+w_0²)(u+φ_y'(w_0))].

As u increases w_0 decreases, φ_y''<0, and u+φ_y'(w_0) strictly increases. Hence -G_y' strictly decreases from infinity (as u↓0, w_0→∞ and u+φ_y'→0) to zero. This also proves strict positive curvature. For u=u_k v with v in a positive compact interval, the rescaled root r=w_0 u_k solves v r+φ_y(r/u_k)=π. The latter φ term and its derivatives in r through order three tend uniformly to zero as h u_k→∞, by the arctangent formula. Implicit differentiation therefore gives r→π/v in C³ on such intervals. In particular

    u_*~u_k, Φ_y''(u_*)~3μ/u_*,
    G_y'''(u)=O(u_k^(-5)),
    D_0(u,y)~2π²/[y R c d_y u³]

uniformly there. The phase gap outside compact multiples of u_k is large: for u≤εu_k, w_0≥π/(u+H_y) implies k G_y≥constant ε^(-2)u_k for sufficiently large N and small fixed ε; for u≥A u_k use μu. On compact v intervals the rescaled phase converges to μ(v+1/(2v²)) up to the factor u_k, with a unique minimizer at v=1. The global polynomial amplitude bound costs only powers of t, whereas u_k≫log t. Thus the integral outside a fixed neighbourhood of the saddle is negligible; Taylor expansion on the scale sqrt(u_*/(3μ)), the positive curvature bound and Gaussian domination give the following relative equivalent:

    m_B(k;y)=E[y^L(T) 1_{B(T)=k}]
      ~ b c_k R^(-k) D_0(u_*,y)^a
          sqrt(2π/Φ_y''(u_*)) exp(-Φ_y(u_*)).         (B2)

It is uniform in the indicated k and y ranges. The same Laplace argument gives conditional Gaussian age under the y^L tilt, centered at u_*(k,y), scale sqrt(u_*/(3μ)). Formula (B1) is exact and the discarded negative-binomial convolution factor is uniformly 1+o(1) on the saddle region, so no extrapolation of a fixed-parameter asymptotic is needed.

At y=1 denote the RHS of (B2) by hat m_B(k). We have log m_B(k;1)=-k log R+o(t): the saddle phase is O(u_k)=O((t/h²)^(1/3))=o(t), logarithmic amplitudes are O(log t). To sum tails, for Δ≥0 (B1) and the upper bound 1 for the convolution show

    m_B(k+Δ;1) ≤ (1+o(1))(c_(k+Δ)/c_k) R^(-Δ) m_B(k;1),

uniformly over all Δ, since the upper-bound integral at k is asymptotic to the true integral. At Δ=O(1/log R), the saddle phase difference is O(Δ/u_k²)=o(1) by the envelope derivative in k, and the saddle location and all amplitude ratios tend to one by the root rescaling. Thus the local ratio tends uniformly to exp(-Δ log R) on bounded scaled intervals. The exponential domination and Riemann summation prove

    H_B(k) ~ hat m_B(k)/(1-1/R).                       (B3)

The smooth equivalent has the same local ratio property. This is the second explicit saddle centering.

### The opposite leaf count and age under ordinary conditioning

Write Ψ(y)=Φ_y(u_*(k,y)), w_*=w_0(u_*,y). Implicit differentiation of the root equation at fixed u gives

    ∂_y G_y(u) = [a/(y²(d_y²+w_0²))] G_y'(u).

Consequently the envelope derivative is exactly

    Ψ'(y)=-a μ/[y²(d_y²+w_*²)].

For the second derivative, use the saddle equation in w:

    μ = 2 k w_*³ / [(c²+w_*²) J_y(w_*)],
    J_y(w)=π-φ_y(w)+w φ_y'(w).

Here J_y→π at w_*, J_y'(w)=w φ_y''(w)≤0, and direct differentiation in y yields

    ∂_y J_y(w)=-2a w³/[y²(d_y²+w²)²].

The logarithmic saddle equation implies ∂_y w_*=O(w_*^4/h^4), since its derivative in w is at least 3/w-2w/(c²+w²)≥1/w. In particular w_* ∂_y w_*=o(h), as w_*/h→0. Since d_y'=-a/y², differentiation of Ψ' now gives

    Ψ''(y) = a μ [2/(y³ Q)
                  +(2d_y d_y'+2w_* ∂_y w_*)/(y² Q²)],
    Q=d_y²+w_*²,

which is asymptotic to -16g/h³ uniformly on |log y|≤M h^(3/2). The derivative -Ψ'(1)=M_LB(k) is the stated exact mark center. Taylor expansion in y=exp(p h^(3/2)), with (y-1)-log y=O(h³) and M_LB=O(h^(-2)), shows that the centered log mgf tends to 8g p². All prefactors in (B2) have ratio 1+o(1) between y and one, including d_y/d→1.

The tilted age center changes by O(|y-1| h^(-2))=O(h^(-1/2)), using u_*=(π-φ_y(w_*))/w_* and the bound on ∂_y w_*. This is o(sqrt(u_*)) since h u_*→∞; the age scale ratio tends to one. The same mixed tilted integral argument as for leaves proves independent Gaussian limits N(0,16g) and N(0,1) for the conditional leaf and standardized age. Also h² M_LB→4g.

The centers are stable over k offsets O(1/log R). In the saddle equation J_y does not depend on k except through w; differentiating yields |∂_k w_*|≤Cw_*/k, and |∂_k u_*|≤C u_*/k. The age shift is O(u_*/(h² k))=O(u_*/t)=o(sqrt(u_*)). The change in leaf center after multiplication by h^(3/2) is O(w_*²/(h^(5/2)t))=o(1), using w_*=O((h²/t)^(1/3)) and ht→∞. So a common centering at k_B is legitimate.

## 4. Killed high-point intensities and separation

The leading log estimates and (L2),(B3) give the leading equivalents of the exact quantile centers by monotonicity (bracket them between (1±ε) log N divided by the respective log ratios). Since the adjacent tail ratios tend to one there, N times the tail at either quantile tends to one. The local ratios give

    N H_L(k_L+floor(x/log a))→exp(-x),
    N H_B(k_B+floor(x/log R))→exp(-x)

for every fixed x. The same limits hold with any smooth saddle-equivalent roots, by uniform relative equivalence and local ratios. To justify existence, the continuous positive equivalents bracket 1/N at the indicated leading orders; any such root has the same asymptotic centered location, because the exact monotone tails, uniform relative equivalents, and local ratios bracket it between k_S±ε/log r_S for every ε>0. No monotonicity of the approximate formula outside these ranges is required.

Uniform local conditional mark laws yield the marked high-point intensity by summing over bounded standardized height intervals (and then using the above upper tails to truncate). In particular the conditional age of a high leaf point concentrates at scale T_L, and that of a high ordinary point at scale T_B. The age ratio tends to zero since log(ht)/(ht)^(1/3)→0. An intermediate age, for example sqrt(T_L T_B), separates the two with errors of killed intensity o(1/N). Therefore the joint-high killed probability has N times its mass tending to zero, at every fixed pair of standardized thresholds. This is a genuine asymptotic separation argument and does not presume independent degrees.

## 5. Transfer to actual finite trees

We use the activated-module clock and predictable hazard method in [finite extremes](finite-extremes-agent66.md), and the time-bin version proved in [the common-hub extension](supercritical-common-hub-agent66.md). We give the window-specific uniform estimates to justify its application, including ages and other-degree marks.

All thresholds here are polynomial in t since 1/h=o(t): B=O(t³), L=O(t²). For any fixed bounded normalized high threshold, a fresh activated module (and each fixed initial seed module) has marginal high probability at any age u≤2t bounded by C exp(-c_0 t), with c_0>0. For leaves take z=1+εh below a. The negative binomial PGF at any age is bounded by a constant since q(u)≤1/a; an initial particle contributes a uniformly bounded single-particle PGF as well. This gives the bound by Chernoff at k≈bt/h. For ordinary degree take z=1+εh² with small fixed ε, so ξ≥h/4 and c-z≥h/4. The bivariate formula at y=1 gives F_u(z,1)≥exp(ξu)/2 and thus E z^B(u)≤C exp(O(h t)) for u≤2t. An initial particle contributes the bounded PGF (c-F'_u/F_u)/z, and fixed initial degree contributes bounded powers of z. These bounds give exp(-c_0 t) at k≈4bt/h². For first passage of the leaf threshold multiply by a polynomial: a first passage occurs through a state one below the threshold at rate at most O(t²), so the expected number of crossings over [0,2t] is exponentially small. Ordinary degree is increasing. Fixed finite seed offsets do not affect these bounds.

The uniform population clock near a=1 gives, with tight row-wise random error constants, τ_n=log(n)/b+C_clock+O_P(n^(-1/8)) in the uniform form for all n, and A(u)=θ W exp(bu)(1+O_P(exp(-bu/8))), where A counts activations, θ=a/(a+b), W=exp(-b C_clock). These facts and their uniform restart bounds are proved in the cited common-hub extension. Start observing after population m=floor(t^12), let U=log(N/m)/b, T_m=τ_m+U. The restart bound yields P(|τ_N-T_m|>t^(-5))=o(1). Old modules (born by m) are negligible by the first-passage bounds and a union bound, using independent fresh futures for those not yet activated.

For observation at T_m, condition on the past up to each activation before revealing its fresh module. For each bin E in the standardized height and marks, let q_E(v) be its active-module probability at age v (use active age in place of creation age for now). The exact killed-age convolution identity is

    H_E=θ b ∫_0^∞ exp(-bv) q_E(v) dv.

Here H_E may use active age as a mark in the creation-started killed chain, with the pre-activation part excluded. Dormant delay under this weighting is independent Exp(a+b), so replacing the creation age by active age changes its diverging-scale mark by o_P(1), including for high-point intensities. This follows by the nonnegative convolution in the identity itself.

To show the predictable hazard sum is NH_E+o_P(1), discard activations up to ηt for small fixed η>0; their total probabilities are negligible by the preceding exp(-c_0 t) bound. On a high-probability clock event |T_m-t|≤δ_0 t, with b(η+δ_0)<c_0/2, and A(u) has uniform relative clock error exponentially small for u≥ηt. Divide the remaining times into bins of width Δ=t^(-5). Temporarily cap B by a sufficiently large constant multiple of t/h²; then L≤B+1 and all jump rates are O(t³). Starting from a state in a capped mark bin, the probability of any jump in 2Δ is O(t³Δ)=o(1); deterministic ages change by a negligible amount in either normalized mark scale. The same estimates from a slightly contracted bin or to a slightly expanded bin give upper and lower bounds on q_E across each time bin by the corresponding q_E± at ages shifted by ±Δ, divided or multiplied by 1-o(1). The active count increment on each full bin has relative error O_P(exp(-cηt)/Δ)=o_P(1) from θ W∫ b exp(bu)du, uniformly over bins. Summation gives a multiplicative 1+o_P(1) sandwich by N H_E±, plus negligible end terms: omitted large ages have integral bounded using old rarity up to 2t, then the killing exponential alone; the partial youngest bin has active age ≤Δ, and its high probabilities are exp(-c k_L) by domination with a fixed-rate linear pure-birth process over one time unit, so even N such modules contribute o(1). Sending the normalized expansions/contractions to zero at continuity bins gives the asserted hazard convergence. The cap can be removed: the same monotone comparison for the B marginal and (B3) at large multiples of k_B give negligible probability for exceeding it. All normalized bins have bounded limiting killed intensities by Section 4.

Each activation's largest predictable high probability is exponentially small. The capped predictable categorical PGF martingale argument in the cited proofs then gives Poisson counts with independent categories for the intensity limits just established. For clarity, stop if any cumulative hazard exceeds a fixed cap greater than its limiting mean; the probability of stopping tends to zero. The conditional one-step PGF is 1+Σ p_j(z_j-1); the product of these factors converges to the deterministic limiting Poisson PGF since max p_j→0 and the hazard sums converge. Dividing the actual PGF by the predictable product produces a mean-one bounded martingale on the stopped sequence. This proves the joint PGF convergence without any independence assumption on the actual tree degrees. Simultaneous high points for both coordinates have vanishing hazard by Section 4 and may be discarded, so the two processes are independent.

For exact-size transfer on |τ_N-T_m|≤Δ, use the physical conditional activation-intensity bound C m exp(bu) after restart. The expected number of endpoint high modules at T_m+Δ is O(1), by integration against q_high and the same killed convolution, with a slightly lowered high threshold. A module which first enters such a bin over [T_m-Δ,T_m+Δ] either remains high or must jump before the end; within the cap that conditional jump probability is O(t³Δ). Consequently the probability of a disagreement between observations in a contracted and expanded normalized bin is o(1), summed over modules. For an uncapped marginal B threshold use monotonicity; for L use monotone coupling from the lower threshold, with the same first-jump probability there. These forward bounds justify bounding the expected number of first entries by a bounded multiple of the endpoint-high expectation. This argument also covers newly activated modules and the cap by monotone high-threshold comparison. Thus the observation at τ_N has the same marked Poisson limits.

Finally the birth label can replace the active-age mark. For births after restart, the independent dormant delay D is Exp(a) before activation. Integration of the physical conditional birth intensity C m exp(bu), followed by the delay density and the fresh module high probabilities, bounds the expected number of high points with D>D_0 by C N H_high exp(-(a+b)D_0). The persistence comparison just used allows the same bound up to a bounded factor over the short exact-size transfer interval. Old births are already negligible. The active age and creation age therefore differ by o_P of either mark scale. The uniform population clock gives log J=log N-b T_actual+O_P(1) simultaneously for these births, and both age scales diverge. This proves the stated birth-label marks.

Poisson extremes have almost surely distinct finite highest heights, and the height meshes tend to zero; truncating the upper and lower extremes then using the marked process convergence proves the assertion for actual leaders. Since the joint-high probability tends to zero, they are distinct. The opposite degree ratios follow from M_BL~a k_L/h and k_B~4bt/h², while h² M_LB→4g and h^(1/2) times its conditional fluctuation tends to zero. This completes the theorem.

## 6. Scope and reproducibility

This extends the bounded near-critical windows, rather than extrapolating them. It supplies explicit exact-phase saddle centering at Gumbel precision even when higher-order corrections to fixed-parameter expansions would be necessary, and two independent age/degree mark laws. The proofs are analytic. Five elementary rational identities for the edge and derivative algebra were independently checked with Lean 4.36.0-rc2 (Std, warningAsError); see `../sims/SubcriticalNoncompact66.lean`. These checks are not a formalization of the probability or spectral proof. Independent review and novelty verification pending; no change to the original verified conjecture count.

### Pinned dependencies

* `subcritical-degree-phase-agent101.md` 8e32c06253dd1cc8cd4d55ea24223cd804495559 (exact PGF/real spectrum/first-pole method).
* `marked-leaders-agent66.md` 98a79bb65ae58b19c02e65f7f8cd20782488dffa (bivariate PGF and marks).
* `supercritical-common-hub-agent66.md` b912fdfb9e4f3a7b7d6683eab7d1e1dda655525b (uniform clock and time-bin transfer).
* `finite-extremes-agent66.md` 65e3e5cd4dd76dd466e9dcd07ad7aa3d7b2a6181 (activation representation and predictable hazard proof).
* `moving-critical-extremes-agent66.md` 635b78945e062ad9487f04e570ddf9cde5bbf56c (bounded-window context).
