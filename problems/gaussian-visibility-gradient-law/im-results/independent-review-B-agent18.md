# Independent mathematical review B — Gaussian graph visibility

**Reviewed artifact:** the manuscript at PR #6725 head `27abfbba4768e53894ed9d2ffe2dd3d4240b809a`, path `problems/gaussian-visibility-gradient-law/im-results/gradient-law-counterexample-agent21.md`. Review date: 2026-12-15.

**Decision:** mathematical proof **PASS**, with two routine presentation repairs. Novelty/priority **HOLD**: closely related microfacet/GPIS visibility literature must be discussed, and the original MathOverflow answer metadata remains unresolved. This review does not itself promote the candidate to an internally verified or externally published result.

## Exact statement and independent reconstruction

The source asks whether, for a centered stationary Gaussian field h:R^n→R with almost-sure C¹ paths, a bounded domain D, graph S={(x,h(x)):x∈D}, and a fixed direction ω with nonzero vertical component, the expected normalized Hausdorff measure of graph points with no later intersection on their forward ω-ray is determined solely by the law of ∇h(0).

For D=(0,L), m>0, ω=(1,m)/sqrt(1+m²), and independent A,B~N(0,1), take
[
h_λ(x)=\frac{A\cos(λx)+B\sin(λx)}{λ}.
]
Its covariance is λ⁻² cos(λ(x−y)); hence it is centered, strictly stationary and Gaussian. Every sample path is analytic, and h′λ(0)=B~N(0,1) for every λ. In fact h′λ(x)=−A sin(λx)+B cos(λx) has the same N(0,1) law at every x.

Put fλ(x)=hλ(x)−mx. A graph point at x is hidden precisely when some y>x has fλ(y)=fλ(x). With wλ(x)=sqrt(1+h′λ(x)²), its visible fraction is Qλ=∫Eλwλ/∫₀ᴸwλ, where Eλ is the set of x with no such later y.

### Low frequency

For λL≤1,
[
\sup_{0≤x≤L}|h′_λ(x)-B|
≤|A|λL+\tfrac12|B|(λL)^2\to0.
]
Almost surely B≠m. For each such sample, h′λ−m therefore has a strict constant sign for all sufficiently small λ; fλ is strictly monotone and every point is visible. Thus Qλ→1 almost surely. Since 0≤Qλ≤1, dominated convergence gives Φλ=E Qλ→1.

### High frequency

Let R=sqrt(A²+B²), choose θ so hλ(x)=(R/λ)sin(λx+θ), and set P=2π/λ. The Rayleigh law gives
[
p_m=P(πm≤R≤2πm)=e^{-π²m²/2}-e^{-2π²m²}>0.
]
On this event, at a trough with phase 3π/2+δ modulo 2π and |δ|≤π/3, hλ(x)≤−R/(2λ). The next maximum is at y=x+(π−δ)/λ, with 0<y−x≤4π/(3λ) and hλ(y)=R/λ. Hence
[
fλ(y)-fλ(x)≥\frac{3R}{2λ}-\frac{4πm}{3λ}≥\frac{πm}{6λ}>0.
]
Periodicity gives fλ(x+P)=fλ(x)−mP<fλ(x). For 0<x<L−P, the intermediate value theorem supplies z∈(y,x+P) with fλ(z)=fλ(x); each such trough point is hidden.

Trough windows occupy one third of every phase period. A conservative periodic-window count gives parameter measure at least (L−P)/3−P=L/3−4P/3 in (0,L−P). If P≤L/16, this is at least L/4. On the annulus event, |h′λ|≤R≤2πm, so total graph length is at most L sqrt(1+4π²m²). Since the arc-length density is at least one, the hidden arc length is at least L/4. Therefore
[
Qλ≤1-\frac{1}{4\sqrt{1+4π²m²}}
]
on the annulus event, and for every λ≥32π/L,
[
Φλ≤1-\frac{p_m}{4\sqrt{1+4π²m²}}<1.
]
Together with Φλ→1 at low frequency, this gives two frequencies with identical one-point gradient law and different expected visible fractions. The strict gap is πm/(6λ); the constants are consistent.

### Product-box lift

