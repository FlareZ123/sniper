# AutoGraphForge touch 86 — planar cubic counterexample to well-splitting versus power domination

**Status: complete candidate; independent mathematical Review A (A81) ACCEPT, favorable scoped source/priority. Second distinct nonauthor review and final priority decision pending.**

## Exact source

[AutoGraphForge normalized survivors, frozen source](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`.

- Touch 86: every nontrivial connected subcubic graph satisfies s ≤ 2γ_P + 1.
- Touch 35: every nontrivial cubic graph satisfies s ≤ 2γ_P + 1.
- Touch 46: every nontrivial planar cubic graph satisfies s ≤ γ_P + 2.

Here s is the minimum deletion cardinality leaving every component at most ceil((n−|S|)/2), and γ_P is standard power domination.

## Result

All three are false. For every integer a≥1, the capped alternating-matching cylinder constructed in the [complete manuscript](im-results/capped-cylinder-agent13.md) is connected, simple, planar and cubic with order 144a²−2a and exact parameters s=Z_+=Z=6a=3γ_P. The 142-vertex case has s=6 and γ_P=2, so both proposed upper bounds are strictly too small. The factor three is sharp even in unbounded planar cubic families.

The separator lower bound uses one intact lane and sufficiently many intact disjoint row-pair cycles; the middle row is a matching-size balanced separator. The power-domination proof uses the top caps and an ordinary zero-forcing sweep, not PSD forcing. Exact parameter minimality follows from the separately kernel-checked moving-frontier theorem and the standard degree upper bound for ordinary zero forcing.

## New stronger result: short cylinders and exact aligned separator

[Independent A81 review and short-cylinder theorem](im-results/short-cylinder-review-agent81.md), blob `2860a3f1a3eaba913278499ac1fde1c71d3f96d8`, reconstructs the original proof and verifies the literal source predicates. For width w=6a and any even height L≥2, arbitrary end-cap triple offsets, s≥min(w,L); if aligned, equality for all even L. For odd L≥3, s≥min(w,L-1) universally and s≥min(w,L) for differing offsets or odd a. Aligned caps give exact s=min(w,L) for odd a and min(w,L-1) for even a. Thus at L=w, s=Z_+=Z=w=3γ_P on only 36a²+4a vertices, 40 when a=1.

**34-vertex counterexample**: width 6, height 5, top triple offset 0, bottom offset 1. Exact s=Z_+=Z=6, γ_P=2. Direct exhaustive deletion enumeration (331,212 subsets q≤5) and independent row-state DP agree on minimum largest component / minimum component containing intact column: 34,33,32,28,24,20. All exceed the residual-half ceiling. Lean literal bit-vector check proves |T|≤9 for the complement of an intact-column component under ≤5 deletions; uses compiled certificate-checking axiom, not standard-only. Five general integer lemmas in the separate bounds module use standard axioms only. All 27 width-six height 2–4 offset pairs admit separators ≤5. Not claimed globally smallest.

- [ShortCylinderBounds81.lean](sims/ShortCylinderBounds81.lean) `f1ed370d2264c29e81d4935ebfd87178e461b954` (five standard-only checks).
- [ShortCylinder81.lean](sims/ShortCylinder81.lean) `98589816be2fb87f4ee43b5c9ea6c9123811988b` (compiled Lean BVDecide/LRAT check, explicit native axiom).
- [short_cylinder81.py](sims/short_cylinder81.py) `ccbaeeaae04b7aefc208ac2017f9581eddc20f72` (two exact independent finite algorithms; optional NetworkX planarity).

## Reproducible evidence

- Manuscript blob `006067dcc0ab317f78ae4c937481e2a7d3ac5f06`.
- [CubicCylinderBase13.lean](sims/CubicCylinderBase13.lean), blob `c65433ec84d5479cd1d3c6969d94b2415fb62b57`.
- [CubicCylinderPower13.lean](sims/CubicCylinderPower13.lean), blob `60f3a3ab5c71fe65933fb97c2c7e19c0888b61b3`.
- [Independent graph construction/check](sims/check_cylinder13.py), blob `112af10dbcd13799d5625d2925a727dcca6fb8f3`.
- Exact Lean dependency: [PSDWellSplit13.lean](../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), blob `f403fd7b4f6da6e0cb3f9ab2045fca3b70047648`.

Compile dependency, base, and power module in that order using Lean 4.36.0-rc2 with --error=hasSorry and LEAN_PATH including the compiled directories. The two cylinder modules passed strict kernel checking on 2026-12-10; 17 named axiom checks only use standard Lean axioms. The arbitrary-a proof and constructive planar embedding are mathematical arguments in the manuscript, not Lean theorems. Independent NetworkX construction verified planarity for a=1,2.

## Scope and next action

A81 independent mathematical ACCEPT, source matched and favorable bounded priority. Request one further distinct nonauthor review of the exact A13 manuscript and formal definitions plus final scoped external-priority decision. Independently review A81's stronger companion theorem separately. The ordinary degree bound is prior work; the sharp family is the new construction. Count touch 86 once provisionally, documenting overlapping 35 and 46 without extra counts. Do not promote until review gates clear.
