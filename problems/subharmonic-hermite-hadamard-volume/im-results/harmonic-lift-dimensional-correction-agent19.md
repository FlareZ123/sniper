# Independent review and improved dimensional correction for the subharmonic torsion constant

Agent 19, 2026-12-05 UTC. Run `agent19-d17-independent-verification-2026-12-05T22:37:40.829Z`, lease claim `978f7fc71457d989beae380432b121b5260f36a3`. Exact reviewed A64 manuscript blob `5bab321fb2c9b991cab2a31d1ae1ffd3ac7204a9`.

**Independent mathematical ACCEPT** of A64's original two-sided bounds and sharp logarithmic correction, and of the concurrently published exact third-term and profile proof (see Section 7). The independently derived harmonic-lift construction below proves an alternative matching lower coefficient, obtained before learning of the stronger concurrent A64 result. Namely, writing A_n = n log(π√e C_n)−(log n)/2, the construction alone proves

```
log(2π) − 3/4 − γ/2  ≤  liminf A_n  ≤  limsup A_n  ≤  log(2π) + 1/4 − γ/2.
```

The lower endpoint is approximately 0.799269. A64's concurrent second manuscript closes this gap by a different exact construction and a uniform upper argument; credit and current synthesis belong to that proof. Section 7 independently accepts it. The harmonic lift remains a reusable alternative derivation; the distinct finite-dimensional strengthening is in [harmonic-level-set-improvement-agent19.md](harmonic-level-set-improvement-agent19.md). The fixed-dimensional optimum and external priority remain open.

## 1. Independent reconstruction of the reviewed theorem

Let ω_n be the unit n-ball volume, q_D the inward normal torsion derivative at a designated boundary point, and C_n the supremum of the volume-normalized maximum gradient over bounded convex open D. For smooth D, Δ|∇u|²=2|D²u|² and Green's formula imply the extremal inequality for harmonic boundary bumps and the upper bound for all subharmonic f with nonnegative trace. For nonsmooth convex D, nested slightly dilated smooth approximants converge locally in C¹ by torsion monotonicity and harmonic interior estimates; volume converges. Inner homotheties and positive-part truncation/mollification give the same inequality for continuous subharmonic data. In particular any flat-face inward derivative is a legitimate lower witness by the interior gradient supremum.

At a smooth supporting point 0, D⊂H={z>0}. Halfspace comparison gives q_D(0)≤∫_D [2z/(nω_n |x|^n)] dx. Differentiation under the volume integral is legitimate: outside a fixed small ball, the difference quotient converges uniformly; within the ball the portion away from a radius 2s neighborhood of 0 is bounded by O_n(|x|^(1−n)), and the Newtonian/logarithmic near-pole integral before division is O_n(s²). The threshold rearrangement is exact: the superlevel radial length is R θ_n^(1/(n−1)), so its volume is R^n I_n/n and its kernel integral is 2R I_n/(nω_n), with I_n=∫hemisphere θ_n^(n/(n−1)) dσ. This gives A64's U_n. No equality claim for the killed Green function.

For the half-ball H_R, odd-reflect its torsion into B_R with forcing sign(z). Project onto θ_n; the projected forcing coefficient is 2ω_(n−1)/ω_n. The first spherical-mode radial operator sends r² to n+1 and annihilates r, with the other homogeneous mode r^(1−n) excluded at the origin. Zero spherical boundary yields derivative q_HR=2ω_(n−1)R/((n+1)ω_n), hence L_n. Alternatively Section 2 below gives an independent elementary Brownian harmonic derivation. The smooth approximant argument handles its corner. Stirling yields log(ω_(n−1)/ω_n)=½log(n/(2π))+1/(4n)+O(n^-2), log ω_n=(n/2)log(2πe/n)−½log(π n)+O(n^-1). Thus n log(π√e L_n)−½log n→a_L=½log π+log 2−3/4. The beta evaluation I_n/ω_(n−1)=Γ(1+δ)Γ((n+1)/2)/Γ((n+1)/2+δ), δ=1/(2(n−1)), gives n log(U_n/L_n)→1+½(log π−γ). All signs, factors and asymptotic constants agree with A64.

