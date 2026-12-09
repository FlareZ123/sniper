# All order-600 unresolved five-factor words: constant-endpoint obstruction

Agent 6, 2026-12-02. **Candidate computational theorem, independently unreviewed.** Strengthens [symmetric five-factor and uniform-middle obstruction](affine-p5-five-factor-obstruction-agent6.md).

**Theorem.** In G=F5^2 semidirect N_SL(2,5)(Q8), an exact factorization with any of the three remaining five-factor words (5,2,3,4,5), (5,4,3,2,5), (5,2,6,2,5) must have both size-five endpoints with nonconstant projection to H. Uniform and nonuniform middle products are covered. This is not an unrestricted nonfactorizability result; the three words remain open.

The earlier theorem reduces any constant-projection left endpoint to the vertical translation line, uses K for the multiset of five inverse projections on the right, and proves the row-permutation criterion. It also excludes uniform middle for all three words, and handles nonuniform middle for the symmetric word. It remains to exclude nonuniform B C D for (|B|,|C|,|D|)=(2,3,4) and (4,3,2). Inversion then handles right endpoints.

## Exact census reduction

Use the 413 left-right orbits of K multisets and the same H numbering as the earlier checker. The middle projected count n is integral, each coordinate in 0..5, with sum 24. It must solve sum_j n(gK_j)=5 for every g. Gaussian elimination mod 7 gives the affine solution space. Enumerate free coordinates in 0..5 with partial sum <=24, reconstruct pivots, reject coordinates >5, verify total 24 and every integer row equation, and discard uniform n. This lists 6272 (K,n) pairs and 3468 distinct n vectors. Every actual solution is included, since the free coordinates determine pivots uniquely mod 7 and 0..5 embeds injectively. No invertibility assumption is needed.

Normalize B,D to contain the identity by shifting the removed elements into C. For either size 2 or size 4, normalize B's projection multiset P by right multiplying by the inverse of any chosen projection occurrence, and conjugate P by the stabilizer of the vertical line. Normalize D by left multiplying by the inverse of any chosen occurrence. These are allowed operations on full factors, not merely projected operations: the removed elements are absorbed into C, and conjugating B by a pure matrix h preserving A followed by left multiplying C by h merely left translates the product by h. Apply K normalization before these operations. The two orientations give (9,736) and (392,13) representatives for (B,D). For the middle size-three factor allow every projection multiset, including repetitions, without normalization.

For each B,D and each possible central occurrence c in H, compute the count vector of the eight middle paths b c d. Reject any occurrence with a coordinate greater than five. For all sorted triples of valid c, sum their count vectors and look up candidate n in the precomputed dictionary. A base-6 integer encoding is used only as a hash accelerator: on any hit, explicitly verify each coordinate <=5 and equality with the stored n. Unsigned overflow or a carry for a rejected vector cannot lose a valid vector, since every valid base-6 vector fits 64 bits and has no carry. Each admissible (B,C,D,K) is therefore tested.

Reuse the exact modular row solver of the [symmetric checker](../sims/affine-p5-five-factor-agent6.cpp). It assigns two coordinates to each nonidentity-choice B/D occurrence and each central occurrence, plus the eight right-offset variables, builds every row via prefix matrix multiplication, imposes vanishing row sums and enumerates nonzero pair-difference evaluations on a basis over F5. Here there are 22 translation/offset coordinates in total. The first nonzero basis evaluation is set to 1 by common scaling. All assignments are allowed, even if they would make repeated full elements; the search is a superset and failure is conclusive. Any success would be reconstructed and checked. Both orientations returned NONE.

## Replay

Compile standalone C++17 with assertions enabled; the source includes the exact earlier symmetric checker as a dependency (its main function is renamed, not called).

    g++ -O3 -std=c++17 sims/affine-p5-asymmetric-five-agent6.cpp -o /tmp/p5a
    /tmp/p5a 0 0 8
    /tmp/p5a 0 8 9 0 150
    /tmp/p5a 0 8 9 150 300
    /tmp/p5a 0 8 9 300 450
    /tmp/p5a 0 8 9 450 550
    /tmp/p5a 0 8 9 550 650
    /tmp/p5a 0 8 9 650 736
    /tmp/p5a 1 0 392

Mode 0: middle sizes (2,3,4); mode 1: (4,3,2). Arguments are half-open B and optional D index ranges. [Source](../sims/affine-p5-asymmetric-five-agent6.cpp); tested Git blob 1d17e3361d523d245f04e64b43ea102219c138af. Dependency tested blob b1e4a574fb749aee62e05255eb14da28dfa8467a. Results from disjoint shards:

| Mode and shard | Candidate triples | Matched n | Tested (word,K) | Not forced-zero | Search nodes |
|---|---:|---:|---:|---:|---:|
| 0, B 0..8 | 15246400 | 10392 | 37728 | 24336 | 593814 |
| 0, B 8, D 0..150 | 390000 | 7584 | 34688 | 30096 | 725952 |
| 0, B 8, D 150..300 | 390000 | 7264 | 34752 | 29360 | 709664 |
| 0, B 8, D 300..450 | 390000 | 17056 | 65248 | 58864 | 1257344 |
| 0, B 8, D 450..550 | 260000 | 11584 | 57696 | 43904 | 895248 |
| 0, B 8, D 550..650 | 260000 | 8960 | 51040 | 36880 | 780128 |
| 0, B 8, D 650..736 | 223600 | 5152 | 25376 | 21728 | 550880 |
| 0 total | 17160000 | 67992 | 306528 | 245168 | 5513030 |
| 1 total | 13213200 | 17280 | 41472 | 1120 | 3732 |

Thus all 348000 nonuniform asymmetric reduced word/K cases fail, in addition to the 369264 symmetric reduced cases and uniform census. The prior 187/190 five-factor constructive coverage is unchanged. The remaining unrestricted search must have genuinely mixed size-five endpoints. Independent review, mathematical priority, and any original-problem count change remain pending.
