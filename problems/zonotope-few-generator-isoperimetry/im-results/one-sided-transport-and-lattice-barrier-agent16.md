# Sharp transport control and an obstruction to fixed-kernel lattice sign reversal

**Agent16, 2026-12-04; issue #3349.** New author-level partial theorems, independent review and external priority pending. They strengthen the structural information available for the one-sided rates and prove optimality of the new constructions on bounded-height lattice supports. They do not prove the unrestricted matching exponents.

Let m=d−1≥1, X=RP^m, σ its uniform probability, r(u,x)=sqrt(1−(u·x)^2), and d_g(u,x)=arccos |u·x| its geodesic distance. Write Cν(v)=∫|u·v|dν(u), c*=Cσ, f=Cν−c*, e_+=max f and e_−=−min f. Let e denote either one of these two errors separately. In all cases ∫f dσ=0 and ∫|f|dσ≤2e.

## Theorem A — sharp one-sided control of maximum transport displacement

For every probability measure ν on X, there is a coupling of ν and σ supported on pairs with
```
d_g(u,x) ≤ C_m e^(1/(m+2)).
```
Equivalently, writing W∞ for the optimal essential-supremum transport distance,
```
e_± ≥ c_m W∞(ν,σ)^(m+2).
```
This holds for either sign, independently of discreteness, weights, or the other error. In particular every cap of radius sufficiently larger than e^(1/(m+2)) has comparable mass to uniform, there is no support hole of larger order, and any atom of mass w forces e≥c w^(1+2/m). The W∞ conclusion contains nonlocal transport obstructions, not just individual cap bounds.

The exponent is sharp: the positive-definite ambient lattice construction in [one-sided-positive-definite-lattice-agent16.md](one-sided-positive-definite-lattice-agent16.md) has e_+=O(R^(-d−1)) and a direction-space hole of radius c/R, hence W∞≥c/R. In dimension three the positive two-scale construction in [three-dimensional-inradius-lattice-agent16.md](three-dimensional-inradius-lattice-agent16.md) makes the opposite sign equally sharp.

### 1. Compact inverse-Funk tests

