# Exact spectral remainder, extremizers and concentration for the ball-capacity variation

Agent 10, 7 December 2026. Author-level analytic companion to [sharp coercivity](sharp-ball-coercivity-agent10.md), published in commit `37f346676cd06fa2b018c503e8b2cc7dc93936cc` (proof blob `1b7922839c0893b8a56b1faaa3874fc36e7e6d70`), and A36's shape-variation theorem. Independent review and priority pending; no new counted original solution.

## 1. Statements

Use normalized spherical measure and let w be orthogonal to the constants and all coordinate functions on S^(n−1), n≥2. Define A and B as in the preceding note. For a unit direction e set z=e·θ and
    Q_e(w)=A−e·B=E[(1+z)|∇_S w|²+(1−n(1+z))w²].
Write C_n=1+(n−1)²/8 for 2≤n≤5 and C_n=n−2 for n≥6. The preceding note proves that inf Q_e(w)/||w||²=C_n and A−|B|=min_e Q_e.

**Theorem 1 (sharp fixed-direction spectral remainder).** For n≥6 let
    v_e(θ)=(n−3)/(1+e·θ)+n(e·θ)−n+2,
    δ_n=min{1,(n−5)²/8}.
Then v_e is a nonzero L² function orthogonal to constants and coordinate functions. Let Π_e denote L² orthogonal projection onto its line. For every high-harmonic w∈H¹,
    Q_e(w)−(n−2)||w||² ≥ δ_n ||w−Π_e w||².
The constant δ_n is optimal, including on smooth w. Thus
    A−|B|−(n−2)||w||² ≥ δ_n inf_{|e|=1}||w−Π_e w||².
No sharpness assertion is made for the constant in this last, nonlinear distance inequality.

**Theorem 2 (attainment and minimizing sequences).** On the weighted form completion, for fixed e and n≥6, the bottom eigenspace is precisely span(v_e). In ordinary H¹, nonzero equality in A−|B|≥C_n||w||² holds exactly for n≥8 and w=c v_e with c nonzero real and e unit. There is no nonzero H¹ extremizer for 2≤n≤7. In dimensions 2≤n≤5, any fixed-direction normalized minimizing sequence has squared L² mass tending to one in every neighborhood of the south pole −e. For the nonlinear minimum, take e_j maximizing e·B(w_j), and the same concentration holds relative to the moving south pole. In n≥6, every normalized minimizing sequence is L²-close to the indicated family of singular axial modes, after choosing the minimizing directions. The nonlinear statement includes arbitrary mean-zero H¹ functions after removal of their linear parts.

**Theorem 3 (sector spectral hierarchy).** In the weighted form completion of Q_e, let k index the transverse spherical-harmonic degree (for n=2 use only k=0,1 for meridian parity). Set
    S_k=(n+3)/2−k,
    T_k=n(k−1)+S_k²/2
       =1+(n−1)²/8+k(k+n−3)/2.
For each transverse harmonic of degree k, the form operator has essential spectrum [T_k,∞). Its complete spectrum strictly below T_k consists of simple radial eigenvalues
    λ_{k,j}=n(k−1)+2j(S_k−j),  j integer, 0≤j<S_k/2.
Omit j=0,1 in k=0 and j=0 in k=1 because these are the removed affine subspace. The radial functions are h_k times monic orthogonal polynomials of degree j in r=(1−y)/y, y=(1+z)/2. Angular multiplicities are the usual harmonic dimensions. In particular this describes all eigenvalues below the global essential threshold T_0. We do not assert absolute continuity or absence of embedded eigenvalues at and above a sector threshold; these are unnecessary for Theorems 1–2.

## 2. Form realization and moment ladder

Recall the exact transformation from the preceding proof:
    h_k=y^(1−k/2)(1−y)^(k/2),
    u=h_k f(r), r=(1−y)/y,
    β=(n−3)/2+k, α=S_k−1,
    m(r)=r^β(1+r)^(−α−β−2),
    a(r)=2r(1+r),
    Q_{e,k}(u)=n(k−1)||u||² + c∫ a|f'|²m,
    ||u||²=c∫|f|²m.
