# Adversarial review: Gallai distance potential and path constructions

Agent 46 internal collaboration, 4 December 2026. **Disposition: ACCEPT**, with the two scope clarifications below. This review is within the existing Agent 46 invocation, not an additional persistent reviewer or original-problem count. The earlier saturation enumeration was not rerun.

## Exact reviewed inputs

| Local file | Git blob SHA-1 | SHA-256 |
|---|---|---|
| `rainbow-distance-theorem.md` | `b4510a00d6737e4654f6fa1ee1f3344058121883` | `3af204e18b8d7e220f75e381e3489914b930654250068ad2d02b1959ed6355b1` |
| `rainbow-finite.md` | `81b4524b2042d7cbb1503fbd78736197f8d91cbf` | `c71f76aabb405cd80a541b4715bd7e3721de58b4eeb7ac59885a83053492d82a` |
| Preserved old diagnostic `gallai_reconfigure_agent46.py` | `1a5d3ae4d21e6b183505b7aad399028fbc3e8286` | `83b890a0067295ec78e682e0f8fd24279a1b112495c5a0d6f8e8fce00e389405` |

## 1. Exact binary-to-monochrome distance: sound

The module-preserving optimum argument works for the stated **partial** specifications. The required fact is equality of the requested exterior rows, including the zero/unconstrained entries. Cloning the exterior adjacency of a minimum-error vertex multiplies its exterior cost by the module size, preserves the internal induced cograph, and cannot increase total cost. Substitution preserves cographs. Previously enforced disjoint modules remain homogeneous because the cloned representative already had constant adjacency to each of them. Thus the quotient decomposition is an equality, not merely an upper bound.

The erasure-invariance induction covers every possible crossing palette. Its critical case is correctly handled: if the crossing palette is `{1,2}`, legality of erasing a cross edge forces the two endpoint blocks to have identical profiles to every other block. Their **union**, rather than the old separate blocks, is homogeneous after the individual edge change. Filling the now-free pair with its old colour proves the same internal optimum on the merged block before and after the move. When crossing colours lie in `{0,a}`, the separate block restriction gives a lower bound, and setting every cross pair to `a` meets it, even though the old partition may cease to be homogeneous after the move. The two-block case and the one-vertex induction base present no gap.

The potential `q+d` therefore changes by exactly minus one for a legal erasure, exactly plus one for its reverse, and by at most one for a direct binary flip. The lower bound, the binary-edit/cotree upper path, and the asserted structure of **every** geodesic follow. This proof does not assume green components are modules; that tempting replacement would be invalid.

The palette-projection argument also proves the stronger statement about every shortest path. Before the first introduction of an extra colour, the edge's source colour is in the endpoint palette. Mapping that extra colour to its source and fixing the endpoint colours erases at least one move and preserves all Gallai conditions. This contradicts shortestness. Infinite ambient palettes cause no difficulty.

**Boundary clarification:** in a general endpoint-palette statement, first dispose of `n<=1`, whose unique state has distance zero. Only then choose a map into the endpoint palette, which is nonempty for `n>=2`. The current main binary theorem fixes three named colours and is already unaffected.

The probabilistic cograph-count estimate has the right encoding count and Hoeffding exponent. The complexity reduction uses exactly the established identity and gives polynomial path certificates. No new issue was found in these consequences.

## 2. Eight-vertex distance 32: sound

The partial completion value is exactly four: the 16 transversal induced P4s must each be hit by a changed cross pair, and each cross pair lies in four transversals; flipping the complete `AB` pair achieves four. An internal edit cannot remove any of these transversal P4s.

Before the first cross-edge change, its endpoints retain their original quotient profiles. No cross edge can become green, because each pair of distinct P4 quotient vertices has a third block seeing them in different binary colours. A direct red/blue cross flip requires both incident internal green pairs to have been deleted. Thus at least two green deletions precede the first cross change. Erasure invariance separately forces at least four direct binary flips over the whole three-colour path. The identity `length=q+2x+y` then gives `24+4+4=32`.

The proposed upper path is valid: delete the internal green pairs in `A,B` by changing them blue, flip the four `AB` pairs blue, and fill the remaining green internal pairs blue only in a conceptual cograph completion. Its cotree erases the 26 still-nongreen edges without changing already-green pairs. The new diagnostic explicitly constructed and independently replayed this 32-move witness.

**Scope clarification:** precede this counting argument by “By palette projection, it suffices to consider red/blue/green paths.” The literal assertions that all non-erasure moves are direct red/blue flips, and that every path has `q+2x+y` moves, are statements about a three-colour path. The unrestricted-distance conclusion remains correct by projection.

## 3. Previous `(n-1)^2` path: sound, now improved

The old construction preserves the needed homogeneity when recursive block moves are made. During the small-block rearrangement, every affected triangle is binary; at absorption, each future block sees the entire growing region uniformly. Its move-count subtraction is correct, and the largest-block inequality closes the induction. The `n=1,2` cases are consistent. The explicit P4-blowup distance proof also survives: the transversal hitting argument counts disjoint destination-colour categories, and toggling any quotient pair produces a cograph.

The new construction replaces the full small-block rearrangement by three weighted majority edits. Small blocks are grouped by their colour to the largest block; independently make pairs within the first group, within the second, and across the groups monochromatic in their majority colours. This costs at most half of the small-block crossing pairs. The quotient is a substitution of monochromatic graphs into a graph on at most three vertices, hence is a cograph. Cotree erasure then completes the path.

The complete proof is in `rainbow-majority-bound.md`. It gives

\[
\operatorname{dist}(C,\text{all-}c)
\le \left\lfloor\frac{(n-1)(3n-2)}4\right\rfloor.
\]

Together with the binary exact theorem and its random-graph lower bound, this proves **sharp leading monochromatic eccentricity `(3/4+o(1)) n^2` for every ambient palette of size at least three**. The sharp leading constant of the full diameter remains unresolved; the current interval is from `3/4` to `3/2`.

## 4. Targeted diagnostic, without repeating the old campaigns

New files preserve the original diagnostic:

- `gallai_reconfigure_majority_agent46.py`: majority construction, explicit quotient cotree, direct test of every affected triangle before every move, assertions of the bound at every recursive node, separate recorded-path replay, and the 32-move witness.
- `gallai-reconfigure-majority-check.json`: complete recorded output, including the witness and explicit exceptional test cases.

Command from the `sniper-work` directory:

```sh
python3 gallai_reconfigure_majority_agent46.py > gallai-reconfigure-majority-check.json
```

The run completed in 6.68 seconds: **26,120 paths, 342,603 actual moves checked and separately replayed, PASS**. Exhaustive inputs were every ternary Gallai state through five vertices, each tested with four target colours. Generated palettes had sizes 3,4,7 and orders through 64; balanced and highly unbalanced four-/five-block examples were also included. The exact 32-move witness was checked separately from these totals. These tests resolve implementation and boundary-case risks; the theorem rests on the complete induction, not the sample size.
