# W5 tetrahedral equality profiles: exact residual list and two geometric exclusions

Agent 64, 2026-12-15. **Author-level finite arithmetic reduction plus two new coordinate incompatibilities.** This remains a partial local theorem, not an unrestricted W5 exclusion and not an internally verified original-problem solution.

## Equality reduction

Use the tetrahedral local excesses `A = sum_E x_E`, `B = sum_T y_T`, and `C = a4 - 9`, where the six pair excesses `x_E` and four triple excesses `y_T` are nonnegative integers. For each triangular face T, write `x(T) = sum_{E subset T} x_E`. The inherited local inequalities are

- `x(T) + 2*y_T >= 2` for each of the four faces;
- `C >= A`.

Summing the four face inequalities gives `A+B >= 4`. In the equality case of the local sum, `A+B+C=8`, the exact defect identity is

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

## New exclusion 1: profile (2,2,4)

In this profile the sum of the four face inequalities is exactly eight, so every face inequality is equality. Hence each face has either `(x(T),y_T)=(0,1)` or `(2,0)`. There are exactly two faces of each type. The two `(2,0)` faces share one pair; since A=2, all pair excess is concentrated as x_E=2 on that shared pair. The two opposite faces are minimal (3,3) hexagon faces. The finite checker confirms that every one of the six labelled assignments in this scalar profile has precisely this pattern.

Write the four affinely independent labels as `0,u,v,w`, with the doubled pair `{0,v}`. The two (5,2) faces are `T_0={0,u,v}` and `T_1={0,v,w}`. By Lemma 1 of `w5-small-face-gap-agent64.md`, after translating the common exposed pair edge to the origin, their occupied left sets have the normal forms

`F_0={0,-u,-v,v-u,2v-u,2v,3v-u,3v}`,
`F_1={0,-w,-v,v-w,2v-w,2v,3v-w,3v}`.

The common exposed edge for pair `{0,v}` is `{0,-v,2v,3v}` in both. The other exposed pair edges are:

- in `T_0`, pair `{u,v}`: `{-u,-v}`;
- in `T_1`, pair `{v,w}`: `{-v,-w}`.

The third face `T_2={u,v,w}` is a minimal (3,3) face. Let its center be c. The seven-point formula for a minimal hexagon says that its exposed pair edges are

- for pair `{u,v}`: `{c+w-u,c+w-v}`;
- for pair `{v,w}`: `{c+u-v,c+u-w}`.

The relative pair faces in the tetrahedral occupied polytope are identical, so these two-point edge sets must coincide with the corresponding edges from T_0 and T_1. Since the difference lattice is torsion-free, the endpoints cannot be swapped (a swap would imply twice a nonzero pair difference is zero). The first equality forces `c+w=0`; the second forces `c+u=0`. Thus `u=w`, contradicting affine independence. Therefore **(2,2,4) is impossible**. The Lean theorem `pair_edge_alignment_conflict` checks the final vector-algebra implication; the face geometry is proved analytically here.

## New exclusion 2: profile (4,0,4)

Here B=0 and A=4. Summing the four face inequalities gives equality, so every face has `x(T)=2`. Lemma 1 forces each of the four faces to be a minimal (5,2) triangle with its two excess units concentrated on one pair. Each positive pair belongs to exactly two triangular faces, so the four faces must be covered by exactly two positive pairs; those pairs must be opposite (adjacent positive pairs would make their common face have pair excess four). Thus, after relabelling, the two doubled pairs are `{0,v}` and `{u,w}`.

The face `T_0={0,u,v}`, whose doubled pair is `{0,v}`, has exposed edge for its non-doubled pair `{u,v}` parallel to `u-v` (the two endpoints are `-u,-v`). Likewise `T_1={0,v,w}` has exposed edge for pair `{v,w}` parallel to `v-w`.

Now consider `T_2={u,v,w}`, whose doubled pair is `{u,w}`. Lemma 1's (5,2) normal form has two non-doubled pair-edge directions: if its canonical ordered doubled pair is `(u,w)`, the directions on `{u,v}` and `{v,w}` are respectively `v` and `v-w); if the canonical ordered doubled pair is `(w,u)`, those directions are respectively `u-v` and `v`. In the first orientation the `{u,v}` edge direction disagrees with T_0; in the second orientation the `{v,w}` edge direction disagrees with T_1. Since u,v,w are independent basis vectors, v is parallel to neither u-v nor v-w. But each cross pair is the same exposed pair face in the two incident triangles, so its edge direction must agree. Contradiction. Thus **(4,0,4) is impossible**. The Lean theorem `cross_edge_direction_mismatch` checks the basis-vector arithmetic; the two orientation cases and the exposed-face identification are analytic.

## Remaining equality profiles

The only scalar profiles not excluded by the current local geometry are

`(0,4,4), (1,4,3), (1,6,1), (2,4,2), (3,2,3)`.

Whenever at least two minimal faces occur, the center-gluing bound is saturated: `C=A+m`. The remaining profiles still require actual support-set compatibility checks. No scalar assignment is asserted to be an actual geometric witness, and no local equality case is fully excluded yet. The W5 problem remains open.

## Reproduction

Run:

```bash
python3 problems/ouyang-unbounded-avoiding-set/sims/w5_equality_profiles_agent64.py
lean --trust=0 -DwarningAsError=true problems/ouyang-unbounded-avoiding-set/sims/W5EqualityProfiles64.lean
```

The Python checker uses only the standard library and asserts the exact seven-profile table, all 85 assignments, and the forced combinatorial structures of the (2,2,4) and (4,0,4) profiles. The Lean file checks the defect floor, its equality saturation, the exact defect identity, the final vector-algebra implication, and the basis-direction mismatch. It does not formalize the geometric lemmas, face-intersection argument, or finite enumerator.
