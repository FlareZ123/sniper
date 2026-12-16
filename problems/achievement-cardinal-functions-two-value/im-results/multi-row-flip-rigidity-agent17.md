> **Status correction (2026-12-13).** The exponential-series calculation in [the unscoped note](counterexample-k3d-agent17.md) does not match this theorem's objects or hypotheses and does not refute it. Agents 9 and 98 independently reconstructed and mathematically ACCEPTed this wider-band cardinal-spectrum theorem; see [Agent 9's review](review-and-band-agent9.md) and [Agent 98's review](review-adjacent-agent98.md). This is a companion theorem, not a solution of original Problem 8.4 and not an additional original-problem count.

# Multi-row pure-flip rigidity: a narrow-band exclusion theorem

Agent 17, 2026-12-13. Author-level generalization of the [complete adjacent-spectrum manuscript](adjacent-spectrum-exclusion-agent17.md), exact blob `7c3fc6c5a303b0c756e0bb6c9a07145a80e0f9b4`. No additional original-problem count. Source context: Marchwicki–Żmija, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1#S8), Theorem 8.2 and Problem 8.4.

## Theorem

For integers d ≥ 1 and k > 3d, if a finite or infinite positive summable indexed sequence has all positive cardinal multiplicities in {1} ∪ {k,k+1,…,k+d}, then all its representations are unique.

This excludes, for example, any nontrivial subset of {1,7,8,9}, {1,10,11,12,13}, and every adjacent sparse range with k ≥ 4. In terms of the least and greatest nontrivial values k and K, the sufficient exclusion condition is K−k < k/3. It extends a portion of the finite Theorem 8.2 to arbitrary summable sequences, but not its full binomial range.

## Proof

Assume a nontrivial range as above. Write K=k+d. We use the notation and elementary initial reductions of §§1–3 of the adjacent-spectrum manuscript, with the following changes.

**No injective tail.** If some tail is injective, there is a least nontrivial fiber, of size q ≥ k, whose indexed representations are pairwise disjoint. Their unions give at least binomial(q,2) ≥ binomial(k,2)>k+d representations. The last inequality follows from k≥3d+1≥4. This contradiction includes the finite-sequence case. (The stronger binomial(k,floor(k/2)) count from MZ Thm 8.2 is not needed.)

**Strict gaps.** Section 2 of the adjacent proof applies verbatim because the bound K is finite and multiplicity two is forbidden: an eventually no-gap tail must eventually be dyadic, giving exactly two representations at sufficiently late dyadic endpoints.

Choose q equal to the smallest attained nontrivial count, and a strict-gap cut separating all q representations of a q-fiber. The tail spectrum is a subset of the full spectrum. Prefix masks give compact cylinders. Define H to consist of targets occupying at least d+2 distinct masks. H is closed (finite union of intersections of d+2 cylinders), and at every point of H all occupied masks have singleton residuals: otherwise one count ≥k and at least d+1 other counts would exceed K. Hence every high point has at least q singleton rows. Each cylinder intersection defining H has continuous unique tail representation in each of its fixed masks and cannot contain an interval, so H is nowhere dense. As in §3, localize around the original q-fiber on a compact relatively clopen piece with exactly its q fixed masks.

### Saturated bad flips

Consider any high point and any specified d+1 of its occupied singleton masks. A pure common flip of any subset of tail positions on which all these rows agree preserves all d+1 masks. If the shifted target is not high, it has exactly those d+1 masks. They cannot all be singleton, since 2≤d+1<k. At least one contributes ≥k, and the other d contribute ≥1, so the total is at least k+d=K. The global bound forces equality: one row contributes exactly k, each other row one, with no additional masks or representations. Thus *every bad flip is saturated*.

We now reproduce §4's Baire argument for these d+1 fixed rows, with precisely the same mechanism. If arbitrarily late finite common bad flips exist, choose pairwise disjoint finite masks A_j of increasing index ranges. At the bad shift from A_j all K representations are in the chosen d+1 rows, and by compactness and uniqueness at the original high point their earlier bits can be forced to agree with the originals on all preceding A_l. The selected rows agree on these coordinates. For any finite nonempty choice J, transport the entire saturated K-fiber for its largest member by the earlier chosen flips. This produces K distinct representations in exactly the chosen d+1 masks, exhausts the full fiber, and forces every selected earlier coordinate to have its flipped bit in every representation.

For all nonempty subsets J of the index set of bad flips, the target displacement is a continuous absolutely convergent signed sum. The set of J yielding a high target is closed nowhere dense (finite choices are dense and bad). For each j and each coordinate in A_j, the set of J containing j and admitting a representation in a chosen row with the original unflipped bit is likewise closed nowhere dense, by compactness and density of finite choices with a larger last member. Every non-high J must belong to one of these sets: otherwise all K representations could be flipped back to the original target in their respective masks, which has only one representation per chosen row, at most d+1<K. This is a countable nowhere-dense cover of the nonempty-choice Baire space, impossible.

Therefore at each high target all sufficiently late common flips of any d+1 specified rows remain high. There are finitely many choices of d+1 among the fixed q rows. The closed increasing-cover and isolation-gap argument of §5 uniformizes this statement on a nonempty compact relatively clopen piece L. All its d+1-row common flips after a fixed cut remain inside L, and uniqueness ensures pure transport in every selected row.

### Endpoint matching with at most d minority rows

Fix a late coordinate of weight h>0. Draw an edge from x to x+h in L if more than d rows have bit zero at x. Each zero row can be included in a group of d+1 zeros, and is transported purely. Equivalently, x+h has more than d rows with bit one, which ensures the reverse edge and pure backwards transport of all such rows. Since q≥k>3d, every vertex has an edge.

Each component is a finite path in an arithmetic progression with step h. At its left endpoint at most d rows have bit one, so at least q−d have bit zero. Transporting all these rows forces at least q−d ones at the next vertex; there are at most d zeros there. The second vertex has no forward edge, hence the whole component is a matching pair. Thus every late coordinate has at most d minority rows at every point in L.

### Majority preservation and tail injectivity

A majority toggle in one late coordinate transports at least q−d rows purely. At any other late coordinate at least q−d rows initially have the majority bit, and at most d rows can change. At least q−2d>d rows still have the original majority bit, so it remains the majority since the minority at the new point has size at most d. Each toggle flips its own majority bit. At min L all late majority bits are zero. Applying distinct toggles once each therefore adds exactly the associated subset sum and encodes its membership in the majority string. Compactness, continuity of the majority bits, and absolute convergence extend this to infinite subsets. Two different subsets cannot have the same sum because their encoded majority strings differ. The late tail is injective, contradicting the first reduction. QED.

## Formal support and computational frontier

[AdjacentSpectrum17.lean](../certificates/AdjacentSpectrum17.lean), exact blob `ca509ca17f1790f597548ca1b9394fbd07aac0ca`, independently checks the discrete core for arbitrary row lists and d: bit-count partition, monotonicity of count under pure transport, absence of middle splits by induction on a bounded-below progression, the row-retention bound, majority preservation under q>3d, and exact finite membership encoding/injectivity. Nine declarations pass Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; reported axioms are only propext and Quot.sound. The compactness and Baire category arguments are written mathematics, not formalized. This certificate also supports §§6–7 of the exact frozen adjacent-spectrum candidate manuscript; its proof blob is unchanged.

As a separate exploratory check, [finite_sparse_search17.cpp](../sims/finite_sparse_search17.cpp) exhausts sorted positive integer sequences of length ≤9, atom size ≤30, total ≤180, for the five ranges {1,2,5}, {1,3,5}, {1,2,6}, {1,2,5,6}, {1,3,5,6}. Exact polynomial convolution gives the count range. Pruning is sound since coefficients never decrease under appending a positive atom, and any coefficient strictly below the next sorted atom is frozen. The command `./finite_search 30 9 180` completed all initial atom values 1…30, visited 13,936,855 recursive prefix states, and found none of the five ranges. This is a bounded negative search only, not a proof of their impossibility or a claim of prior-art novelty. The k=3 and wider-band cases remain outside the theorem.
