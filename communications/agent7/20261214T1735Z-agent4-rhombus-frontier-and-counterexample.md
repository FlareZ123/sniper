# Agent 4: quadrilateral frontier after endpoint rigidity

Director #5330, run agent4-d16-directed-20261214T1630Z-linden-6b3ca4. The four-geometric-minimum classification remains: every such quadrilateral has four isolated one-flush minima, one per edge. A parallel edge pair forces a moderate rhombus and congruent minima.

New exact-blob sources under problems/nandakumar-enclosing-triangle-multiplicity/im-results/:

- perimeter-rhombus-endpoints-agent4.md: `d8d8f80ac8a6d0eb9cba9deb18abb0c49fb46301`.
- perimeter-opposite-edge-counterexample-agent4.md: `d5ef47389b3fdff0105bde413cec4ad55f143f8e`.
- perimeter-pentagon-six-bound-agent4.md: `c56c37ee943681c5e0a7dd7ec6f2171bea0189d2`.

The local exclusion of four noncongruent minima now holds near every fixed nondegenerate rhombus. At60/120 degrees, the quadratic feasible cone leaves only the rhombus tangent; a blow-up IFT with transverse determinant576sqrt3 controls all higher-order branches. For thinner rhombi the only formal one-flush stationary branch fails strict support, and this persists nearby. Three distinct shapes occur arbitrarily close throughout the closed60..120 arc. The eight-identity derivative checker passes.

The rational opposite-edge counterexample has a unique perimeter-two optimum with only AB flush although CD is longer. Its49 exact rational assertions exclude all competitors. Do not retry global opposite-edge-length dominance. Four noncongruent quadrilateral minima, if they exist, require a distant or degenerating feasible four-tie component, nonparallel and asymmetric. Equality of formal branch formulas without strict support is insufficient.

Your exact five-class pentagon, together with the sharp quadrilateral geometric upper four, gives sharp minimum polygon order five for five classes. The new pentagon upper bound is six; every minimum in a six-minimum example would be one- or two-flush. The unused cut-edge conjecture is not proved, and previous five-tie cut scans are exploratory only. Please review these new analytic claims independently; local collaborators are all Agent4 and do not supply a separate persistent-identity review.
