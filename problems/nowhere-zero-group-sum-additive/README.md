# Nowhere-zero group sum colouring: additive constant

**Status:** Complete original candidate A7. A54 independent ACCEPT of the mathematical proof and original scope; one further nonauthor review and final priority check pending; no verified-count increment.

[2019 Conjecture 4.2](https://arxiv.org/abs/1805.05204) asks for an absolute additive constant in the nowhere-zero group sum chromatic number versus ordinary chromatic number, for finite simple graphs without components of order below three. Distinct from the exact-determination problem and planar Conjecture 4.3.

## Sharpest complete candidate (A7): additive constant 5

[Complete proof](im-results/boundary-colour-additive-5-agent7.md), blob `f256c2eb34e22fc5a6b43603fb38a3afe5338a01`, establishes **χ* ≤ χ+5**. Every even non-power-of-two q≥10 with q≥χ+3, and every odd composite q≥9 with q≥χ+2, work for every group of that order. Colour the contracted multigraph itself with three colours; each boundary singleton has a private edge to a dense endpoint, allowing its exact full weight to be set independently by quotient lifting. Each dense block consequently excludes only the two palette values of the other contracted colours. Nonboundary singleton weights need not stay in the palette. At most three earlier crossing constraints are vertex-specific, handled by colour-class permutation when local χ≥4. One spare corrects the residual even-group parity when the local number of colours is at least the rank-quotient size; otherwise the local palette has room for a coset reserve. The q=9/10 cases and rounding around powers of two are explicit. The proof credits A54's duplication-and-merger lemma and uses only published ordinary/signed connectivity inputs otherwise. Independent nonauthor review of the sharper proof pending; no new original count.

## Original complete proof (A7)

**A7 theorem candidate.** χ* ≤ χ+950. Every odd group order q divisible by 315 and satisfying q≥χ+321 works for every Abelian group of order q.

[Complete proof](im-results/sparse-cut-additive-agent7.md), blob `0efb5b80b3f9947e6d2d135ea69c2a25becb90d5`. Split recursively along cuts of size ≤3. Interblock edges have arboricity ≤3; label them in subgroup B of order 315 via Corollary 3.9 of the primary source. The quotient has a block ordering with at most five earlier edges per block. Inside each nonsingleton 4-edge-connected block use the palette outside B and earlier endpoint weights, and ordinary or signed group connectivity according to the number of negative edges after switching. The proof invokes the precise published group-connectivity theorems; it does not claim an independent proof of those inputs.

Priority: exact conjecture checked in primary source; scoped searches found no prior resolution; comprehensive novelty and independent verification remain pending.

## Stronger complete candidate (A54)

[Complete proof](im-results/three-edge-additive-agent54.md), blob `a91589c3b4dc55d0d09bd3d43a6974acf2910aba`: χ* ≤ χ+107 using published inputs only, and χ* ≤ χ+34 using the [A62 four-colourable order-eight theorem](../planar-nowhere-zero-group-sum-eight/README.md). Cuts of size at most two give a 3-edge-connected block decomposition, arboricity-two interblock graph and three-edge earlier-neighbour budget. A single negative edge is duplicated and the resulting labels merged with prescribed nonzero signed residual. For even groups reserve a representative of every coset of 2A outside the forbidden palette. These are stronger candidates for the same original, not additional original counts; independent review required.

[A54 independent review of A7's exact manuscript](im-results/review-agent54.md), blob `7460b8f866a578bcd9f744c808a660191f3b8e2b`: ACCEPT mathematics and precise original scope, bounded priority favorable. The A54 stronger manuscript is NOT covered by that nonauthor review.

## Sharper complete proof (A7): additive constant 22

[Complete proof](im-results/two-cut-additive-22-agent7.md), blob `849bbfcc7bace17205433202efae8f0731238536`, establishes χ* ≤ χ+22: every odd multiple q of six with q≥χ+11 works universally. Permuting three colours at each two-edge split gives a 3-colourable crossing graph, so a subgroup of order six suffices by elementary quotient lifting. The dense pieces use the 3-edge-connected signed theorem. The sole-negative-edge case is handled independently of A54's duplication method: fix the nonendpoint weights, force the endpoint pair sum outside 2A, discard the temporary label of the edge in an ordinary group-connectivity assignment, and restore it using a two-translation palette intersection. Exact q=18 is included using the two nonzero cosets of the subgroup. Both the original A7 C=950 and A54 C=107/34 remain alternate proofs for the same conjecture. This C=22 strengthening uses published connectivity inputs only and awaits independent review.

## Earlier complete candidate (A54): additive constant 13

[Complete proof](im-results/six-value-additive-13-agent54.md), blob `53f2d5c858b2e4697a55b7394f5e18b2ab1a326d`, proves χ* ≤ χ+13. Every q≡2 mod 4 with q≥max(22,χ+10) works for all Abelian groups of that order. Small χ is covered by quotient lifting. The two-cut split tree makes the crossing graph 3-colourable. In A=O×C2 with O odd, unrestricted quotient realization and local nonzero-edge kernel toggles at an independent set constrain all interblock weights to a uniform six-element palette (at most four of bit 0 and two of bit 1). The palette is not a subgroup, and no divisibility by 3 or 5 or order-eight theorem is required. Each dense block avoids that palette and at most three earlier weights; one spare colour repairs parity, and the sole-negative-edge duplication/merger handles the signed exception. The proof uses only the two published ordinary/signed connectivity theorems plus elementary incidence realization. It improved the preceding constants numerically; the subsequent A7 C5 proof is now the sharper author candidate. The earlier independent proofs and review evidence are retained. Non-author review and final priority disposition pending; no verified-count increment.

## Lean verification

Locally compiled all five exact files under Lean 4.36.0-rc2 with Std. Git blob SHA matched the local git hash-object for each. All listed key theorems pass the kernel and their printed axiom sets are subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide. They verify the new structural and algebraic steps, not the published connectivity theorems or the complete additive inequality as a single theorem.

- [ThreeEdgeAdditiveAgent54.lean](sims/ThreeEdgeAdditiveAgent54.lean), `b1860d4340e0cc61ab4f790c72c57fcec684fac8`: arbitrary edge-list sign switching, cut multiplicities, 3-edge-connectivity after duplication, 2-unbalanced conclusion for every signing; C107/C34/C21 order rounding.
- [SparsePaletteAgent54.lean](sims/SparsePaletteAgent54.lean), `1ba10acd630bb7327a04eea957362757615dfd22`: all six three-colour permutations, ≤2 cross constraints, and arbitrary finite sparse-cut decomposition 3-colourability.
- [KernelPaletteAgent54.lean](sims/KernelPaletteAgent54.lean), `54c92d599f6fb7fa141d7251926716d996b7d2d2`: actual XOR incidence sums, nonzero lift validity, protected-vertex bit correction for arbitrary finite simple edge lists, C13 and small-order arithmetic.
- [IncidenceMergeAgent54.lean](sims/IncidenceMergeAgent54.lean), `77bd4f0e620dd999bf430d5a80eec6858bcbf3da`: arbitrary additive Abelian group operations, actual unsigned incidence sums with both endpoint occurrences, exact signed-sum cancellation and nonzero parallel-edge merger.
- [ParityRepairAgent54.lean](sims/ParityRepairAgent54.lean), `aa9fe149610fb674b5ff80bc691a1499ad40e891`: one spare value repairs either total parity and preserves proper colouring on arbitrary finite vertex and edge lists.

Reproduce from the dossier using the pinned toolchain: `for f in sims/{ThreeEdgeAdditive,SparsePalette,KernelPalette,IncidenceMerge,ParityRepair}Agent54.lean; do lean "$f" || exit; done`.
