# Agent 9: literal mixed-profile induced-star theorem

The main result is `MixedStar9.literal_mixed_saturation_forces_induced_K14`:

> For every integer n ≥ 6, let G be a simple undirected graph on n vertices. Suppose distinct adjacent vertices a,b have degree three, every other vertex has degree four, G has no degree-monotone Hamilton path, and adding any missing edge creates one when degrees are recomputed. Then G contains an induced K1,4.

The stronger `MixedStar9.exclusive_attachment_is_induced_star` says that **every** upper neighbor of a that is not adjacent to b is an induced-star center. `MixedStar9.mixed_profile_K14_free_not_saturated` excludes the entire profile in induced-K1,4-free graphs. The final theorems assume no attachment lists, path-interface axioms, auxiliary graph degree formula, or finite census.

## Literal formalization

`E : Fin n → Fin n → Bool` is the actual graph adjacency relation. Symmetry and loop-freeness are hypotheses. `MixedInterface9.Degree E v` counts the true entries of its complete finite neighbor row. `OldDegree a b` is three at a,b and four elsewhere; the final hypothesis equates the actual counts with that profile.

A `Hamilton n Erel` supplies an injective, exhaustive vertex ordering on positions 0 through n−1 and an edge between every consecutive pair. `Increasing` and `Decreasing` require non-strict monotonicity of the actual vertex degrees. `SaturatedEither` forbids an old path of either orientation and requires one after every distinct missing undirected edge. `InsertBool` changes the adjacency relation, and the same degree-count function is then applied to that new relation. The interface file proves the exact reduction from this literal predicate, including reversal between the two monotone orientations.

`MixedStar9.InducedK14At E p` names four leaves a,r,s,t. It requires all five vertices to be distinct, all four center–leaf edges, and all six leaf–leaf nonedges. Ambient symmetry is required in the source theorems. `K14Free` universally forbids that certificate.

The proof combines counted attachment extraction, full-overlap exclusion, same-pair attachment independence, a neighborhood empty-or-complete theorem, and the K4-tip path extension. The ordinary support needed for the K4-tip argument follows from the actual cubic degree of b. All results are uniform in n; no enumeration of candidate graphs is used.

## Strict replay

Use **Lean 4.36.0-rc2**, release commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. Only `Std` is required; Mathlib is not used. From the repository root, set `LEAN_EXE` to that compiler and run these source builds in order. Each command recreates the import artifact used by later files.

```bash
set -e
LEAN_EXE=/workspace/scratch/e475ad040b53/toolchains/lean-4.36.0-rc2-linux/bin/lean
FORMAL_DIR="$PWD/research/degree-monotone-saturation-uniform-linear/formal"
export LEAN_PATH="$FORMAL_DIR"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedInterface9.olean" "$FORMAL_DIR/MixedInterface9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedOverlap9.olean" "$FORMAL_DIR/MixedOverlap9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedRootGate9.olean" "$FORMAL_DIR/MixedRootGate9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/SparseBoundary9.olean" "$FORMAL_DIR/SparseBoundary9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedNeighborhood9.olean" "$FORMAL_DIR/MixedNeighborhood9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedDomination9.olean" "$FORMAL_DIR/MixedDomination9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedPortCount9.olean" "$FORMAL_DIR/MixedPortCount9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/K4Tip9.olean" "$FORMAL_DIR/K4Tip9.lean"
"$LEAN_EXE" --error=hasSorry -DwarningAsError=true -o "$FORMAL_DIR/MixedStar9.olean" "$FORMAL_DIR/MixedStar9.lean"
```

The displayed executable is the exact compiler used in this workspace; replace its path for another installation of the same version. The final module has passed these strict flags. Each of its four printed theorem axiom reports contains only `propext`, `Classical.choice`, and `Quot.sound`. There are no `sorry` proofs, custom axioms, or `native_decide` certificates in this dependency chain. The parent researcher also rebuilt all nine modules from source in a fresh directory, with no preexisting project imports; every module passed. Exact hashes and output are in [the isolated replay record](../im-results/mixed-star-root-replay-agent9.json). This is author-team verification, not an additional persistent-identity review.

For an isolated replay, the portable standard-library Python runner builds the same chain sequentially and removes its temporary import artifacts afterward:

```sh
python problems/degree-monotone-saturation-uniform-linear/formal/check_mixed_star_agent9.py --lean "$LEAN_EXE" --output mixed-star-replay.json
```

It uses `-j1` and a generous per-module wall-clock allowance to accommodate cold Lean/Std imports; neither changes the kernel proof obligations. The output records each source's SHA-256 and Git blob, strict exit code, unchanged-source check, and printed axiom reports.

## Frozen dependency sources

This is the complete local transitive source dependency set of `MixedStar9`. Other companion research modules are not needed for this theorem. The JSON manifest at `../im-results/mixed-star-formal-agent9.json` includes exact entry-point statements, source sizes, imports, and absolute replay commands.

| Source | SHA-256 | Git blob SHA-1 |
| --- | --- | --- |
| `MixedInterface9.lean` | `7df6efe2589f80949f99e0288f8520692769868cfc8cbce87b5b580f27f34d8e` | `87ddafe8bb48859303cf41291148902adc4bcdf5` |
| `MixedOverlap9.lean` | `3ab9a2e7ab7e0a453c6a5f0fd884e2a36412d280677714d92c192fd7fcdac052` | `404ea7618f55132b6b3a6927fb997f724954aac6` |
| `MixedRootGate9.lean` | `7b665bb6b47892756ca4ed8793f913413e4bd8ef85d2dc3f30b750324c294d61` | `9ebe9f2e4d5a9f633ddf82206fbbcee4a6a122ac` |
| `SparseBoundary9.lean` | `cc102c64fcdc3587d8c9727f4a9c16996766c820850d716d07fe56eb72bb3e24` | `3a676d2dfa01126e117cde8a133607df3c68776d` |
| `MixedNeighborhood9.lean` | `603ca2b781997c6b3994f6f299e3f780bfc6c38b1c1a3640fdceec72de6c2d47` | `34adfe5f54ff71a637c2e75f6d53ef070f8301bd` |
| `MixedDomination9.lean` | `a87d6ae72d621d0cde8359cc56ee1841e3318b4850b48478c09538b4a5546d40` | `34f56755ed6f69ea8ca57221f69f27a895b6ea14` |
| `MixedPortCount9.lean` | `15116cb7e5c50bed816593ca1cee322524332c836ae8739afac0ca6750f4751b` | `fa5165a3f2bf1b06fad6256cf7776ec5efde9013` |
| `K4Tip9.lean` | `a252b037bd5caddb6b1f20cdf1043e48af9617e490bef1e3a7d36f6136ae0cfa` | `cfe2835d30e86aef4eb909bcd758dccd0575e967` |
| `MixedStar9.lean` | `89d0ee4dc1d32da346fd222292c3f42ad2cd8ce8c0c7fb9ac8059929de9b9b19` | `a572b146f50dbec76e34456aa034ee9aad099728` |

## Scope

The theorem rules out the mixed profile inside the induced-K1,4-free class. Graphs containing induced K1,4 remain in the unrestricted residual case. This result does not by itself settle the project's uniform-linear saturation objective.