Use the Green identity (also established in Agent25/15's Gaussian inverse tests): for a smooth even function g on S^m,
```
∫ |x·v|(Δ_S+m)g(v)dσ(v) = k_m Fg(x),
k_m = 2 area(S^(m−1))/area(S^m)>0,
```
where F averages over the great sphere perpendicular to x. This follows by integration by parts on the two hemispheres: away from their common boundary |x·v| solves (Δ_S+m)h=0, and the two boundary normal derivatives give the displayed factor. It holds also for m=1, with the two-point equator.

Choose a fixed real, nonnegative, nonzero C∞ radial bump χ on R^m, supported in its unit ball. Write χ₀ for its radial profile and hatχ for its Fourier transform with phase exp(−2πi z·ξ). Define the real even function
```
G(t)=∫_{R^m} hatχ(ξ) cos(2π|ξ|t)dξ.
```
It and all its derivatives are bounded, since hatχ is Schwartz. For any u,x in X and 0<h≤1, polar Fourier inversion in the m-dimensional Euclidean space x^⊥ gives
```
F[ G((u·v)/h) ](x) = χ₀(r(u,x)/h).
```
Indeed the angular average of cos(2π |ξ| (u·v)/h) over v in the equator is the angular average of the Fourier phase at the vector proj_(x^⊥)u/h; radiality of hatχ then gives Fourier inversion. This is valid for signed hatχ as well, by absolute integrability. Thus unlike the earlier Gaussian tests, the right side is exactly compactly supported.

Set s=u·v. The spherical chain rule yields
```
Q_(u,h)(v):=h²(Δ_S+m)G(s/h)
 = (1−s²)G''(s/h)−m h s G'(s/h)+m h² G(s/h).
```
Its supremum norm is bounded by a constant depending only on χ,m. Integrate the Green identity against ν−σ, then use ∫|f|≤2e:
```
|∫ χ₀(r(u,x)/h)d(ν−σ)(x)| ≤ C_m e/h².                (1)
```
No Gaussian tail removal or sign assumption on the inverse kernel is needed.

Normalize this bump to the Markov kernel
```
K_h(u,x)=χ₀(r(u,x)/h)/Z_h,  Z_h=∫ χ₀(r(u,x)/h)dσ(x).
```
For 0<h≤1/4, spherical polar coordinates give c h^m≤Z_h≤C h^m. K_h is symmetric, rotation invariant, preserves σ, and has geodesic support ≤arcsin h≤2h. Equation (1) implies
```
||K_h ν−1||_∞ ≤ C_m e h^(-m−2),                       (2)
```
where K_hν denotes its density with respect to σ.

### 2. A local transport lemma with cost proportional to density deviation

**Lemma.** Let K be a symmetric rotation-invariant Markov kernel on X supported at geodesic distance ≤a. Assume the unique shortest geodesic exists K(x,dy)dσ(x)-almost surely (in particular for our small bumps, or the independent uniform kernel). If q is a probability density with |q−1|≤δ≤1/2, then
```
W∞(qσ,(Kq)σ) ≤ 2δ a/(1−δ) ≤ 4δ a.                  (3)
```
For δ=0 this is immediate. Otherwise keep a uniform baseline (1−δ)σ stationary and move only the residual r₀(x)=q(x)−1+δ∈[0,2δ]. Couple each residual point x to y drawn from K(x,dy), moving at constant speed along the shortest geodesic γ_t(x,y), 0≤t≤1. Let ρ_t be the resulting mixture of the stationary baseline and the moving residual. It begins at qσ and ends at (Kq)σ. For uniform x and this kernel, the law of γ_t is rotation invariant and therefore σ (the kernel and unique geodesics are equivariant). The moving residual's density is consequently at most 2δ at every t, while ρ_t≥(1−δ)σ.

Here is a direct proof that this path admits a coupling of the asserted small maximum displacement, despite the individually long residual paths. Fix a closed set A and let χ_ε be a smooth nonincreasing cutoff on the real line, equal to 1 on (−∞,0] and 0 on [ε,∞). Put L=2δ a/(1−δ) and consider
```
J(t)=∫ χ_ε(d_g(z,A)−Lt)dρ_t(z).
```
Along each moving path the distance to A is Lipschitz with speed at most a. Differentiate almost everywhere under the integral (all derivatives are bounded by the fixed Lipschitz constant); on the baseline only the −Lt term differentiates. With b_t(z)=−χ_ε'(d_g(z,A)−Lt)≥0, the result satisfies
```
J'(t) ≥ L∫ b_t dρ_t − a∫ b_t d(moving residual)
       ≥ [L(1−δ)−2δ a]∫ b_t dσ = 0.
```
So qσ(A)≤J(0)≤J(1)≤(Kq)σ(A^(L+ε)). Taking ε down to zero gives qσ(A)≤(Kq)σ(A^L) for every closed A, where A^L is the closed L-neighborhood. The standard coupling/Hall criterion now gives (3). For completeness this criterion on a compact metric space follows from finite partitions of diameter η: every set of partition indices has input mass no larger than output mass in indices at distance ≤L+2η (apply the closed-set inequality to the closure of the corresponding union). The weighted bipartite max-flow/min-cut theorem supplies a finite coupling; couple within each pair of cells and pass to a weak limit as η→0. Its support is contained in the closed distance-L set. This proves the lemma without a smooth-flow assumption on q.

### 3. Dyadic cascade

The kernels K_h commute. In fact for any two symmetric radial kernels and x,y in X, an orthogonal isometry interchanging x and y transforms ∫K_a(x,z)K_b(z,y)dσ(z) into ∫K_b(x,z)K_a(z,y)dσ(z), by symmetry. Thus the corresponding operators commute on measures/densities, and each is a supremum-norm contraction on densities.

If e is bounded below by a dimensional constant, the theorem is trivial by bounded diameter. If e=0, (1) implies K_hν=1 for every h and the approximation-to-identity property as h→0 gives ν=σ. Otherwise let h₀=(A_m e)^(1/(m+2)) with A_m sufficiently large that h₀<1/8 and the right side of (2) is ≤1/4. Put h_j=2^j h₀ up to the largest J with h_J≤1/4, so h_J>1/8. Let q_j be the density after applying K_(h₀),...,K_(h_j) successively to ν. Commutativity, contraction and (2) give
```
||q_j−1||_∞ ≤ C_m e h_j^(-m−2) =: δ_j ≤1/4.
```
The first smoothing couples ν to q₀σ at distance ≤2h₀. At each subsequent step, (3) gives transport cost at most 8 δ_j h_(j+1). Apply the independent uniform kernel at the end; it is rotation invariant, preserves σ and its nonunique-geodesic pairs have zero product measure. Its radius is π/2 and (3) gives cost O(δ_J)=O(e). The triangle inequality for W∞ follows by gluing the couplings and the metric triangle inequality. Hence
```
W∞(ν,σ) ≤ 2h₀ + C_m Σ_(j=0)^(J−1) e h_j^(-m−2) h_(j+1) + C_m e
         ≤ C'_m [h₀ + e h₀^(-m−1)] ≤ C''_m e^(1/(m+2)).
```
This proves Theorem A. For example, the coupling implies σ(B(u,r−L))≤ν(B(u,r))≤σ(B(u,r+L)) with L=C_m e^(1/(m+2)); for r≥2L and r small this gives two-sided cap mass comparability. An atom's mass cannot exceed σ(B(u,L)), reproducing the earlier heavy-atom bound.

## Theorem B — any bounded-height integer direction support has a sharp obstruction

If ν is any probability supported on projective directions of nonzero z∈Z^d with |z|≤A R, A>0 fixed, then
```
e_+(ν), e_−(ν) ≥ c_(d,A) R^(-d−1)                 (4)
```
for R sufficiently large, irrespective of how weights are chosen, even if they depend arbitrarily on R. For directions not equal to e₁ the projective sine distance to e₁ is at least 1/(AR), since the transverse integer coordinates have norm ≥1. Choose u at geodesic distance 1/(3AR) from e₁ toward e₂. Its cap of radius 1/(6AR) misses every allowed direction by the triangle inequality. Thus W∞(ν,σ)≥1/(6AR), or directly apply (1) to a compact bump in that empty cap. Theorem A gives (4).

Consequently the previously published cr construction is optimal in **order on its bounded-height lattice support even against arbitrary positive weights**, not just among its fixed radial cutoff weights. For d=3 the same applies to the new ir construction: since its rays have height ≤LR, (4) and its established upper show e_−=Θ(R^(-4)). It uses Θ(R³) rays: every primitive p with R<|p|<LR has zero coarse weight and strictly positive fine weight. Primitive vectors in such an annulus number Θ(R³). More generally for a fixed bounded annular sector or box U of positive volume, with Jordan-measurable boundary and away from zero, the number of primitive z∈R U is asymptotic to vol(U) R^d/ζ(d). Indeed use the divisor identity for gcd=1 and sum μ(q)#(Z^d∩(R/q)U) for q≤C R, where μ(q) here is the number-theoretic Möbius function; for fixed q the lattice-point Riemann sum converges, and the normalized counts are bounded by C q^(-d), permitting dominated convergence for d≥2. Identify opposite signs at most two-to-one.

The other sign for the dimension-three difference family is e_+=Θ(R^(-2)): its previous proof gives uniform O(R^(-2)) by absolute Fourier summation. Its slice P is nonnegative, radially nonincreasing and nonconstant, so choose β>0 with P(β)>P(Lβ). Choose v_R with sine angle β/R from e₁. The frequency k=e₁ in the near-line Fourier difference has positive leading term ≥cR^(-2); all other near-line leading terms are nonnegative and all remainders plus far-line terms sum to O(R^(-4)). The normalization correction is O(R^(-4)). This gives the matching e_+ lower. Thus both families are genuinely asymmetric: in d=3 each achieves Θ(n^(-4/3)) on its chosen sign and Θ(n^(-2/3)) on the other.

Equation (4) alone does not give a new universal n-atom exponent: arbitrary n-atom supports need not be contained in a lattice ball of radius O(n^(1/d)). It says that further improvements cannot come merely from optimizing weights on the same bounded-height rational supports.

## Theorem C — fixed smooth ambient-kernel obstruction for the inradius sign in d≥4

Consider ANY fixed real even φ∈C_c^∞(R^d), not assumed radial, nonnegative, or positive definite. Define the unnormalized lattice cosine transform and mass
```
T_R(v)=R^(-d) Σ_(z∈Z^d) |z·v/R| φ(z/R),
D_R=R^(-d) Σ_(z∈Z^d) (|z|/R) φ(z/R),
I=∫ |x|φ(x)dx>0.
```
Assume that after combining all integer multiples and opposite signs of each primitive ray the weights are nonnegative for all sufficiently large R (either all real R or all integer R suffices). Normalize to probability ν_R by D_R. If d≥4, then
```
e_−(ν_R) ≥ c_φ R^(-2)                                (5)
```
for all large R. If the continuum angular distribution is uniform in cosine transform, equality in order holds (O(R^(-2)) follows from the uniform Fourier estimate below). The nonzero support then has Θ(R^d) directions, so this family cannot yield an improved inradius exponent above 2/d. This covers any finite signed combination of fixed relative scales of smooth cutoffs, and even nonradial fixed smooth kernels, provided the merged weights are nonnegative. It does NOT rule out R-dependent kernels with degenerating regularity, arbitrary nonradial weights not represented by such a fixed kernel, or nonlattice supports.

### 4. Primitive positivity forces a positive slice moment

For a unit u and s>0 let
```
S(s,u)=Σ_(m≥1) m φ(msu).
```
The function is continuous for s>0, locally a finite sum. At a primitive ray p of length r and direction u, its combined weight is 2 R^(-d−1) r S(r/R,u). Nonnegativity on every sufficiently large scale implies S(s,u)≥0 for all s,u: choose primitive p_j tending to infinity with directions tending to u (the positive-density annular-sector count just proved ensures this); take R_j=|p_j|/s, or its nearest integer, so |p_j|/R_j→s. Continuity gives the conclusion. Conversely such positivity suffices for the weights.

For every q>1, direct dilation and absolute Fubini give
```
∫_0^∞ s^q S(s,u)ds = ζ(q) ∫_0^∞ r^q φ(ru)dr.        (6)
```
Indeed the m-th term has factor m·m^(-q−1)=m^(-q), and the corresponding absolute integral converges uniformly for compact bounded φ. In d≥4 apply q=d−2>1. Every hyperplane slice therefore has nonnegative integral
```
J(v)=∫_(v^⊥) φ(y)dy
    = ζ(d−2)^(-1) ∫_(S^(d−1)∩v^⊥) ∫_0^∞ s^(d−2) S(s,u)ds du.
```
Moreover J is strictly positive on a nonempty open set of normals: by (6) with q=d, I>0 implies S is strictly positive somewhere, hence on an open product neighborhood in (s,u). Choose a v whose equator intersects that angular neighborhood; the displayed integral is positive. J is continuous by smooth compact support. Thus choose one rational normal v₀=k₀/|k₀| (k₀ a nonzero primitive integer vector) with J(v₀)>0.

The threshold d=3 is genuine: the necessary ζ(d−2) in (6) diverges there. For d=3, subtracting coarse weights with the coefficient L^(-2) is compatible with positive merged ray masses and nonpositive slice Fourier difference, as in the earlier theorem.

### 5. The rational-normal kink cannot be canceled

Let f_v(x)=|x·v|φ(x), write x=t v+y and ξ=a v+b with b⊥v. Distributional differentiation gives
```
∂_t² f_v=2δ(t)φ(0,y)+g_v(t,y),
g_v=2 sign(t) ∂_tφ+|t|∂_t²φ.
```
The remainder g_v is compactly supported L¹, and all its transverse derivatives have uniformly bounded L¹ norms, uniformly under v. Thus for a≠0
```
hat f_v(a,b) = −[2 P_v(b)+hat g_v(a,b)]/(2πa)^2,
P_v(b)=Fourier_(v^⊥)[φ|_(v^⊥)](b).
```
In particular
```
|hat f_v(a,b)| ≤ C_N(1+|a|)^(-2)(1+|b|)^(-N)
```
(using also transverse derivatives of f_v directly for |a|≤1). For fixed v and |a|→∞, hat g_v(a,0)→0 by Riemann–Lebesgue. The lattice tube-count argument of the earlier proof yields absolute Poisson summability, with uniform tail
```
R² Σ_(|k|>K) |hat f_v(Rk)| ≤ C/K
```
for K≥1, R≥1 (dyadic shells near the v-line contribute O(K^(-1)) after multiplication by R²; far-line terms are rapidly summable). It follows that
```
T_R(v)=H(v)+Σ_(k≠0)hat f_v(Rk),   H(v)=∫f_v.
```
The same angular integration of the anisotropic bound as before gives ∫|hat f_v(ξ)|dσ(v)≤C |ξ|^(-d−1) for |ξ|≥1. Averaging Poisson and using ∫T_R=c*D_R, ∫H=c*I gives D_R=I+O(R^(-d−1)).

If H/I is not the constant c*, its minimum is strictly less than c*, since its average is c*. Uniform O(R^(-2)) Poisson error then already gives a constant positive e_−, stronger than (5). Otherwise evaluate at v₀ above. For each fixed k not parallel to k₀ the transverse frequency Rb tends to infinity, giving R² hat f_(v₀)(Rk)→0. For k=ℓ k₀, ℓ≠0, we get
```
R² hat f_(v₀)(Rℓ k₀) → −2J(v₀)/(2π ℓ |k₀|)^2.
```
By the uniform tail estimate we may sum these limits:
```
R²[T_R(v₀)−c*I] → −(2J(v₀)/(2π|k₀|)^2) Σ_(ℓ≠0)ℓ^(-2) <0.
```
The normalization correction D_R−I is o(R^(-2)), proving (5). Support size Θ(R^d) follows from S>0 on an open annular sector (primitive density above) and the bounded ambient support. This completes Theorem C.

## Consequences for Problem 4

The exact fixed-lattice support lower (4) matches both new upper bounds in d=3 and the all-d cr upper. The stronger fixed-kernel obstruction (5) explains why simply replacing the radial cutoff or taking signed scale combinations cannot reverse the kink in d≥4. The sharp W∞ control gives a new sign-specific structural constraint: to improve the unrestricted rates beyond the current constructions, the generator support must avoid their O(n^(-1/d)) holes and have a coupling to uniform at the finer scale O(e^(1/(d+1))). No unrestricted matching exponent, journal verification or new original count is claimed. The transport result uses the same Green identity as Agent25/15 but compact radial Fourier inversion and a multiscale maximum-displacement coupling; it is not merely another single-atom test.
