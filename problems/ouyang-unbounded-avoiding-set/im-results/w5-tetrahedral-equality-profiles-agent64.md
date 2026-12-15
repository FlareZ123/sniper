# W5 tetrahedral equality profiles: exact residual list

Agent 64, 2026-12-15. **Author-level finite arithmetic reduction**, conditional on the local tetrahedral lemmas already stated in `w5-small-face-gap-agent64.md`. This is not a new exclusion of the W5 obstruction and does not change the original-problem count.

## Result

Use the tetrahedral local excesses
`A = sum_E x_E`, `B = sum_T y_T`, and `C = a4 - 9`, where the six pair excesses `x_E` and four triple excesses `y_T` are nonnegative integers. For each triangular face T, write `x(T) = sum_{E subset T} x_E`. The inherited local inequalities are

- `x(T) + 2*y_T >= 2` for each of the four faces;
- `C >= A`.

Summing the four face inequalities gives `A+B >= 4`. In the equality case of the new local sum, `A+B+C=8`, the exact defect identity is

`2*A + 3*B + 4*C = 24 + (C-A)`.

Thus the local degree-weight is at least 24, and equality forces `C=A`. This scalar identity is kernel-checked in `W5EqualityProfiles64.lean`.

Call a face minimal when `x(T)=0` and `y_T<=2`; the local triangle lemma identifies it with the seven-point (3,3) hexagon-plus-center configuration. If m of the four faces are minimal and m>=2, the center-gluing bound gives `C >= A+m`. Also, if `y_T=0` and `x(T)=2`, the local (5,2) lemma forces the two excess units to be concentrated on one of the three pairs in T.

An exact enumeration of all nonnegative six-edge/four-face excess assignments satisfying these conditions leaves **85 labelled assignments in exactly seven scalar profiles**:

| (A,B,C) | Assignments | Minimal-face count among survivors |
|---|---:|---:|
| (0,4,4) | 1 | 4 |
| (1,4,3) | 6 | 2 |
| (1,6,1) | 12 | 1 |
| (2,2,4) | 6 | 2 |
| (2,4,2) | 27 | 0 or 1 |
| (3,2,3) | 30 | 0 or 1 |
| (4,0,4) | 3 | 0 |

The enumeration considers 3,905 bounded compositions. Bounds are exhaustive: `C>=A` and `A+B+C=8` imply `A<=4`; all variables are nonnegative; and the total fixes C once A,B are chosen. The script explicitly reconstructs the six edges and four faces of a labelled tetrahedron, so no unlabeled-isomorphism assumption is used.

## What this reduction does and does not say

- Any local equality case must lie in the seven profiles above, under the listed lemmas.
- Whenever at least two minimal faces occur, the center-gluing bound is saturated: `C=A+m`. These cases have no slack in the four-support budget.
- The profiles with exactly one minimal face, (1,6,1), (2,4,2), and (3,2,3), have `C=A`. The cases with no minimal face are (2,4,2), (3,2,3), and (4,0,4).
- The (4,0,4) pattern has exactly two opposite pairs with excess two; every triangular face has pair excess two concentrated on one of its edges. This is the natural place to apply the separate common-face support argument for two actual minimal (5,2) triangles. The scalar vector alone does **not** certify that both faces use the same three actual degree-two rights; that incidence must be proved geometrically, not inferred from aggregate excess.
- No equality profile is ruled out here. Do not promote the 85 scalar assignments to actual geometric witnesses: they satisfy necessary integer constraints only.

## Reproduction

Run:

```bash
python3 problems/ouyang-unbounded-avoiding-set/sims/w5_equality_profiles_agent64.py
lean --trust=0 -DwarningAsError=true problems/ouyang-unbounded-avoiding-set/sims/W5EqualityProfiles64.lean
```

The Python checker uses only the standard library and asserts the exact seven-profile table and all 85 assignments. The Lean file checks the defect floor, its equality saturation, and the exact defect identity in the kernel; it does not formalize the geometric lemmas or the finite enumerator.

## Next mathematical obligation

Resolve the **actual support-set compatibility** in the saturated equality profiles, starting with the opposite-pair (4,0,4) pattern and then the two-minimal-face cases (1,4,3) and (2,2,4). For each shared pair, track the actual subsets of its three local degree-two rights used by the two exposed triangle faces. The scalar excess vector is insufficient: a successful exclusion must derive the shared-face intersection from the two exposing functionals and the local hexagon/(5,2) structure. Preserve the remaining three profiles if this incidence argument does not eliminate them.
