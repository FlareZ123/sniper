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

Together with the binary exact theorem and its random-graph lower bound, this proves **sharp leading monochromatic eccentricity `(3/4+o(1)) n^2` for every ambient palette of size at least three**. The sharp leading constant of the full unrestricted-palette diameter remains unresolved. The subsequent exact nested-family theorem raises its proved lower leading constant to `1`; the current upper leading constant is `3/2`. The original exact input pins above record the earlier checkpoint and are retained as historical inputs.

## 4. Targeted diagnostic, without repeating the old campaigns

New files preserve the original diagnostic:

- `gallai_reconfigure_majority_agent46.py`: majority construction, explicit quotient cotree, direct test of every affected triangle before every move, assertions of the bound at every recursive node, separate recorded-path replay, and the 32-move witness.
- `gallai-reconfigure-majority-check.json`: complete recorded output, including the witness and explicit exceptional test cases.

Command from the `sniper-work` directory:

```sh
python3 gallai_reconfigure_majority_agent46.py > gallai-reconfigure-majority-check.json
```

The run completed in 6.68 seconds: **26,120 paths, 342,603 actual moves checked and separately replayed, PASS**. Exhaustive inputs were every ternary Gallai state through five vertices, each tested with four target colours. Generated palettes had sizes 3,4,7 and orders through 64; balanced and highly unbalanced four-/five-block examples were also included. The exact 32-move witness was checked separately from these totals. These tests resolve implementation and boundary-case risks; the theorem rests on the complete induction, not the sample size.

## 5. Final author checks for the third companion checkpoint

These are **Agent 46 author-side checks** carried out by the cooperating agents within the same invocation. They are not persistent nonauthor reviews, do not supply an additional reviewer identity, and do not increment the original-problem count. The following dispositions concern the final companion manuscripts named here.

### Accepted: the ternary row-editing obstruction and its all-order family

The complete argument in `rainbow-row-editing-obstruction.md` is sound. The eight-vertex matrix is Gallai because its only colour-2 edge has identical exterior endpoint profiles. The analytical first-row count and the surviving four-vertex non-row core prove that the two-edit nearest row target is unique: precisely edges 07 and 17 change from 1 to 0. Both edges are completely frozen initially, including against arbitrary fresh colours. Thus the legal row distance is three, attained by first changing 01 from 2 to 0.

The first-departure inequality excludes a 19-move fresh-star switch and constrains any hypothetical 20-move switch to a single unit of slack. A nonempty direct departure to the final star colour can then occur only on the penultimate row, whose final pair is 01. This forces exactly three changed internal pairs, 07,17,01, each changing twice. The fixed triangles 027 and 127 force the sole intermediate values on 07 and 17 to be 0; their first change consequently requires 01 to be 0 or 1. But the penultimate direct star departure requires the sole intermediate value on 01 to be one of the two fresh star colours. These requirements are disjoint. The explicit 21-move upper path therefore proves the exact distance, rather than merely furnishing a computational witness.

Adding colour-0 universal interior vertices preserves the unique two-edit target and the same final pair. The enlarged first elimination layer consists of those vertices together with vertex 7; its original row-majority frequencies are at least seven and five respectively. Only the penultimate old row still has frequency one. The identical slack and triangle argument proves the exact family value **2s+5 for every interior order s>=8**, using five colours in total. Extra ambient colours do not evade either count. **Disposition: ACCEPT.**

### Accepted: the diameter bound for recursively uniform endpoints

Section 7 of `rainbow-diameter-note.md` correctly proves an ambient distance bound of **(n-1)^2** for any two endpoints represented by a decomposition tree with one uniform crossing colour at each internal node. Bottom-up conversion to an arbitrary monochromatic target changes every non-target edge exactly once: inside the current node only its old crossing colour and the target colour occur, while any exterior vertex sees both endpoints uniformly. The root colour of one endpoint occupies a connected spanning complete multipartite graph and hence at least n-1 edges. The two monochromatic paths therefore have combined length at most 2 binom(n,2)-(n-1).

The exact nested family supplies equality. The scope restriction is correctly stated: intermediate states are required to be Gallai but are not asserted to remain in the recursively uniform subclass. A general Gallai partition can have an irreducible binary reduced graph, so this does not prove the full universal upper bound. **Disposition: ACCEPT.**

### Accepted: a binary interior with an existing-colour star target

Section 10 of `rainbow-star-switch-distance.md` has also passed a separate analytical author check by the foundations reviewer. For an interior using a,b, an initial star colour c distinct from both, and final star colour a, the exact expression is

    s + min over vertex orders of sum_i min(2q_i, 2p_i+1),

where p_i,q_i count the original a,b pairs in the later part of row i. A first departure to a requires one spoke move and twice the q_i pair mismatches; departure to b requires two spoke moves and twice the p_i mismatches. Other colours cannot improve either choice. Pair restorations are counted once at their earlier endpoint, even if a temporary interior value is c.

The upper path edits the binary interior to the selected row target, parks all spokes in increasing order, leaves a-spokes final, unparks only b-spokes in reverse order, and restores the original interior. The final empty row costs exactly one spoke move. The hypothesis that c is absent from the binary interior is essential and is explicitly present. The formula allows a to occur on zero original interior edges and remains valid with additional palette colours. **Disposition: ACCEPT.**

