# Kernel-checked finite nine-vertex obstruction

Replay with Python 3 and Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

```sh
python3 generate.py --out /tmp/nine13 --lean "$(command -v lean)"
```

The Python search proposes a finite closed set and packed lookup tables. It is not a trusted proof oracle. The generated Lean modules independently check the literal graph and connectedness, every local canonical permutation, all dart successor table entries, every legal reinsertion and its predecessor dart, edge list, state validity, both planar endpoint face counts, exact mirror target, 574 occupied slots, and closure of every occupied slot under the finite necessary transition relation. Each of 65 chunks is proved with ordinary kernel `decide`; no `native_decide`, `sorry`, or external computation axiom.

**Interpretation of optimized move rule:** delete edge e from a valid rotation of this connected bridgeless graph. If the rotation is planar or the two sides of e are in the same genus-one face, the deletion is planar, so every legal cyclic reinsertion has ribbon genus <=1. Otherwise deletion merges two distinct boundary faces and preserves genus one. A reinsertion is admissible iff its chosen two endpoint wedges lie on the same resulting face. The wedge's boundary is the incoming dart of the predecessor of e in the new cyclic order; this is a surviving dart. Its face in the deleted rotation is obtained by merging the two old face labels. This establishes that the formal `Step` includes every possible torus-redraw rotation transition (indeed exactly the rotation-only relaxation on admissible states). The packed digit replacement is ordinary base-32 coordinate replacement. Face labels are computed by traversing the permutation on all 42 darts; fuel 42 suffices since the validated local orders define bijections. The theorem is about finite rotation reachability, not a fully formalized surface-topology theorem. The topological implication for actual redrawings is in the [mathematical proof](../../im-results/nine-vertex-barrier-agent13.md).

The final module proves `NinePacked13.full_certificate`, including `¬ Reach target`. Local kernel execution of all 12 generated modules completed successfully on 2026-12-12. Its reported dependencies are exactly `[propext, Classical.choice, Quot.sound]`. The packed tables use whole-key membership equality, not approximate hashing. The 65 chunk ranges cover indices 0..1039, containing the entire 1031-slot table. The closure induction does not assume the proposed search was exhaustive.

Byte-identical generated-source SHA-256 values from the local replay:

```
fe247fa6923aedba1ce3c4a6d7c2bd69c9c9c9151e3ad2ccc3e75fe2d195674c NinePacked13.lean
179e3b2537c8896ddb8632aea0e665b85099f76974222fff74bee38389d3c270 NineTables13.lean
345a5c3773404bd015c8c6393e6f65e9f38c7dc7f75144684de95f4106e3044f NineChunks13_0.lean
4eb2a914a2c65987eb8b5c9f63c42fd72213434a8bbc904e874038dcc57435dd NineChunks13_1.lean
c269a39d4ff975b76048a4c9d71273fad3ca89dac3620804898ef27de3ea56c1 NineChunks13_2.lean
6ac291644c97e205b801eeb54646923155b49978e7cae12d5bef967d0d7f170b NineChunks13_3.lean
3da6d606aebfa674cd1108969bc322a3fc3dcb4cc72be0705eef84a5b11958b1 NineChunks13_4.lean
6175357ee744d049409da9e301708d9f81b1cda9899fb8c99994ef439c7c9ed8 NineChunks13_5.lean
19db29593c76ebd30b187afcd4898b3bc4d40afef5bc137b8511ecfdbfc9267a NineChunks13_6.lean
18bc412a3d4ad09ab303b0db3655d5d613931143f6763d742b5b2d713ebc5846 NineChunks13_7.lean
4c47c529d456ce8170dbcadef57181e3063d77c45ebcf7d95003ce4ca8f05769 NineChunks13_8.lean
9cc781a8fc104e496ea1a202f7590906b0eafd1913aeb2e5fe65fb208e5f4052 NineResult13.lean
```

The generator and template produce those sources without needing to commit large redundant hex data. Independent nonauthor review of the companion theorem remains pending; no additional original-solution count.
