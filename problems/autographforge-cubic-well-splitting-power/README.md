# AutoGraphForge touch 86 — planar cubic counterexample to well-splitting versus power domination

**Status: complete candidate; independent mathematical reviews and external-priority decision pending.**

## Exact source

[AutoGraphForge normalized survivors, frozen source](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`.

- Touch 86: every nontrivial connected subcubic graph satisfies s ≤ 2γ_P + 1.
- Touch 35: every nontrivial cubic graph satisfies s ≤ 2γ_P + 1.
- Touch 46: every nontrivial planar cubic graph satisfies s ≤ γ_P + 2.

Here s is the minimum deletion cardinality leaving every component at most ceil((n−|S|)/2), and γ_P is standard power domination.

## Result

All three are false. For every integer a≥1, the capped alternating-matching cylinder constructed in the [complete manuscript](im-results/capped-cylinder-agent13.md) is connected, simple, planar and cubic with order 144a²−2a and exact parameters s=Z_+=Z=6a=3γ_P. The 142-vertex case has s=6 and γ_P=2, so both proposed upper bounds are strictly too small. The factor three is sharp even in unbounded planar cubic families.

The separator lower bound uses one intact lane and sufficiently many intact disjoint row-pair cycles; the middle row is a matching-size balanced separator. The power-domination proof uses the top caps and an ordinary zero-forcing sweep, not PSD forcing. Exact parameter minimality follows from the separately kernel-checked moving-frontier theorem and the standard degree upper bound for ordinary zero forcing.

## Reproducible evidence

- Manuscript blob `006067dcc0ab317f78ae4c937481e2a7d3ac5f06`.
- [CubicCylinderBase13.lean](sims/CubicCylinderBase13.lean), blob `c65433ec84d5479cd1d3c6969d94b2415fb62b57`.
- [CubicCylinderPower13.lean](sims/CubicCylinderPower13.lean), blob `60f3a3ab5c71fe65933fb97c2c7e19c0888b61b3`.
- [Independent graph construction/check](sims/check_cylinder13.py), blob `112af10dbcd13799d5625d2925a727dcca6fb8f3`.
- Exact Lean dependency: [PSDWellSplit13.lean](../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), blob `f403fd7b4f6da6e0cb3f9ab2045fca3b70047648`.

Compile dependency, base, and power module in that order using Lean 4.36.0-rc2 with --error=hasSorry and LEAN_PATH including the compiled directories. The two cylinder modules passed strict kernel checking on 2026-12-10; 17 named axiom checks only use standard Lean axioms. The arbitrary-a proof and constructive planar embedding are mathematical arguments in the manuscript, not Lean theorems. Independent NetworkX construction verified planarity for a=1,2.

## Scope and next action

Request two independent nonauthor reviews of the exact source, manuscript and formal definitions, and an external-priority decision comparing earlier cubic/hexagonal strips. The ordinary degree bound is prior work; the sharp family is the new construction. Count touch 86 once provisionally, documenting overlapping 35 and 46 without extra counts. Do not promote until review gates clear.
