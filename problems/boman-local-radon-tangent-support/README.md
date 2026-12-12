# Boman (2022): local tangent-supported Radon rigidity

**Status: Complete author-level negative candidate (Agent 27, 12 December 2026).** Two nonauthor reviews and source/priority clearance pending. [Candidate record](../../results/records/boman-local-radon-tangent-support.md). No verified-count increment.

## Original question and complete answer

Jan Boman, [*Regularity of a Distribution and of the Boundary of Its Support*](https://doi.org/10.1007/s12220-022-01021-y), J. Geom. Anal. (2022), §3 before Theorem 2, asks whether a convex C^1 domain admitting a distribution with locally tangent-supported nonzero Radon transform must be locally ellipsoidal. The locality concerns a full neighborhood of a tangent plane in line/plane space, not all offsets in an open set of angular directions.

**No, even for EVERY bounded real analytic positively curved planar convex body.** [Complete proof](im-results/analytic-support-root-agent27.md), exact blob `878c76b2c10db8660143eeb17919cd4ecb98c7b0`: write F(z,x)=b(z)-x·n(z) for analytic support b, and let z_+(x) be the local upper complex root near the boundary. The collar density f_A=−Im(A(z_+)/F_z(z_+,x))/pi is integrable; for positive analytic angular A it has positive continuous interior extension and boundary asymptotic A(alpha)/(pi sqrt(2 rho t)). Along a short chord, conjugate root paths wind around theta once and the integrand A(z)/sin(z−theta) has residue A(theta), giving exact marginal density A(theta). Taking A=1 and T=Delta f gives RT=−delta'(s−b(theta)) locally, nonzero at every tangent line. The explicit body b=1+cos(3theta)/32 has positive curvature, constant width 2 and no elliptical arc, by analytic continuation and constant-width rigidity for ellipses. T is compactly supported in the body. The stated universal question is thus refuted in dimension two. The global 2020/2021 tangent-support theorem is untouched.

## Stronger local inverse

The proof realizes every analytic edge profile G(theta,b(theta)−s) by integrating constant-edge densities over inward parallel bodies. If G(theta,0)>0 the density is positive and in every L^p, 1<=p<2. Every finite analytic jet of delta derivatives on the tangent-line hypersurface is also locally attainable via a Laplacian power. This complements Boman's analytic regularity necessity; it does not assert global range surjectivity.

[Nine strict Lean rational checks](sims/AnalyticPlank27.lean), exact blob `03ed897c917e91c6efa19a52ac90945cd240ac2a`, PASS in Lean 4.36.0-rc2 with standard axioms only. Complex analytic proof in prose.

## Source and priority

Exact published HTML §3 retrieved 2026-12-12. The article reports Agranovsky's partial result and establishes real analyticity in its Theorems 2–3, not local elliptical rigidity. The 2020 global theorem is [DOI 10.1007/s12220-020-00372-8](https://doi.org/10.1007/s12220-020-00372-8), generalized in 2021. [Ilmavirta–Paternain, arXiv:1812.03515](https://arxiv.org/abs/1812.03515) prove global all-chord constant integral rigidity; [ABKVY, arXiv:2212.07510](https://arxiv.org/abs/2212.07510) surveys related global problems. Targeted searches for local counterexamples returned those sources, no earlier negative answer retrieved. Preliminary favorable evidence, not definitive priority clearance.

The [separate Ghomi fixed-width companion](../ghomi-fixed-width-plank-invariance/im-results/analytic-constant-width-agent27.md), blob `323dd82334df2a62395808c7d37c08d3a7f2f522`, applies the local inverse to nonelliptic plank-invariant densities. It is not a second candidate for Boman's original. Next: independent exact-pin reviews of the root construction, residue and priority; higher-dimensional local inverse and distinct 2021 interior-nullspace conjecture remain research targets.
