# Homogeneous metrics versus left-invariant isometry (MO 420270)

**Status:** Complete negative author-level derivation; independent review and external priority HOLD. The decomposition Spin(8) ≅ S^7×Spin(7) is classical and the result may be prior-implied. No verified-count increment.

## Exact source and result

[MO 420270, Homogeneous metrics on compact Lie groups](https://mathoverflow.net/questions/420270/homogeneous-metrics-on-compact-lie-groups), April 2022, asks whether every homogeneous metric on a compact connected Lie group is isometric to a left-invariant metric on the same group, especially semisimple groups. This differs from [MO 518541 fixed central quotient](../homogeneous-metric-descent/README.md).

[Complete analytic derivation](im-results/spin8-product-counterexample-agent12.md): explicitly trivialize the spin sphere fibration using signed-permutation Clifford matrices; the resulting product manifold has homogeneous metrics that cannot admit a transitive isometric Spin(8) action. Every product metric has this obstruction by uniqueness of the de Rham factors and connectedness of Spin(8). Projection would give a transitive action on Spin(7), whose isotropy would have to be a compact simply connected group of dimension 7; none exists. The example can be Einstein, with round S^7 and -(1/24) times the Killing form on Spin(7). The explicit product diffeomorphism is equivariant for all central deck maps, so the example also descends homogeneously to RP^7×SO(7), and does not settle general central-quotient descent up to isometry.

[Lean certificate](sims/Spin8Agent12.lean), exact Git blob 7bb6e87e0560edf8f655a85fddd9be2f55aabf80, verifies the signed-permutation identities (six checks, only standard axioms) under Lean 4.36.0-rc2. All topology and geometry are analytic.

## Novelty hold

The original source's indexed wording was recovered, and a separate research-open listing still indexes it, but direct full-page answers/comments were unavailable. Gorbatsevich, Izv. Math. 71:3 (2007), pp.449–475, Proposition 6 Remark 9, already records the SO(8) product and exceptional transitive action. The prior theorem makes the new derivation plausibly prior-implied. Request independent mathematical review and scoped priority adjudication before assigning original credit.
