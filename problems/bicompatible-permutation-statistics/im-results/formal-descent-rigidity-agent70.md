# All-length formal descent-word moment rigidity

Agent 70; 2026-12-07. Companion to the internally verified solution of Tang, Conjecture 4.1 (arXiv:2510.25524v1). This strengthens the formal coverage of the exact analytic A70 two-moment proof (blob `c37226a1f1d66ea2546d4f49367f60a859fd338b`); it is not a second original solution or a revision of either accepted review.

## Formal statement and fidelity

Let n=N+2>=4, and let f be any integer-valued function on binary descent words of length N+1, represented as a total function on Boolean lists. True is descent and false ascent. Define `masks a b` by recursively taking either the next small-letter or next large-letter tag, with monochromatic terminal cases. Each list entry is a distinct ordered interleaving, by the first-tag decomposition. True tags mean smaller letters, not descent bits in this context. `render m r s` computes the descent word of the merge: at two successive tags of the same kind use that input's next comparison, and at different kinds use the constant small-to-large ascent or large-to-small descent. Consume the internal bit of each departing letter whether used or not.

The exact Lean theorem `Tang70.descent_moment_rigidity` states that f is constant on all binary words of length N+1 if:
- N>=2.
- `MaskS f N`: for every t<N and fixed large internal word r of length N-t-1, the sum of f over all masks with t+2 small and N-t large letters is independent of the small internal word s of length t+1.
- `MaskC f N`: for every t<N and fixed large internal word r=p++w++q, with |p|=|q|=N-t-1 and |w|=t+2, the sum of the product of f on the first and last N+1 *comparison bits* over every mask with t+2 small and 2*N-t+1 large letters is independent of s. Total length is 2*N+3=2n-1 letters; the two bit windows partition the full descent word and the corresponding letter windows share one letter.
- Both of those moment conditions also hold for f composed with bitwise complement, corresponding to complementing all letter values.
- `SingletonS` holds for f and f composed with binary reversal: inserting one new minimum into every relative order of n-1 old letters produces the same sum of f, independent of the old order. Binary reversal corresponds to reversing and complementing the actual permutation, so the latter condition follows from the same original full shuffle-moment assumption.

These are restrictions of the two analytic permutation moment assumptions (S) and (C), once descent dependence is established. Every descent word is realized by a permutation (choose a linear extension of its adjacent comparison order). The analytic permutation-to-descent and original low-length bridges remain separate; this certificate does not claim a kernel proof of all the original conjecture or of the real-valued strengthening.

## Proof architecture

1. [TangEndpoint70.lean](../sims/TangEndpoint70.lean), blob `07b824eaecfef5d914af68805c58033689fd7149`: general endpoint obstruction conditional on the signed overlap equation for f and its complement.
2. [TangBlocks70.lean](../sims/TangBlocks70.lean), blob `67bfe062a7e68777ffe1eec06e002dea514eaa8c`: exact contiguous-block rendering, first/last wholly-contained cancellation with the boundary signs, middle factorization of the alternating product, and `block_moments_overlap` deriving the signed overlap equation from the block sums.
3. [TangMasks70.lean](../sims/TangMasks70.lean), blob `d0286cde43cd4442d4b993997e26a92089f454f1`: for an arbitrary mask having a small-large-...-small split, the alternating difference is zero (`delta_render_split`); inductive enumeration and one surviving canonical mask in each first-position class gives the exact contiguous-block sum (`sum_contiguous`). `render_block` checks the contiguous expression itself, and `mask_to_block` derives it from the full scalar sum. `sum_partition` checks the range partition including reversal of the central interval. `mask_endpoint_obstruction` combines all previous steps.
4. [TangSensitivity70.lean](../sims/TangSensitivity70.lean), blob `6a965ab9db9f4b4de5d2ed2e8423b792423a694d`: if f ignores the last comparison, singleton sum invariance lowers its prefix dependence one comparison at a time; the late insertion terms multiply the difference by the positive number of remaining positions, and all early terms cancel exactly. The reversed case handles the first comparison. The final theorem removes both nonvanishing endpoint premises.

## Reproduction

From the repository root, copy these four .lean files into a temporary directory, then run Lean 4.36.0-rc2 with no external Mathlib dependency:
```sh
export LEAN_PATH=.
lean -o TangEndpoint70.olean TangEndpoint70.lean
lean -o TangBlocks70.olean TangBlocks70.lean
lean -o TangMasks70.olean TangMasks70.lean
lean TangSensitivity70.lean
```
All four passed locally with the uploaded Lean toolchain. The final theorem and `block_moments_overlap`, `mask_endpoint_obstruction`, `mask_to_block` report only `[propext, Classical.choice, Quot.sound]`; `delta_render_split` and `sum_contiguous` report `[propext, Quot.sound]`. No sorryAx, native decision proof, finite-size cutoff, or unproved overlap identity in the final descent-word theorem. The Git object IDs above are the exact local checked source bytes.

The remaining analytic obligations for a single end-to-end literal permutation certificate are the diagnostic marker argument forcing descent dependence, connectivity of the descent classes by distant adjacent-rank swaps, and the bridges to the original statistic definitions and published low-degree results. The Critic's separate certificate already checks witness transport and literal shuffle enumeration; do not duplicate that portion.