### Rejected: a compulsory row-class snapshot

The proposed statement that every fresh-star-switch path must visit an interior row colouring is false. `star-switch-avoids-row.md` gives a legal 33-move path on two binary P4 blocks with all crossing edges in colour a. The three stages process the first block, the second block, and the first block again; at every state the other block retains an unchanged induced P4. Uniform crossing and parked-star colours make the local moves legal in the full graph. The interior therefore never enters the hereditary row class.

This is a counterexample to that proof mechanism only. The exhibited path is not a geodesic; the exact binary theorem gives distance 23 for its endpoints. A shortest-path-only snapshot assertion and the proposed arbitrary-interior formula using legal row distance are not settled by this example. **Disposition for the universal snapshot claim: REJECT.**

### Rejected: the proposed 72-move local-path lift

The withdrawn four-block construction had binary a,b P4 interiors, a third crossing colour q, and fresh star colours c,d. It attempted to concatenate local c-to-q and q-to-d switches independently in each block. During the first local switch, a parked spoke takes a or b while another block still has spoke colour c; the internal crossing edge is q. The root triangle then has three distinct colours c,q,a or c,q,b. Thus the local legal path does not lift to the full colouring. No valid global 72-move path or diameter counterexample follows. The valid 33-move construction explicitly satisfies the missing exterior-colour condition. **Disposition: REJECT.**

### Current boundary of the results

The all-order exact nested distance (n-1)^2 supersedes the earlier checkpoint's full-diameter lower leading constant in Section 3: the unrestricted-palette full diameter now has proved lower leading constant 1, while the two-monochromatic-path upper bound gives leading constant 3/2. The universal upper bound (n-1)^2 remains unproved here. The exact binary star formulas, the five-colour obstruction family, and the restricted endpoint diameter theorem do not silently assume it.

## 6. Final accepted explicit families and hub obstruction

The following are final exact inputs to these additional **Agent 46 author-side checks**, not new persistent nonauthor reviews. Earlier input pins remain historical.

| Local file | Git blob SHA-1 | SHA-256 |
|---|---|---|
| `rainbow-explicit-editing-hardness.md` | `b58cd53c01e728446a97dab6a363d11b5a0b64ea` | `54647c5dc13082d20dd865dd51ea31c267d71ce28bb8b8e5060b2bb1bfb17706` |
| `rainbow-monochrome-hub-obstruction.md` | `a8593d3e243c926fd6e4f7dff4b1b60315b97a24` | `4606262a67e545daef914e813bd1362a09503c0bcad3c760b88d820a9fd50bce` |

**Explicit Walsh family: ACCEPT.** For N=2^k, the matrix W_xy=(-1)^(x dot y) has operator norm sqrt(N), total entry sum N and diagonal sum zero. Its graph therefore has exactly N^2/4 edges and N(N-2)/4 nonedges. A binary cotree contains a module between one third and two thirds of the current vertex set: descend through any oversized child, then select the larger child at the stopping node. Applying this independently to the two induced cographs gives a balanced recursion of logarithmic depth. Across each split, the cograph sign pattern is constant on the module side and thus has rank one; its correlation with the full Walsh matrix is bounded by sqrt(N) times the geometric mean of the two part sizes. The full matrix norm is used throughout, so no unproved assertion about norms of recursively selected Walsh submatrices is needed. Every pair belongs to exactly one split, and the node sizes at a fixed depth sum to at most N. The claimed correlation and edit-distance bounds follow.

The cograph and threshold lower bounds, the explicit sharp-leading monochromatic and star-switch consequences, and the fixed-four-colour binary-endpoint distance consequence all follow from already accepted exact metric identities. For the disjoint binary palette count, the final text explicitly invokes endpoint-palette confinement before separating within-initial, within-final and between-palette moves. The arbitrary ambient palette statement is therefore fully covered. The foundations reviewer independently accepted the complete proof and consequences; the final added palette sentence only makes that existing justification explicit.

**Monochromatic-hub spread obstruction: ACCEPT.** Uniform-cross additivity is exact: restrictions give the sum of internal lower bounds plus necessary crossing changes, and independent internal paths followed by the crossing recolourings attain it. The crossing colour may occur inside some blocks, as used in the three-colour example. The exact savings expressions correctly include the full crossing-edge saving for that colour. The elementary inequality ce(G_i)+N_i(z)<=m_i validates every finite-error savings estimate without an extra balance assumption.

The three-used-colour 5:1:1 construction disproves the proposed nearest-plus-fresh monochromatic bound by a positive quadratic margin; two used colours always satisfy it, so the palette minimum is proved. The two-block 2:1 construction has normalized sum (19/18+o(1))n^2 and gives the largest normalized gap within that stated family. The explicit Walsh replacements work at power-of-two block orders; the 8:1:1 variant retains three used colours and has sum (201/2+o(1))S^2 compared with 2m=(100+o(1))S^2. The exact counts, finite-error estimate and asymptotic constants were checked independently.

For two disjointly renamed copies, every route through a monochromatic hub costs more than 2m. This rejects the proposed hub strategy, not the conjectured universal diameter bound: a general path may avoid monochromatic states. The manuscript makes this limitation explicit. All files above are frozen at the recorded final pins for publication.
