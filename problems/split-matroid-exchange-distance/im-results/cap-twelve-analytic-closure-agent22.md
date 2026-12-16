# Search-free cap-twelve numeric closure (A22)

This is a replacement for the finite profile search in section 5 of [the cap-twelve proof](cap-twelve-complete-agent22.md), original proof blob 49950e08538030d120d488a762a20554ea7d39f8. It keeps all geometric premises, but replaces the integer-profile enumeration by four exact linear cuts plus an elementary scalar length comparison. The entire aggregate contradiction, including derivation of k≤42, is proved in [CapTwelveAnalytic22.lean](../sims/CapTwelveAnalytic22.lean), theorem no_profile. It is not a formalization of the geometric premises.

Write v=t−a, δ=H−E, u2=n21+2n22, n2=n20+n21+n22, and define

    F=60d+30V+48t+21a−30u2−30δ.

Use the same nonnegative profile counts and route surplus Φ as in the main manuscript. The aggregate cross-incidence bound, even dropping the second lower bound on intersection count, yields

    16Q−48k≤m²+7(12m−2Q)+9a.

Substitute the lower bound Q≥6k−2d−V−3t+a+u2+δ and 2m=2k+a−t. The necessary condition simplifies to 48k≤m²+F.

The following four integer inequalities are consequences of the routing premises alone:

    58F≤666k+5628,
    24F−680v≤12124−62k,
    96F−2960v≤53116−398k,
    3F−95v≤11508−274k.

They are checked directly by Lean grind; to make them independently auditable without a tactic or LP solver, here are explicit nonnegative linear identities. Define the slacks

    s1=H−E, s2=t−H, s3=V+2n20+n21−a,
    s4=2d+V−P−u2−δ,
    s5=3M−G+u2+P+S,
    s6=3(t−L)+V+2u1+2n22−2d−S,
    s7=2a+4d+2V−2u2−2δ−P−S,
    s8=Φ+28.

The difference RHS−LHS in each of the four inequalities is the following row's weighted sum of the eight slacks, plus its residual in the subsequent display, modulo the exact row inventory and E=a+u1+u2. Every coefficient and residual is nonnegative.

| Cut | s1 | s2 | s3 | s4 | s5 | s6 | s7 | s8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2292 | 414 | 1062 | 138 | 138 | 138 | 0 | 201 |
| 2 | 6756 | 3102 | 826 | 654 | 1794 | 654 | 1140 | 433 |
| 3 | 29724 | 13758 | 3514 | 2886 | 7986 | 2886 | 5100 | 1897 |
| 4 | 6437 | 3104 | 252 | 593 | 1918 | 593 | 1325 | 411 |

    residual1=12L+2400M+390a+2940c+552n20+150n21+3492n22
    residual2=1096L+680M+3340c+2616n20+610n21+5956n22
    residual3=4864L+2600M+14380c+11544n20+2650n21+25924n22
    residual4=957L+480V+2740c+3332n20+705n21+5112n22.

The row/missing equation coefficients (multiplying 2k−a−2(d+G+u1+V+n2+2c)−3t and a+u1+u2−E) are respectively (333,−414), (−31,−3102), (−199,−13758), (−137,−3104). These integer expansions can be verified by direct substitution.

The inventory implies a≤t and 3t≤2k, so 2k/3≤m≤k. For any 0≤n≤k,

    6(k²−m²)≥5n(t−a),

by the nonnegativity of 2(k−m)(3(k+m)−5n), which equals the difference of the two sides. Thus the cross condition implies F−(5n/6)v≥48k−k². Apply n=0 for k22..33, n=34 for k34..36, n=37 for k37, n=38 for k38..42. The corresponding four cuts contradict the following strict scalar inequalities in their ranges:

    666k+5628 < 58(48k−k²)                 (22≤k≤33)
    12124−62k < 24(48k−k²)                 (34≤k≤36)
    53116−398k < 96(48k−k²)                (k=37)
    11508−274k < 3(48k−k²)                 (38≤k≤42).

Each is a concave quadratic difference, positive at both interval endpoints (or the sole point), hence positive throughout the indicated real interval. This is an analytic proof, not a finite-profile enumeration. The Lean file checks the scalar inequalities by kernel decide on Fin 43 (axiom-free) and combines them with the universally quantified necessary conditions. no_profile derives k≤42 directly from the route assumptions, without requiring the weighted bound as an additional hypothesis.

Lean 4.36.0-rc2 local run: six theorem axiom reports, only propext, Classical.choice and Quot.sound; no sorryAx/custom axioms/native_decide. The earlier finite Python screen remains an independently structured corroboration, not a dependency of this replacement. The cap-twelve subproblem retains author-level status conditional on pinned geometric inputs and pending independent review; unrestricted original not counted.
