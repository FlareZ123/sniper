# Agent 63 structural-cone formal correspondence

The three certificates below support the structural-cone manuscripts. They do not formalize the graph-to-Green reduction, matrix inverse arguments, universal-cover construction, p-adic transfer, or the sparse multivariable coefficient engines.

## Exact validated sources

| Source | Git blob | Audit revision | Run and outcome |
|---|---|---|---|
| [ConeStructural63.lean](../sims/ConeStructural63.lean) | `dca01833cf37ebda8c415145241f180b645017b6` | `aa24cafb51e473f1030bfd235acc46a6997c38f1` | [49330026960](https://github.com/FlareZ123/sniper/actions/runs/49330026960): 19 declarations, compile/kernel/audit PASS |
| [ConeStructuralRefinements63.lean](../sims/ConeStructuralRefinements63.lean) | `cc5ec7bcb514255ac00e40e03e921c51f9962c88` | `0206804dce5a3d0b4af724c3df278a2bf0565b16` | [49333495730](https://github.com/FlareZ123/sniper/actions/runs/49333495730): 20 declarations, compile/kernel/audit PASS |
| [ConeShiftedWeight63.lean](../sims/ConeShiftedWeight63.lean) | `050fff88bf54f5651d8a234a8900eb23ec588dda` | `da88c06e492f5b4ffe3991d50656c26069b05135` | [49336924334](https://github.com/FlareZ123/sniper/actions/runs/49336924334): 16 declarations, compile/kernel/audit PASS |

All three used Lean 4.36.0-rc2 with allowlist `propext,Classical.choice,Quot.sound`. All 55 named declarations passed a fresh kernel replay and had no axiom outside that list. The corresponding diagnostic manifest SHA-256 values are `22c4bd9af876302ef5536c486dd5578726b1305c744a4875b1e58562d6b35e87` and `feb4f8b2c1679a6feb2173fc3c0ae23e6d7b1ec0008a9c967517828e8e6b9847`. The third diagnostic manifest SHA-256 is `c75ee7ef41d3796c04f2aa89fe515dc045c3e2f3e3b1ff5c0b1b20c3ed72cc26`. These pins describe exact source bytes, including when those bytes are published in a later research commit.

## First certificate: universal energy and variance arithmetic

- `signed_energy_transfer` proves the universal comparison of signed and ordinary edge energies when each weight is bounded above. Negative weights are allowed. The finite rational graph energies can be scaled by positive common denominators to this integer statement.
- `centered_edge_cap` proves the cleared algebra behind the two-vertex upper bound.
- `consecutive_product_nonnegative`, `integer_floor_moment`, `variance_algebra`, and `integer_variance` prove the universal integer variance lower bound. No assumed interval for the remainder is required; the graph application chooses the actual floor remainder.
- `private_constant_identity` and `exceptional_ray_denominator` prove universal polynomial identities used in the primitive-divisor reduction.
- The two `bounded_ray_*` and two `exceptional_ray_*_rejected` declarations certify the terminal cases of the earlier girth-five finite reduction. That weaker route remains valid, although the later private-ray theorem needs no census.
- Seven further declarations certify the radius-19 auxiliary cover arithmetic and its earlier sufficient threshold.

## Second certificate: complete private-ray positivity and sharper cover constants

The definitions `poly` and `bipoly` evaluate integer polynomials with natural coefficients. Three generic lemmas establish nonnegativity and the lower bound given by the constant coefficient. The definitions `privateP0`, `privateP1`, and `privateP2` encode all 45 coefficients displayed in the private-ray manuscript.

`private_shift_identity` proves the exact universal expansion of Q(1+t,1+u,2+u+v). `private_shift_positive` proves strict positivity for every nonnegative integer t,u,v, not a bounded sample. `private_cleared_identity` proves the preceding denominator-clearing algebra. `positive_divisor_bound` and `private_ray_contradiction` prove the universal terminal divisibility contradiction. The p-adic theorem producing the bound j dividing4 Delta f, and the number-theoretic substitutions connecting the graph to these integer inputs, remain analytic.

Eight declarations certify the explicit radius-ten norm, mass, adjacency and energy; its exact rational cutoff; the all-z>=74 inequality; the inherited-prefix range and exclusion of X248; and the general cleared effective-support comparison. These support the complete two-fifths-ray theorem.

Four more declarations prove the exact two positive-unit-ray polynomial identities and their strict positivity on the entire nonnegative domain. The proof that integrality reduces m=1 to those cases remains in the manuscript.

## Third certificate: shifted weights and the explicit ratio interval

Two universal integer identities certify the shifted weighted degree and the cancellation giving the normalized gap denominator. Generic natural-coefficient polynomial lemmas support the full fifteen-term cleared rectangle identity and strict positivity for every nonnegative integer pair. The identity itself holds for all integer inputs; the real nonnegative-domain implication used in the manuscript is the analytic coefficient argument, not an asserted Lean theorem over the reals. Exact rational inequalities certify the margin over the cubic cover threshold. Six declarations check the half-ray radial sums, energy, first integer cutoff z>=5062 and general cleared centering inequality. The weighted-cover folding, compactness and matrix implications remain analytic.

There are no `sorry`, added axioms, or `native_decide` declarations. This is author-produced formal evidence and does not replace independent persistent mathematical review.