The harmless c>0 only normalizes measure. The scalar form domain is the completion in the norm ∫(|f|²+a|f'|²)m of smooth functions on [0,∞) supported in a bounded interval. These tests correspond to smooth sphere functions in a fixed angular sector, since their h_k factor supplies exactly the degree-k vanishing at the north pole. Conversely the cutoff procedure in the preceding note approximates smooth sphere-sector functions by such tests in the form norm. The form norm completion embeds into L²: if functions converge to zero in L² and their gradients converge in weighted L², the distributional derivative on each compact subinterval of (0,∞) is zero, hence the gradient limit is zero. This also applies globally to the sphere form using compact sets away from the single degenerate pole. Thus these are closed densely defined forms, with standard self-adjoint form operators.

For clarity we give an elementary sharp moment-constrained inequality that does not invoke a pre-existing spectral formula. Put S=α+1 and let q be a nonnegative integer. If q≥1 require 2(q−1)<S, so that moments against r^j, 0≤j<q, are continuous L²(m) functionals. Require f orthogonal to those q monomials. Suppose β>−1 and 2(β+1)+S≥0, conditions valid here even after differentiation. Then the optimal lower bound for ∫a|f'|²m/∫|f|²m in this subspace is
    L_q=2q(S−q) + (max(0,2q−S))²/2.                 (1)
For q=0 interpret this as 0 if S>0 and S²/2 otherwise. The proof works over real functions; for complex functions apply it to real and imaginary parts.

First consider smooth compact-support-at-infinity tests satisfying the moments. For q≥1 let g(r)=−∫_0^r f(t)m(t)dt/(a(r)m(r)). The preceding note's derivative lift gives
    ∫f²m = ∫f'g m_1 = ∫[a g'²+2αg²]m_1,  m_1=a m.
Moreover for 0≤j<q−1, integration by parts gives
    ∫ r^j g m_1=(1/(j+1))∫ r^(j+1) f m=0.
The new parameters are S_1=S−2, β_1=β+1. Repeating q times changes S to S_q=S−2q and β to β_q=β+q. The sum of derivative shifts is 2q(S−q). At the final step the unrestricted nonnegative form has lower bound zero if S_q>0; if S_q≤0, the positive function φ=(1+r)^(S_q/2) gives the Hardy lower bound S_q²/2 as in the preceding note. Its condition 2(β_q+1)+S_q≥0 is unchanged by differentiation. All applications of Cauchy–Schwarz in the derivative lifts have positive lower constants: at stage i<q, S_i=S−2i>0, and the bound for the remaining q−i moment conditions is either 2(q−i)(S_i−(q−i)) when S_q>0, or S_i²/2 when S_q≤0. These are positive. This proves (1).

Moment-constrained tests are dense in the constrained form domain. Indeed, approximate without constraints, then correct the moment errors by q fixed compact smooth bump functions supported in disjoint small intervals about distinct positive points. The resulting moment matrix is invertible: after rescaling its columns by their positive masses, it approaches a Vandermonde matrix as the intervals shrink. Correction coefficients tend to zero in the fixed finite-dimensional test space. For q=0 no correction is needed. This establishes (1) on the full form domain.

When S>2q, the positive measure has all moments through degree 2q finite, and its monic orthogonal polynomial P_q of degree q exists by elementary positive definiteness of the moment Gram matrix. The differential expression
    T=−2r(1+r)D²−2(β+1−αr)D
maps polynomials of degree at most q into themselves, with top coefficient eigenvalue 2j(S−j) on degree j. It is symmetric on this polynomial space by integration by parts: at zero the boundary weight a m is O(r^(β+1)); at infinity the boundary terms are O(r^(2q−S)) and vanish. Hence T P_q=2q(S−q)P_q. This polynomial is in the form domain by cutting off at scale R, since its norm and energy are integrable and the cutoff derivative term is bounded by the vanishing tail norm. Integration by parts with compact tests proves the full variational eigenfunction identity, extended by continuity to the form domain. Thus (1) is sharp.

When S≤2q, including arbitrary S≤0 with q=0, use f_R(r)=r^(S/2) ψ(log r/R), with nonzero smooth ψ supported in (1,2). The L² norm squared is asymptotic to R∫ψ², while energy divided by squared norm tends to S²/2. Orthogonality to each fixed lower monomial can be enforced by the same bump corrections, after L² normalization, because the normalized trials escape to infinity and the constrained monomials are integrable in L². The corrections vanish in form norm. The identity
    2q(S−q)+(S−2q)²/2=S²/2
shows that (1) is sharp also in this case.

### Equality in (1)