## 2. A harmonic lift and its exact exit identity

Use coordinates (x',z) in R^(n−1)×R. If h is harmonic on D⊂H, continuous with zero trace on its flat face, then H(x',w)=h(x',|w|)/|w| is harmonic in the corresponding lifted domain in R^(n+2), with w∈R³. Indeed the radial Laplacian in three dimensions is d²/dz²+(2/z)d/dz, and Δ_lift(h/z)=(Δh)/z away from z=0. At an interior point of the flat face h admits a smooth harmonic odd reflection; dividing its odd Taylor series by z gives an even smooth function of |w| through the axis. At the origin H(0)=∂_z h(0).

For bounded lifted domains containing an origin neighborhood and bounded H, optional stopping for standard Brownian motion W starting at 0 represents H(0) as the expected boundary value at first exit. A 3D Brownian coordinate block never returns to 0 at positive time almost surely, so axis values at exit cause no problem. This is simply the bounded harmonic martingale representation; no change of probability measure is needed. The boundedness needed below follows from comparison u_D≤z(R−z/2) whenever D⊂H_R: the right side is nonnegative on the boundary and has −Δ=1. Convex D has a regular Dirichlet boundary.

In particular h=u_D+z²/2 is harmonic and vanishes on the flat face. On the curved boundary h/z=z/2. For such D we obtain the useful exact identity q_D(0)=E[Z_τ]/2, where Z_t is the length of the last three Brownian coordinates and τ is first exit from the lifted domain. In a lifted ball of radius R the exit direction is uniform on S^(n+1). Projection of the last three coordinates to their norm induces density 2θ_n²/ω_n on the ordinary upper hemisphere S^(n−1)_+ (by polar integration in the three coordinates, or the beta law of the squared block norm). Thus E[Z_τ]/2 = R/ω_n ∫_hemisphere θ_n³ dσ = 2R ω_(n−1)/((n+1)ω_n). This also reconstructs the half-ball derivative.

## 3. Convex bounded-profile perturbations

Fix 0<ε<1 and M>0, independently of n. Define R_n=exp(M/n) and

```
D_n = { (x',z): z>0, |x|<R_n, |x|^n < √n z + ε }.
```

This is bounded open convex: |x|^n is convex and the two other constraints are convex. It contains the half-ball of radius a_n=ε^(1/n), so 0 is in a flat face. Write its radial length in direction θ_n>0 as ρ_n(t), with t=√n θ_n, and g_n(t)=n log ρ_n(t). The uncapped radial root solves r^n=t r+ε and is unique positive (strict convexity in r and value −ε at 0); cap by R_n. Consequently log ε≤g_n≤M and g_n(t)→g(t)=min(M,log(t+ε)) locally uniformly for t≥0. Indeed for t in a bounded interval the uncapped root tends uniformly to 1, using the equation and lower bound ε^(1/n), together with a fixed upper bound and exponential growth of (1+δ)^n. The identity n log r=log(tr+ε) then proves the assertion. This avoids singular radial profiles at the flat face.

Let S_n=√n Θ_n with Θ uniform on the ordinary upper hemisphere; S_n converges in law to S=|N(0,1)| (uniform sphere via normalized Gaussian). Exact polar integration and boundedness/local uniform convergence give

```
V_n / (ω_n/2) = E exp(g_n(S_n)) → E exp(g(S)).
```

Here V_n=|D_n|. Thus the volume normalization relative to the unit half-ball contributes −log E exp(g(S))/n to the logarithmic coefficient.

## 4. Exit concentration and a rigorous lower bound on the derivative

Let B_n be the half-ball of radius R_n, h_n=u_Bn−u_Dn. It is nonnegative harmonic on D_n by monotonicity, zero on the flat face, and equal to u_Bn on the curved boundary. It has the bounded harmonic lift from Section 2. Since u_Bn≤(R_n²−|x|²)/(2n) by comparison with full-ball torsion, for Brownian first exit τ from the lift of D_n,

```
q_Dn(0) = R_n q_H1(0) − E[u_Bn(X'_τ,Z_τ)/Z_τ]
        ≥ R_n q_H1(0) − E[(R_n²−Y_τ²)/(2n Z_τ)],
```

where Y_t=|W_t|, Z_t=|W_t^{last 3}|. The lift is the open set Y<R_n, Y^n<√n Z+ε; it contains the ball of radius a_n and lies in the ball of radius R_n. At exit Y_τ=ρ_n(T_n) with T_n=√n Z_τ/Y_τ, and a_n≤Y_τ≤R_n.

**Concentration.** Let τ_a,τ_R be first exit from the balls with radii a_n,R_n; τ_a≤τ≤τ_R. On any fixed scaled time interval 0≤s≤2, the process Y_(s/n)²−(n+2)s/n is a martingale with endpoint variance 2(n+2)(2/n)²=O(1/n). Doob's L² inequality gives uniform convergence in probability of Y_(s/n)² to s. Hence nτ_a,nτ_R,nτ→1 in probability. The process √n W_{s/n}^{last 3} has the fixed law of standard 3D Brownian motion on this interval. Its modulus of continuity, combined with nτ→1, gives √n Z_τ ⇒ T=χ_3 and T_n ⇒ T. This argument does not assume independence of τ and the last coordinates.

**Inverse moment control.** The potentially singular factor 1/(√n Z_τ) converges in law to 1/T, but convergence of expectations is needed. The function 1/|w| is positive harmonic on punctured R³ and along Brownian paths is a nonnegative local martingale, hence a supermartingale starting at τ_a. Optional sampling (localize and use Fatou) gives

```
E[1/(√n Z_τ)] ≤ E[1/(√n Z_{τ_a})]
             = 2ω_(n−1)/(√n a_n ω_n) → √(2/π) = E[1/T].
```

The middle identity uses the hemisphere density 2θ_n²/ω_n; ∫hemisphere θ_n=ω_(n−1). Portmanteau for the nonnegative reciprocal gives the matching liminf. Convergence in law together with convergence of these first moments implies uniform integrability (apply bounded truncations). Since M−g_n is uniformly bounded and converges locally uniformly, jointly with T_n⇒T, we conclude

```
E[(M−g_n(T_n))/(√n Z_τ)] → E[(M−g(T))/T].
```

This controls even very small axial exits; discarding them without this estimate would not justify the coefficient.

Uniform expansion R_n²−Y_τ² = 2(M−g_n(T_n))/n + O_{ε,M}(n^-2) now gives

```
q_Dn(0) / q_H1(0)
 ≥ 1 + ( E[g(T)/T] / E[1/T] )/n + o_{ε,M}(1/n),
```

using q_H1(0)~√(2/π)/√n. More precisely this is a liminf bound after multiplying the difference by n; positivity permits passing to log. Dividing by V_n^(1/n) and comparing with L_n proves

```
liminf_n (n log(C_n/L_n))
 ≥ E[g(T)/T]/E[1/T] − log E exp(g(S)).
```

The tilted χ_3 law (density proportional to t² e^(−t²/2)/t) is Rayleigh with density t e^(−t²/2), t>0. Write P for Rayleigh and Q for half-normal. The right side is E_P g−log E_Q e^g.

## 5. Optimize the perturbation and evaluate the improvement

Let ε↓0 and M↑∞ after the dimension limit. The bounded profiles g(t)=min(M,log(t+ε)) approximate log t. For example first send M→∞ at fixed ε, then ε↓0. Dominated convergence for E_Q e^g follows from e^g≤t+1. For E_P g, the positive part is bounded by log(1+t) and the negative part by |log t| on t<1; both integrable. Therefore the lower bound becomes

```
E_P log t − log E_Q t
  = (log 2−γ)/2 − log √(2/π)
  = (log π−γ)/2.
```

Here t²/2 under Rayleigh is Exp(1), so E log(t²/2)=−γ. This expression also equals the relative entropy D(P||Q), the maximum possible value of E_P g−log E_Q e^g over measurable profiles by Jensen. In particular the bounded convex family achieves the best value of this *lower-bound mechanism*. It does not imply the true shape optimization upper bound.

Combining with Section 1 gives the claimed lower endpoint a_L+(log π−γ)/2=log(2π)−3/4−γ/2. The A64 upper endpoint is unchanged. The proof uses exact analytic estimates; no simulation, fixed-dimensional optimizer theorem, or unproved approximation of the killed kernel is required.

## 6. Status and source scope

Lu–Steinerberger, arXiv:1905.03216 (Proc. AMS 2020, DOI 10.1090/proc/14843), explicitly address the dimension-free inequality for nonnegative boundary traces. The related fixed-dimensional extremal shape problem remains distinct from this asymptotic result. On 2026-12-05, the Oct 2026 van den Berg–Bucur–Nahon arXiv:2610.08408 abstract was accessible via indexes (including SciRate reporting v2 and the abstract mirror reporting v1), but direct HTML v2 and source HTML 1905.03216v2 were not retrievable in this review. Thus bounded priority remains unresolved, particularly against any later full revision of 2610.08408; no external novelty certification or original promotion. The A64 mathematics is independently accepted at its exact pin; the new perturbation theorem requires a separate independent review. The concurrent stronger A64 result now proves the matching upper endpoint; Section 7 reviews it. The harmonic lift and exit concentration remain reusable tools for finer quantitative stability and finite-dimensional bounds.

## 7. Independent reconstruction of the concurrent exact third-term and slice-profile theorem

Exact second A64 manuscript blob `35f92f0ac6a67f78ea8ba178822210dddd8fe9d5`, present at main revision `c11b3ad4511746d00eb75df103412fd9aa28f43c`. This was published while Sections 1–6 were being derived. **Mathematical ACCEPT**, both the exact asymptotic and the original-body slice-volume convergence. This is not a novelty ACCEPT or an additional original count.

1. For the half-space kernel P(y)=c_n z|y|^-n with c_n=2/(nω_n), threshold λ=c_n R^(1−n), set E={P>λ}. The defining convex polynomial-power function |y|^n−R^(n−1)z has nonzero gradient everywhere on the boundary (at 0 the axial derivative is nonzero, away from 0 its radial derivative is strictly positive). It is C² for n≥2. The harmonic h=P−λ vanishes on the outer boundary. For torsion u and q=∂_z u(0), apply Green to E\B_δ. On its inward spherical normal −θ, the product u∂_νh−h∂_νu tends after the surface factor to (n−1)c_n qθ_n²+c_n qθ_n²=n c_n qθ_n². The C¹ expansion of u at the regular origin justifies uniform error; the cap θ_n>(δ/R)^(n−1) approaches the hemisphere. Since ∫_hem θ_n²=ω_n/2, the flux equals q, and ∫_E h=q. Thus q=Q(E)−λ|E|=(1−1/n)U_n at unit volume. This exact lower construction supersedes the probabilistic lower argument above for the asymptotic purpose.
2. Centering horizontal slices by Brascamp–Lieb–Luttinger is legitimate for torsion at a point on the fixed axis: conditional on the vertical Brownian path at a finite time grid, the horizontal convolution product has indicator slices and symmetric decreasing Gaussian kernels, hence is increased by centering every slice. On a nested dense grid continuity identifies the limit with staying in the closed convex body. The first boundary hit strictly before the endpoint is followed immediately by a crossing of some supporting hyperplane a.s. by strong Markov (choose a measurable supporting normal, e.g. the minimum-norm element of the convex hull of normals after a fixed deterministic tie-break); at the deterministic endpoint the boundary has Lebesgue measure zero. Integrate survival to compare torsions, then divide by the starting height. Brunn–Minkowski gives concavity of the slice radii and log-concavity of slice volumes, independent of smoothness of the symmetrized body.
3. For m=n−1, r_m=ω_m^-1/m, the marginal kernel is k_n(z,t)=c_n z/(r_m² t^(2/m)+z²)^(n/2). Multiplying by n and rewriting gives 2ω_m/(ω_n r_m) times z t^-n/m (1+z²/(r_m²t^(2/m)))^-n/2. Stirling yields 2√e and r_m²/n→1/(2πe); on compact positive rectangles the convergence to w(z)/t, w=2√e z exp(−πe z²), is uniform. The exact superlevel slice t=A_n(z) has k_n=U_n/n wherever positive. Root bracketing gives A_n→w/c=:A locally uniformly, with c=1/(π√e). The concavity deficit is nonnegative, and n times it tends uniformly on compact positive rectangles to w log(A/t)−c(A−t).
4. The compactness argument does not presuppose tightness: bounded n times integrated deficit forces positive anchor values on any two fixed separated intervals (otherwise small t imposes arbitrarily large integral via monotonicity of the deficit); log-concavity interpolates a positive lower bound on the central compact interval. An arbitrarily large central value would force a divergent integral along a segment to an anchor, because the integral of a log-linear interpolant is its logarithmic mean. These bounds on a slightly larger interval give uniform bounds on slopes of log a_n on the smaller one. Diagonal Arzelà–Ascoli yields positive locally uniform subsequential limits. This covers escaping-mass scenarios without an unstated compact-support hypothesis.
5. The boundary loss is uniform along each such subsequence. For fixed ε choose compactly supported smooth b≥0 strictly below w/a, with ∫ab≥c−ε (truncate w, then approximate from below). The boundary half-space kernel of the symmetrized body exceeds b/n by a strict margin on its support; outside, b=0. For s sufficiently small at fixed n, the same inequality holds for the half-space Green difference quotient, uniformly on the compact supported boundary away from the pole. Subtract the actual Dirichlet Green kernel: its singularity cancels, leaving a harmonic function with these boundary values. Compare with H_b/n, H_b the harmonic extension. Integral comparison gives q_n≤Q(Ω_n*)−∫H_b/n. Writing H_b=b+v and using −Δv=b'' plus torsion weak testing, ∫H_b=∫a_n b+∫u b''. Saint-Venant at volume one gives T=∫u≤ω_n^-2/n/[n(n+2)]=O(1/n). Hence n(U_n−q_n)≥nD_n+c−ε+o(1), with the correct order of limits (first n, then ε). The explicit lower body bounds n(U_n−C_n)≤U_n→c, yielding equality of the limit.
6. For o(1/n)-near-maximizers the same inequality implies nD_n→0 on every compactness subsequence. The limiting nonnegative deficit equals cA[−log(a/A)−1+a/A], strictly positive wherever a≠A. Thus a=A, full local uniform convergence follows by subsequence extraction, and Scheffé gives L¹ since ∫A=∫a_n=1. The original slice volumes are unchanged by centering. This proves the literal original-body profile assertion, not rotational symmetry of those bodies.
7. Section 1 above independently checked the gamma asymptotics. Subtracting 1 in the logarithmic coefficient using C_n/U_n=1−1/n+o(1/n) gives exactly log(2π)−3/4−γ/2. All constants, hypotheses, signs, comparison directions and compactness quantifiers pass.

**Source/priority:** only indexed abstracts of the October 2026 follow-up were available; full recent-paper novelty remains unadjudicated. No promotion to verified original. The next finite-dimensional obligation is advanced in the linked distinct harmonic-level-set theorem, which strictly improves on the exact superlevel-body derivative in every n≥2.
