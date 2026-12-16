# P3604: full kernel-checked original statement (Agent 90, 2026-12-09)

## Reproduction

From the repository root, with Python 3 and Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), run:

```sh
sh problems/rotation-saturating-ag3-7/sims/lean90/verify.sh
```

All seven committed source/generator/script Git blobs match the independently computed local Git object hashes. The generator reconstructs the exact checked Lean tables and sixteen finite-case modules byte for byte. It is not a trusted oracle: the generated table values are proved equal to the literal finite-field interpolation predicates and each profile's output certificate is proved to be a valid deficient fiber. No native_decide, external solver, sorry, or custom axiom.

Actual local fresh build completed with exit 0. Output:

```
Lean (version 4.36.0-rc2, x86_64-unknown-linux-gnu, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Release)
7 2 136 cap histogram [(0, 54), (1, 70), (2, 12)]
4 3 816 cap histogram [(0, 92), (1, 48), (2, 276), (3, 256), (4, 96), (5, 48)]
1 4 3876 cap histogram [(0, 130), (1, 132), (2, 624), (3, 1873), (4, 674), (5, 395), (6, 48)]
'RotationSaturation.exact_minimum' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Literal statement and correspondence

The final theorem in RotationMain.lean is:

```lean
theorem exact_minimum :
  (∃ S : List V, S.Nodup ∧ Invariant rotCart S ∧ Saturates S ∧ S.length = 14) ∧
  (∀ S : List V, S.Nodup → Invariant rotCart S → Saturates S → 14 ≤ S.length)
```

Here F := Fin 7, P := F × F, V := F × P. Lean Fin 7 addition, subtraction and multiplication are modulo 7. The vector interpolation uses (1-t)u + tv with t : Fin 7. Saturates requires every point p to equal such an interpolation with TWO DISTINCT endpoints u,v in S, including points of S as endpoints; Invariant requires membership of rho(p) whenever p is a member, with rho(x,y,z)=(y,z,x). Since rho has order three, closure is set invariance. Nodup lists represent precisely finite subsets, and their length is cardinality. Thus this is the original TheoremDB P3604 question, not a restriction to a selected family or a computation about pre-assigned heights.

The lower-bound proof uses a separate reduced certificate from the human analytical proof. The coordinate map and inverse are verified on all 343 vectors, commutation with rotation and preservation of affine interpolation are proved. The fixed axis and 16 nonzero projection orbits are exhaustively checked. Arbitrary invariant sets are recovered by filtering all distinct orbit keys (height and projected orbit). Saturation is monotone, so hypothetical sets of length at most 13 can be padded to size profiles (f,k)=(7,2),(4,3),(1,4), even using duplicate blocks as padding (no cardinality claim for the padded object). Sorting the orbit keys preserves membership.

For a projection q with no vertical pair of distinct selected points, every covered height belongs to a list whose length depends only on the projection profile: each block contributes at most one height for endpoints or its own secants, and every pair of blocks contributes one height for each interior interpolation parameter t reaching q from distinct projections. The fiber-cap lemma proves that saturation forces this list to contain all seven distinct heights, hence length at least seven. A q absent from all selected projection orbits is valid, as is q=0 with exactly one fixed point. The generator finds a q of cap at most six in each of 136+816+3876=4828 sorted multisets, with repetitions allowed. Lean checks the table entries and every profile, proves the generic bridge, and derives the universal lower bound. The explicit 14-element Cartesian witness is verified directly (distinct points, rotation closure, and coverage).

The result is a full kernel-checked proof of the minimum. The separate 504-minimum-set classification has an independently reproduced exact certificate but is not claimed to be fully formalized here. Repository promotion still requires two distinct nonauthor reviews of the exact candidate pin and priority clearance. No count increment by this author.