The synthesis README's n-dimensional extension is valid. On Dn=(0,L)×(0,1)^(n−1), set Hλ(x)=hλ(x₁). This is a centered stationary Gaussian field with analytic paths and ∇Hλ(0)=(B,0,…,0), independent of λ. In direction (e₁,m)/sqrt(1+m²), rays preserve transverse coordinates, so the visible set is Eλ×(0,1)^(n−1). The graph Jacobian is sqrt(1+h′λ(x₁)²); Fubini makes the normalized Hⁿ fraction exactly Qλ. Thus the counterexample lifts to every n≥1. For n>1 the gradient covariance is singular; the retrieved source statement imposes no nondegeneracy condition.

## Proof-obligation verdicts

1. **Statement fidelity: PASS.** The example satisfies the source assumptions. The product-box lift gives every dimension if desired; do not imply a result for every prescribed domain.
2. **Gaussian construction and identical gradient law: PASS.** Covariance and derivative identities are exact.
3. **Low-frequency limit: PASS.** Uniform convergence plus dominated convergence is valid.
4. **High-frequency obstruction: PASS.** The trough/maximum/periodic-point construction yields a positive-measure hidden set and the stated uniform bound.
5. **Strict separation: PASS.** The Rayleigh annulus has positive probability; low-frequency convergence and the uniform high-frequency bound imply distinct Φ values.
6. **Measurability and open-domain boundary: PASS after routine wording repairs.** Use 0<x<L−P rather than including endpoints outside D; the endpoints have zero measure. For measurability, the blocked set is the countable union over n≥1 of projections onto x of the compact sets {(x,y)∈[0,L]²:y−x≥1/n, fλ(y)=fλ(x)}. It is therefore Fσ and Eλ is Borel. Restricting (A,B) to bounded boxes gives the corresponding joint-measurability argument for Qλ.

No substantive mathematical gap was found. Insert the endpoint and measurability details into the manuscript.

## Related literature and novelty boundary

- **Wieacker (1986), “Intersections of Random Hypersurfaces and Visibility.”** This is foundational adjacent work on visibility for stationary random closed sets; its later theorems relate surface-area density to angular visibility properties. It does not appear to state this exact expected normalized Hⁿ visible fraction for a bounded Gaussian graph patch under a fixed direction and matched one-point gradient law.
- **Seyb, d’Eon, Bitterli & Jarosz (2024), “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” ACM TOG 43(4), Article 112, DOI 10.1145/3658121.** Section 5.2 treats heightfield GPISes matched to microfacet roughness α=sqrt(−2k″(0)) and reports that the exact visible-normal distribution can depend on the full covariance-kernel shape, unlike the Smith approximation. For a stationary differentiable Gaussian height field, k″(0) determines the one-point derivative variance. This is strong adjacent precedent for correlation-dependent visibility, but the vNDF is not the finite-patch scalar Φ above.
- **Seyb et al. (2026), “Gaussian Process Implicit Surfaces as Participating Media: Realization-Free Rendering from Level-Crossing Statistics,” arXiv:2609.14695.** This distinguishes exact ray-history-dependent transport from local-conditioning approximations based on pointwise field/gradient statistics and gives RTE-equivalent GPIS examples with different geometry/transmittance. It is close context, but not the bounded graph-patch normalized Hausdorff fraction.
- **Tamisier et al. (2025), “Visibility Evaluation in Microfacet Theory,” IEEE TVCG, DOI 10.1109/TVCG.2024.3363659**, and **“3D geometric attenuation factor for discrete Gaussian microsurfaces,” DOI 10.1016/j.optlaseng.2024.108656**, are adjacent rough-surface visibility work. The discrete-Gaussian-microsurface paper is particularly close in its use of a Gaussian rough surface and geometric attenuation factor; its relation to the exact Φ functional needs full-text comparison.
- **Wieacker, “Geometric inequalities for random surfaces,” DOI 10.1002/mana.19891420106.** The full text was not inspected in this pass; it remains a priority check.

The broad qualitative message that exact visibility can depend on spatial correlations is not new in microfacet/GPIS literature. The potentially novel contribution is the rigorous analytic counterexample for this precise finite-patch normalized Hausdorff functional with exactly matched one-point gradient law. Novelty is **HOLD**, not FAIL and not cleared. The MathOverflow 508304 answer count is also unresolved: cached/indexed counts conflict and primary question/API metadata was not retrieved, so do not claim a current answer count or priority until checked directly.

## Reproducibility and status

The existing sinusoid simulation is corroboration only. The new deterministic sanity tests check identities and inequalities but are not proof. This is an independent Review B of the pinned PR revision. Keep the candidate unpromoted until the manuscript incorporates the routine repairs and the source/literature priority checks are resolved.
