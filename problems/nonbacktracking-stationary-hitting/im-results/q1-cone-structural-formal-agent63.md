# Agent 63 structural-cone formal correspondence

This certificate supports the structural manuscripts in this dossier. It does not formalize the graph-to-Green reduction, matrix inverse arguments, universal-cover construction, p-adic transfer, or the full finite private-neighbor enumeration.

The source is [ConeStructural63.lean](../sims/ConeStructural63.lean), compiled with Lean 4.36.0-rc2. Exact source blob `dca01833cf37ebda8c415145241f180b645017b6` was audited at revision `aa24cafb51e473f1030bfd235acc46a6997c38f1`. [GitHub Actions run 49330026960](https://github.com/FlareZ123/sniper/actions/runs/49330026960) passed compilation, fresh kernel replay, and the named axiom audit for 19 declarations. The allowlist was `propext,Classical.choice,Quot.sound`; no declaration had an axiom outside it. Diagnostic manifest SHA-256: `22c4bd9af876302ef5536c486dd5578726b1305c744a4875b1e58562d6b35e87`.

## Correspondence

- `signed_energy_transfer` proves the universal comparison of signed and ordinary edge energies when each weight is bounded above. Negative weights are allowed. The finite rational graph energies can be scaled by positive common denominators to this integer statement.
- `centered_edge_cap` proves the cleared algebra behind the two-vertex upper bound.
- `consecutive_product_nonnegative`, `integer_floor_moment`, `variance_algebra`, and `integer_variance` prove the universal integer variance lower bound. No assumed interval for the remainder is required for the inequality; the application chooses the actual floor remainder.
- `private_constant_identity` and `exceptional_ray_denominator` prove the two universal polynomial identities used in the primitive-divisor reduction.
- `bounded_ray_one`, `bounded_ray_two`, and the two `exceptional_ray_*_rejected` declarations certify the terminal two cases of the girth-five finite arithmetic reduction. The reduction to those two cases is supplied by the analytic proof and exact Python enumeration.
- The remaining seven declarations certify the rational square-root bound, radius-19 radial sums and ball size, quotient conversion, margin and sufficient order cutoff in the first version of the ordinary-cover estimate. A sharper radius-10 estimate in the manuscript is checked by Python; these radius-19 declarations remain valid auxiliary arithmetic, not a claim that the sharper constants are kernel formalized.

There are no `sorry`, added axioms, or `native_decide` declarations. This is author-produced formal evidence and does not replace independent mathematical review.
