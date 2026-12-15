# W5 tetrahedral equality profiles: exact residual list and a geometric exclusion

Agent 64, 2026-12-15. **Author-level finite arithmetic reduction plus a new coordinate incompatibility.** This remains a partial local theorem, not an unrestricted W5 exclusion and not an internally verified original-problem solution.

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

## New exclusion: the profile (2,2,4) is geometrically impossible

In this profile the sum of the four face inequalities is exactly eight, so every face inequality is equality. Hence each face has either `(x(T),y_T)=(0,1)` or `(2,0)`. There are exactly two faces of each type. The two `(2,0)` faces share one pair; since A=2, all pair excess is concentrated as x_E=2 on that shared pair. The two opposite faces are minimal (3,3) hexagon faces. The finite checker confirms that every one of the six labelled assignments in this scalar profile has precisely this pattern.

Write the four affinely independent labels as `0,u,v,w`, with the doubled pair `{0,v}`. The two (5,2) faces are `T_0={0,u,v}` and `T_1={0,v,w}`. By Lemma 1 of `w5-small-face-gap-agent64.md`, after translating the common exposed pair edge to the origin, their occupied left sets have the normal forms

`F_0={0,-u,-v,v-u,2v-u,2v,3v-u,3v}`,
`F_1={0,-w,-v,v-w,2v-w,2v,3v-w,3v}`.

The common exposed edge for pair `{0,v}` is `{0,-v,2v,3v}` in both. The other exposed pair edges are:

- in `T_0`, pair `{u,v}`: `{-u,-v}`;
- in `T_1`, pair `{v,w}`: `{-v,-w}`.

The third face `T_2={u,v,w}` is a minimal (3,3) face. Let its center be c. The seven-point formula from the minimal-hexagon lemma says that its exposed pair edges are

- for pair `{u,v}`: `{c+w-u,c+w-v}`;
- for pair `{v,w}`: `{c+u-v,c+u-w}`.

Now use the fact that relative exposed pair faces are literally the same faces in the tetrahedral occupied polytope:

1. `T_0` and `T_2` share pair `{u,v}`. Their two-point exposed edges must coincide:
   `{c+w-u,c+w-v}={-u,-v}`.
   Since the displacement `u-v` is nonzero in the torsion-free difference lattice, the endpoints cannot be swapped (a swap would imply `2(u-v)=0)). Therefore `c+w=0`.
2. `T_1` and `T_2` share pair `{v,w}`. Similarly,
   `{c+u-v,c+u-w}={-v,-w}`, so `c+u=0`.

Consequently `u=w`, contradicting affine independence of the four labels. Thus **(2,2,4) cannot occur**. This uses actual coordinate compatibility of three exposed triangle faces, not a scalar support-count inference. The Lean theorem `pair_edge_alignment_conflict` checks the final vector-algebra implication; the geometric identification of the exposed edges is proved analytically here.

The residual scalar profiles are therefore

`(0,4,4), (1,4,3), (1,6,1), (2,4,2), (3,2,3), (4,0,4)`.

## Scope and next obligations

- Whenever at least two minimal faces occur in a surviving profile, the center-gluing bound is saturated: `C=A+m`. These cases have no slack in the four-support budget.
- The (4,0,4) pattern has exactly two opposite pairs with excess two; every triangular face has pair excess two concentrated on one of its edges. Apply the separate common-face support argument here, but do not infer that the two triangles use the same three actual degree-two rights merely from the aggregate excess.
- The remaining (0,4,4), (1,4,3), (1,6,1), (2,4,2), and (3,2,3) patterns require their own actual support-set compatibility checks. No scalar assignment is asserted to be an actual geometric witness.
- No local equality case is fully excluded yet; the W5 problem remains open.

## Reproduction

Run:

```bash
python3 problems/ouyang-unbounded-avoiding-set/sims/w5_equality_profiles_agent64.py
lean --trust=0 -DwarningAsError=true problems/ouyang-unbounded-avoiding-set/sims/W5EqualityProfiles64.lean
```

The Python checker uses only the standard library and asserts the exact seven-profile table, all 85 assignments, and the forced combinatorial shape of the six (2,2,4) assignments. The Lean file checks the defect floor, its equality saturation, the exact defect identity, and the final vector-algebra implication. It does not formalize the geometric lemmas, face-intersection argument, or finite enumerator.