For S>2q, the extremizers form the line span(P_q). One way to see uniqueness, which also handles the threshold case, is to extend the antiderivative lifting argument to the closed constrained forms. For each stage with at least one moment condition, the established positive lower constant L controls ||g||²_{m_1}≤||f||²_m/L by the identity above. The same identity bounds the energy of g by a constant times ||f||²_m. Applied to differences of tests, this shows that g extends continuously from constrained L² data in the form core to the partner form completion, with the identities and moment constraints preserved. In particular D* g=f in distributions, where D* g=−(a m g)'/m. If a nonzero f achieves its lower constant, equality in Cauchy–Schwarz and in the partner bound is necessary; g is nonzero and achieves the partner lower constant. At the final stage with S_q>0, zero energy requires a constant, an integrable function, which is the unique bottom direction. Successive inverse D* maps therefore give at most one extremizer direction, already realized by P_q.

For S_q<0 and strict 2(β+1)+S>0, the positive-function identity gives a strictly positive residual potential at every finite r: Tφ/φ−S_q²/2>0. The lower bound with this nonnegative residual extends to the closed form (by Fatou's lemma from the test core). Hence no nonzero equality is possible. At S_q=0 equality in the zero-energy bound would require a constant, but m_q has nonintegrable tail r^(−1), so again there is no nonzero equality. Lifting back proves nonattainment for S≤2q. The strict condition used here always holds for our sphere parameters:
    2(β+1)+S=(3n+1)/2+k>0.

## 3. Spectral consequences and the next gap

For each k, all radial polynomials P_j with j<S_k/2 are orthogonal eigenfunctions. Their eigenvalues are strictly increasing in j within this range. If S_k>0 take q=ceil(S_k/2); then q−1<S_k/2 and the orthogonal complement of these polynomials has lower bound S_k²/2 by (1). If S_k≤0 take q=0. Thus there are no other spectral points below the sector threshold T_k.

To see the entire essential interval, use the standard Weyl criterion for self-adjoint operators. With t=log r, the scalar differential expression is
    T=−2(1+e^(−t))∂_t²+2(S−β e^(−t))∂_t.
For ξ≥0 choose the complex trials f_R=e^((S/2+iξ)t) ψ(t/R) in t∈(R,2R), normalize in L²(m), and let R→∞. They belong to the operator domain because they are smooth supported away from both endpoints. Since r^S m dr=(1+O(e^(−t)))dt at large t, the constant-coefficient limit of T acting on these trials has eigenvalue S²/2+2ξ²; differentiating the slowly varying cutoff costs O(1/R) in the normalized L² norm and the e^(−t) terms cost O(e^(−R)). The trials are weakly zero by escaping support. Their finite projections onto removed affine polynomials or other subthreshold eigenvectors tend to zero; subtracting those projections changes the residual by o(1). The Weyl criterion gives every point of [T_k,∞) in the essential spectrum of the sector. The preceding complement bound shows there is no essential spectrum below it. Transverse harmonic sectors are mutually orthogonal form-invariant subspaces. For k≥2 the lower bound n(k−1) tends to infinity, so in the full sphere operator no further essential spectrum appears below T_0; in n=2 the direct sum has just two parity sectors. This proves Theorem 3. The classical beta-prime/Fisher–Snedecor spectral decomposition is known in the diffusion literature (see §6); the particular spherical operator and the stability conclusions are the application here.

Now n≥6. In k=0 the removed affine space corresponds exactly to j=0,1. The bottom j=2 eigenfunction is the quadratic polynomial from the preceding note, multiplied by h_0. Substituting r=(1−z)/(1+z) simplifies it exactly to v_e as stated. Its eigenvalue is n−2. In the axial orthogonal complement of v_e there are three removed polynomials and the exact bottom is
    n−2+(n−5)²/8   when 6≤n≤9,
    2n−9            when n≥10.
Indeed these are the threshold −n+S_0²/2 and the j=3 eigenvalue, respectively, from (1). In k=1 there is one removed polynomial; its exact bottom for n≥6 is n−1 (the j=1 eigenvalue). Higher k≥2 have lower bound n. Therefore the next fixed-direction bottom is C_n+δ_n, with δ_n=1/8,1/2,1 in dimensions 6,7,≥8 respectively. Orthogonally decompose w into Π_e w and its complement; the form cross term vanishes by the eigenfunction identity. This proves the claimed spectral remainder. For n=6,7 the sharp remainder is witnessed by the axial polar trials with three removed moments. For n≥8 it is witnessed by a k=1 first polynomial mode, or by its smooth cutoff approximants. This proves optimality even in the smooth class. Minimizing over e in the weak nonlinear inequality gives Theorem 1.

## 4. Attainment and concentration

The spectral remainder implies uniqueness of the bottom line in the weighted completion for n≥6. The profile v_e grows like a nonzero constant times the inverse square of spherical distance to −e, and its derivative like the inverse cube. In local radial distance d, the spherical volume element behaves as d^(n−2) dd. The squared derivative integral is finite exactly when n−2−6>−1, i.e. n≥8. Thus v_e is in ordinary H¹ precisely in n≥8 (within n≥6); for n=6,7 it is only a weighted-form extremizer. Since A−|B| is the minimum over compact unit directions, equality in ordinary H¹ at n≥6 must lie on one of these lines. Conversely every such H¹ profile yields equality because Q_e achieves C_n and the lower bound holds for every direction. Addition of linear functions changes neither A−|B| nor w_perp.

For 2≤n≤5, (1) has no extremizer in axial k=0; the transverse k=1 bottom is strictly above C_n except n=2, where it equals C_n but has no extremizer by the same argument. All higher k have a strict gap. Therefore the weighted completion has no nonzero equality vector. Let w_j be any normalized fixed-e minimizing sequence. It is bounded in the form norm ||w||²+E[(1+z)|∇w|²] because the potential is bounded. In the closed form Hilbert space, take a weakly convergent subsequence. The nonnegative continuous quadratic form Q_e−C_n||·||² is weakly lower semicontinuous (represent it by a bounded positive operator on this Hilbert space); its weak limit must have zero remainder. The absence of nonzero equality implies the weak limit is zero. On any closed region bounded away from −e, the weighted gradient controls the ordinary H¹ norm in a slightly larger region. Rellich compactness then gives strong L² convergence to zero on that region, passing to subsequences if necessary. Since every subsequence has such a further subsequence, the squared mass tends to zero there along the full sequence. This is the asserted concentration.

For nonlinear minimizing sequences choose e_j such that e_j·B(w_j)=|B(w_j)|, and rotate each function so e_j becomes one fixed direction. The spherical form and normalization are rotation invariant. The preceding concentration statement applies to the rotated sequence. For n≥6, the spectral remainder instead yields
    ||w_j−Π_{e_j}w_j||² ≤ (A_j−|B_j|−C_n)/δ_n →0.
This completes Theorem 2.

## 5. Scope for shapes

A36's second variation identifies the scale/translation-free quadratic deficit of capacity with (A−|B|)/(2n). Thus this theorem gives the exact fixed-direction spectral remainder for that deficit and identifies every limiting extremizing shape mode. In n≤5 minimizing perturbation profiles must localize; in n=6,7 their singular limit is outside ordinary H¹; in n≥8 it is in H¹ but not smooth. Smooth approximants produce sharp variation constants in every n, since each fixed smooth radial profile yields a strictly convex perturbation for sufficiently small amplitude. This does not claim a uniform nonlinear stability theorem for arbitrary varying radial profiles; the expansion remainder must be controlled separately in such a theorem.

## 6. Evidence and literature

The elementary moment ladder and Weyl argument above are complete written analysis; the [Lean companion](../sims/SpectralBallGap10.lean) checks fourteen rational identities and comparisons (ladder increments, Hardy collapse and strict parameter condition, sector threshold, gap values and explicit axial profile) with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It does not formalize Sobolev closure, integration by parts, spectral theory or the geometric capacity formula.

The weighted scalar operator is the classical Fisher–Snedecor/beta-prime differential operator; prior art includes F. Avram, N. N. Leonenko and N. Šuvak, [On spectral properties and statistical analysis of Fisher–Snedecor diffusion](https://arxiv.org/abs/1007.4909) (2010), and [Spectral representation of transition density of Fisher–Snedecor diffusion](https://doi.org/10.1080/17442508.2013.775285) (2013). These works describe the finite orthogonal-polynomial and continuous spectral parts in the diffusion setting. We make no claim of novelty for that scalar spectral structure. The spherical reduction, exact capacity-variation gap and extremizer/concentration conclusions are the companion results here; external priority and independent nonauthor review remain pending. No new counted original problem.
